unit uCtpBook;

{ 本地持仓 / 资金账本(Windows 版 CTP 用; 只用 RTL, 安卓也能编译)

  ============================ 为什么需要这一层 ============================
  柜台只在"查询"的时候才告诉你资金和持仓。两次查询之间的成交、行情波动, 它不会
  主动推给你(OnRtnTradingAccount 只有部分柜台、部分场景才推)。要做"实时"的可用
  资金、持仓均价、浮动盈亏, 只能自己维护一份账本:

      基准 = 登录后查到的资金/持仓  ← 唯一可信的起点
      增量 = 成交回报 OnRtnTrade + 订单回报 OnRtnOrder + 行情 OnRtnDepthMarketData

  每次成交/报单后重算资金; 每笔行情只更新该合约的浮动盈亏并顺带汇总(10 个合约
  一次汇总才几十条浮点运算, 比任何一次堆分配都便宜)。

  ============================ 数据来源与优先级 ============================
  合约乘数 : ① ReqQryInstrument 的 VolumeMultiple
             ② 由持仓查询的 PositionCost 反推
             ③ 未知(记 0, 保证金按 0 算, 会在日志里提示一次)
  保证金率 : ① ReqQryInstrument 的 LongMarginRatio/ShortMarginRatio(多数柜台填 0)
             ② 由持仓查询反推 UseMargin / (持仓 * 结算价 * 乘数)
             ③ 配置默认值(SetRates 的第 3 个参数, 默认 0.12)
  手续费   : ① 配置的"元/手" + "按成交金额比例"
             ② 未知时记 0 —— 下一次资金查询会以柜台值重新校准

  ============================ 线程安全 ============================
  成交/报单回报在 CTP 的交易接收线程, 行情在行情接收线程, 查询结果也各自在自己的
  线程 —— 三路并发。本单元所有对状态的操作都在 FLock 里, 调用方不需要也不应该
  再套一层锁。持有锁期间只做算术, 不做任何回调, 不会死锁。

  ============================ 口径说明(重要) ============================
  国内期货按"逐日盯市"结算, 所以进客户权益的持仓盈亏必须拆成今仓/昨仓:
      今仓: (现价 - 今开均价) * 手数 * 乘数
      昨仓: (现价 - 昨结算价) * 手数 * 乘数
  平仓盈亏同理: 平今用开仓价, 平昨用昨结算价。
  只有这样才能满足  客户权益 = 上日结存 + 入金 - 出金 + 平仓盈亏 + 持仓盈亏 - 手续费,
  与柜台对得上。
  结构体里另有一组 MarkProfit(持仓均价口径), 只用于界面展示"相对开仓成本赚了多少",
  不参与权益公式 —— 否则会与柜台差一个"昨结算到今开"的价差。
}

interface

uses
  System.SysUtils, System.Classes, System.SyncObjs, System.Generics.Collections,
  CtpWinApi;

const
  // ---- CTP 枚举字段在回报里是 char, 这里统一存它的 ASCII 码 ----
  // (C++ 版 TMyPositionOrder 里 IsBuy/IsOpen/OrderStatus 就是 int)
  CT_BUY               = 48;   // Ord('0')  THOST_FTDC_D_Buy
  CT_SELL              = 49;   // Ord('1')  THOST_FTDC_D_Sell

  CT_OF_OPEN           = 48;   // Ord('0')  开仓
  CT_OF_CLOSE          = 49;   // Ord('1')  平仓
  CT_OF_FORCECLOSE     = 50;   // Ord('2')  强平
  CT_OF_CLOSETODAY     = 51;   // Ord('3')  平今
  CT_OF_CLOSEYESTERDAY = 52;   // Ord('4')  平昨

  CT_OST_ALLTRADED     = 48;   // Ord('0')  全部成交
  CT_OST_PARTQUEUE     = 49;   // Ord('1')  部分成交还在队列中
  CT_OST_PARTNOTQUEUE  = 50;   // Ord('2')  部分成交不在队列中
  CT_OST_NOQUEUE       = 51;   // Ord('3')  未成交还在队列中
  CT_OST_NONOTQUEUE    = 52;   // Ord('4')  未成交不在队列中
  CT_OST_CANCELED      = 53;   // Ord('5')  撤单
  CT_OST_UNKNOWN       = 97;   // Ord('a')  未知
  CT_OST_NOTTOUCHED    = 98;   // Ord('b')  未触发
  CT_OST_TOUCHED       = 99;   // Ord('c')  已触发
  CT_OST_TRIED         = 100;  // Ord('d')  尝试

  CT_PD_NET            = 49;   // Ord('1')  THOST_FTDC_PD_Net   净持仓
  CT_PD_LONG           = 50;   // Ord('2')  THOST_FTDC_PD_Long  多头
  CT_PD_SHORT          = 51;   // Ord('3')  THOST_FTDC_PD_Short 空头

  // 行情快照表最多容纳的合约数。全市场主力+全部品种也就一千多个,
  // 4096 是上限保护: 超过之后只更新已有合约, 不再新增键(防止订阅表被换过
  // 之后旧合约永远留着, 把内存慢慢撑大)
  CT_BOOK_TICK_MAX     = 4096;

type
  { ==================================================================
    一、C++ 结构 -> Delphi 的对应关系

      ① struct TMyPositionOrder  ->  TMyPositionOrder   (record, 纯 POD)
      ② struct TMyPositionDetail ->  TMyPositionDetail  (record, 纯 POD)
      ③ struct TMyPosition       ->  TMyPosition        (class)

    为什么 ③ 用 class 而不是 record:
      C++ 版里它带 4 个 std::vector。Delphi 的 record 一旦含 TList<> 就不能安全
      值拷贝 —— 拷贝到的是同一个对象指针, 两份副本各有一次 Free, 第一个释放后
      第二个就是野指针。而账本要按合约动态增删, 必然发生"记录搬家"。
      改成 class 后容器归对象自己所有, 拷贝即引用, 语义与 C++ 里"vector 成员本来
      就不能深拷贝"一致。其余字段名、顺序与 C++ 完全一致, 便于逐行对照。

    标了 "Delphi 新增" 的字段是原结构里没有、但自己算账必须有的键/中间量
    (例如和柜台回报对齐用的 OrderRef/OrderSysID)。原有字段一个都没删、没改名。
    ================================================================== }

  TMyPositionOrder = record
    InstrumentID: TThostFtdcInstrumentIDType; // 合约名称
    Id: Integer;                              // 编号(本账本内自增)
    OrderId: Integer;                         // 订单编号
    OrderRef: TThostFtdcOrderRefType;         // [Delphi 新增] 报单引用, 对齐回报用
    OrderSysID: TThostFtdcOrderSysIDType;     // [Delphi 新增] 交易所报单编号
    FrontID: Integer;                         // [Delphi 新增] 与 OrderRef 一起唯一确定一笔报单
    SessionID: Integer;                       // [Delphi 新增] 同上
    IsBuy: Integer;                           // 买卖标志 48买 / 49卖
    IsOpen: Integer;                          // 开平标志 48开 49平 51平今 52平昨
    OrderStatus: Integer;                     // 48已成交 49部分成交在队列 50部分成交不在队列
                                              // 51未成交在队列 52未成交不在队列 53已撤
    Volume: Integer;                          // 委托手数
    TradeVolume: Integer;                     // 成交手数
    RefTradeVolume: Integer;                  // 上一次成交手数(算增量用)
    FindInt: Integer;                         // 查询次数
    Price: Double;                            // 价格
    FrozenMargin: Double;                     // 冻结占用的保证金
    FrozenCommission: Double;                 // 冻结的手续费
    FrozenFlag: Integer;                      // 计算冻结标志 0未计算 1已计算
    // ---- 下面 3 个是订单表格要用的: 原结构里没有, 但订单表要显示"报单时间/成交均价" ----
    InsertTime: TThostFtdcTimeType;           // [Delphi 新增] 报单时间 HH:MM:SS
    FilledVol: Integer;                       // [Delphi 新增] 累计成交手数(自己累加, 不能只靠
                                              //   VolumeTraded: 成交回报可能比订单状态回报先到)
    FilledAmt: Double;                        // [Delphi 新增] 累计成交金额 Σ(价×量), 均价 = 金额/手数
  end;

  TMyPositionDetail = record
    InstrumentID: TThostFtdcInstrumentIDType; // 合约名称
    id: Integer;                              // 编号
    SeqId: Integer;                           // 本账本内自增序号(原 C++ 的 TradeId)
    TradeID: TThostFtdcTradeIDType;           // 柜台成交编号, 对账用
                                              // 注意: 上面这行原来是 TradeId, 与 TradeID
                                              // 只差大小写 —— Pascal 不区分大小写, 会报
                                              // E2004 Identifier redeclared, 所以改名 SeqId
    IsBuy: Integer;                           // 买卖标志
    IsOpen: Integer;                          // 开平标志
    OpenPirce: Double;                        // 价格(原结构拼写 OpenPirce, 保留不改)
    Volume: Integer;                          // 成交手数
    YDPositionFlag: Integer;                  // 昨仓标志 0今仓 1昨仓
    OpenDate: array[0..8] of AnsiChar;        // char OpenDate[9] 开仓日期
    Margin: Double;                           // 占用的保证金
    Commission: Double;                       // [Delphi 新增] 该笔手续费
  end;

  { 合约静态信息(来自 ReqQryInstrument)。没有它只能由持仓查询反推, 精度差一档。 }
  TInstrumentInfo = record
    Multiple: Integer;        // VolumeMultiple 合约乘数
    PriceTick: Double;        // 最小变动价位
    LongRate: Double;         // 多头保证金率(按金额); 柜台常填 0
    ShortRate: Double;        // 空头保证金率
    ExchangeID: TThostFtdcExchangeIDType;  // 交易所代码(报单必填字段)
    Known: Boolean;           // 是否真的查到过
  end;

  { 单个合约的持仓。字段与 C++ struct TMyPosition 一一对应。 }
  TMyPosition = class
  public
    Id: Integer;                            // 编号
    IsGetRealPostion: Integer;              // 是否正在获取交易所持仓数据
    LongPostion: Integer;                   // 多头持仓总数
    LongPostionDetail: Integer;             // 持仓明细中的多头手数(算均价用)
    LongYDPostion: Integer;                 // 多头昨仓总数
    LongTDPostion: Integer;                 // 多头今仓总数
    LongFrozen: Integer;                    // 多头冻结仓位总数
    LongSuspendPostion: Integer;            // 多头挂起仓位总数
    LongPositionPrice: Double;              // 多头持仓均价
    LongProfit: Double;                     // 多头持仓盈亏(逐日: 今仓用开仓价, 昨仓用昨结算)
    ShortPostion: Integer;
    ShortPostionDetail: Integer;
    ShortYDPostion: Integer;
    ShortTDPostion: Integer;
    ShortFrozen: Integer;
    ShortSuspendPostion: Integer;
    vFlag: Integer;
    ShortPositionPrice: Double;             // 空头持仓均价
    ShortProfit: Double;                    // 空头持仓盈亏
    LongCurrMargin: Double;                 // 多头保证金
    ShortCurrMargin: Double;                // 空头保证金
    LongUseMargin: Double;                  // [Delphi 新增] 柜台查询给的该方向占用保证金
    ShortUseMargin: Double;                 // [Delphi 新增] 同上, 空头方向
                                            // (乘数还没查到时, 界面先用它兜底, 不至于显示 0)
    SettlementPrice: Double;                // 昨结算价(保证金基准、逐日盈亏的昨仓基准)
    BidPrice: Double;                       // 买一
    LastPrice: Double;                      // 最新
    AskPrice: Double;                       // 卖一
    LongMarkProfit: Double;                 // 多头盯市盈亏(持仓均价口径, 仅展示)
    ShortMarkProfit: Double;                // 空头盯市盈亏
    Multiple: Double;                       // 合约乘数
    PositionCost: Double;                   // 持仓成本(含乘数; 期权卖方权利金用)
    InstrumentID: TThostFtdcInstrumentIDType;// 合约名称
    ExchangeID: TThostFtdcExchangeIDType;   // 交易所代码
    LongOrder: TList<TMyPositionOrder>;     // 多头订单
    ShortOrder: TList<TMyPositionOrder>;    // 空头订单
    LongPositionDetail: TList<TMyPositionDetail>;  // 多头持仓明细
    ShortPositionDetail: TList<TMyPositionDetail>; // 空头持仓明细
    RetConnectFlag: Integer;                // 0正常 1断开 2重连
    GetPositionDetail: Integer;             // 获取持仓明细标志
    OpenTime: TDateTime;                    // 开仓时间(time_t 用 TDateTime 表达)
    // ---- Delphi 新增: 算账需要的中间量 ----
    LongCostPV: Double;                     // 今仓 累加(价*手), 与乘数无关, 用来算今仓均价
    ShortCostPV: Double;
    LongCost: Double;                       // 柜台 PositionCost(含乘数), 只用于反推乘数
    ShortCost: Double;
    LongRate: Double;                       // 多头保证金率(反推或配置)
    ShortRate: Double;
    FrozenMarginTotal: Double;              // 该合约挂单冻结保证金合计
    FrozenCommissionTotal: Double;          // 该合约挂单冻结手续费合计
    constructor Create;
    destructor Destroy; override;
  end;

  { 对外只读快照: 跨线程取数一律用它, 绝不把 TMyPosition 的引用交出去。 }
  TPositionSnap = record
    InstrumentID: string;
    LongVol, LongTD, LongYD, LongFrozen: Integer;
    ShortVol, ShortTD, ShortYD, ShortFrozen: Integer;
    LongPrice, ShortPrice, LastPrice: Double;
    DayProfit: Double;      // 逐日盯市口径(进权益) —— 多空合计
    MarkProfit: Double;     // 持仓均价口径(展示) —— 多空合计
    Margin: Double;         // 占用保证金 —— 多空合计
    Multiple: Integer;
    // 分方向拆分: 界面上"多头一行、空头一行", 合计值拆不开, 所以这里另给一份
    LongProfit, ShortProfit: Double;
    LongMargin, ShortMargin: Double;
  end;

  TAccountSnap = record
    Ready: Boolean;         // 是否已经拿到过柜台基准
    PreBalance: Double;     // 上日结存
    Balance: Double;        // 客户权益
    Available: Double;      // 可用资金
    CurrMargin: Double;     // 占用保证金
    FrozenMargin: Double;   // 冻结保证金
    FrozenCommission: Double;
    CloseProfit: Double;
    PositionProfit: Double;
    MarkProfit: Double;
    Commission: Double;
    Deposit: Double;
    Withdraw: Double;
    WithdrawQuota: Double;
    RiskDegree: Double;     // 风险度 = 占用保证金 / 客户权益 * 100
  end;

  { 账户资金数据体(C++ struct TMyAccStruct 原样翻译)。
    字段名与顺序完全一致; 注释保留原文件写法。
    真正被算出来的只有: AccountAmount/PreBalance/Balance/CurrMargin/UseMargin/
    Available/WithdrawQuota/ExchangeMargin/CloseProfit/PositionProfit/MarkProfit/
    Commission/Deposit/Withdraw/CashIn/FrozenMargin/FrozenCommission/FrozenCash
    以及 SpecProduct* 的透传; ThisTime* 系列是柜台"本次"增量, 本地不产生,
    只从资金查询结果透传, 其余保持 0。 }
  TMyAccStruct = record
    AccountAmount: Double;                // 静态权益(上日结存)
    PreBalance: Double;                   // 上日结存(C++ 注释: 静态权益改为客户权益)
    Balance: Double;                      // 客户权益
    Reserve: Double;                      // 保留账户留底资金
    PreMargin: Double;                    // 上次结算保证金
    PreMortgage: TThostFtdcMoneyType;     // 上次质押金额
    PreCredit: TThostFtdcMoneyType;       // 上次信用额度
    CurrMargin: Double;                   // 占用的保证金
    RefCurrMargin: Double;
    OldCurrMargin: Double;
    UseMargin: Double;                    // 占用保证金
    Available: Double;                    // 可用资金
    RefAvailable: Double;
    WithdrawQuota: Double;                // 可取资金
    RefWithdrawQuota: Double;
    ExchangeMargin: Double;               // 交易所保证金
    CloseProfit: Double;                  // 平仓盈亏
    PositionProfit: Double;               // 持仓盈亏(逐日口径, 进权益)
    Commission: Double;                   // 手续费
    MarkProfit: Double;                   // 盯市盈亏(持仓均价口径)
    Deposit: Double;                      // 入金
    Withdraw: Double;                     // 出金
    CashIn: Double;                       // 权利金收支(期权卖方)
    Credit: TThostFtdcMoneyType;          // 信用额度
    PreFundMortgageIn: TThostFtdcMoneyType;   // 上次货币质入金额
    PreFundMortgageOut: TThostFtdcMoneyType;  // 上次货币质出金额
    FundMortgageIn: TThostFtdcMoneyType;      // 货币质入金额
    FundMortgageOut: TThostFtdcMoneyType;     // 货币质出金额
    FundMortgageAvailable: TThostFtdcMoneyType; // 货币质押余额
    FrozenMargin: Double;                 // 冻结的保证金
    FrozenCommission: Double;             // 冻结的手续费
    FrozenCash: Double;                   // 冻结的权利金(期权)
    DeliveryMargin: Double;               // 交割保证金
    ThisTimeFrozenMargin: Double;
    ThisTimeFrozenCommission: Double;
    ThisTimeCurrMargin: Double;
    ThisTimeMaxCurrMargin: Double;
    ThisTimeFreeCurrMargin: Double;
    ThisTimeCloseProfit: Double;
    ThisTimeDsCloseProfit: Double;
    ThisTimeCommission: Double;
    SpecProductMargin: Double;            // 特殊产品占用保证金
    SpecProductFrozenMargin: Double;
    SpecProductCommission: Double;
    SpecProductFrozenCommission: Double;
    SpecProductPositionProfit: Double;
    SpecProductCloseProfit: Double;
    SpecProductPositionProfitByAlg: Double;
    SpecProductExchangeMargin: Double;
  end;

  { 账本本体。一个 TCtpWinTrader 实例配一个, 生命周期跟随它。 }
  TCtpBook = class
  private
    FLock: TCriticalSection;
    FPos: TObjectList<TMyPosition>;
    FIdx: TDictionary<string, TMyPosition>;
    FInst: TDictionary<string, TInstrumentInfo>;
    FWarned: TDictionary<string, Boolean>;  // 已经提示过"乘数未知"的合约, 避免刷屏
    FAcc: TMyAccStruct;
    FReady: Boolean;        // 拿到过柜台资金
    FPosReady: Boolean;     // 拿到过一趟完整持仓
    FOrderSeen: Boolean;    // 收到过订单回报(此时冻结量以本地为准)
    FOrderSeq: Integer;
    FDetailSeq: Integer;
    FTradingDay: string;
    FCommPerLot: Double;    // 手续费: 元/手
    FCommRate: Double;      // 手续费: 按成交金额比例
    FDefMarginRate: Double; // 保证金率默认值
    FSyncing: Boolean;      // 正在用柜台查询重建持仓
    FSyncCount: Integer;    // 这一趟查询实际收到几条(0 = 什么都没查到, 不能当成"全平")
    FSyncSeen: TDictionary<string, Boolean>;
    { 最新行情快照: 合约 -> 最后一笔 tick 的值拷贝。
      行情回调在 CTP 线程, 界面在主线, 两者之间只靠这张表交接 —— 拷贝的是
      结构体本身(584 字节纯 POD, 不含指针), 所以主线程任何时刻读都是完整的一笔,
      不会读到"写了一半"的行情。 }
    FTicks: TDictionary<string, TThostFtdcDepthMarketDataField>;
    function GetPos(const AInstr: string; ACreate: Boolean): TMyPosition;
    function GetMultiple(P: TMyPosition; const AInstr: string): Double;
    function RateOf(P: TMyPosition; AIsLong: Boolean): Double;
    function CommissionOf(APrice: Double; AVol: Integer; AMultiple: Double): Double;
    procedure RecalcPos(P: TMyPosition);
    procedure RecalcFrozen(P: TMyPosition);
    procedure RecalcAccount;
    procedure WarnOnce(const AInstr, AMsg: string);
  public
    constructor Create;
    destructor Destroy; override;
    { 清空所有状态(Stop / 换账户时调用) }
    procedure Clear;
    { 手续费与默认保证金率: 元/手, 按金额比例, 保证金率 }
    procedure SetRates(APerLot, ARate, ADefMarginRate: Double);
    { 交易日变化: 今仓转昨仓、清挂单、清计数(资金和持仓随后会被柜台查询重新校准) }
    procedure EnsureTradingDay(const ADay: string);
    // ---- 柜台查询结果(基准) ----
    procedure ApplyBrokerAccount(p: PThostFtdcTradingAccountField);
    procedure BeginPositionSync;
    procedure ApplyBrokerPosition(AData: PThostFtdcInvestorPositionField);
    procedure EndPositionSync;
    procedure ApplyInstrument(AData: PThostFtdcInstrumentField);
    { 查询过的合约返回柜台给的交易所代码(报单 ExchangeID 必填); 没查过返回 ''。 }
    function InstrumentExchange(const AInst: string): string;
    // ---- 回报(增量) ----
    function ApplyOrder(AData: PThostFtdcOrderField): string;
    function ApplyTrade(AData: PThostFtdcTradeField): string;
    { 把账本里所有订单(每个持仓的多单/空单各一张表)拍平成一份, 供订单表格显示。
      返回条数; AList 由调用方创建/释放。锁内拷贝, 主线程随便用。 }
    function SnapshotOrders(AList: TList<TMyPositionOrder>): Integer;
    procedure UpdateTick(AData: PThostFtdcDepthMarketDataField);
    { 取某合约的最新一笔行情(值拷贝)。返回 False = 这个合约还没来过行情。
      行情线程写、主线程读都能直接调, 内部加锁。 }
    function LatestTick(const AInstr: string;
      out AData: TThostFtdcDepthMarketDataField): Boolean;
    // ---- 取数 ----
    function AccountOf: TAccountSnap;
    function PositionsOf: TArray<TPositionSnap>;
    function PositionCount: Integer;
    function SummaryText: string;      // 一行账户摘要(写日志用)
    function DumpText: string;         // 账户 + 每个合约的持仓(多行)
  end;

implementation

uses
  uNumFmt;

const
  BOOK_DEF_MARGIN_RATE = 0.12;   // 不知道保证金率时的兜底(大多数商品期货在 8%~15%)

{ CTP 定长 char 数组 -> string。与 CtpWinTrader.CStr 同实现:
  显式长度、遇 #0 截断、去首尾空格。SetString 用 PAnsiChar 重载(走系统区域转换),
  中文合约名不会乱码。 }
function SF(const Buf; AMax: Integer): string;
var
  L: Integer;
  P: PAnsiChar;
begin
  P := PAnsiChar(@Buf);
  L := 0;
  while (L < AMax) and (P[L] <> #0) do
    Inc(L);
  if L <= 0 then
  begin
    Result := '';
    Exit;
  end;
  SetString(Result, PAnsiChar(P), L);
  Result := Trim(Result);
end;

function MinI(A, B: Integer): Integer; inline;
begin
  if A < B then Result := A else Result := B;
end;

{ string -> CTP 定长 char 数组。SF 的反向操作: 截断到 AMax-1, 保证以 #0 结尾。
  持仓除了柜台查询, 还会由成交回报建出来(登录时空仓、之后下单成交),
  那条路径原来不记合约名, 界面"合约"列就会一直空白。 }
procedure StrToBuf(const S: string; var Buf; AMax: Integer);
var
  A: AnsiString;
  L: Integer;
begin
  FillChar(Buf, AMax, 0);
  A := AnsiString(Trim(S));
  L := Length(A);
  if L > AMax - 1 then
    L := AMax - 1;
  if L > 0 then
    Move(A[1], Buf, L);
end;

{ 这笔挂单还占着冻结吗? 只有"还在队列里/已触发未成交"才算。 }
function OrderIsActive(AStatus: Integer): Boolean; inline;
begin
  Result := (AStatus = CT_OST_PARTQUEUE) or (AStatus = CT_OST_NOQUEUE)
         or (AStatus = CT_OST_NOTTOUCHED) or (AStatus = CT_OST_TOUCHED)
         or (AStatus = CT_OST_TRIED);
end;

function DirName(ADir: Integer): string; inline;
begin
  if ADir = CT_BUY then Result := '买' else Result := '卖';
end;

function OffName(AOF: Integer): string; inline;
begin
  case AOF of
    CT_OF_OPEN:           Result := '开';
    CT_OF_CLOSE:          Result := '平';
    CT_OF_FORCECLOSE:     Result := '强平';
    CT_OF_CLOSETODAY:     Result := '平今';
    CT_OF_CLOSEYESTERDAY: Result := '平昨';
  else
    Result := '?';
  end;
end;

{ ============================ TMyPosition ============================ }
constructor TMyPosition.Create;
begin
  inherited Create;
  LongOrder := TList<TMyPositionOrder>.Create;
  ShortOrder := TList<TMyPositionOrder>.Create;
  LongPositionDetail := TList<TMyPositionDetail>.Create;
  ShortPositionDetail := TList<TMyPositionDetail>.Create;
  Id := -1;
  GetPositionDetail := 0;
end;

destructor TMyPosition.Destroy;
begin
  FreeAndNil(LongOrder);
  FreeAndNil(ShortOrder);
  FreeAndNil(LongPositionDetail);
  FreeAndNil(ShortPositionDetail);
  inherited;
end;

{ ============================ TCtpBook ============================ }
constructor TCtpBook.Create;
begin
  inherited Create;
  FLock := TCriticalSection.Create;
  FPos := TObjectList<TMyPosition>.Create(True);
  FIdx := TDictionary<string, TMyPosition>.Create;
  FInst := TDictionary<string, TInstrumentInfo>.Create;
  FWarned := TDictionary<string, Boolean>.Create;
  FSyncSeen := TDictionary<string, Boolean>.Create;
  FTicks := TDictionary<string, TThostFtdcDepthMarketDataField>.Create;
  FCommPerLot := 0;
  FCommRate := 0;
  FDefMarginRate := BOOK_DEF_MARGIN_RATE;
  FOrderSeq := 0;
  FDetailSeq := 0;
end;

destructor TCtpBook.Destroy;
begin
  FreeAndNil(FTicks);
  FreeAndNil(FSyncSeen);
  FreeAndNil(FWarned);
  FreeAndNil(FInst);
  FreeAndNil(FIdx);
  FreeAndNil(FPos);
  FreeAndNil(FLock);
  inherited;
end;

procedure TCtpBook.Clear;
begin
  FLock.Enter;
  try
    FPos.Clear;
    FIdx.Clear;
    FSyncSeen.Clear;
    FWarned.Clear;
    FTicks.Clear;                   // 换账户/重登时不保留上一场的行情
    FillChar(FAcc, SizeOf(FAcc), 0);
    FAcc.Reserve := 10.0;          // 与 C++ 结构里的默认值一致
    FReady := False;
    FPosReady := False;
    FOrderSeen := False;
    FSyncing := False;
    FOrderSeq := 0;
    FDetailSeq := 0;
  finally
    FLock.Leave;
  end;
end;

procedure TCtpBook.SetRates(APerLot, ARate, ADefMarginRate: Double);
begin
  FLock.Enter;
  try
    FCommPerLot := APerLot;
    FCommRate := ARate;
    if ADefMarginRate > 0 then
      FDefMarginRate := ADefMarginRate;
  finally
    FLock.Leave;
  end;
end;

procedure TCtpBook.EnsureTradingDay(const ADay: string);
var
  P: TMyPosition;
  I: Integer;
  O: TMyPositionOrder;
begin
  if ADay = '' then
    Exit;
  FLock.Enter;
  try
    if (FTradingDay <> '') and (FTradingDay = ADay) then
      Exit;
    // 换交易日: 今仓转昨仓, 今仓成本清零(昨仓成本即昨结算), 挂单全清
    for P in FPos do
    begin
      P.LongYDPostion := P.LongPostion;
      P.LongTDPostion := 0;
      P.ShortYDPostion := P.ShortPostion;
      P.ShortTDPostion := 0;
      P.LongCostPV := 0;
      P.ShortCostPV := 0;
      P.LongFrozen := 0;
      P.ShortFrozen := 0;
      P.LongSuspendPostion := 0;
      P.ShortSuspendPostion := 0;
      P.FrozenMarginTotal := 0;
      P.FrozenCommissionTotal := 0;
      P.IsGetRealPostion := 0;
      for I := 0 to P.LongOrder.Count - 1 do
      begin
        O := P.LongOrder[I];
        O.OrderStatus := CT_OST_CANCELED;
        P.LongOrder[I] := O;
      end;
      for I := 0 to P.ShortOrder.Count - 1 do
      begin
        O := P.ShortOrder[I];
        O.OrderStatus := CT_OST_CANCELED;
        P.ShortOrder[I] := O;
      end;
    end;
    FOrderSeen := False;
    FTradingDay := ADay;
  finally
    FLock.Leave;
  end;
end;

function TCtpBook.GetPos(const AInstr: string; ACreate: Boolean): TMyPosition;
var
  P: TMyPosition;
begin
  Result := nil;
  if FIdx.TryGetValue(AInstr, P) then
  begin
    Result := P;
    Exit;
  end;
  if not ACreate then
    Exit;
  P := TMyPosition.Create;
  P.Id := FPos.Count;
  // 无论持仓是查询回报还是成交/订单回报建出来的, 都把合约名记上,
  // 否则 PositionsOf 给界面的第一列(合约)是空字符串
  StrToBuf(AInstr, P.InstrumentID, SizeOf(P.InstrumentID));
  FPos.Add(P);
  FIdx.Add(AInstr, P);
  Result := P;
end;

function TCtpBook.GetMultiple(P: TMyPosition; const AInstr: string): Double;
var
  Info: TInstrumentInfo;
  V: Double;
begin
  Result := 0;
  if FInst.TryGetValue(AInstr, Info) and (Info.Multiple > 0) then
    Result := Info.Multiple
  else if P.Multiple > 0 then
    Result := P.Multiple
  else
  begin
    // 由柜台持仓成本反推: PositionCost = 价格 * 手数 * 乘数
    if (P.SettlementPrice > 0) and ((P.LongPostion + P.ShortPostion) > 0) then
    begin
      V := (P.LongCost + P.ShortCost) / ((P.LongPostion + P.ShortPostion) * P.SettlementPrice);
      if (V > 0.5) and (V < 1000) then
        Result := Round(V);
    end;
  end;
  if Result <= 0 then
    WarnOnce(AInstr, '合约乘数未知, 该合约的保证金/盈亏会算成 0; 等 ReqQryInstrument 回来会自动补上');
  P.Multiple := Result;
end;

function TCtpBook.RateOf(P: TMyPosition; AIsLong: Boolean): Double;
var
  Info: TInstrumentInfo;
begin
  Result := 0;
  if FInst.TryGetValue(Trim(SF(P.InstrumentID, SizeOf(P.InstrumentID))), Info) then
  begin
    if AIsLong then
      Result := Info.LongRate
    else
      Result := Info.ShortRate;
  end;
  if Result <= 0 then
  begin
    if AIsLong then
      Result := P.LongRate
    else
      Result := P.ShortRate;
  end;
  if Result <= 0 then
    Result := FDefMarginRate;
end;

function TCtpBook.CommissionOf(APrice: Double; AVol: Integer; AMultiple: Double): Double;
begin
  Result := FCommPerLot * AVol;
  if FCommRate > 0 then
    Result := Result + APrice * AVol * AMultiple * FCommRate;
end;

procedure TCtpBook.WarnOnce(const AInstr, AMsg: string);
begin
  if FWarned.ContainsKey(AInstr) then
    Exit;
  FWarned.Add(AInstr, True);
  // 这里不直接写日志(账本不依赖 CtpWinTrader), 由调用方在返回值里带出去;
  // 但乘数未知属于"静默算错", 所以先在内部记一条到 FWarned, 由 SummaryText 提示个数。
end;

{ 重算单个合约的盈亏/保证金。调用者必须持锁。 }
procedure TCtpBook.RecalcPos(P: TMyPosition);
var
  M, Base: Double;
  RL, RS: Double;
  LongTD: Integer;
  ShortTD: Integer;
  LongTDAvg, ShortTDAvg: Double;
begin
  M := P.Multiple;
  if M <= 0 then
  begin
    // 乘数未知: 盈亏算不了(=0), 但保证金先把柜台查询给的 UseMargin 顶上去,
    // 等合约信息(ReqQryInstrument)回来后会自动切换成实时价算的值
    P.LongProfit := 0;
    P.ShortProfit := 0;
    P.LongMarkProfit := 0;
    P.ShortMarkProfit := 0;
    if P.LongUseMargin > 0 then
      P.LongCurrMargin := P.LongUseMargin
    else
      P.LongCurrMargin := 0;
    if P.ShortUseMargin > 0 then
      P.ShortCurrMargin := P.ShortUseMargin
    else
      P.ShortCurrMargin := 0;
    Exit;
  end;

  Base := P.LastPrice;
  if Base <= 0 then
    Base := P.SettlementPrice;

  LongTD := P.LongTDPostion;
  ShortTD := P.ShortTDPostion;

  // 今仓均价(与乘数无关: 存的是 价*手)
  if LongTD > 0 then
    LongTDAvg := P.LongCostPV / LongTD
  else
    LongTDAvg := 0;
  if ShortTD > 0 then
    ShortTDAvg := P.ShortCostPV / ShortTD
  else
    ShortTDAvg := 0;

  // 显示用均价: 今仓按开仓价, 昨仓按昨结算价 —— 与逐日盯市口径对齐
  if P.LongPostion > 0 then
    P.LongPositionPrice := (P.LongCostPV + P.LongYDPostion * P.SettlementPrice) / P.LongPostion
  else
    P.LongPositionPrice := 0;
  if P.ShortPostion > 0 then
    P.ShortPositionPrice := (P.ShortCostPV + P.ShortYDPostion * P.SettlementPrice) / P.ShortPostion
  else
    P.ShortPositionPrice := 0;

  // 逐日盯市持仓盈亏: 今仓用今开均价, 昨仓用昨结算
  P.LongProfit := (Base - LongTDAvg) * LongTD * M
                + (Base - P.SettlementPrice) * P.LongYDPostion * M;
  P.ShortProfit := (ShortTDAvg - Base) * ShortTD * M
                 + (P.SettlementPrice - Base) * P.ShortYDPostion * M;

  // 盯市盈亏(相对持仓均价的浮盈, 只展示)
  P.LongMarkProfit := (Base - P.LongPositionPrice) * P.LongPostion * M;
  P.ShortMarkProfit := (P.ShortPositionPrice - Base) * P.ShortPostion * M;

  { 保证金率直接用缓存在 P 上的值: 这里每笔行情都会跑, 不能再走字典查合约
    (RateOf 里要 SF 一次合约名 = 一次堆分配, 10 个持仓 × 每秒上百笔 = 白烧)。 }
  RL := P.LongRate;
  if RL <= 0 then
    RL := FDefMarginRate;
  RS := P.ShortRate;
  if RS <= 0 then
    RS := FDefMarginRate;
  P.LongCurrMargin := Base * P.LongPostion * M * RL;
  P.ShortCurrMargin := Base * P.ShortPostion * M * RS;
end;

{ 重算该合约的挂单冻结量/冻结保证金。调用者必须持锁。 }
procedure TCtpBook.RecalcFrozen(P: TMyPosition);
var
  I, FV, LF, LS: Integer;
  O: TMyPositionOrder;
  M, RL, RS: Double;
  FM, FC: Double;
begin
  M := P.Multiple;
  RL := RateOf(P, True);
  RS := RateOf(P, False);

  FM := 0;  FC := 0;
  LF := 0;  LS := 0;

  for I := 0 to P.LongOrder.Count - 1 do
  begin
    O := P.LongOrder[I];
    O.FrozenMargin := 0;
    O.FrozenCommission := 0;
    O.FrozenFlag := 0;
    if OrderIsActive(O.OrderStatus) then
    begin
      FV := O.Volume - O.TradeVolume;
      if FV < 0 then FV := 0;
      O.FrozenMargin := FV * O.Price * M * RL;
      O.FrozenCommission := CommissionOf(O.Price, FV, M);
      O.FrozenFlag := 1;
      FM := FM + O.FrozenMargin;
      FC := FC + O.FrozenCommission;
      Inc(LF, FV);
    end;
    P.LongOrder[I] := O;
  end;

  for I := 0 to P.ShortOrder.Count - 1 do
  begin
    O := P.ShortOrder[I];
    O.FrozenMargin := 0;
    O.FrozenCommission := 0;
    O.FrozenFlag := 0;
    if OrderIsActive(O.OrderStatus) then
    begin
      FV := O.Volume - O.TradeVolume;
      if FV < 0 then FV := 0;
      O.FrozenMargin := FV * O.Price * M * RS;
      O.FrozenCommission := CommissionOf(O.Price, FV, M);
      O.FrozenFlag := 1;
      FM := FM + O.FrozenMargin;
      FC := FC + O.FrozenCommission;
      Inc(LS, FV);
    end;
    P.ShortOrder[I] := O;
  end;

  { 只有收到过订单回报(即挂单是本程序下的)才用本地算出来的冻结量,
    否则会覆盖掉柜台持仓查询给的 LongFrozen/ShortFrozen —— 那些有可能是
    别的终端下的单, 本地看不见, 一覆盖就变成 0。 }
  if FOrderSeen then
  begin
    P.LongFrozen := LF;
    P.ShortFrozen := LS;
  end
  else
  begin
    if P.LongFrozen < 0 then P.LongFrozen := 0;
    if P.ShortFrozen < 0 then P.ShortFrozen := 0;
  end;
  P.LongSuspendPostion := P.LongFrozen;
  P.ShortSuspendPostion := P.ShortFrozen;

  P.FrozenMarginTotal := FM;
  P.FrozenCommissionTotal := FC;
end;

{ 全账户重算。调用者必须持锁。 }
procedure TCtpBook.RecalcAccount;
var
  P: TMyPosition;
  CurM, PosP, MarkP, FrzM, FrzC, Bal, Avail, WQ: Double;
begin
  if not FReady then
    Exit;

  CurM := 0;  PosP := 0;  MarkP := 0;  FrzM := 0;  FrzC := 0;
  for P in FPos do
  begin
    CurM  := CurM + P.LongCurrMargin + P.ShortCurrMargin;
    PosP  := PosP + P.LongProfit + P.ShortProfit;
    MarkP := MarkP + P.LongMarkProfit + P.ShortMarkProfit;
    FrzM  := FrzM + P.FrozenMarginTotal;
    FrzC  := FrzC + P.FrozenCommissionTotal;
  end;

  // 持仓还没被柜台校准过时, 保证金/持仓盈亏仍用柜台给的数, 免得刚登录就显示 0
  if FPosReady then
  begin
    FAcc.CurrMargin := CurM;
    FAcc.UseMargin := CurM;
    FAcc.PositionProfit := PosP;
    FAcc.MarkProfit := MarkP;
  end
  else
  begin
    CurM := FAcc.CurrMargin;
    PosP := FAcc.PositionProfit;
  end;

  // 挂单冻结: 只要我们收到过订单回报, 就以本地为准(否则柜台的值更全, 例如别的终端下的单)
  if FOrderSeen then
  begin
    FAcc.FrozenMargin := FrzM;
    FAcc.FrozenCommission := FrzC;
  end
  else
  begin
    FrzM := FAcc.FrozenMargin;
    FrzC := FAcc.FrozenCommission;
  end;

  // 逐日盯市权益公式
  Bal := FAcc.AccountAmount + FAcc.Deposit - FAcc.Withdraw
       + FAcc.CloseProfit + PosP - FAcc.Commission + FAcc.CashIn;
  FAcc.Balance := Bal;

  Avail := Bal - CurM - FrzM - FrzC - FAcc.FrozenCash;
  FAcc.Available := Avail;

  WQ := Bal - CurM - FrzM - FAcc.Reserve;
  if WQ < 0 then
    WQ := 0;
  FAcc.WithdrawQuota := WQ;

  // 交易所保证金: 柜台有就透传, 没有就用占用保证金近似
  if FAcc.ExchangeMargin <= 0 then
    FAcc.ExchangeMargin := CurM;
end;

procedure TCtpBook.ApplyBrokerAccount(p: PThostFtdcTradingAccountField);
begin
  if p = nil then
    Exit;
  FLock.Enter;
  try
    FillChar(FAcc, SizeOf(FAcc), 0);
    FAcc.AccountAmount := p^.PreBalance;      // 上日结存 = 静态权益起点
    FAcc.PreBalance := p^.PreBalance;
    FAcc.PreMargin := p^.PreMargin;
    FAcc.PreMortgage := p^.PreMortgage;
    FAcc.PreCredit := p^.PreCredit;
    FAcc.Credit := p^.Credit;
    FAcc.Reserve := p^.Reserve;
    FAcc.Deposit := p^.Deposit;
    FAcc.Withdraw := p^.Withdraw;
    FAcc.Commission := p^.Commission;
    FAcc.CloseProfit := p^.CloseProfit;
    FAcc.PositionProfit := p^.PositionProfit;
    FAcc.MarkProfit := p^.PositionProfit;
    FAcc.Balance := p^.Balance;
    FAcc.Available := p^.Available;
    FAcc.CurrMargin := p^.CurrMargin;
    FAcc.UseMargin := p^.CurrMargin;
    FAcc.FrozenMargin := p^.FrozenMargin;
    FAcc.FrozenCommission := p^.FrozenCommission;
    FAcc.FrozenCash := p^.FrozenCash;
    FAcc.WithdrawQuota := p^.WithdrawQuota;
    FAcc.ExchangeMargin := p^.ExchangeMargin;
    FAcc.DeliveryMargin := p^.DeliveryMargin;
    FAcc.CashIn := p^.CashIn;
    FAcc.SpecProductMargin := p^.SpecProductMargin;
    FAcc.SpecProductFrozenMargin := p^.SpecProductFrozenMargin;
    FAcc.SpecProductCommission := p^.SpecProductCommission;
    FAcc.SpecProductFrozenCommission := p^.SpecProductFrozenCommission;
    FAcc.SpecProductPositionProfit := p^.SpecProductPositionProfit;
    FAcc.SpecProductCloseProfit := p^.SpecProductCloseProfit;
    FAcc.SpecProductPositionProfitByAlg := p^.SpecProductPositionProfitByAlg;
    FAcc.SpecProductExchangeMargin := p^.SpecProductExchangeMargin;
    FReady := True;
    RecalcAccount;
  finally
    FLock.Leave;
  end;
end;

procedure TCtpBook.BeginPositionSync;
begin
  FLock.Enter;
  try
    FSyncing := True;
    FSyncCount := 0;
    FSyncSeen.Clear;
  finally
    FLock.Leave;
  end;
end;

procedure TCtpBook.ApplyBrokerPosition(AData: PThostFtdcInvestorPositionField);
var
  Instr: string;
  P: TMyPosition;
  Dir: Integer;
  M, TDAvg, YDCost: Double;

  { 分阶段定位用的包装: 内部任何一步抛异常, 都把阶段名裹进消息再抛出去,
    外层(CtpWinTrader 的回调兜底)会原样打进日志 —— 一次运行就能定位到行。
    正常情况这个 except 永远不触发。 }
  procedure Phase(const AName: string; AProc: TProc);
  begin
    try
      AProc;
    except
      on E: Exception do
        raise Exception.Create('[账本]ApplyBrokerPosition 阶段<' + AName
          + '> 异常 ' + E.ClassName + ': ' + E.Message);
    end;
  end;

begin
  if AData = nil then
    Exit;
  FLock.Enter;
  try
    Instr := SF(AData^.InstrumentID, SizeOf(AData^.InstrumentID));
    if Instr = '' then
      Exit;
    Phase('GetPos', procedure begin
      P := GetPos(Instr, True);
    end);
    Phase('记合约名/结算价', procedure begin
      if Trim(SF(P.InstrumentID, SizeOf(P.InstrumentID))) = '' then
        P.InstrumentID := AData^.InstrumentID;
      P.ExchangeID := AData^.ExchangeID;
      // 先把昨结算价记上, 再取乘数 —— 乘数的降级链第②档"由持仓成本反推"
      // 依赖 SettlementPrice, 顺序反了会让第一条持仓回报永远推不出乘数
      if AData^.PreSettlementPrice > 0 then
        P.SettlementPrice := AData^.PreSettlementPrice;
      if AData^.SettlementPrice > 0 then
        P.SettlementPrice := AData^.SettlementPrice;   // 收盘后柜台会给当日结算价
    end);
    Phase('GetMultiple', procedure begin
      M := GetMultiple(P, Instr);
    end);

    // 同一合约今/昨仓分开两行回报(openctp 等): 总仓/今仓/昨仓要按行累加。
    // 但累加必须以"一趟查询"为界, 否则成交后自动重查一遍就翻倍 ——
    // FSyncSeen 在 BeginPositionSync 里清空、每行收尾登记, 所以
    // ContainsKey=False 即本趟该合约的第一行, 先把账本值清零再累加。
    Phase('本趟首行清零', procedure begin
      if not FSyncSeen.ContainsKey(Instr) then
      begin
        P.LongPostion := 0;  P.LongTDPostion := 0;  P.LongYDPostion := 0;
        P.ShortPostion := 0; P.ShortTDPostion := 0; P.ShortYDPostion := 0;
        P.LongFrozen := 0;   P.ShortFrozen := 0;
      end;
    end);

    Dir := Ord(AData^.PosiDirection);

    if Dir = CT_PD_SHORT then
    begin
      Phase('空头字段', procedure begin
        // 今/昨两行分开回报: 每行的 Position=该行手数, YdPosition/TodayPosition
        // 各自只在自己那行有值(另一行为 0), 累加即合并; 单行制柜台只有一行, 不受影响
        P.ShortPostion := P.ShortPostion + AData^.Position;
        P.ShortYDPostion := P.ShortYDPostion + AData^.YdPosition;
        P.ShortTDPostion := P.ShortTDPostion + AData^.TodayPosition;
        P.ShortFrozen := P.ShortFrozen + AData^.ShortFrozen;
        P.ShortCost := AData^.PositionCost;
        // 空头今仓均价 = (持仓成本/乘数 - 昨仓手数*昨结算) / 今仓手数
        if (M > 0) and (P.ShortTDPostion > 0) then
        begin
          YDCost := P.ShortYDPostion * P.SettlementPrice;
          TDAvg := (P.ShortCost / M - YDCost) / P.ShortTDPostion;
          if TDAvg > 0 then
            P.ShortCostPV := TDAvg * P.ShortTDPostion
          else
            P.ShortCostPV := 0;
        end
        else
          P.ShortCostPV := 0;
        // 由柜台 UseMargin 反推保证金率
        if (M > 0) and (P.ShortPostion > 0) and (P.SettlementPrice > 0) and (AData^.UseMargin > 0) then
          P.ShortRate := AData^.UseMargin / (P.ShortPostion * P.SettlementPrice * M);
        P.PositionCost := AData^.PositionCost;
        if AData^.UseMargin > 0 then
          P.ShortUseMargin := AData^.UseMargin;   // 乘数未知时的保证金兜底值
      end);
    end
    else
    begin
      // '2'=多头; '1'=净持仓(金融期货单边), 统一按多头一个方向记
      Phase('多头字段', procedure begin
        // 今/昨两行分开回报: 每行的 Position=该行手数, YdPosition/TodayPosition
        // 各自只在自己那行有值(另一行为 0), 累加即合并; 单行制柜台只有一行, 不受影响
        P.LongPostion := P.LongPostion + AData^.Position;
        P.LongYDPostion := P.LongYDPostion + AData^.YdPosition;
        P.LongTDPostion := P.LongTDPostion + AData^.TodayPosition;
        P.LongFrozen := P.LongFrozen + AData^.LongFrozen;
        P.LongCost := AData^.PositionCost;
        if (M > 0) and (P.LongTDPostion > 0) then
        begin
          YDCost := P.LongYDPostion * P.SettlementPrice;
          TDAvg := (P.LongCost / M - YDCost) / P.LongTDPostion;
          if TDAvg > 0 then
            P.LongCostPV := TDAvg * P.LongTDPostion
          else
            P.LongCostPV := 0;
        end
        else
          P.LongCostPV := 0;
        if (M > 0) and (P.LongPostion > 0) and (P.SettlementPrice > 0) and (AData^.UseMargin > 0) then
          P.LongRate := AData^.UseMargin / (P.LongPostion * P.SettlementPrice * M);
        P.PositionCost := AData^.PositionCost;
        if AData^.UseMargin > 0 then
          P.LongUseMargin := AData^.UseMargin;    // 乘数未知时的保证金兜底值
      end);
    end;

    P.IsGetRealPostion := 0;
    Phase('RecalcPos', procedure begin RecalcPos(P); end);
    Phase('RecalcFrozen', procedure begin RecalcFrozen(P); end);
    Phase('FSyncSeen', procedure begin
      Inc(FSyncCount);
      // TDictionary 的 Items[Key]:= 在键不存在时抛 EListError('Item not found'),
      // setter 只更新已有键, 新增必须走 AddOrSetValue
      FSyncSeen.AddOrSetValue(Instr, True);
    end);
    Phase('RecalcAccount', procedure begin RecalcAccount; end);
  finally
    FLock.Leave;
  end;
end;

procedure TCtpBook.EndPositionSync;
var
  P: TMyPosition;
begin
  FLock.Enter;
  try
    { 这一趟查询里没出现的合约 = 已经没有持仓, 必须清零, 否则断线期间的平仓会残留。
      "一条都没收到"不能当成"全部平仓": 有些柜台在没做结算确认时, 持仓查询会
      成功返回但一条数据都不给, 那样会把账本误清空。 }
    if FSyncCount > 0 then
    begin
      for P in FPos do
        if not FSyncSeen.ContainsKey(Trim(SF(P.InstrumentID, SizeOf(P.InstrumentID)))) then
        begin
          P.LongPostion := 0;  P.LongTDPostion := 0;  P.LongYDPostion := 0;
          P.ShortPostion := 0; P.ShortTDPostion := 0; P.ShortYDPostion := 0;
          P.LongCostPV := 0;   P.ShortCostPV := 0;
          P.LongCost := 0;     P.ShortCost := 0;
          P.LongProfit := 0;   P.ShortProfit := 0;
          P.LongMarkProfit := 0; P.ShortMarkProfit := 0;
          P.LongCurrMargin := 0; P.ShortCurrMargin := 0;
          P.LongUseMargin := 0;  P.ShortUseMargin := 0;
        end;
    end;
    FSyncing := False;
    if FSyncCount > 0 then
      FPosReady := True;
    RecalcAccount;
  finally
    FLock.Leave;
  end;
end;
function TCtpBook.InstrumentExchange(const AInst: string): string;
var
  Info: TInstrumentInfo;
begin
  Result := '';
  FLock.Enter;
  try
    if FInst.TryGetValue(Trim(AInst), Info) then
      Result := SF(Info.ExchangeID, SizeOf(Info.ExchangeID));
  finally
    FLock.Leave;
  end;
end;
procedure TCtpBook.ApplyInstrument(AData: PThostFtdcInstrumentField);
var
  Instr: string;
  Info: TInstrumentInfo;
  P: TMyPosition;
  TDAvg: Double;
begin
  if AData = nil then
    Exit;
  FLock.Enter;
  try
    Instr := SF(AData^.InstrumentID, SizeOf(AData^.InstrumentID));
    if Instr = '' then
      Exit;
    FillChar(Info, SizeOf(Info), 0);
    Info.Multiple := AData^.VolumeMultiple;
    Info.PriceTick := AData^.PriceTick;
    Info.LongRate := AData^.LongMarginRatio;
    Info.ShortRate := AData^.ShortMarginRatio;
    Info.ExchangeID := AData^.ExchangeID;
    Info.Known := True;
    FInst.AddOrSetValue(Instr, Info);
    if FIdx.TryGetValue(Instr, P) then
    begin
      if Info.Multiple > 0 then
        P.Multiple := Info.Multiple;
      // 缓存到持仓上: RecalcPos 每笔行情都要用, 不能再回字典查
      if Info.LongRate > 0 then
        P.LongRate := Info.LongRate;
      if Info.ShortRate > 0 then
        P.ShortRate := Info.ShortRate;
      if (P.SettlementPrice > 0) and (P.Multiple > 0) then
      begin
        // 乘数补齐后, 用柜台成本重算今仓均价
        if (P.LongCost > 0) and (P.LongTDPostion > 0) then
        begin
          TDAvg := (P.LongCost / P.Multiple - P.LongYDPostion * P.SettlementPrice) / P.LongTDPostion;
          if TDAvg > 0 then
            P.LongCostPV := TDAvg * P.LongTDPostion;
        end;
        if (P.ShortCost > 0) and (P.ShortTDPostion > 0) then
        begin
          TDAvg := (P.ShortCost / P.Multiple - P.ShortYDPostion * P.SettlementPrice) / P.ShortTDPostion;
          if TDAvg > 0 then
            P.ShortCostPV := TDAvg * P.ShortTDPostion;
        end;
      end;
      // 柜台 UseMargin 反推出的费率只有一次机会, 拿不到就走兜底值
      RecalcPos(P);
      RecalcFrozen(P);
    end;
    RecalcAccount;
  finally
    FLock.Leave;
  end;
end;

function TCtpBook.ApplyOrder(AData: PThostFtdcOrderField): string;
var
  Instr, RefS, SysS: string;
  P: TMyPosition;
  Dir, OffFlag, I, Idx: Integer;
  List: TList<TMyPositionOrder>;
  O: TMyPositionOrder;
begin
  Result := '';
  if AData = nil then
    Exit;
  FLock.Enter;
  try
    Instr := SF(AData^.InstrumentID, SizeOf(AData^.InstrumentID));
    if Instr = '' then
      Exit;
    P := GetPos(Instr, True);
    Dir := Ord(AData^.Direction);
    OffFlag := Ord(AData^.CombOffsetFlag[0]);
    RefS := SF(AData^.OrderRef, SizeOf(AData^.OrderRef));
    SysS := SF(AData^.OrderSysID, SizeOf(AData^.OrderSysID));

    if Dir = CT_BUY then
      List := P.LongOrder
    else
      List := P.ShortOrder;

    Idx := -1;
    for I := 0 to List.Count - 1 do
    begin
      O := List[I];
      if (SysS <> '') and (Trim(SF(O.OrderSysID, SizeOf(O.OrderSysID))) = SysS) then
      begin
        Idx := I;
        Break;
      end;
      if (Trim(SF(O.OrderRef, SizeOf(O.OrderRef))) = RefS)
         and (O.FrontID = AData^.FrontID) and (O.SessionID = AData^.SessionID)
         and (RefS <> '') then
      begin
        Idx := I;
        Break;
      end;
    end;

    if Idx < 0 then
    begin
      FillChar(O, SizeOf(O), 0);
      Inc(FOrderSeq);
      O.Id := FOrderSeq;
      O.OrderId := FOrderSeq;
      O.InstrumentID := AData^.InstrumentID;
      List.Add(O);
      Idx := List.Count - 1;
    end;

    O := List[Idx];
    O.OrderRef := AData^.OrderRef;
    O.OrderSysID := AData^.OrderSysID;
    O.FrontID := AData^.FrontID;
    O.SessionID := AData^.SessionID;
    O.IsBuy := Dir;
    O.IsOpen := OffFlag;
    O.OrderStatus := Ord(AData^.OrderStatus);
    O.InsertTime := AData^.InsertTime;        // 订单表"报单时间"列
    O.Volume := AData^.VolumeTotalOriginal;
    O.RefTradeVolume := O.TradeVolume;
    O.TradeVolume := AData^.VolumeTraded;
    if AData^.LimitPrice > 0 then
      O.Price := AData^.LimitPrice;
    List[Idx] := O;

    // 先置 FOrderSeen 再重算: RecalcFrozen 靠它决定"冻结量以本地为准"
    FOrderSeen := True;
    RecalcFrozen(P);
    RecalcAccount;

    Result := '[订单] ' + Instr + ' ' + DirName(Dir) + OffName(OffFlag)
      + ' ' + IntToStr(O.Volume) + '手@' + NFmtTrim(O.Price, 4)
      + ' 已成交' + IntToStr(O.TradeVolume)
      + ' 状态=' + IntToStr(O.OrderStatus)
      + ' 冻结' + IntToStr(P.LongFrozen + P.ShortFrozen) + '手';
  finally
    FLock.Leave;
  end;
end;

function TCtpBook.ApplyTrade(AData: PThostFtdcTradeField): string;
var
  Instr: string;
  P: TMyPosition;
  Dir, OffFlag, Vol, CT, CY, Rem, MaxVol: Integer;
  Pr, M, TDPrice, Profit, C: Double;
  D: TMyPositionDetail;
  Avg, FloatNow: Double;
  OL: TList<TMyPositionOrder>;   // 该方向的订单表(累计成交金额用)
  O2: TMyPositionOrder;
  RefT, SysT: string;
  K: Integer;
begin
  Result := '';
  if AData = nil then
    Exit;
  Profit := 0;
  CT := 0;
  CY := 0;
  FLock.Enter;
  try
    Instr := SF(AData^.InstrumentID, SizeOf(AData^.InstrumentID));
    if Instr = '' then
      Exit;
    Vol := AData^.Volume;
    if Vol <= 0 then
      Exit;
    Pr := AData^.Price;
    Dir := Ord(AData^.Direction);
    OffFlag := Ord(AData^.OffsetFlag);
    P := GetPos(Instr, True);
    M := GetMultiple(P, Instr);
    // ---- 把这笔成交累计到对应订单: 订单表的"成交均价"= FilledAmt / FilledVol ----
    // 成交回报里带 OrderRef / OrderSysID(柜台不一定两个都填), 与订单回报用同一套键匹配;
    // 匹配不到(正常发生在"别人的单"或查询来的成交)就算了, 不能影响后面的账本计算。
    RefT := SF(AData^.OrderRef, SizeOf(AData^.OrderRef));
    SysT := SF(AData^.OrderSysID, SizeOf(AData^.OrderSysID));
    if Dir = CT_BUY then
      OL := P.LongOrder
    else
      OL := P.ShortOrder;
    for K := 0 to OL.Count - 1 do
    begin
      O2 := OL[K];
      if ((SysT <> '') and (SF(O2.OrderSysID, SizeOf(O2.OrderSysID)) = SysT))
         or ((RefT <> '') and (SF(O2.OrderRef, SizeOf(O2.OrderRef)) = RefT)) then
      begin
        Inc(O2.FilledVol, Vol);
        O2.FilledAmt := O2.FilledAmt + Pr * Vol;
        OL[K] := O2;
        Break;
      end;
    end;

    // ---- 明细 ----
    Inc(FDetailSeq);
    FillChar(D, SizeOf(D), 0);
    D.InstrumentID := AData^.InstrumentID;
    D.id := FDetailSeq;
    D.SeqId := FDetailSeq;
    D.TradeID := AData^.TradeID;
    D.IsBuy := Dir;
    D.IsOpen := OffFlag;
    D.OpenPirce := Pr;
    D.Volume := Vol;
    D.YDPositionFlag := 0;
    Move(AData^.TradeDate, D.OpenDate, SizeOf(D.OpenDate));
    D.Commission := CommissionOf(Pr, Vol, M);

    if OffFlag = CT_OF_OPEN then
    begin
      // ================= 开仓 =================
      if Dir = CT_BUY then
      begin
        Inc(P.LongTDPostion, Vol);
        Inc(P.LongPostion, Vol);
        P.LongCostPV := P.LongCostPV + Pr * Vol;
        D.Margin := Pr * Vol * M * RateOf(P, True);
        P.LongPositionDetail.Add(D);
      end
      else
      begin
        Inc(P.ShortTDPostion, Vol);
        Inc(P.ShortPostion, Vol);
        P.ShortCostPV := P.ShortCostPV + Pr * Vol;
        D.Margin := Pr * Vol * M * RateOf(P, False);
        P.ShortPositionDetail.Add(D);
      end;
    end
    else
    begin
      // ================= 平仓 =================
      CT := 0;
      CY := 0;
      MaxVol := Vol;
      if Dir = CT_BUY then
      begin
        // 买平 = 平空头
        if OffFlag = CT_OF_CLOSETODAY then
          CT := MinI(MaxVol, P.ShortTDPostion)
        else if OffFlag = CT_OF_CLOSEYESTERDAY then
          CY := MinI(MaxVol, P.ShortYDPostion)
        else
        begin
          CT := MinI(MaxVol, P.ShortTDPostion);
          Rem := MaxVol - CT;
          CY := MinI(Rem, P.ShortYDPostion);
        end;

        Profit := 0;
        if CT > 0 then
        begin
          if P.ShortTDPostion > 0 then
            TDPrice := P.ShortCostPV / P.ShortTDPostion
          else
            TDPrice := Pr;
          Profit := Profit + (TDPrice - Pr) * CT * M;
          P.ShortCostPV := P.ShortCostPV - TDPrice * CT;
          Dec(P.ShortTDPostion, CT);
          Dec(P.ShortPostion, CT);
        end;
        if CY > 0 then
        begin
          Profit := Profit + (P.SettlementPrice - Pr) * CY * M;   // 平昨: 与昨结算比
          Dec(P.ShortYDPostion, CY);
          Dec(P.ShortPostion, CY);
        end;
        if P.ShortPostion < 0 then P.ShortPostion := 0;
        if P.ShortTDPostion <= 0 then P.ShortCostPV := 0;
        D.YDPositionFlag := 1;
        P.ShortPositionDetail.Add(D);
      end
      else
      begin
        // 卖平 = 平多头
        if OffFlag = CT_OF_CLOSETODAY then
          CT := MinI(MaxVol, P.LongTDPostion)
        else if OffFlag = CT_OF_CLOSEYESTERDAY then
          CY := MinI(MaxVol, P.LongYDPostion)
        else
        begin
          CT := MinI(MaxVol, P.LongTDPostion);
          Rem := MaxVol - CT;
          CY := MinI(Rem, P.LongYDPostion);
        end;

        Profit := 0;
        if CT > 0 then
        begin
          if P.LongTDPostion > 0 then
            TDPrice := P.LongCostPV / P.LongTDPostion
          else
            TDPrice := Pr;
          Profit := Profit + (Pr - TDPrice) * CT * M;
          P.LongCostPV := P.LongCostPV - TDPrice * CT;
          Dec(P.LongTDPostion, CT);
          Dec(P.LongPostion, CT);
        end;
        if CY > 0 then
        begin
          Profit := Profit + (Pr - P.SettlementPrice) * CY * M;
          Dec(P.LongYDPostion, CY);
          Dec(P.LongPostion, CY);
        end;
        if P.LongPostion < 0 then P.LongPostion := 0;
        if P.LongTDPostion <= 0 then P.LongCostPV := 0;
        D.YDPositionFlag := 1;
        P.LongPositionDetail.Add(D);
      end;
      FAcc.CloseProfit := FAcc.CloseProfit + Profit;
    end;

    // ---- 手续费 ----
    C := D.Commission;
    FAcc.Commission := FAcc.Commission + C;

    RecalcPos(P);
    RecalcAccount;

    if OffFlag = CT_OF_OPEN then
      if Dir = CT_BUY then
        Avg := P.LongPositionPrice
      else
        Avg := P.ShortPositionPrice
    else
    begin
      // 平仓时展示的是被平掉那一侧的均价: 买平平的是空头, 卖平平的是多头
      if Dir = CT_BUY then
        Avg := P.ShortPositionPrice
      else
        Avg := P.LongPositionPrice;
    end;
    FloatNow := P.LongMarkProfit + P.ShortMarkProfit;

    if OffFlag = CT_OF_OPEN then
      Result := '[成交] ' + Instr + ' ' + DirName(Dir) + '开 ' + IntToStr(Vol)
        + '手@' + NFmtTrim(Pr, 4) + ' 手续费=' + NFmt(C, 2)
    else
      Result := '[成交] ' + Instr + ' ' + DirName(Dir) + '平 ' + IntToStr(Vol)
        + '手@' + NFmtTrim(Pr, 4) + ' 平仓盈亏=' + NFmtSigned(Profit, 2)
        + ' 手续费=' + NFmt(C, 2);
    Result := Result
      + ' | 多' + IntToStr(P.LongPostion) + '手 均价' + NFmtTrim(Avg, 4)
      + ' 空' + IntToStr(P.ShortPostion) + '手'
      + ' 浮盈' + NFmtSigned(FloatNow, 2);
  finally
    FLock.Leave;
  end;
end;

{ 把账本里全部订单拍平。注意订单是挂在"持仓"下面的(每个合约、多空各一张表),
  界面要的是"所有订单一张表", 所以这里要遍历一遍。FOrderSeq 是自增序号,
  界面按它倒序就是"最新在最上面"。 }
function TCtpBook.SnapshotOrders(AList: TList<TMyPositionOrder>): Integer;
var
  P: TMyPosition;
  I: Integer;
  O: TMyPositionOrder;
begin
  Result := 0;
  if AList = nil then
    Exit;
  AList.Clear;
  FLock.Enter;
  try
    for P in FPos do
    begin
      for I := 0 to P.LongOrder.Count - 1 do
      begin
        O := P.LongOrder[I];
        AList.Add(O);
      end;
      for I := 0 to P.ShortOrder.Count - 1 do
      begin
        O := P.ShortOrder[I];
        AList.Add(O);
      end;
    end;
    Result := AList.Count;
  finally
    FLock.Leave;
  end;
end;

procedure TCtpBook.UpdateTick(AData: PThostFtdcDepthMarketDataField);
var
  Instr: string;
  P: TMyPosition;
begin
  if AData = nil then
    Exit;
  Instr := SF(AData^.InstrumentID, SizeOf(AData^.InstrumentID));
  if Instr = '' then
    Exit;
  FLock.Enter;
  try
    { ① 最新行情快照 —— 先存, 再判断有没有持仓。
      订阅了但没持仓的合约同样要能查到现价(策略/界面都要), 所以这一步不能放到
      "没持仓就 Exit" 之后。
      性能: 多数情况下 Count < 上限, 短路后只走一次 AddOrSetValue 内部查找;
      值是 584 字节的 POD 值拷贝, 没有堆分配(键已存在时)。 }
    if (FTicks.Count < CT_BOOK_TICK_MAX) or FTicks.ContainsKey(Instr) then
      FTicks.AddOrSetValue(Instr, AData^);

    if not FIdx.TryGetValue(Instr, P) then
      Exit;                       // 没持仓的合约不建账本条目
    if (AData^.LastPrice > 0) and (AData^.LastPrice < 1.0E15) then
      P.LastPrice := AData^.LastPrice;
    P.BidPrice := AData^.BidPrice1;
    P.AskPrice := AData^.AskPrice1;
    if (AData^.PreSettlementPrice > 0) and (AData^.PreSettlementPrice < 1.0E15) then
      P.SettlementPrice := AData^.PreSettlementPrice;
    if P.Multiple <= 0 then
      Exit;
    RecalcPos(P);
    RecalcAccount;               // 十几个合约一次汇总, 只有几十条浮点运算
  finally
    FLock.Leave;
  end;
end;
{ 名称关键字搜索的两个工具(LatestTick 第④段专用):
  ExchangeInstID 里是 TORA 名称的 UTF-8 原始字节(StockTickToCtp 写入),
  关键字也转 UTF-8 字节后做朴素子串查找, 全程不过 codepage 转换, 中文不损坏。 }
function U8BytesContain(const Hay, Needle: TBytes): Boolean;
var
  I, J, N: Integer;
begin
  Result := False;
  N := Length(Needle);
  if (N = 0) or (N > Length(Hay)) then
    Exit;
  for I := 0 to Length(Hay) - N do
  begin
    J := 0;
    while (J < N) and (Hay[I + J] = Needle[J]) do
      Inc(J);
    if J = N then
      Exit(True);
  end;
end;

{ 含非 ASCII 字符(中文等)即视为名称关键字: 纯代码输入(数字/后缀)不走名称扫描 }
function HasNonAscii(const S: string): Boolean;
var
  C: Char;
begin
  Result := False;
  for C in S do
    if Ord(C) > 127 then
      Exit(True);
end;

function TCtpBook.LatestTick(const AInstr: string;
  out AData: TThostFtdcDepthMarketDataField): Boolean;
var
  Key, Base: string;
  Cands: TArray<string>;
  I: Integer;
  KeyU8, KeyAcp, Hay: TBytes;
  A: AnsiString;
  L: Integer;
  P: TPair<string, TThostFtdcDepthMarketDataField>;

  { 裸代码 → 候选带后缀键(与 uStockMd.SubscribeEx 同一套猜测规则)。
    期货键不带后缀, 不进这里; 股票/期权 tick 的键由 StockTickToCtp 写入时带后缀。 }
  function GuessCandidates(const ACode: string): TArray<string>;
  begin
    Result := nil;
    if Length(ACode) = 8 then
    begin
      // 期权 8 位: 9 开头=深交所, 其余=上交所
      if ACode[1] = '9' then
        Result := TArray<string>.Create(ACode + '.SZ', ACode + '.SH')
      else
        Result := TArray<string>.Create(ACode + '.SH', ACode + '.SZ');
    end
    else if Length(ACode) = 6 then
    begin
      // 股票/指数 6 位: 按首位猜(纯指数类代码两地都有可能, 全后缀轮询)
      if (ACode[1] = '6') or (ACode[1] = '5') or (ACode[1] = '9') then
        Result := TArray<string>.Create(ACode + '.SH', ACode + '.SZ', ACode + '.BJ')
      else if (ACode[1] = '0') or (ACode[1] = '3') then
        Result := TArray<string>.Create(ACode + '.SZ', ACode + '.SH')
      else
        Result := TArray<string>.Create(ACode + '.SH', ACode + '.SZ', ACode + '.BJ');
    end;
  end;
begin
  FillChar(AData, SizeOf(TThostFtdcDepthMarketDataField), 0);
  Result := False;
  Key := Trim(AInstr);
  if Key = '' then
    Exit;
  FLock.Enter;
  try
    // ① 期货: 原样键精确匹配(rb2701 这种大小写敏感, CTP 回报原样)
    Result := FTicks.TryGetValue(Key, AData);
    // ② 大小写容错: 用户手输 'RB2701' 也能命中
    if not Result then
      Result := FTicks.TryGetValue(UpperCase(Key), AData);
    // ③ 股票/期权: 裸代码(000300 / 10011484)按规则补后缀轮询;
    //    键里已带后缀的直接走 ① 命中, 不进这里
    if not Result then
    begin
      Base := UpperCase(Key);
      Cands := GuessCandidates(Base);
      for I := 0 to High(Cands) do
        if FTicks.TryGetValue(Cands[I], AData) then
        begin
          Result := True;
          Break;
        end;
    end;
    // ④ 名称关键字: 输入含中文(如"科创50购12月")时, 扫描全部 tick 的
    //    ExchangeInstID(名称, UTF-8 原始字节)做子串匹配, 命中第一个即返回。
    //    期货 tick 该字段全 0(空)天然不命中, 无需特判;
    //    只有 ①②③ 全落空才进来, 期货正常路径零开销。
    if (not Result) and HasNonAscii(Key) then
    begin
      // 双编码关键字: TORA 名称字节可能是 UTF-8, 也可能是 GBK(工程显示路径
      // 走 ACP, 若名称按 GBK 下发则显示正常但字节不是 UTF-8)。两种都备着,
      // 任一命中即可; KeyAcp 为空(纯 ASCII, 不会到这里)时匹配函数返回 False。
      KeyU8 := TEncoding.UTF8.GetBytes(Key);
      A := AnsiString(Key);                  // Unicode → 系统 ACP(GBK) 字节
      SetLength(KeyAcp, Length(A));
      if Length(A) > 0 then
        Move(PAnsiChar(A)^, KeyAcp[0], Length(A));
      for P in FTicks do
      begin
        L := 0;
        while (L < SizeOf(P.Value.ExchangeInstID))
          and (P.Value.ExchangeInstID[L] <> #0) do
          Inc(L);
        if L = 0 then
          Continue;                       // 无名称(期货/指数), 跳过
        SetLength(Hay, L);
        Move(P.Value.ExchangeInstID[0], Hay[0], L);
        if U8BytesContain(Hay, KeyU8) or U8BytesContain(Hay, KeyAcp) then
        begin
          AData := P.Value;
          Result := True;
          Break;
        end;
      end;
    end;
  finally
    FLock.Leave;
  end;
end;

function TCtpBook.AccountOf: TAccountSnap;
begin
  FLock.Enter;
  try
    Result.Ready := FReady;
    Result.PreBalance := FAcc.AccountAmount;
    Result.Balance := FAcc.Balance;
    Result.Available := FAcc.Available;
    Result.CurrMargin := FAcc.CurrMargin;
    Result.FrozenMargin := FAcc.FrozenMargin;
    Result.FrozenCommission := FAcc.FrozenCommission;
    Result.CloseProfit := FAcc.CloseProfit;
    Result.PositionProfit := FAcc.PositionProfit;
    Result.MarkProfit := FAcc.MarkProfit;
    Result.Commission := FAcc.Commission;
    Result.Deposit := FAcc.Deposit;
    Result.Withdraw := FAcc.Withdraw;
    Result.WithdrawQuota := FAcc.WithdrawQuota;
    if FAcc.Balance > 0 then
      Result.RiskDegree := FAcc.CurrMargin * 100.0 / FAcc.Balance
    else
      Result.RiskDegree := 0;
  finally
    FLock.Leave;
  end;
end;

function TCtpBook.PositionsOf: TArray<TPositionSnap>;
var
  P: TMyPosition;
  N, I: Integer;
begin
  FLock.Enter;
  try
    SetLength(Result, FPos.Count);
    N := 0;
    for P in FPos do
    begin
      if (P.LongPostion = 0) and (P.ShortPostion = 0)
         and (P.LongFrozen = 0) and (P.ShortFrozen = 0) then
        Continue;
      Result[N].InstrumentID := Trim(SF(P.InstrumentID, SizeOf(P.InstrumentID)));
      Result[N].LongVol := P.LongPostion;
      Result[N].LongTD := P.LongTDPostion;
      Result[N].LongYD := P.LongYDPostion;
      Result[N].LongFrozen := P.LongFrozen;
      Result[N].ShortVol := P.ShortPostion;
      Result[N].ShortTD := P.ShortTDPostion;
      Result[N].ShortYD := P.ShortYDPostion;
      Result[N].ShortFrozen := P.ShortFrozen;
      Result[N].LongPrice := P.LongPositionPrice;
      Result[N].ShortPrice := P.ShortPositionPrice;
      Result[N].LastPrice := P.LastPrice;
      Result[N].DayProfit := P.LongProfit + P.ShortProfit;
      Result[N].MarkProfit := P.LongMarkProfit + P.ShortMarkProfit;
      Result[N].Margin := P.LongCurrMargin + P.ShortCurrMargin;
      Result[N].Multiple := Integer(Round(P.Multiple));
      Result[N].LongProfit := P.LongProfit;
      Result[N].ShortProfit := P.ShortProfit;
      Result[N].LongMargin := P.LongCurrMargin;
      Result[N].ShortMargin := P.ShortCurrMargin;
      Inc(N);
    end;
    SetLength(Result, N);
  finally
    FLock.Leave;
  end;
end;

function TCtpBook.PositionCount: Integer;
begin
  FLock.Enter;
  try
    Result := FPos.Count;
  finally
    FLock.Leave;
  end;
end;

function TCtpBook.SummaryText: string;
var
  A: TAccountSnap;
begin
  A := AccountOf;
  if not A.Ready then
  begin
    Result := '[账本] 还没有柜台资金基准, 先登录并查询一次资金';
    Exit;
  end;
  Result := '[账本] 权益=' + NFmt(A.Balance, 2)
    + ' 可用=' + NFmt(A.Available, 2)
    + ' 占用保证金=' + NFmt(A.CurrMargin, 2)
    + ' 冻结保证金=' + NFmt(A.FrozenMargin, 2)
    + ' 平仓盈亏=' + NFmtSigned(A.CloseProfit, 2)
    + ' 持仓盈亏=' + NFmtSigned(A.PositionProfit, 2)
    + ' 手续费=' + NFmt(A.Commission, 2)
    + ' 风险度=' + NFmt(A.RiskDegree, 2) + '%';
end;

function TCtpBook.DumpText: string;
var
  L: TArray<TPositionSnap>;
  S: TStringList;
  I: Integer;
begin
  S := TStringList.Create;
  try
    S.Add(SummaryText);
    L := PositionsOf;
    if Length(L) = 0 then
      S.Add('[账本] 当前没有持仓')
    else
      for I := 0 to High(L) do
        S.Add('[账本] ' + L[I].InstrumentID
          + ' 多' + IntToStr(L[I].LongVol)
          + '(今' + IntToStr(L[I].LongTD) + '/昨' + IntToStr(L[I].LongYD) + ')'
          + ' 空' + IntToStr(L[I].ShortVol)
          + '(今' + IntToStr(L[I].ShortTD) + '/昨' + IntToStr(L[I].ShortYD) + ')'
          + ' 多均价' + NFmtTrim(L[I].LongPrice, 4)
          + ' 空均价' + NFmtTrim(L[I].ShortPrice, 4)
          + ' 最新' + NFmtTrim(L[I].LastPrice, 4)
          + ' 逐日盈亏' + NFmtSigned(L[I].DayProfit, 2)
          + ' 浮盈' + NFmtSigned(L[I].MarkProfit, 2)
          + ' 保证金' + NFmt(L[I].Margin, 2));
    Result := S.Text;
  finally
    S.Free;
  end;
end;

end.
