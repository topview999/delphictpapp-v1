unit CtpWinTrader;
{ CTP Windows 版(国密交易 thosttraderapi_sm.dll + 行情 thostmduserapi_se.dll)
  的 Delphi 绑定封装。仅 Win64 目标使用, 与安卓的 JCtpBridge 平行。
  原理:
  - DLL 只导出 C++ 静态工厂(CreateFtdcTraderApi/CreateFtdcMdApi)与 GetApiVersion;
    其余方法全部走 C++ 对象虚表(MSVC x64: 本版头文件无虚析构,
    虚表槽 0 = 第一个声明的虚方法, 索引见 CtpWinApi.pas 的 VT_* 常量)。
  - SPI 回调: 伪造 C++ 对象 = 指针指向一个 8 字节单元, 该单元存放自建函数
    指针数组(vtable)的首地址; 槽序与头文件声明序一致, 未实现槽指向空桩。
    Win64 下 Delphi 调用约定与 MS x64 相同(RCX=this), 无需汇编。
  - 事件输出与安卓 Java 桥同文本([SYS]/[ACCT]/[POS]/[MD]/MDQ|...),
    主窗体 tmr1 轮询 PollEvents 后走现有 HandleEvent 管线。 }
interface
uses
  System.SysUtils, System.Classes, System.SyncObjs, CtpWinApi, uCtpBook;
const
  CTP_TRADERSPI_SLOTS = 178;   // CThostFtdcTraderSpi 虚函数个数(全量, 见头文件)
  CTP_MDSPI_SLOTS     = 13;    // CThostFtdcMdSpi 虚函数个数
  CTP_JSD = '结算单确认完成';
  DLL_SM_TRADE = 'thosttraderapi_sm.dll';
  DLL_SE_TRADE = 'thosttraderapi_se.dll';
  DLL_MD    = 'thostmduserapi_se.dll';
  // MSVC x64 修饰名(与 PE 导出表逐一核对)
  FN_CREATE_TRADE_N = '?CreateFtdcTraderApi@CThostFtdcTraderApi@@SAPEAV1@PEBD_N@Z';   //为了兼容以前旧版本函数名无_n这种情况
  FN_CREATE_TRADE_NON = '?CreateFtdcTraderApi@CThostFtdcTraderApi@@SAPEAV1@PEBD@Z';   //为了兼容以前旧版本函数名无_n这种情况
  FN_TRADE_VER    = '?GetApiVersion@CThostFtdcTraderApi@@SAPEBDXZ';
  FN_CREATE_MD_N    = '?CreateFtdcMdApi@CThostFtdcMdApi@@SAPEAV1@PEBD_N1_N@Z';
  FN_CREATE_MD_NON    = '?CreateFtdcMdApi@CThostFtdcMdApi@@SAPEAV1@PEBD_N1@Z';
  FN_MD_VER       = '?GetApiVersion@CThostFtdcMdApi@@SAPEBDXZ';
type
  { 交易 API/SPI 虚表槽位。不同版本 DLL 的 C++ 类虚函数个数不同(新版会插新虚方法,
    导致同一名字的槽位号整体平移), 必须按实际加载的 DLL 选择布局, 否则轻则功能错乱、
    重则把整型参数当指针解引用直接 AV。
    各布局索引均按官方头文件逐一核对(脚本 tools/extract_vtable.py):
    - SM 新版商密 = libs\tradeapi64_sm_windows 头(与 CtpWinApi.pas 生成常量一致)
    - SM 旧版 6.7.0 商密 = demo_c++\futSM 头(槽0=GetSMCertAddr, 无 GetFrontInfo)
    - SE 普通版 6.7.0~6.7.6 = openctp 官方 6.7.0/6.7.1/6.7.2 头(无 GetSMCertAddr/GetFrontInfo)
    - SE 普通版 6.7.7+ = 官方 6.7.7/6.7.8 头(槽4 插入 GetFrontInfo, 之后整体 +1) }
  TTradeApiIdx = record
    Release, Init, RegisterFront, RegisterSpi, SubPrivTopic, SubPubTopic,
    ReqAuthenticate, ReqUserLogin, ReqUserLoginSM,   // = -1 表示该版 DLL 无此方法
    ReqSettlementInfoConfirm,      // 结算单确认(登录后必做, 否则柜台拒单)
    ReqOrderInsert,
    ReqOrderAction,                // 撤单(订单表格双击用)
    ReqQryInvestorPosition, ReqQryTradingAccount,
    ReqQryInstrument, ReqQryInvestorPositionDetail: Integer;
  end;
  TTradeSpiIdx = record
    OnFrontConnected, OnFrontDisconnected, OnRspAuthenticate, OnRspUserLogin,
    OnRspSettlementInfoConfirm,
    OnRspError, OnRspQryInvestorPosition, OnRspQryTradingAccount,
    OnRspQryInstrument, OnRspQryInvestorPositionDetail,
    OnRspOrderInsert, OnRtnOrder, OnRtnTrade,
    OnErrRtnOrderInsert, OnErrRtnOrderAction,
    OnRspOrderAction: Integer;
  end;
const
  APIIDX_SMNEW: TTradeApiIdx = (Release:1; Init:2; RegisterFront:6; RegisterSpi:9;
    SubPrivTopic:10; SubPubTopic:11; ReqAuthenticate:12; ReqUserLogin:17;
    ReqUserLoginSM:102; ReqSettlementInfoConfirm:32; ReqOrderInsert:27; ReqOrderAction:30; ReqQryInvestorPosition:46; ReqQryTradingAccount:47;
    ReqQryInstrument:55; ReqQryInvestorPositionDetail:60);
  APIIDX_SMOLD: TTradeApiIdx = (Release:1; Init:2; RegisterFront:5; RegisterSpi:8;
    SubPrivTopic:9; SubPubTopic:10; ReqAuthenticate:11; ReqUserLogin:14;
    ReqUserLoginSM:97; ReqSettlementInfoConfirm:29; ReqOrderInsert:24; ReqOrderAction:27; ReqQryInvestorPosition:43; ReqQryTradingAccount:44;
    ReqQryInstrument:51; ReqQryInvestorPositionDetail:55);
  APIIDX_SEOLD: TTradeApiIdx = (Release:0; Init:1; RegisterFront:4; RegisterSpi:7;
    SubPrivTopic:8; SubPubTopic:9; ReqAuthenticate:10; ReqUserLogin:13;
    ReqUserLoginSM:-1; ReqSettlementInfoConfirm:28; ReqOrderInsert:23; ReqOrderAction:26; ReqQryInvestorPosition:42; ReqQryTradingAccount:43;
    ReqQryInstrument:50; ReqQryInvestorPositionDetail:55);
  APIIDX_SENEW: TTradeApiIdx = (Release:0; Init:1; RegisterFront:5; RegisterSpi:8;
    SubPrivTopic:9; SubPubTopic:10; ReqAuthenticate:11; ReqUserLogin:14;
    ReqUserLoginSM:-1; ReqSettlementInfoConfirm:29; ReqOrderInsert:24; ReqOrderAction:27; ReqQryInvestorPosition:43; ReqQryTradingAccount:44;
    ReqQryInstrument:51; ReqQryInvestorPositionDetail:56);
  { SPI 布局: SM 新版在 OnRspAuthenticate(3) 后插了 OnRtnPrivateSeqNo(4) → OnRspUserLogin=5;
    SM 6.7.0 / SE 全系 OnRspUserLogin=4; OnRspError 三个布局各不相同(72/72/73), 不能混用。
    SE 6.7.0 与 6.7.8 的 SPI 在用到的槽位上完全相同, 所以 SE 只需一张表。
    订单/成交/合约查询这几组槽位已按各版头文件逐一核对(tools/spi_index.json):
      SM 新: OnRspOrderInsert 12, OnRspQryInstrument 40, OnRspQryInvestorPositionDetail 45,
             OnRtnOrder 76, OnRtnTrade 77, OnErrRtnOrderInsert 78, OnErrRtnOrderAction 79
      SM 旧: 11 / 38 / 42 / 73 / 74 / 75 / 76
      SE   : 11 / 38 / 43 / 74 / 75 / 76 / 77 }
  SPIIDX_SMNEW: TTradeSpiIdx = (OnFrontConnected:0; OnFrontDisconnected:1;
    OnRspAuthenticate:3; OnRspUserLogin:5; OnRspSettlementInfoConfirm:17; OnRspError:75;
    OnRspQryInvestorPosition:31; OnRspQryTradingAccount:32;
    OnRspQryInstrument:40; OnRspQryInvestorPositionDetail:45;
    OnRspOrderInsert:12; OnRtnOrder:76; OnRtnTrade:77;
    OnErrRtnOrderInsert:78; OnErrRtnOrderAction:79; OnRspOrderAction:15);
  SPIIDX_SMOLD: TTradeSpiIdx = (OnFrontConnected:0; OnFrontDisconnected:1;
    OnRspAuthenticate:3; OnRspUserLogin:4; OnRspSettlementInfoConfirm:16; OnRspError:72;
    OnRspQryInvestorPosition:30; OnRspQryTradingAccount:31;
    OnRspQryInstrument:38; OnRspQryInvestorPositionDetail:42;
    OnRspOrderInsert:11; OnRtnOrder:73; OnRtnTrade:74;
    OnErrRtnOrderInsert:75; OnErrRtnOrderAction:76; OnRspOrderAction:14);
  SPIIDX_SE: TTradeSpiIdx = (OnFrontConnected:0; OnFrontDisconnected:1;
    OnRspAuthenticate:3; OnRspUserLogin:4; OnRspSettlementInfoConfirm:16; OnRspError:73;
    OnRspQryInvestorPosition:30; OnRspQryTradingAccount:31;
    OnRspQryInstrument:38; OnRspQryInvestorPositionDetail:43;
    OnRspOrderInsert:11; OnRtnOrder:74; OnRtnTrade:75;
    OnErrRtnOrderInsert:76; OnErrRtnOrderAction:77; OnRspOrderAction:14);

type
  // ---- DLL 静态工厂(Win64: Delphi 默认调用约定即 MS x64) ----
  TFnCreateTradeApi = function(FlowPath: PAnsiChar; ProductionMode: Boolean): Pointer;
  { 第4参是 bIsProductionMode(头文件默认 true=生产环境), 不是 protobuf! }
  TFnCreateMdApi    = function(FlowPath: PAnsiChar; Udp, Multicast, ProductionMode: Boolean): Pointer;
  TFnGetVersion     = function: PAnsiChar;
  TCtpWinTrader = class
  private
    FLock: TCriticalSection;
    FEvents: TStringList;          // 事件队列, tmr1 轮询取走
    // ---- DLL ----
    hTradeLib: NativeUInt;
    hMdLib: NativeUInt;
    hCollectLib: NativeUInt;       // 采集模块 WinDataCollect.dll(终端信息采集)
    FCreateTradeApi: TFnCreateTradeApi;
    FTradeVersion: TFnGetVersion;
    FCreateMdApi: TFnCreateMdApi;
    FMdVersion: TFnGetVersion;
    // 当前交易 DLL 的虚表布局(LoadDlls 按实际加载的 DLL/导出名选择, 见 TTradeApiIdx 注释)
    FApiIdx: TTradeApiIdx;
    FSpiIdx: TTradeSpiIdx;
    FSmTrade: Boolean;             // True=商密版交易 DLL(thosttraderapi_sm), False=普通版(_se)
    // ---- 交易 ----
    FApi: Pointer;                 // CThostFtdcTraderApi*
    FVtblHolder: array[0..0] of Pointer;  // 伪造对象的 vptr 单元
    FSpiObj: Pointer;              // 伪造的 TraderSpi 对象(= @FVtblHolder[0])
    FVtbl: array[0..CTP_TRADERSPI_SLOTS - 1] of Pointer;
    FReqID: Integer;
    FLoggedIn: Boolean;
    FMaxOrderRef: Int64;           // 登录应答里的 MaxOrderRef(报单引用的起始值)
    FOrderRefN: Int64;             // 本次会话已发过的报单数: OrderRef = MaxOrderRef + N
    FConnected: Boolean;           // 前置已连上(还没登录也算) —— 区分"在等连接"和"在等登录"
    FInitTick: UInt64;             // Init() 完成时刻(GetTickCount64), 用来量"等前置"等了多久
    FLastWaitNote: Integer;        // 上一次"仍在等待"提示时的秒数(每 10s 最多一条)
    FMdInitTick: UInt64;           // 行情 Init() 时刻
    FTradingDay: string;
    // ---- 行情 ----
    FMdApi: Pointer;
    FMdVtblHolder: array[0..0] of Pointer;
    FMdSpiObj: Pointer;
    FMdVtbl: array[0..CTP_MDSPI_SLOTS - 1] of Pointer;
    FMdLoggedIn: Boolean;
    FSubs: TStringList;            // 已订阅合约(重连自动重订)
    // ---- 登录参数(前置连上后自动发送) ----
    FBrokerID, FUserID, FPassword, FPIN: string;
    FAppID, FAuthCode, FProductInfo: string;
    FProduction: Boolean;
    FFlowPath: string;
    FFronts: TStringList;
    FMdFronts: TStringList;
    FWantLogin: Boolean;           // StartTrading 已调用, 连上后自动登录
    FWantMd: Boolean;
    FAuthRetried: Boolean;         // 已因 ErrorID=64 补发过终端认证(只补一次)
    FAuthThenSM: Boolean;          // 认证通过后走国密登录还是普通登录
    { 用户策略回调。现在是在行情线程里同步调用(不再每笔开线程 + Synchronize),
      所以不再需要 FpData 这块中转缓冲 —— 直接把 API 给的原指针传下去。 }
    FOnRecDepthMarketData: TProc<PThostFtdcDepthMarketDataField>;
    FOnTickErrCount: Integer;      // 策略回调抛过几次异常(日志里只报前几次)
    { 策略回调耗时统计: 每 2000 笔结算一次, 平均超过 0.5ms 就在日志里报警。
      策略跑在行情线程上, 它慢下来的直接表现是"行情整体变慢/漏笔",
      而人眼很难把这两件事联系起来 —— 所以由框架自己报。 }
    FTickStatN: Integer;           // 本轮已统计笔数
    FTickStatMs: UInt64;           // 本轮策略累计耗时(毫秒)
    // ---- 本地账本(自己算持仓/资金) ----
    FBook: TCtpBook;
    FPosSyncPending: Boolean;      // 已发出持仓查询, 下一条持仓回报就是新一轮同步的起点
    // ---- 查询流控补发队列 ----
    // CTP 交易前置对查询类请求限"每秒 1 笔", 登录成功时资金+持仓两笔连发,
    // 第二笔必被拒(返回非0, 柜台不回调)。被拒的进补发队列, PumpQueries 由
    // 界面定时器每拍调用, 到点错峰重发(仍被拒顺延, 最多 6 次后放弃)。
    FPendAcctAt: UInt64;           // 资金查询补发时刻(GetTickCount64), 0=无待发
    FPendPosAt: UInt64;            // 持仓查询补发时刻, 0=无待发
    FPendAcctN: Integer;           // 资金查询已补发次数
    FPendPosN: Integer;            // 持仓查询已补发次数
    FInstQry: TStringList;         // 待查合约队列(回调里只入队, 主线程再发请求)
    FAutoSubQ: TStringList;        // 待自动订阅合约队列(持仓/成交带来的), 主线程再发
    FInstQrySending: string;       // 已发出、还没收到应答的合约查询(一次只发一笔防流控)
    FInstQryFails: Integer;        // 合约查询连续失败次数(重试上限 3 次)
    procedure QueueInstQuery(const AInstr: string);
    procedure DrainInstQuery;
    procedure QueueAutoSub(const AInstr: string);   // 持仓/成交合约自动订阅行情
    procedure DrainAutoSub;
    procedure Push(const S: string);
    procedure BuildTradeSpi;
    procedure BuildMdSpi;
    function SendLoginSM: Integer;
    function SendMdLogin: Integer;
    function SendLogin: Integer;   // 普通(非国密)登录, 用于连到普通前置时
    procedure SendSettlementConfirm;  // 结算单确认(登录成功后调, 下单前置步骤)
    function SendAuthenticate: Integer;  // 终端认证 ReqAuthenticate(未认证 ErrorID=64 时必需)
    procedure DoSubscribeList(AList: TStringList; Sub: Boolean);
    procedure DispatchTick(AData: PThostFtdcDepthMarketDataField);
  public
    // 最近一笔 SendOrder 用的 OrderRef(计划策略引擎用它把"刚发的单"和回报对上)。
    // SendOrder 只会在主线程被调, 这里读写都在主线程, 不用加锁。
    LastOrderRef: string;
    // ---- 供 SPI 回调转发的处理(回调在 API 线程, 只允许 Push/改标志) ----
    procedure OnFrontConnected;
    procedure OnFrontDisconnected(Reason: Integer);
    procedure OnRspAuthenticate(pRspInfo: PThostFtdcRspInfoField);
    procedure OnRspUserLogin(pRspUserLogin: PThostFtdcRspUserLoginField;
      pRspInfo: PThostFtdcRspInfoField);
    procedure OnRspError(pRspInfo: PThostFtdcRspInfoField);
    procedure OnRspQryTradingAccount(pAccount: PThostFtdcTradingAccountField;
      pRspInfo: PThostFtdcRspInfoField; bIsLast: Boolean);
    procedure OnRspSettlementInfoConfirm(pRspInfo: PThostFtdcRspInfoField);
    procedure OnRspQryInvestorPosition(pPosition: PThostFtdcInvestorPositionField;
      pRspInfo: PThostFtdcRspInfoField; bIsLast: Boolean);
    procedure OnRspQryInstrument(pInstrument: PThostFtdcInstrumentField;
      pRspInfo: PThostFtdcRspInfoField; bIsLast: Boolean);
    { ---- 订单/成交回报(本地账本的增量来源) ----
      运行在 CTP 交易接收线程上, 里面只做账本更新 + Push, 不碰界面。 }
    procedure OnRtnOrder(pOrder: PThostFtdcOrderField);
    procedure OnRtnTrade(pTrade: PThostFtdcTradeField);
    procedure OnRspOrderInsert(pInput: PThostFtdcInputOrderField;
      pRspInfo: PThostFtdcRspInfoField);
    procedure OnErrRtnOrderInsert(pInput: PThostFtdcInputOrderField;
      pRspInfo: PThostFtdcRspInfoField);
    procedure OnRspOrderAction(pInput: PThostFtdcInputOrderActionField;
      pRspInfo: PThostFtdcRspInfoField);
    procedure OnMdFrontConnected;
    procedure OnMdFrontDisconnected(Reason: Integer);
    procedure OnMdRspUserLogin(pRspInfo: PThostFtdcRspInfoField);
    procedure OnMdRspSub(pSpecificInstrument: PThostFtdcSpecificInstrumentField;
      pRspInfo: PThostFtdcRspInfoField);
    procedure OnRtnDepthMarketData(pData: PThostFtdcDepthMarketDataField);
    constructor Create(AOnReciverMsg: TProc<PThostFtdcDepthMarketDataField>);
    destructor Destroy; override;
    { 加载 DLL。ADirList 为候选目录(分号分隔), 空则用 exe 目录及其 libs 子目录。
      返回 ''=成功, 否则错误说明。 }
    function LoadDlls(const ADirList: string): string;
    { 前置地址是否国密(smk:// sms:// smi:// sma://); 非国密不需要证书 PIN }
    class function IsSmFrontAddr(const AAddr: string): Boolean;
    function TradeApiVersion: string;
    function MdApiVersion: string;
    { 交易: 注册前置列表并 Init; 前置连上后自动 ReqUserLoginSM。 }
    procedure StartTrading(const AFronts: TStringList;
      const ABrokerID, AUserID, APassword, APIN, AAppID, AAuthCode,
      AProductInfo: string; AProduction: Boolean; const AFlowPath: string);
    { 行情: 连接并登录(通常在交易登录成功后调用)。 }
    procedure StartMD(const AFronts: TStringList;
      const ABrokerID, AUserID, APassword: string);
    procedure Subscribe(const AInstruments: string);   // 逗号分隔
    procedure UnSubscribe(const AInstruments: string); // 逗号分隔
    { 查询类请求返回 API 返回值: 0=已发出, 非0=被拒(最常见是 CTP 流控:
      交易前置每秒只放行 1 笔查询, 登录后认证/结算确认刚连发完就点查询会撞上)。 }
    function ReqQryTradingAccount: Integer;
    function ReqQryInvestorPosition: Integer;
    { 提交一笔限价单。返回 '' = 请求已提交(是否成交看 [TRADE]/报单回报),
      否则为错误说明。价格由调用方决定(通常对手价); 上期所"平今"需另发 CloseToday。 }
    function SendOrder(const AInstrumentID: string; ABuy: Boolean; AOpen: Integer ;
      ALimitPrice: Double; AVolume: Integer): string;
    { 撤单。AFrontID/ASessionID + AOrderRef 定位本会话内的报单(首选);
      换过会话(重连)后这三样失效, 则用 AExchangeID + AOrderSysID。
      返回 '' = 请求已提交(结果看 [订单] 撤单回报), 否则为错误说明。 }
    function SendCancelOrder(const AInstrumentID, AOrderRef: string;
      AFrontID, ASessionID: Integer;
      const AExchangeID, AOrderSysID: string): string;
    { 查合约静态信息(乘数/最小变动/保证金率)。账本靠它把保证金算准;
      查不到也能跑, 会由持仓查询反推。 }
    procedure ReqQryInstrument(const AInstrumentID: string);
    { 查询流控补发: 被拒的查询登记一个补发时刻, PumpQueries 由界面定时器每拍
      调用, 到点重发; 仍被拒则顺延 1.5 秒, 最多 6 次后放弃并留日志。 }
    procedure ScheduleQryPosition(const ADelayMs: Cardinal);  // 补发持仓查询
    procedure ScheduleQryAccount(const ADelayMs: Cardinal);   // 补发资金查询
    procedure PumpQueries;                                    // 界面 tmr1 每拍调用
    { 本地账本: 只读接口 + 把当前算出来的资金/持仓写进日志(Push) }
    property Book: TCtpBook read FBook;
    procedure ReportLocalBook;
    { 线程安全的日志投递: 任意线程都能调, 文本进事件队列, 由主线程 tmr1 取走。
      行情/成交/报单回调里要留痕就用它 —— 那些回调不是主线程, 直接写界面必崩。 }
    procedure PostEvent(const S: string);
    procedure Stop;
    function IsLoggedIn: Boolean;
    function IsMdLoggedIn: Boolean;
    function GetTradingDay: string;
    { 从 Init() 到现在等前置用了多少秒; 还没 StartTrading 返回 0。 }
    function WaitSeconds: Integer;
    { 主线程定时器里调: 长时间连不上前置时每 10 秒推一条"已等 N 秒"。
      目的是把"等网络"和"程序卡死"在日志上区分开 —— 卡死时日志是断的, 这个会一直出。 }
    procedure WaitNote;
    { 取走全部待处理事件(调用方负责 Free), 主线程轮询。 }
    function PollEvents: TStringList;
  end;
var
  GTrader: TCtpWinTrader = nil;   // SPI 回调经它转回实例(单实例设计)
implementation
{ Winapi.Windows 只在 Windows 目标平台存在(RTL 单元, 不是 VCL)。
  FMX 工程若同时编译到安卓/iOS, 直接 uses 它会报"无法引用", 因此这里做条件编译,
  并在下面用 LibLoad/LibProc/SetDllSearchDir 三个包装函数隔离平台差异:
  - Windows: 真正调用 LoadLibraryW/GetProcAddress/SetDllDirectoryW;
  - 其它平台: 返回 0/nil 空实现, 单元照样能编译通过(本单元在移动端不会被真正调用)。 }
uses
  uNumFmt
  {$IFDEF MSWINDOWS}
  , Winapi.Windows
  {$ENDIF}
  ;
type
  // 虚表 = 一组函数指针。Delphi 不允许直接对 Pointer 用下标(E2016),
  // 必须先转成"指向定长指针数组"的类型再索引。
  PPointerTable = ^TPointerTable;
  TPointerTable = array[0..1023] of Pointer;   // CTP 最大虚表 178 槽, 1024 足够
  // ---- API 虚表方法(Win64: 首参=this) ----
  TApiVoid          = procedure(Api: Pointer);
  TApiRegisterFront = procedure(Api: Pointer; Front: PAnsiChar);
  TApiRegisterSpi   = procedure(Api: Pointer; Spi: Pointer);
  TApiSetResumeType = procedure(Api: Pointer; Mode: Integer);   // THOST_TERT_*
  TApiReq2          = function(Api: Pointer; pReq: Pointer; ReqID: Integer): Integer;
  TApiSubMd         = procedure(Api: Pointer; pInstrs: PPAnsiChar; Count: Integer);
{ 前置地址是否国密格式: smk://x  sms://x  smi://x  sma://x
  国密前置必须用 sm* 协议头 + 证书地址/SSL 地址两段式:
  smk://CERTHOST:CERTPORT/SSLHOST:SSLPORT }
{ 前置地址规范化: 缺协议头时补 tcp://(CTP 只认 tcp://host:port 或 sm*://...) }
function NormalizeFrontAddr(const AAddr: string): string;
var
  T: string;
begin
  T := Trim(AAddr);
  if Pos('://', T) = 0 then
    T := 'tcp://' + T;
  Result := T;
end;
function BoolToStr2(B: Boolean): string;
begin
  if B then Result := 'True' else Result := 'False';
end;
function IsSmFront(const AAddr: string): Boolean;
var
  A: string;
begin
  A := LowerCase(Trim(AAddr));
  Result := (Pos('smk://', A) = 1) or (Pos('sms://', A) = 1)
         or (Pos('smi://', A) = 1) or (Pos('sma://', A) = 1);
end;
{ 解析 GetApiVersion 返回的版本串(形如 "6.7.0"/"v6.7.8" 或带前后缀文字),
  判断是否 >= 指定版本。用于选择 SE 普通版的虚表布局(6.7.7 起插入了 GetFrontInfo)。 }
function SeVerAtLeast(const Ver: string; AMajor, AMinor, APatch: Integer): Boolean;
var
  S: string;
  Nums: array[0..2] of Integer;
  I, P: Integer;
begin
  Nums[0] := 0;  Nums[1] := 0;  Nums[2] := 0;
  S := Trim(Ver);
  I := 0;
  while (I < 3) and (S <> '') do
  begin
    while (S <> '') and (not CharInSet(S[1], ['0'..'9'])) do
      Delete(S, 1, 1);
    if S = '' then
      Break;
    P := 1;
    while (P <= Length(S)) and CharInSet(S[P], ['0'..'9']) do
      Inc(P);
    Nums[I] := StrToIntDef(Copy(S, 1, P - 1), 0);
    Delete(S, 1, P);
    if (S <> '') and (not CharInSet(S[1], ['0'..'9'])) then
      Delete(S, 1, 1);   // 跳过分隔符 '.'
    Inc(I);
  end;
  if Nums[0] <> AMajor then
    Result := Nums[0] > AMajor
  else if Nums[1] <> AMinor then
    Result := Nums[1] > AMinor
  else
    Result := Nums[2] >= APatch;
end;

{ ---- 动态库平台包装(见 implementation 头部说明) ---- }
function LibLoad(const AName: string): NativeUInt;
begin
{$IFDEF MSWINDOWS}
  Result := Winapi.Windows.LoadLibraryW(PChar(AName));
{$ELSE}
  Result := 0;
{$ENDIF}
end;
function LibProc(ALib: NativeUInt; const AName: AnsiString): Pointer;
begin
{$IFDEF MSWINDOWS}
  Result := Pointer(Winapi.Windows.GetProcAddress(ALib, PAnsiChar(AName)));
{$ELSE}
  Result := nil;
{$ENDIF}
end;
procedure SetDllSearchDir(const ADir: string);
begin
{$IFDEF MSWINDOWS}
  Winapi.Windows.SetDllDirectoryW(PChar(ADir));
{$ENDIF}
end;
function Vt(Api: Pointer; Index: Integer): Pointer;
var
  Table: PPointerTable;
begin
  // Api -> C++ 对象; 对象首 8 字节是 vptr; vptr 指向函数指针数组
  Table := PPointerTable(PPointer(Api)^);
  Result := Table[Index];
end;
{ CTP 定长 char 数组 -> string(显式长度, 遇 #0 截断, Trim) }
function CStr(const Buf; MaxLen: Integer): string;
var
  L: Integer;
  P: PAnsiChar;
begin
  P := PAnsiChar(@Buf);
  L := 0;
  while (L < MaxLen) and (P[L] <> #0) do
    Inc(L);
  if L <= 0 then
    Result := ''
  else
  begin
    SetString(Result, PAnsiChar(P), L);
    Result := Trim(Result);
  end;
end;
{ string -> 定长 char 数组(截断补 0)。MaxLen 由调用方传 SizeOf(字段) 取得。 }
procedure SetBuf(var Buf; const S: string; MaxLen: Integer);
var
  A: AnsiString;
  L: Integer;
begin
  A := AnsiString(S);
  FillChar(Buf, MaxLen, 0);
  L := Length(A);
  if L > MaxLen then
    L := MaxLen;
  if L > 0 then
    Move(PAnsiChar(A)^, Buf, L);
end;
procedure FBuf(var Buf; const S: string; MaxLen: Integer);
begin
  SetBuf(Buf, S, MaxLen);
end;
{ 行情每笔要格式化 10 个价格, 每秒可达几百次, 而且这些调用发生在 CTP 自己的
  多个接收线程上。原来用 SysUtils.FormatFloat(它要读 TFormatSettings 里的托管
  字符串, 还要过 ScanSection 反复建/释放临时串), 一旦和主线程共享同一份格式
  设置, 引用计数就不是原子的 —— 抢同一份字符串会少加一次, 堆块被提前释放,
  之后整个进程任何一次 Format/FormatFloat 都在随机位置崩(FastMM 报
  FFFFFFFFFFFFFFFF = 已经释放过的块)。改成 uNumFmt: 纯整数运算, 只有一个
  输出字符串, 不读任何全局状态, 多线程同时调用绝对安全, 也快好几倍。 }
function F2(V: Double): string;
begin
  Result := NFmt(V, 2);
end;
function FPx(V: Double): string;
begin
  Result := NFmtTrim(V, 4);   // 价格: 去尾零(国债 4 位)
end;
{ ============ SPI 回调(全局过程, 首参 = 伪造对象指针, 不使用) ============
  【为什么要每个回调都包 try/except】
  这些过程运行在 CTP DLL 自己创建的接收线程上, 那个线程没有 Delphi 异常帧。
  一旦异常从回调里冲出去, Delphi 的 RTL 接不住它 —— 进程被系统直接结束, 表现就是
  弹一个系统对话框("0x... 指令引用的 0x... 内存。该内存不能为 read。"),
  Application.OnException 根本不会被调用, 所以既没有 crashlog.txt 也没有日志。
  就地吞掉并记一条, 至少能把"哪条回调、什么异常"留下来, 且不会连带杀死进程。 }
procedure CbFail(const ATag: string; E: Exception);
begin
  try
    if GTrader <> nil then
      GTrader.Push('[SYS] ' + ATag + ' 回调异常 ' + E.ClassName + ': ' + E.Message);
  except
    // 记日志本身失败也绝不能再抛
  end;
end;
procedure CbTradeOnFrontConnected(Spi: Pointer);
begin
  try
    if GTrader <> nil then GTrader.OnFrontConnected;
  except
    on E: Exception do CbFail('交易OnFrontConnected', E);
  end;
end;
procedure CbTradeOnFrontDisconnected(Spi: Pointer; Reason: Integer);
begin
  try
    if GTrader <> nil then GTrader.OnFrontDisconnected(Reason);
  except
    on E: Exception do CbFail('交易OnFrontDisconnected', E);
  end;
end;
procedure CbTradeOnRspAuthenticate(Spi: Pointer;
  pRspAuthenticate: Pointer; pRspInfo: PThostFtdcRspInfoField;
  nRequestID: Integer; bIsLast: Boolean);
begin
  try
    if GTrader <> nil then GTrader.OnRspAuthenticate(pRspInfo);
  except
    on E: Exception do CbFail('交易OnRspAuthenticate', E);
  end;
end;
procedure CbTradeOnRspUserLogin(Spi: Pointer;
  pRspUserLogin: PThostFtdcRspUserLoginField; pRspInfo: PThostFtdcRspInfoField;
  nRequestID: Integer; bIsLast: Boolean);
begin
  try
    if GTrader <> nil then GTrader.OnRspUserLogin(pRspUserLogin, pRspInfo);
  except
    on E: Exception do CbFail('交易OnRspUserLogin', E);
  end;
end;
procedure CbTradeOnRspSettlementInfoConfirm(Spi: Pointer;
  pConfirm: PThostFtdcSettlementInfoConfirmField;
  pRspInfo: PThostFtdcRspInfoField; nRequestID: Integer; bIsLast: Boolean);
begin
  try
    if GTrader <> nil then GTrader.OnRspSettlementInfoConfirm(pRspInfo);
  except
    on E: Exception do CbFail('交易OnRspSettlementInfoConfirm', E);
  end;
end;
procedure CbTradeOnRspError(Spi: Pointer; pRspInfo: PThostFtdcRspInfoField;
  nRequestID: Integer; bIsLast: Boolean);
begin
  try
    if GTrader <> nil then GTrader.OnRspError(pRspInfo);
  except
    on E: Exception do CbFail('交易OnRspError', E);
  end;
end;
procedure CbTradeOnRspQryTradingAccount(Spi: Pointer;
  pTradingAccount: PThostFtdcTradingAccountField; pRspInfo: PThostFtdcRspInfoField;
  nRequestID: Integer; bIsLast: Boolean);
begin
  try
    if GTrader <> nil then
      GTrader.OnRspQryTradingAccount(pTradingAccount, pRspInfo, bIsLast);
  except
    on E: Exception do CbFail('交易OnRspQryTradingAccount', E);
  end;
end;
procedure CbTradeOnRspQryInvestorPosition(Spi: Pointer;
  pInvestorPosition: PThostFtdcInvestorPositionField; pRspInfo: PThostFtdcRspInfoField;
  nRequestID: Integer; bIsLast: Boolean);
begin
  try
    if GTrader <> nil then
      GTrader.OnRspQryInvestorPosition(pInvestorPosition, pRspInfo, bIsLast);
  except
    on E: Exception do CbFail('交易OnRspQryInvestorPosition', E);
  end;
end;
procedure CbTradeOnRspQryInstrument(Spi: Pointer;
  pInstrument: PThostFtdcInstrumentField; pRspInfo: PThostFtdcRspInfoField;
  nRequestID: Integer; bIsLast: Boolean);
begin
  try
    if GTrader <> nil then
      GTrader.OnRspQryInstrument(pInstrument, pRspInfo, bIsLast);
  except
    on E: Exception do CbFail('交易OnRspQryInstrument', E);
  end;
end;
{ 订单回报: 只在队列里改状态/冻结, 不碰界面, 不分配大字符串 —— 它在交易接收线程上,
  一个交易日可能几万条。真正要给人看的文本由 TX 线程之外的主线程从账本里取。 }
procedure CbTradeOnRtnOrder(Spi: Pointer; pOrder: PThostFtdcOrderField);
begin
  if not System.IsMultiThread then
    System.IsMultiThread := True;
  try
    if GTrader <> nil then
      GTrader.OnRtnOrder(pOrder);
  except
    on E: Exception do CbFail('交易OnRtnOrder', E);
  end;
end;
procedure CbTradeOnRtnTrade(Spi: Pointer; pTrade: PThostFtdcTradeField);
begin
  if not System.IsMultiThread then
    System.IsMultiThread := True;
  try
    if GTrader <> nil then
      GTrader.OnRtnTrade(pTrade);
  except
    on E: Exception do CbFail('交易OnRtnTrade', E);
  end;
end;
procedure CbTradeOnRspOrderInsert(Spi: Pointer;
  pInputOrder: PThostFtdcInputOrderField; pRspInfo: PThostFtdcRspInfoField;
  nRequestID: Integer; bIsLast: Boolean);
begin
  try
    if GTrader <> nil then
      GTrader.OnRspOrderInsert(pInputOrder, pRspInfo);
  except
    on E: Exception do CbFail('交易OnRspOrderInsert', E);
  end;
end;
procedure CbTradeOnErrRtnOrderInsert(Spi: Pointer;
  pInputOrder: PThostFtdcInputOrderField; pRspInfo: PThostFtdcRspInfoField);
begin
  try
    if GTrader <> nil then
      GTrader.OnErrRtnOrderInsert(pInputOrder, pRspInfo);
  except
    on E: Exception do CbFail('交易OnErrRtnOrderInsert', E);
  end;
end;
procedure CbTradeOnRspOrderAction(Spi: Pointer;
  pInputOrderAction: PThostFtdcInputOrderActionField; pRspInfo: PThostFtdcRspInfoField;
  nRequestID: Integer; bIsLast: Boolean);
begin
  try
    if GTrader <> nil then
      GTrader.OnRspOrderAction(pInputOrderAction, pRspInfo);
  except
    on E: Exception do CbFail('交易OnRspOrderAction', E);
  end;
end;
procedure CbMdOnFrontConnected(Spi: Pointer);
begin
  try
    if GTrader <> nil then GTrader.OnMdFrontConnected;
  except
    on E: Exception do CbFail('行情OnFrontConnected', E);
  end;
end;
procedure CbMdOnFrontDisconnected(Spi: Pointer; Reason: Integer);
begin
  try
    if GTrader <> nil then GTrader.OnMdFrontDisconnected(Reason);
  except
    on E: Exception do CbFail('行情OnFrontDisconnected', E);
  end;
end;
procedure CbMdOnRspUserLogin(Spi: Pointer;
  pRspUserLogin: PThostFtdcRspUserLoginField; pRspInfo: PThostFtdcRspInfoField;
  nRequestID: Integer; bIsLast: Boolean);
begin
  try
    if GTrader <> nil then GTrader.OnMdRspUserLogin(pRspInfo);
  except
    on E: Exception do CbFail('行情OnRspUserLogin', E);
  end;
end;
procedure CbMdOnRspError(Spi: Pointer; pRspInfo: PThostFtdcRspInfoField;
  nRequestID: Integer; bIsLast: Boolean);
begin
  try
    if GTrader <> nil then GTrader.OnRspError(pRspInfo);
  except
    on E: Exception do CbFail('行情OnRspError', E);
  end;
end;
procedure CbMdOnRtnDepthMarketData(Spi: Pointer;
  pDepthMarketData: PThostFtdcDepthMarketDataField);
begin
  { 自愈保险: 本回调每秒跑几百次, 且完全在 CTP DLL 自己的线程上, 里面全是字符串分配。
    如果 IsMultiThread 因为任何原因还是 False(旧工程文件/别处没改), 就在第一次
    进来时立刻置 True —— 必须在任何字符串操作之前, 否则这一笔就已经在无锁堆上跑了。
    正常情况下这里只是一次布尔读, 开销可忽略。 }
  if not System.IsMultiThread then
    System.IsMultiThread := True;
  try
    if GTrader <> nil then GTrader.OnRtnDepthMarketData(pDepthMarketData);
  except
    on E: Exception do CbFail('行情OnRtnDepthMarketData', E);
  end;
end;
procedure CbMdOnRspSubMarketData(Spi: Pointer;
  pSpecificInstrument: PThostFtdcSpecificInstrumentField;
  pRspInfo: PThostFtdcRspInfoField; nRequestID: Integer; bIsLast: Boolean);
begin
  try
    if GTrader <> nil then GTrader.OnMdRspSub(pSpecificInstrument, pRspInfo);
  except
    on E: Exception do CbFail('行情OnRspSubMarketData', E);
  end;
end;
{ 通用空桩: 未实现的 SPI 槽全部指向它。Win64 为调用方清栈,
  桩只做 ret, 参数个数不匹配也无害。 }
procedure CtpSpiStub;
begin
end;
{ ============ TCtpWinTrader ============ }
constructor TCtpWinTrader.Create(AOnReciverMsg: TProc<PThostFtdcDepthMarketDataField>);
begin
  inherited Create;
  { 线程保护必须在这里就打开(而不是等回调): 后面 LoadDlls 之后 CTP DLL 会自己
    CreateThread 出接收线程, 并从那些线程回调本单元的 SPI; 而 RTL 只在
    BeginThread/TThread.Create 时才把 IsMultiThread 置 True, DLL 线程不算。
    不开的后果 = 主线程和 DLL 线程并发操作同一个无锁堆 → 堆被踩坏 →
    随机位置崩(GetMem 读到 -8 / FreeMem 读到 -1 / @IntfClear 读到 0x10)。
    主窗体那边 InstallCrashGuard 也会置一次, 这里是双保险。 }
  System.IsMultiThread := True;
  FLock := TCriticalSection.Create;
  FEvents := TStringList.Create;
  FInstQry := TStringList.Create;
  FAutoSubQ := TStringList.Create;
  FSubs := TStringList.Create;
  FFronts := TStringList.Create;
  FMdFronts := TStringList.Create;
  hTradeLib := 0;
  hMdLib := 0;
  FApi := nil;
  FMdApi := nil;
  FReqID := 1;
  FProduction := True;
  FSmTrade := True;
  FApiIdx := APIIDX_SMNEW;         // LoadDlls 会按实际 DLL 重新选择
  FSpiIdx := SPIIDX_SMNEW;
  GTrader := Self;
  FOnRecDepthMarketData := AOnReciverMsg;
  FOnTickErrCount := 0;
  FTickStatN := 0;
  FTickStatMs := 0;
  { 本地账本: 与交易对象同生共死。它自己带锁, 成交/订单/行情三路回调都能直接进去。 }
  FBook := TCtpBook.Create;
  FBook.SetRates(0, 0, 0.12);   // 元/手, 按金额比例, 兜底保证金率(界面可按 ini 覆盖)
end;
destructor TCtpWinTrader.Destroy;
begin
  Stop;
  GTrader := nil;
  FreeAndNil(FBook);
  FInstQry.Free;
  FAutoSubQ.Free;
  FFronts.Free;
  FMdFronts.Free;
  FSubs.Free;
  FEvents.Free;
  FLock.Free;
  inherited;
end;
procedure TCtpWinTrader.Push(const S: string);
begin
  // 注意: 这里只允许一次 Leave, 写在 finally 里; 早期版本在 except 里再 Leave 一次,
  // 一旦 Add 抛异常临界区计数就会变成负数, 后面的 Enter 全部失效 → 队列随机损坏。
  FLock.Enter;
  try
    if FEvents.Count > 4000 then
    begin
      // 主线程消化不完积压时才会走到这里, 属于"行情刷新跟不上"的信号。
      // 必须真的丢掉积压: 早期版本只加两条不清理, 队列会无上限增长。
      FEvents.Clear;
      FEvents.Add('[SYS] 事件队列溢出, 已丢弃积压事件(主线程消费太慢或被卡住)');
    end;
    FEvents.Add(S);
  finally
    FLock.Leave;
  end;
end;
function TCtpWinTrader.PollEvents: TStringList;
begin
  // 主线程每 tick 都会进来: 顺手把"待查合约"发出去(一次一笔防流控)
  // 和"待自动订阅"发出去(持仓/成交合约, 保证浮动盈亏有最新价可算)
  DrainInstQuery;
  DrainAutoSub;
  FLock.Enter;
  try
    Result := FEvents;
    FEvents := TStringList.Create;    // 整表换出, 不在锁内逐条拷贝
  finally
    FLock.Leave;
  end;
end;
function TCtpWinTrader.LoadDlls(const ADirList: string): string;
var
  Dirs: TStringList;
  TradePath, MdPath: string;
  FnCreateTrade_n,FnCreateTrade_non: TFnCreateTradeApi;
  FnCreateMd_n,FnCreateMd_non: TFnCreateMdApi;
  FnVer: TFnGetVersion;
  CollectPath: string;
  Jc: Integer;
  function TryLoad(const DllName: string; out FullPath: string): NativeUInt;
  var
    J: Integer;
  begin
    Result := 0;
    for J := 0 to Dirs.Count - 1 do
    begin
      FullPath := IncludeTrailingPathDelimiter(Dirs[J]) + DllName;
      if FileExists(FullPath) then
      begin
        SetDllSearchDir(Dirs[J]);   // 让依赖 DLL(sm*_sdk.dll 等)可被找到
        Result := LibLoad(FullPath);
        if Result <> 0 then
          Exit;
      end;
    end;
    FullPath := DllName;
    Result := LibLoad(DllName); // 兜底: 默认搜索路径
  end;
begin
  Result := '';
  Dirs := TStringList.Create;
  try
    if ADirList <> '' then
    begin
      Dirs.Delimiter := ';';
      Dirs.StrictDelimiter := True;
      Dirs.DelimitedText := ADirList;
    end;
    // 默认候选: exe 目录 + exe\libs 两个官方子目录 + exe\dll
    if Dirs.Count = 0 then
    begin
      //Dirs.Add(ExtractFilePath(ParamStr(0)));
      //Dirs.Add(ExtractFilePath(ParamStr(0)) + 'libs\tradeapi64_sm_windows');
      //Dirs.Add(ExtractFilePath(ParamStr(0)) + 'libs\mduserapi64_se_windows');
      Dirs.Add(ExtractFilePath(ParamStr(0)) + 'dll');
      Push(Format('[WIN] DLL 加载 [%s]默认候选%d个',[ExtractFilePath(ParamStr(0)) + 'dll',Dirs.Count]));
    end;
    var vdllname:string;
    if hTradeLib = 0 then
    begin
      vdllname := DLL_SM_TRADE;
      hTradeLib := TryLoad(DLL_SM_TRADE, TradePath);
      if hTradeLib = 0 then
        begin
          vdllname := DLL_SE_TRADE;
          hTradeLib := TryLoad(DLL_SE_TRADE, TradePath);
          if hTradeLib = 0 then
            begin
              Exit('找不到 ' + DLL_SM_TRADE +' '+DLL_SE_TRADE+ ' (已尝试 exe 目录与 libs 子目录)');
            end;
        end;
      FnCreateTrade_non := TFnCreateTradeApi(LibProc(hTradeLib, FN_CREATE_TRADE_NON));   //为了兼容以前旧版本函数名无_n这种情况
      FnCreateTrade_n := TFnCreateTradeApi(LibProc(hTradeLib, FN_CREATE_TRADE_N));   //为了兼容以前旧版本函数名无_n这种情况
      FnVer := TFnGetVersion(LibProc(hTradeLib, FN_TRADE_VER));
      if (not Assigned(FnCreateTrade_n) and not Assigned(FnCreateTrade_non))  then  //
        begin
          Exit(vdllname + ' 缺少 CreateFtdcTraderApi导出');
        end;
      if  (not Assigned(FnVer) ) then  //
        begin
          Exit(vdllname + ' 缺少 GetApiVersion 导出');
        end;
      if Assigned(FnCreateTrade_n) then
        FCreateTradeApi := FnCreateTrade_n
      else
        FCreateTradeApi := FnCreateTrade_non;
      FTradeVersion := FnVer;
      // 按实际加载的 DLL 选择虚表布局: 新版 C++ 类会插入新虚方法, 同名槽位整体平移,
      // 布局用错时会把整型参数(如 TERT_QUICK=2)当指针解引用 → Access violation。
      if SameText(vdllname, DLL_SM_TRADE) then
      begin
        FSmTrade := True;
        if Assigned(FnCreateTrade_n) then
        begin
          FApiIdx := APIIDX_SMNEW;
          FSpiIdx := SPIIDX_SMNEW;
          Push('[WIN] 交易DLL=SM商密新版(2参工厂) 版本=' + TradeApiVersion
            + ' 虚表布局=SMNEW');
        end
        else
        begin
          FApiIdx := APIIDX_SMOLD;
          FSpiIdx := SPIIDX_SMOLD;
          Push('[WIN] 交易DLL=SM商密旧版(1参工厂) 版本=' + TradeApiVersion
            + ' 虚表布局=SMOLD(6.7.0商密)');
        end;
      end
      else
      begin
        FSmTrade := False;
        FSpiIdx := SPIIDX_SE;
        if SeVerAtLeast(TradeApiVersion, 6, 7, 7) then
        begin
          FApiIdx := APIIDX_SENEW;
          Push('[WIN] 交易DLL=SE普通版 版本=' + TradeApiVersion
            + ' 虚表布局=SENEW(6.7.7+)');
        end
        else
        begin
          FApiIdx := APIIDX_SEOLD;
          Push('[WIN] 交易DLL=SE普通版 版本=' + TradeApiVersion
            + ' 虚表布局=SEOLD(6.7.0~6.7.6)');
        end;
      end;
    end;
    if hMdLib = 0 then
    begin
      hMdLib := TryLoad(DLL_MD, MdPath);
      if hMdLib = 0 then
        Exit('找不到 ' + DLL_MD + ' (已尝试 exe 目录与 libs 子目录)');
      FnCreateMd_n := TFnCreateMdApi(LibProc(hMdLib, FN_CREATE_MD_N));
      FnCreateMd_non := TFnCreateMdApi(LibProc(hMdLib, FN_CREATE_MD_NON));
      FnVer := TFnGetVersion(LibProc(hMdLib, FN_MD_VER));
      if (not Assigned(FnCreateMd_n) and not Assigned(FnCreateMd_non) )  then
        Exit(DLL_MD + ' 缺少 CreateFtdcMdApi 导出');
      if (not Assigned(FnVer)) then
        Exit(DLL_MD + ' 缺少 GetApiVersion 导出');
      if Assigned(FnCreateMd_n) then
        begin
          FCreateMdApi := FnCreateMd_n;
        end
      else
        begin
          if Assigned(FnCreateMd_non) then FCreateMdApi := FnCreateMd_non;
        end;
      FMdVersion := FnVer;
    end;
    // 预加载采集模块 WinDataCollect.dll(CTP_GetSystemInfo / CTP_GetDataCollectApiVersion)。
    // CTP API 内部是用 LoadLibrary("WinDataCollect.dll") 按名字找的, 只搜 exe 目录/系统目录;
    // 这里先用全路径加载进进程, 之后 API 按名字 LoadLibrary 会直接命中已加载模块,
    // 免得它因为找不到采集模块而握手/认证异常。
    if hCollectLib = 0 then
    begin
      CollectPath := '';
      for Jc := 0 to Dirs.Count - 1 do
      begin
        CollectPath := IncludeTrailingPathDelimiter(Dirs[Jc]) + 'WinDataCollect.dll';
        if FileExists(CollectPath) then
          Break;
      end;
      if FileExists(CollectPath) then
      begin
        hCollectLib := LibLoad(CollectPath);
        if hCollectLib <> 0 then
          Push('[WIN] 采集模块已加载: ' + CollectPath)
        else
          Push('[WIN] 采集模块加载失败: ' + CollectPath);
      end
      else
        Push('[WIN] 未找到 WinDataCollect.dll(采集模块, 认证/部分前置握手需要)');
    end;
  finally
    Dirs.Free;
  end;
end;
function TCtpWinTrader.TradeApiVersion: string;
begin
  if Assigned(FTradeVersion) then
    Result := string(AnsiString(FTradeVersion))
  else
    Result := '';
end;
function TCtpWinTrader.MdApiVersion: string;
begin
  if Assigned(FMdVersion) then
    Result := string(AnsiString(FMdVersion))
  else
    Result := '';
end;
procedure TCtpWinTrader.BuildTradeSpi;
var
  I: Integer;
begin
  for I := 0 to High(FVtbl) do
    FVtbl[I] := @CtpSpiStub;
  FVtbl[FSpiIdx.OnFrontConnected]         := @CbTradeOnFrontConnected;
  FVtbl[FSpiIdx.OnFrontDisconnected]      := @CbTradeOnFrontDisconnected;
  FVtbl[FSpiIdx.OnRspAuthenticate]        := @CbTradeOnRspAuthenticate;
  FVtbl[FSpiIdx.OnRspUserLogin]           := @CbTradeOnRspUserLogin;
  FVtbl[FSpiIdx.OnRspSettlementInfoConfirm] := @CbTradeOnRspSettlementInfoConfirm;
  FVtbl[FSpiIdx.OnRspError]               := @CbTradeOnRspError;
  FVtbl[FSpiIdx.OnRspQryTradingAccount]   := @CbTradeOnRspQryTradingAccount;
  FVtbl[FSpiIdx.OnRspQryInvestorPosition] := @CbTradeOnRspQryInvestorPosition;
  FVtbl[FSpiIdx.OnRspQryInstrument]       := @CbTradeOnRspQryInstrument;
  FVtbl[FSpiIdx.OnRtnOrder]               := @CbTradeOnRtnOrder;
  FVtbl[FSpiIdx.OnRtnTrade]               := @CbTradeOnRtnTrade;
  FVtbl[FSpiIdx.OnRspOrderInsert]         := @CbTradeOnRspOrderInsert;
  FVtbl[FSpiIdx.OnErrRtnOrderInsert]      := @CbTradeOnErrRtnOrderInsert;
  FVtbl[FSpiIdx.OnRspOrderAction]         := @CbTradeOnRspOrderAction;
  FVtblHolder[0] := @FVtbl[0];         // vptr 单元 -> 虚表首地址
  FSpiObj := @FVtblHolder[0];          // 伪造 C++ 对象
end;
procedure TCtpWinTrader.BuildMdSpi;
var
  I: Integer;
begin
  for I := 0 to High(FMdVtbl) do
    FMdVtbl[I] := @CtpSpiStub;
  FMdVtbl[VT_MdSpi_OnFrontConnected]     := @CbMdOnFrontConnected;
  FMdVtbl[VT_MdSpi_OnFrontDisconnected]  := @CbMdOnFrontDisconnected;
  FMdVtbl[VT_MdSpi_OnRspUserLogin]       := @CbMdOnRspUserLogin;
  FMdVtbl[VT_MdSpi_OnRspError]           := @CbMdOnRspError;
  FMdVtbl[VT_MdSpi_OnRspSubMarketData]   := @CbMdOnRspSubMarketData;
  FMdVtbl[VT_MdSpi_OnRtnDepthMarketData] := @CbMdOnRtnDepthMarketData;
  FMdVtblHolder[0] := @FMdVtbl[0];
  FMdSpiObj := @FMdVtblHolder[0];
end;
procedure TCtpWinTrader.StartTrading(const AFronts: TStringList;
  const ABrokerID, AUserID, APassword, APIN, AAppID, AAuthCode,
  AProductInfo: string; AProduction: Boolean; const AFlowPath: string);
var
  FnFront: TApiRegisterFront;
  FnSpi: TApiRegisterSpi;
  FnTopic: TApiSetResumeType;
  FnInit: TApiVoid;
  I: Integer;
  A: AnsiString;
begin
  if FApi <> nil then
  begin
    Push('[SYS] 交易 API 已在运行(断线会自动重连)');
    Exit;
  end;
  if (hTradeLib = 0) or (AFronts.Count = 0) then
  begin
    Push('[SYS] 没有可用的前置地址, 无法连接交易');
    Exit;
  end;
  FBrokerID := ABrokerID;  FUserID := AUserID;  FPassword := APassword;
  FPIN := APIN;            FAppID := AAppID;    FAuthCode := AAuthCode;
  FProductInfo := AProductInfo;  FProduction := AProduction;
  FWantLogin := True;
  FAuthRetried := False;
  FFronts.Assign(AFronts);

  if AFlowPath <> '' then
    FFlowPath := AFlowPath
  else
    FFlowPath := ExtractFilePath(ParamStr(0)) + 'flow';
  ForceDirectories(FFlowPath); // 当出错误提示：[EXC] EInOutError: Unable to create directory 可以自己手动在程序目录创建flow mdflow目录。
  BuildTradeSpi;
  A := AnsiString(FFlowPath);
  Push('[SYS] CreateFtdcTraderApi 准备'+' 流文件 '+A);
  FApi := FCreateTradeApi(PAnsiChar(A), FProduction);
  if FApi = nil then
  begin
    Push('[SYS] CreateFtdcTraderApi 失败');
    Exit;
  end;
  FnSpi := TApiRegisterSpi(Vt(FApi, FApiIdx.RegisterSpi));
  FnSpi(FApi, FSpiObj);
  FnFront := TApiRegisterFront(Vt(FApi, FApiIdx.RegisterFront));
  for I := 0 to FFronts.Count - 1 do
  begin
    A := AnsiString(Trim(FFronts[I]));
    FnFront(FApi, PAnsiChar(A));
    Push('[SYS] 前置 #' + IntToStr(I + 1) + ' = ' + Trim(FFronts[I]));
  end;
  // 订阅私有/公共流(THOST_TERT_QUICK): 槽位号按当前 DLL 布局取
  FnTopic := TApiSetResumeType(Vt(FApi, FApiIdx.SubPrivTopic));
  FnTopic(FApi, 2);   // THOST_TERT_QUICK
  FnTopic := TApiSetResumeType(Vt(FApi, FApiIdx.SubPubTopic));
  FnTopic(FApi, 2);
  FnInit := TApiVoid(Vt(FApi, FApiIdx.Init));
  FnInit(FApi);
  // 从这一刻开始计"等前置"的时间(回调在 DLL 线程, 只能读这个值)
  FConnected := False;
  FLastWaitNote := 0;
  FInitTick := TThread.GetTickCount64;
  Push('[SYS] 交易 API 已 Init(), 等待前置回调…');
end;
class function TCtpWinTrader.IsSmFrontAddr(const AAddr: string): Boolean;
begin
  Result := IsSmFront(AAddr);
end;
function TCtpWinTrader.SendLoginSM: Integer;
var
  Req: TThostFtdcReqUserLoginSMField;
  Fn: TApiReq2;
begin
  // 普通版(se) DLL 没有 ReqUserLoginSM 方法, 槽位记录为 -1, 直接转普通登录
  if FApiIdx.ReqUserLoginSM < 0 then
  begin
    Push('[SYS] 当前交易DLL是普通版(se), 没有国密登录接口, 自动改用普通登录');
    Result := SendLogin;
    Exit;
  end;
  FillChar(Req, SizeOf(Req), 0);
  FBuf(Req.BrokerID, FBrokerID, SizeOf(Req.BrokerID));
  FBuf(Req.UserID, FUserID, SizeOf(Req.UserID));
  FBuf(Req.Password, FPassword, SizeOf(Req.Password));
  FBuf(Req.UserProductInfo, FProductInfo, SizeOf(Req.UserProductInfo));
  FBuf(Req.AppID, FAppID, SizeOf(Req.AppID));
  FBuf(Req.AuthCode, FAuthCode, SizeOf(Req.AuthCode));
  FBuf(Req.PIN, FPIN, SizeOf(Req.PIN));
  Fn := TApiReq2(Vt(FApi, FApiIdx.ReqUserLoginSM));
  Result := Fn(FApi, @Req, FReqID);
  Inc(FReqID);
  if Result = 0 then
    Push('[SYS] 已发送国密登录 ReqUserLoginSM')
  else if Result = -5 then
  begin
    // CTP 官方: ReqUserLoginSM 返回 -5 = 当前连的是"非商密前置", 应走普通登录流程
    Push('[SYS] ReqUserLoginSM 返回 -5: 当前前置不是国密前置, 自动改用普通登录');
    Result := SendLogin;
  end
  else
    Push('[SYS] ReqUserLoginSM 调用失败, 返回值=' + IntToStr(Result));
end;
{ 终端认证 ReqAuthenticate: 券商开了"客户端认证"时, 必须先认证再登录,
  否则 ReqUserLogin 会回 ErrorID=64(CTP:客户端未认证)。结构体 88 字节:
  BrokerID(11) + UserID(16) + UserProductInfo(11) + AuthCode(17) + AppID(33)。 }
function TCtpWinTrader.SendAuthenticate: Integer;
var
  Req: TThostFtdcReqAuthenticateField;
  Fn: TApiReq2;
begin
  FillChar(Req, SizeOf(Req), 0);
  FBuf(Req.BrokerID, FBrokerID, SizeOf(Req.BrokerID));
  FBuf(Req.UserID, FUserID, SizeOf(Req.UserID));
  FBuf(Req.UserProductInfo, FProductInfo, SizeOf(Req.UserProductInfo));
  FBuf(Req.AuthCode, FAuthCode, SizeOf(Req.AuthCode));
  FBuf(Req.AppID, FAppID, SizeOf(Req.AppID));
  Fn := TApiReq2(Vt(FApi, FApiIdx.ReqAuthenticate));
  Result := Fn(FApi, @Req, FReqID);
  Inc(FReqID);
  if Result = 0 then
    Push('[SYS] 已发送终端认证 ReqAuthenticate (AppID=' + FAppID + ')')
  else
    Push('[SYS] ReqAuthenticate 调用失败, 返回值=' + IntToStr(Result));
end;
{ 普通(非国密)登录 ReqUserLogin: 连到 tcp:// 或 sm* 之外的普通前置时使用。 }
function TCtpWinTrader.SendLogin: Integer;
var
  Req: TThostFtdcReqUserLoginField;
  Fn: TApiReq2;
begin
  FillChar(Req, SizeOf(Req), 0);
  FBuf(Req.BrokerID, FBrokerID, SizeOf(Req.BrokerID));
  FBuf(Req.UserID, FUserID, SizeOf(Req.UserID));
  FBuf(Req.Password, FPassword, SizeOf(Req.Password));
  FBuf(Req.UserProductInfo, FProductInfo, SizeOf(Req.UserProductInfo));
  Fn := TApiReq2(Vt(FApi, FApiIdx.ReqUserLogin));
  Result := Fn(FApi, @Req, FReqID);
  Inc(FReqID);
  if Result = 0 then
    Push('[SYS] 已发送普通登录 ReqUserLogin')
  else
    Push('[SYS] ReqUserLogin 调用失败, 返回值=' + IntToStr(Result));
end;

procedure TCtpWinTrader.StartMD(const AFronts: TStringList;
  const ABrokerID, AUserID, APassword: string);
var
  FnFront: TApiRegisterFront;
  FnSpi: TApiRegisterSpi;
  FnInit: TApiVoid;
  I: Integer;
  A: AnsiString;
begin
  if FMdApi <> nil then
  begin
    DoSubscribeList(FSubs, True);   // 已在线: 只需重订
    Exit;
  end;
  if (hMdLib = 0) or (AFronts.Count = 0) then
  begin
    Push('[MD] 没有行情前置地址, 行情不可用');
    Exit;
  end;
  FBrokerID := ABrokerID;  FUserID := AUserID;  FPassword := APassword;
  FWantMd := True;
  FMdFronts.Assign(AFronts);
  BuildMdSpi;
  A := AnsiString(ExtractFilePath(ParamStr(0)) + 'mdflow');
  ForceDirectories(string(A));
  // 第4参 ProductionMode: 生产前置必须 True(默认值), 传 False 会按评测协议握手 -> 4040 decode err
  FMdApi := FCreateMdApi(PAnsiChar(A), False, False, FProduction);
  if FMdApi = nil then
  begin
    Push('[MD] CreateFtdcMdApi 失败');
    Exit;
  end;
  FnSpi := TApiRegisterSpi(Vt(FMdApi, VT_MdApi_RegisterSpi));
  FnSpi(FMdApi, FMdSpiObj);
  FnFront := TApiRegisterFront(Vt(FMdApi, VT_MdApi_RegisterFront));
  for I := 0 to FMdFronts.Count - 1 do
  begin
    A := AnsiString(NormalizeFrontAddr(FMdFronts[I]));
    FnFront(FMdApi, PAnsiChar(A));
    Push('[MD] 注册行情前置: ' + string(A));
  end;
  FnInit := TApiVoid(Vt(FMdApi, VT_MdApi_Init));
  FnInit(FMdApi);
  FMdInitTick := TThread.GetTickCount64;   // 量"行情前置"等了多久
  Push('[MD] 行情 API 已 Init(), 前置 ' + IntToStr(FMdFronts.Count) + ' 个'
    + ', 生产模式=' + BoolToStr2(FProduction));
end;
procedure TCtpWinTrader.DoSubscribeList(AList: TStringList; Sub: Boolean);
var
  Arr: array of AnsiString;
  Ptrs: array of PAnsiChar;
  I: Integer;
begin
  if FMdApi = nil then
    Exit;
  if AList.Count = 0 then
    Exit;
  SetLength(Arr, AList.Count);
  SetLength(Ptrs, AList.Count);
  for I := 0 to AList.Count - 1 do
  begin
    Arr[I] := AnsiString(Trim(AList[I]));
    Ptrs[I] := PAnsiChar(Arr[I]);
  end;
  if Sub then
    TApiSubMd(Vt(FMdApi, VT_MdApi_SubscribeMarketData))(FMdApi, @Ptrs[0], AList.Count)
  else
    TApiSubMd(Vt(FMdApi, VT_MdApi_UnSubscribeMarketData))(FMdApi, @Ptrs[0], AList.Count);
end;
procedure TCtpWinTrader.Subscribe(const AInstruments: string);
var
  SL: TStringList;
  I: Integer;
begin
  SL := TStringList.Create;
  try
    SL.Delimiter := ',';
    SL.StrictDelimiter := True;
    SL.DelimitedText := AInstruments;
    for I := SL.Count - 1 downto 0 do
      if Trim(SL[I]) = '' then
        SL.Delete(I);
    if SL.Count = 0 then
      Exit;
    DoSubscribeList(SL, True);
    // FSubs 会被 DLL 线程(OnMdRspUserLogin 重订)读, 必须在同一把锁里改
    FLock.Enter;
    try
      for I := 0 to SL.Count - 1 do
        if FSubs.IndexOf(Trim(SL[I])) < 0 then
          FSubs.Add(Trim(SL[I]));
    finally
      FLock.Leave;
    end;
    Push('[MD] 已请求订阅: ' + SL.CommaText);
  finally
    SL.Free;
  end;
end;
procedure TCtpWinTrader.UnSubscribe(const AInstruments: string);
var
  SL: TStringList;
  I, K: Integer;
begin
  SL := TStringList.Create;
  try
    SL.Delimiter := ',';
    SL.StrictDelimiter := True;
    SL.DelimitedText := AInstruments;
    for I := SL.Count - 1 downto 0 do
      if Trim(SL[I]) = '' then
        SL.Delete(I);
    if SL.Count = 0 then
      Exit;
    DoSubscribeList(SL, False);
    // 同上: 与 DLL 线程的遍历互斥
    FLock.Enter;
    try
      for I := 0 to SL.Count - 1 do
      begin
        K := FSubs.IndexOf(Trim(SL[I]));
        if K >= 0 then
          FSubs.Delete(K);
      end;
    finally
      FLock.Leave;
    end;
    Push('[MD] 已请求退订: ' + SL.CommaText);
  finally
    SL.Free;
  end;
end;
function TCtpWinTrader.ReqQryTradingAccount: Integer;
var
  Qry: TThostFtdcQryTradingAccountField;
  Fn: TApiReq2;
begin
  Result := -1;
  if FApi = nil then
    Exit;
  FillChar(Qry, SizeOf(Qry), 0);
  FBuf(Qry.BrokerID, FBrokerID, SizeOf(Qry.BrokerID));
  Fn := TApiReq2(Vt(FApi, FApiIdx.ReqQryTradingAccount));
  Result := Fn(FApi, @Qry, FReqID);
  Inc(FReqID);
  if Result <> 0 then
    Push('[SYS] 查询资金请求未发出, 返回=' + IntToStr(Result)
      + ' —— CTP 流控(每秒1笔)/前置未就绪, 1~2秒后再试')
  else
    Push('[SYS] 查询资金...');
end;
function TCtpWinTrader.ReqQryInvestorPosition: Integer;
var
  Qry: TThostFtdcQryInvestorPositionField;
  Fn: TApiReq2;
begin
  Result := -1;
  if FApi = nil then
    Exit;
  FillChar(Qry, SizeOf(Qry), 0);
  FBuf(Qry.BrokerID, FBrokerID, SizeOf(Qry.BrokerID));
  FBuf(Qry.InvestorID, FUserID, SizeOf(Qry.InvestorID));
  Fn := TApiReq2(Vt(FApi, FApiIdx.ReqQryInvestorPosition));
  // 这一趟回报要整体替换本地持仓: 第一条回报时开新一轮同步, bIsLast 时收口。
  // 注意: 请求被流控拒绝时柜台不会回调, 这个标志留着也无害(下一趟成功查询的
  // 第一条回报照样会触发 BeginPositionSync)。
  FPosSyncPending := True;
  Result := Fn(FApi, @Qry, FReqID);
  Inc(FReqID);
  if Result <> 0 then
    Push('[SYS] 查询持仓请求未发出, 返回=' + IntToStr(Result)
      + ' —— CTP 流控(每秒1笔)/前置未就绪: 登录后刚连发过认证/结算确认等查询时'
      + '会撞上, 1~2秒后再试')
  else
    Push('[SYS] 查询持仓...');
end;
procedure TCtpWinTrader.ReqQryInstrument(const AInstrumentID: string);
var
  Qry: TThostFtdcQryInstrumentField;
  Fn: TApiReq2;
begin
  if FApi = nil then
    Exit;
  if Trim(AInstrumentID) = '' then
    Exit;   // 空串=查全市场几千个合约, 一次几 MB 回调, 绝不能在回调线程里干这事
  FillChar(Qry, SizeOf(Qry), 0);
  FBuf(Qry.InstrumentID, Trim(AInstrumentID), SizeOf(Qry.InstrumentID));
  Fn := TApiReq2(Vt(FApi, FApiIdx.ReqQryInstrument));
  Fn(FApi, @Qry, FReqID);
  Inc(FReqID);
end;
{ 查询流控补发三件套。调度在哪条线程都行(UInt64 对齐写 x64 上是原子的),
  PumpQueries 只在主线程被调, 与界面的其它查询天然串行。 }
procedure TCtpWinTrader.ScheduleQryPosition(const ADelayMs: Cardinal);
begin
  FPendPosAt := TThread.GetTickCount64 + ADelayMs;
  FPendPosN := 0;
end;
procedure TCtpWinTrader.ScheduleQryAccount(const ADelayMs: Cardinal);
begin
  FPendAcctAt := TThread.GetTickCount64 + ADelayMs;
  FPendAcctN := 0;
end;
procedure TCtpWinTrader.PumpQueries;
var
  T: UInt64;
begin
  T := TThread.GetTickCount64;
  if (FPendAcctAt <> 0) and (T >= FPendAcctAt) then
  begin
    FPendAcctAt := 0;
    Inc(FPendAcctN);
    if ReqQryTradingAccount <> 0 then
      if FPendAcctN < 6 then
        FPendAcctAt := T + 1500        // 仍被拒: 顺延 1.5 秒再试
      else
        Push('[SYS] 查询资金连续 6 次被流控拒绝, 放弃自动补发, 请手动查询');
  end;
  if (FPendPosAt <> 0) and (T >= FPendPosAt) then
  begin
    FPendPosAt := 0;
    Inc(FPendPosN);
    if ReqQryInvestorPosition <> 0 then
      if FPendPosN < 6 then
        FPendPosAt := T + 1500
      else
        Push('[SYS] 查询持仓连续 6 次被流控拒绝, 放弃自动补发, 请手动查询');
  end;
end;
{ 结算单确认: 登录后必做(CTP 规定), 不确认柜台拒单。OnRspUserLogin 成功分支调用。
  只填 BrokerID/InvestorID, 其余字段柜台不校验。返回只表示"请求已发出",
  确认结果看 OnRspSettlementInfoConfirm([SYS] 结算单确认完成)。 }
procedure TCtpWinTrader.SendSettlementConfirm;
var
  Req: TThostFtdcSettlementInfoConfirmField;
  Fn: TApiReq2;
  Ret: Integer;
begin
  if (FApi = nil) or (not FLoggedIn) then
    Exit;
  if FApiIdx.ReqSettlementInfoConfirm < 0 then
    Exit;                          // 该版 DLL 无此方法(理论不会发生)
  FillChar(Req, SizeOf(Req), 0);
  FBuf(Req.BrokerID,   FBrokerID, SizeOf(Req.BrokerID));
  FBuf(Req.InvestorID, FUserID,   SizeOf(Req.InvestorID));
  Fn := TApiReq2(Vt(FApi, FApiIdx.ReqSettlementInfoConfirm));
  Ret := Fn(FApi, @Req, FReqID);
  Inc(FReqID);
  if Ret = 0 then
    Push('[SYS] 已发送结算单确认请求')
  else
    Push('[SYS] 结算单确认请求发送失败, 返回=' + IntToStr(Ret)
      + '(非0=请求没发出, 下单会同样失败)');
end;
procedure TCtpWinTrader.OnRspSettlementInfoConfirm(pRspInfo: PThostFtdcRspInfoField);
begin
  if (pRspInfo = nil) or (pRspInfo^.ErrorID = 0) then
    Push(Format('[SYS] %s, 允许下单',[CTP_JSD]))
  else
    Push('[SYS] 结算单确认失败 ErrorID=' + IntToStr(pRspInfo^.ErrorID)
      + ' Msg=' + CStr(pRspInfo^.ErrorMsg, SizeOf(pRspInfo^.ErrorMsg))
      + ' —— 确认失败时下单会被柜台拒绝');
end;
{ 按品种前缀猜交易所。报单的 ExchangeID 官方文档标"必填"(SimNow 一直要求);
  查过的合约以账本里柜台返回的真实值为准, 这里只兜底没查过的合约。
  猜不出返回 '' —— SendOrder 会在日志里注明, 不瞎猜以免错上加错。 }
function GuessExchange(const AInst: string): string;
const
  S_SHFE  = 'CU,AL,ZN,PB,NI,SN,SS,AU,AG,RB,WR,HC,BU,RU,AO,FU,SP,BR,RO';
  S_INE   = 'SC,NR,LU,BC,EC,EO';
  S_DCE   = 'C,CS,A,B,M,P,Y,JD,L,V,PP,PG,EG,EB,RR,LH,FB,BB,JM,J,LG';
  S_CZCE  = 'SR,CF,CY,TA,AP,CJ,UA,PK,SA,PF,OI,RM,RS,WH,PM,RI,JR,LR,PR,MA,FG,SF,SM,UR,PX,SH,OX';
  S_CFFEX = 'IF,IH,IC,IM,T,TF,TS,TL,MO,HO';
  S_GFEX  = 'SI,LC,PS';
var
  P: string;
  I: Integer;
begin
  Result := '';
  P := UpperCase(Trim(AInst));
  I := 1;
  while (I <= Length(P)) and CharInSet(P[I], ['A'..'Z']) do
    Inc(I);
  P := Copy(P, 1, I - 1);
  if P = '' then
    Exit;
  if Pos(',' + P + ',', ',' + S_SHFE + ',') > 0 then Result := 'SHFE'
  else if Pos(',' + P + ',', ',' + S_INE + ',') > 0 then Result := 'INE'
  else if Pos(',' + P + ',', ',' + S_DCE + ',') > 0 then Result := 'DCE'
  else if Pos(',' + P + ',', ',' + S_CZCE + ',') > 0 then Result := 'CZCE'
  else if Pos(',' + P + ',', ',' + S_CFFEX + ',') > 0 then Result := 'CFFEX'
  else if Pos(',' + P + ',', ',' + S_GFEX + ',') > 0 then Result := 'GFEX';
end;
{ 提交一笔限价单(GFD 当日有效, 任何数量, 立即触发条件)。
  OrderRef 用登录应答的 MaxOrderRef 递增, 不连续会被部分柜台拒单。
  下单请求与查询共用 TApiReq2 形态: (Api, pReq, RequestID)。
  报单回执走 OnRspOrderInsert(受理结果)/OnRtnOrder(订单状态)/OnRtnTrade(成交),
  它们已经接好并转成 [TRADE]/[ORDER] 事件, 这里不用等。 }
function TCtpWinTrader.SendOrder(const AInstrumentID: string; ABuy: Boolean; AOpen: Integer ;
  ALimitPrice: Double; AVolume: Integer): string;
var
  Req: TThostFtdcInputOrderField;
  Fn: TApiReq2;
  Ret: Integer;
  S, DirS, Exch: string;
begin
  Result := '';
  if (FApi = nil) or (not FLoggedIn) then
  begin
    Result := '交易未登录';
    Exit;
  end;
  if (Trim(AInstrumentID) = '') or (AVolume <= 0)
    or (ALimitPrice <= 0) or (ALimitPrice > 1.0E15) then
  begin
    Result := '合约/数量/价格不合法';
    Exit;
  end;
  { ExchangeID 是官方文档的必填字段(SimNow 一直要求): 优先用账本里柜台查询返回的
    真实值; 没查过按品种前缀猜; 还发一笔合约查询把 API 内部的合约缓存补齐 ——
    新版 DLL 会本地校验合约, 缓存里没有的合约报单会被本地直接拦截。 }
  Exch := FBook.InstrumentExchange(Trim(AInstrumentID));
  if Exch = '' then
  begin
    Exch := GuessExchange(Trim(AInstrumentID));
    QueueInstQuery(Trim(AInstrumentID));   // 顺路补查, 1-2 秒后账本/缓存都有了
  end;
  FillChar(Req, SizeOf(Req), 0);
  FBuf(Req.BrokerID,    FBrokerID, SizeOf(Req.BrokerID));
  FBuf(Req.InvestorID,  FUserID,   SizeOf(Req.InvestorID));
  FBuf(Req.UserID,      FUserID,   SizeOf(Req.UserID));
  FBuf(Req.InstrumentID, Trim(AInstrumentID), SizeOf(Req.InstrumentID));
  if Exch <> '' then
    FBuf(Req.ExchangeID,  Exch,      SizeOf(Req.ExchangeID));
  Inc(FMaxOrderRef);
  FBuf(Req.OrderRef, IntToStr(FMaxOrderRef), SizeOf(Req.OrderRef));
  LastOrderRef := IntToStr(FMaxOrderRef);   // 计划引擎: 刚发的单的引用号
  Req.OrderPriceType := '2';              // THOST_FTDC_OPT_LimitPrice 限价单
  if ABuy then
    Req.Direction := '0'                  // THOST_FTDC_DIR_Buy 买
  else
    Req.Direction := '1';                 // THOST_FTDC_DIR_Sell 卖
  case AOpen of
    0: Req.CombOffsetFlag[0] := '0' ;         // THOST_FTDC_OFEN_Open 开仓
    1: Req.CombOffsetFlag[0] := '1';         // THOST_FTDC_OFEN_Close 平仓(上期所平今需 '3')
    3: Req.CombOffsetFlag[0] := '3';         // THOST_FTDC_OFEN_Close 平仓(上期所平今需 '3')
  end;                                       //THOST_FTDC_OF_CloseYesterday; //上期所、能源交易所有平今指令，下平仓指令1和平昨指令4相同

  Req.CombHedgeFlag[0] := '1';            // THOST_FTDC_HF_Speculation 投机
  Req.LimitPrice := ALimitPrice;
  Req.VolumeTotalOriginal := AVolume;
  Req.TimeCondition := '3';               // THOST_FTDC_TC_GFD 3 当日有效  THOST_FTDC_TC_IOC '1'  立即完成，否则撤销
  Req.VolumeCondition := '1';             // THOST_FTDC_VC_AV 任何数量
  Req.ContingentCondition := '1';         // 触发条件：THOST_FTDC_CC_Immediately 立即
  Req.MinVolume := 1;
  Req.ForceCloseReason := '0';            // THOST_FTDC_FCR_NotForceClose  强平原因：非强平
  Req.IsAutoSuspend := 0;
  Req.UserForceClose := 0;
  Fn := TApiReq2(Vt(FApi, FApiIdx.ReqOrderInsert));
  Ret := Fn(FApi, @Req, FReqID);
  Inc(FReqID);
  if Ret <> 0 then
  begin
    case Ret of
      -1: S := '返回 -1(网络连接失败, 前置可能已断开)';
      -2: S := '返回 -2(未处理请求超过许可数)';
      -3: S := '返回 -3(每秒发送请求数超限, 稍后再试)';
      1:  S := '返回 1(客户端本地拦截, 请求未发出): 常见为结算单未确认/'
            + '前置断开未重连/合约不在本地缓存。已自动补发结算确认与合约查询,'
            + ' 稍候重试; ExchangeID=' + Exch;
    else
      S := '返回 ' + IntToStr(Ret) + '(客户端本地拦截)';
    end;
    Result := 'ReqOrderInsert ' + S;
  end
  else
  begin
    if ABuy then DirS := '买' else DirS := '卖';
    case AOpen of
      0: DirS := DirS + '开' ;         // THOST_FTDC_OFEN_Open 开仓
      1: DirS := DirS + '平';         // THOST_FTDC_OFEN_Close 平仓(上期所平今需 '3')
      3: DirS := DirS + '平今';         // THOST_FTDC_OFEN_Close 平仓(上期所平今需 '3')
    end;
    Push('[ORD] 已提交报单 ' + Trim(AInstrumentID) + ' ' + DirS
      + ' ' + IntToStr(AVolume) + '手 @' + NFmt(ALimitPrice, 4)
      + ' OrderRef=' + IntToStr(FMaxOrderRef)
      + ' ExchangeID=' + Exch + '(受理结果看 [TRADE]/[ORDER] 回报)');
  end;
end;
{ 撤单。两种定位方式同时给上, 柜台用哪个都行:
    ① FrontID+SessionID+OrderRef —— 本会话内唯一(正常路径)
    ② ExchangeID+OrderSysID      —— 换会话/重连之后只能靠这个
  两个都填不会冲突; 都没有就一定撤不掉, 直接返回错误而不是白发一笔。 }
function TCtpWinTrader.SendCancelOrder(const AInstrumentID, AOrderRef: string;
  AFrontID, ASessionID: Integer;
  const AExchangeID, AOrderSysID: string): string;
var
  Req: TThostFtdcInputOrderActionField;
  Fn: TApiReq2;
  Ret: Integer;
  Exch: string;
begin
  Result := '';
  if (FApi = nil) or (not FLoggedIn) then
  begin
    Result := '交易未登录';
    Exit;
  end;
  if (Trim(AOrderRef) = '') and (Trim(AOrderSysID) = '') then
  begin
    Result := '没有报单引用/系统号, 无法撤单';
    Exit;
  end;
  FillChar(Req, SizeOf(Req), 0);
  FBuf(Req.BrokerID,   FBrokerID, SizeOf(Req.BrokerID));
  FBuf(Req.InvestorID, FUserID,   SizeOf(Req.InvestorID));
  FBuf(Req.UserID,     FUserID,   SizeOf(Req.UserID));
  if Trim(AOrderRef) <> '' then
    FBuf(Req.OrderRef, Trim(AOrderRef), SizeOf(Req.OrderRef));
  Req.FrontID := AFrontID;
  Req.SessionID := ASessionID;
  if Trim(AOrderSysID) <> '' then
    FBuf(Req.OrderSysID, Trim(AOrderSysID), SizeOf(Req.OrderSysID));
  Exch := Trim(AExchangeID);
  if Exch = '' then
    Exch := FBook.InstrumentExchange(Trim(AInstrumentID));
  if Exch <> '' then
    FBuf(Req.ExchangeID, Exch, SizeOf(Req.ExchangeID));
  if Trim(AInstrumentID) <> '' then
    FBuf(Req.InstrumentID, Trim(AInstrumentID), SizeOf(Req.InstrumentID));
  Req.ActionFlag := '0';                  // THOST_FTDC_AF_Delete 删除(即撤单)
  Fn := TApiReq2(Vt(FApi, FApiIdx.ReqOrderAction));
  Ret := Fn(FApi, @Req, FReqID);
  Inc(FReqID);
  if Ret <> 0 then
  begin
    case Ret of
      -1: Result := 'ReqOrderAction 返回 -1(网络连接失败)';
      -2: Result := 'ReqOrderAction 返回 -2(未处理请求超过许可数)';
      -3: Result := 'ReqOrderAction 返回 -3(每秒请求数超限)';
    else
      Result := 'ReqOrderAction 返回 ' + IntToStr(Ret) + '(客户端本地拦截)';
    end;
    Exit;
  end;
  Push('[订单] 已提交撤单 ' + Trim(AInstrumentID) + ' OrderRef=' + Trim(AOrderRef)
    + ' 系统号=' + Trim(AOrderSysID) + ' (结果看撤单回报)');
end;

procedure TCtpWinTrader.QueueInstQuery(const AInstr: string);
begin
  FLock.Enter;
  try
    if FInstQry.IndexOf(AInstr) < 0 then
    begin
      if FInstQry.Count > 200 then
        FInstQry.Clear;      // 兜底: 正常情况下永远到不了
      FInstQry.Add(AInstr);
    end;
  finally
    FLock.Leave;
  end;
end;
{ 把"待查合约"挪到主线程发出去。
  为什么不在持仓回报里直接 ReqQryInstrument:
  那条回调在 CTP 交易接收线程上, 在里面继续发查询请求, 一旦柜台有流量控制
  (每秒查询数超限)就会连累后面所有回报; 而且有些版本的 API 在回调里重入
  Req 会出现"请求发不出去但也不报错"。放到主线程的 PollEvents 里最稳。

  为什么一次只发一笔: CTP 查询有流控(约 1 笔/秒), 一口气发 8 笔, 后面的
  会被柜台拒绝, 而且应答里不知道是哪笔失败的, 没法补查。改成"发出一笔 →
  等应答(OnRspQryInstrument 里收口)→ 再发下一笔", 失败自动重排回队首,
  最多重试 3 次。持仓合约乘数/保证金率全靠这个查询, 被流控吞掉的话
  保证金和盈亏就永远算不出来。 }
procedure TCtpWinTrader.DrainInstQuery;
var
  Inst: string;
begin
  if (FInstQry = nil) or (not FLoggedIn) then
    Exit;
  FLock.Enter;
  try
    if FInstQrySending <> '' then
      Exit;                       // 上一笔还没收到应答, 等下一轮 PollEvents
    if FInstQry.Count = 0 then
      Exit;
    Inst := FInstQry[0];
    FInstQry.Delete(0);
    FInstQrySending := Inst;
  finally
    FLock.Leave;
  end;
  ReqQryInstrument(Inst);
end;
{ 需要自动订阅的合约入队(回调线程安全: 只动自己的队列, 不碰 CTP API)。
  持仓必须有行情才有"浮动盈亏"—— 柜台查询/成交回报建出的持仓,
  如果用户没手动订阅, 最新价一直是 0, 盈亏就永远显示 0。 }
procedure TCtpWinTrader.QueueAutoSub(const AInstr: string);
begin
  if Trim(AInstr) = '' then
    Exit;
  FLock.Enter;
  try
    if (FAutoSubQ.IndexOf(AInstr) < 0) and (FSubs.IndexOf(AInstr) < 0) then
    begin
      if FAutoSubQ.Count > 100 then
        FAutoSubQ.Clear;          // 兜底, 正常到不了
      FAutoSubQ.Add(AInstr);
    end;
  finally
    FLock.Leave;
  end;
end;
{ 主线程把待订阅的一批发出去。Subscribe 内部会记进 FSubs,
  断线重连后 OnMdRspUserLogin 会按 FSubs 自动重订。 }
procedure TCtpWinTrader.DrainAutoSub;
var
  Tmp: TStringList;
begin
  if FAutoSubQ = nil then
    Exit;
  Tmp := TStringList.Create;
  try
    FLock.Enter;
    try
      if FAutoSubQ.Count = 0 then
        Exit;
      Tmp.Assign(FAutoSubQ);
      FAutoSubQ.Clear;
    finally
      FLock.Leave;
    end;
    Subscribe(Tmp.CommaText);     // 注意: Subscribe 自己会拿锁, 必须在 Leave 之后
  finally
    Tmp.Free;
  end;
end;
procedure TCtpWinTrader.ReportLocalBook;
var
  S: TStringList;
  I: Integer;
begin
  S := TStringList.Create;
  try
    S.Text := FBook.DumpText;
    for I := 0 to S.Count - 1 do
      if Trim(S[I]) <> '' then
        Push(S[I]);
  finally
    S.Free;
  end;
end;
procedure TCtpWinTrader.PostEvent(const S: string);
begin
  Push(S);
end;
procedure TCtpWinTrader.Stop;
begin
  if FMdApi <> nil then
  begin
    TApiVoid(Vt(FMdApi, VT_MdApi_Release))(FMdApi);
    FMdApi := nil;
    FMdLoggedIn := False;
    Push('[MD] 行情 API 已释放');
  end;
  if FApi <> nil then
  begin
    TApiVoid(Vt(FApi, FApiIdx.Release))(FApi);
    FApi := nil;
    FLoggedIn := False;
    Push('[SYS] API 已释放');
  end;
  // 会话结束: 账本里的基准已经过期(下一个交易日/下一个账户完全不同), 必须清掉,
  // 否则下次登录前那段时间会拿旧权益算可用资金。
  FBook.Clear;
  FPosSyncPending := False;
  FLock.Enter;
  try
    FInstQry.Clear;
    FAutoSubQ.Clear;
    FInstQrySending := '';
    FInstQryFails := 0;
  finally
    FLock.Leave;
  end;
end;
function TCtpWinTrader.IsLoggedIn: Boolean;
begin
  Result := FLoggedIn;
end;
function TCtpWinTrader.IsMdLoggedIn: Boolean;
begin
  Result := FMdLoggedIn;
end;
function TCtpWinTrader.GetTradingDay: string;
begin
  Result := FTradingDay;
end;
{ 从 Init() 到现在多少秒。GetTickCount64 单调递增、不受系统时间调整影响,
  比 Now/DateTime 稳。0 表示还没 StartTrading。 }
function TCtpWinTrader.WaitSeconds: Integer;
var
  T: UInt64;
begin
  Result := 0;
  if FInitTick = 0 then
    Exit;
  T := TThread.GetTickCount64;
  if T >= FInitTick then
    Result := Integer((T - FInitTick) div 1000);
end;
{ 连不上前置时, 每 10 秒往日志里推一条进度。
  这条日志的意义: 正常情况下 1 秒内就该 "前置连接成功"。如果一直连不上,
  界面上看起来就像"程序不动了", 但 tmr1 的 [PERF] 还在出 —— 有这条进度,
  就能明确区分"在等网络"和"真的卡死"。 }
procedure TCtpWinTrader.WaitNote;
var
  S: Integer;
begin
  if (FApi = nil) or FConnected or (FInitTick = 0) then
    Exit;
  S := WaitSeconds;
  if S < 10 then
    Exit;
  if S - FLastWaitNote < 10 then     // 同一秒数不重复记, 保证 10 秒才一条
    Exit;
  FLastWaitNote := S;
  Push('[SYS] 仍在等待前置连接: 已 ' + IntToStr(S) + ' 秒'
    + ' (DLL 在重试 TCP 连接, 属于网络/前置侧; 程序本身没卡住)');
end;
{ ============ 回调处理(输出与安卓 Java 桥同文本) ============ }
procedure TCtpWinTrader.OnFrontConnected;
begin
  FConnected := True;
  // 带上耗时: 正常 1 秒内; 上百秒说明前置/链路拥塞(openctp 7x24 测试环境高峰期很常见)
  Push('[SYS] 前置连接成功 (Init 起等了 ' + IntToStr(WaitSeconds) + ' 秒)');
  if not (FWantLogin and (FApi <> nil)) then
    Exit;
  // 国密前置(sm*://)才用 ReqUserLoginSM; 普通前置直接用 ReqUserLogin,
  // 否则 ReqUserLoginSM 必然返回 -5(非商密前置)。
  if (FFronts.Count > 0) and (not IsSmFront(FFronts[0])) then
  begin
    Push('[SYS] 前置 ' + FFronts[0] + ' 非国密地址格式, 使用普通登录');
    // 券商开了"客户端认证"时必须先 ReqAuthenticate, 否则登录回 ErrorID=64。
    // 与安卓 Java 桥一致: 填了 AuthCode 就先认证, 认证通过回调里再登录。
    if Trim(FAuthCode) <> '' then
    begin
      FAuthThenSM := False;
      SendAuthenticate;
    end
    else
      SendLogin;
  end
  else
  begin
    if not FSmTrade then
      Push('[SYS] 警告: 当前加载的是普通版交易DLL(se), 无国密登录接口,'
        + ' 连接国密前置(smk://等)可能握手失败, 将尝试普通登录');
    FAuthThenSM := True;
    SendLoginSM;
  end;
end;
procedure TCtpWinTrader.OnFrontDisconnected(Reason: Integer);
begin
  FLoggedIn := False;
  FConnected := False;
  FInitTick := TThread.GetTickCount64;     // 断开后重新计时, 重连的等待时长同样能看出来
  FLastWaitNote := 0;
  FTradingDay := '';
  FAuthRetried := False;   // 重连后允许再补一次终端认证
  Push('[SYS] 前置连接断开, 原因=0x' + IntToHex(Reason, 4));
end;
procedure TCtpWinTrader.OnRspAuthenticate(pRspInfo: PThostFtdcRspInfoField);
begin
  if (pRspInfo = nil) or (pRspInfo^.ErrorID = 0) then
  begin
    if FAppID <> '' then
      Push('[SYS] 终端认证成功 AppID=' + FAppID)
    else
      Push('[SYS] 终端认证成功');
    // 认证通过 -> 立刻登录(这条链是 CTP 规定的顺序: 认证成功后才能登录)
    if FWantLogin and (FApi <> nil) then
    begin
      if FAuthThenSM then
        SendLoginSM
      else
        SendLogin;
    end;
  end
  else
    Push('[SYS] 终端认证失败 ErrorID=' + IntToStr(pRspInfo^.ErrorID)
      + ' Msg=' + CStr(pRspInfo^.ErrorMsg, SizeOf(pRspInfo^.ErrorMsg)));
end;
procedure TCtpWinTrader.OnRspUserLogin(pRspUserLogin: PThostFtdcRspUserLoginField;
  pRspInfo: PThostFtdcRspInfoField);
begin
  if (pRspInfo = nil) or (pRspInfo^.ErrorID = 0) then
  begin
    FLoggedIn := True;
    if pRspUserLogin <> nil then
    begin
      FTradingDay := CStr(pRspUserLogin^.TradingDay, SizeOf(pRspUserLogin^.TradingDay));
      { 报单引用起点: 柜台返回当前会话可用的最大 OrderRef, 之后每发一单 +1。
        不用它会被 CTP 以"OrderRef 不连续"拒绝(部分柜台)。 }
      FMaxOrderRef := StrToInt64Def(
        Trim(CStr(pRspUserLogin^.MaxOrderRef, SizeOf(pRspUserLogin^.MaxOrderRef))), 0);
      FOrderRefN := 0;
      Push('[SYS] 登录成功 交易日=' + FTradingDay
        + ' FrontID=' + IntToStr(pRspUserLogin^.FrontID)
        + ' SessionID=' + IntToStr(pRspUserLogin^.SessionID)
        + ' MaxOrderRef=' + CStr(pRspUserLogin^.MaxOrderRef, SizeOf(pRspUserLogin^.MaxOrderRef))
        + ' 系统=' + CStr(pRspUserLogin^.SystemName, SizeOf(pRspUserLogin^.SystemName)));
    end
    else
      Push('[SYS] 登录成功');
    { 账本基准: 登录(含断线自动重连)后立刻查一次资金 + 持仓。
      这两条查询是整个本地账本唯一的"真值来源", 之后所有增量(成交/报单/行情)都在
      它们之上累加。重连后同样要重查 —— 断线期间柜台可能已经成交过。
      在 OnRspUserLogin 里直接发 Req 是 CTP 的标准用法(官方 demo 也在这里发
      结算确认), 不会死锁: Req* 只是把请求塞进发送队列, 立即返回。 }
    FBook.EnsureTradingDay(FTradingDay);
    { 结算单确认: 登录后必须先做这个才允许下单 —— SimNow 尤其严格, 不确认直接拒单。
      重复确认无害(柜台返回"已确认过"); 断线重连后同样要发。官方 demo 就在这里发。 }
    SendSettlementConfirm;
    // 账本基准查询: 资金 + 持仓。CTP 流控"每秒 1 笔", 两笔连发第二笔必被拒
    // (返回非0, 柜台不回调, 界面上就是"持仓查询没反应") —— 被拒的登记进
    // 补发队列, 由界面定时器的 PumpQueries 在 ~1.5 秒后错峰重发。
    if ReqQryTradingAccount <> 0 then
      ScheduleQryAccount(1100);
    if ReqQryInvestorPosition <> 0 then
      ScheduleQryPosition(1600);
  end
  else
  begin
    Push('[SYS] 登录失败 ErrorID=' + IntToStr(pRspInfo^.ErrorID)
      + ' Msg=' + CStr(pRspInfo^.ErrorMsg, SizeOf(pRspInfo^.ErrorMsg)));
    // 64 = CTP:客户端未认证 —— 补做终端认证, 认证成功后自动重发登录(只补一次)
    if (pRspInfo^.ErrorID = 64) and (not FAuthRetried) then
    begin
      FAuthRetried := True;
      FAuthThenSM := False;
      Push('[SYS] 该前置要求客户端认证, 补发 ReqAuthenticate 后重新登录'
        + ' (AppID=' + FAppID + ' AuthCode长度=' + IntToStr(Length(FAuthCode)) + ')');
      if Trim(FAuthCode) = '' then
        Push('[SYS] 注意: AuthCode 为空! 请在配置里填写券商给的授权码')
      else
        SendAuthenticate;
    end;
  end;
end;
procedure TCtpWinTrader.OnRspError(pRspInfo: PThostFtdcRspInfoField);
begin
  if pRspInfo = nil then
    Exit;
  Push('[SYS] 错误回报 ErrorID=' + IntToStr(pRspInfo^.ErrorID)
    + ' Msg=' + CStr(pRspInfo^.ErrorMsg, SizeOf(pRspInfo^.ErrorMsg)));
  // 4040 = API_FRONT_SHAKE_HAND_ERR: 握手报文解不开, 常见三类原因
  if pRspInfo^.ErrorID = 4040 then
    Push('[SYS] 4040 排查: ①行情前置地址/端口填成了交易前置(或反过来) '
      + '②该前置是国密前置, 需用商密版 API ③API 与前置版本不匹配(前置太旧)');
end;
procedure TCtpWinTrader.OnRspQryTradingAccount(pAccount: PThostFtdcTradingAccountField;
  pRspInfo: PThostFtdcRspInfoField; bIsLast: Boolean);
begin
  if pAccount <> nil then
  begin
    // 柜台值 = 账本基准。之后所有成交/行情增量都在这个基准上累加。
    FBook.ApplyBrokerAccount(pAccount);
    Push('[ACCT] 账户=' + CStr(pAccount^.AccountID, SizeOf(pAccount^.AccountID))
      + ' 可用=' + F2(pAccount^.Available)
      + ' 权益=' + F2(pAccount^.Balance)
      + ' 占用保证金=' + F2(pAccount^.CurrMargin)
      + ' 冻结保证金=' + F2(pAccount^.FrozenMargin)
      + ' 手续费=' + F2(pAccount^.Commission)
      + ' 平仓盈亏=' + F2(pAccount^.CloseProfit)
      + ' 持仓盈亏=' + F2(pAccount^.PositionProfit)
      + ' 风险度≈' + F2(pAccount^.CurrMargin * 100.0 / pAccount^.Balance) + '%');
  end;
  if bIsLast then
  begin
    Push('[ACCT] --- 资金查询结束 ---');
    Push(FBook.SummaryText);
  end;
end;
procedure TCtpWinTrader.OnRspQryInvestorPosition(
  pPosition: PThostFtdcInvestorPositionField;
  pRspInfo: PThostFtdcRspInfoField; bIsLast: Boolean);
var
  Dir: string;
  Instr: string;

  { 分步定位用的兜底: 每一步单独接住并打标签, 下次再出异常日志直接指认到行。
    正常情况这些 except 永远不触发。 }
  procedure Step(const AName: string; AProc: TProc);
  begin
    try
      AProc;
    except
      on E: Exception do
        Push('[SYS] [定位] 持仓回报步骤<' + AName + '> 异常 '
          + E.ClassName + ': ' + E.Message);
    end;
  end;

begin
  if pPosition <> nil then
  begin
    // 第一条件: 这一趟查询的第一条回报 -> 开新一轮同步(见 EndPositionSync)
    if FPosSyncPending then
    begin
      FPosSyncPending := False;
      Step('BeginPositionSync', procedure begin FBook.BeginPositionSync; end);
    end;
    Instr := CStr(pPosition^.InstrumentID, SizeOf(pPosition^.InstrumentID));
    Step('ApplyBrokerPosition(' + Instr + ')', procedure begin
      FBook.ApplyBrokerPosition(pPosition);
    end);
    if Instr <> '' then
    begin
      Step('QueueInstQuery(' + Instr + ')', procedure begin
        QueueInstQuery(Instr);   // 顺手把这个合约的乘数/保证金率查回来
      end);
      Step('QueueAutoSub(' + Instr + ')', procedure begin
        QueueAutoSub(Instr);     // 有持仓就得有行情, 不然浮动盈亏一直是 0
      end);
    end;

    if pPosition^.PosiDirection = AnsiChar('2') then   // THOST_FTDC_PD_Long
      Dir := '多'
    else if pPosition^.PosiDirection = AnsiChar('3') then // THOST_FTDC_PD_Short
      Dir := '空'
    else
      Dir := '净';
    Push('[POS] 合约=' + Instr
      + ' 方向=' + Dir
      + ' 今仓=' + IntToStr(pPosition^.TodayPosition)
      + ' 昨仓=' + IntToStr(pPosition^.YdPosition)
      + ' 总持仓=' + IntToStr(pPosition^.Position)
      + ' PositionDate=' + AnsiChar(pPosition^.PositionDate)
      + ' TradingDay=' + CStr(pPosition^.TradingDay, SizeOf(pPosition^.TradingDay))
      + ' 开仓成本=' + F2(pPosition^.PositionCost)
      + ' 占用保证金=' + F2(pPosition^.UseMargin)
      + ' 持仓盈亏=' + F2(pPosition^.PositionProfit));
  end;
  if bIsLast then
  begin
    // 查询失败时绝不能收口: 否则这一趟"一条都没看到"会被当成"全部零持仓", 把账本清空
    if (pRspInfo = nil) or (pRspInfo^.ErrorID = 0) then
      Step('EndPositionSync', procedure begin FBook.EndPositionSync; end)
    else
      Push('[POS] 持仓查询失败 ErrorID=' + IntToStr(pRspInfo^.ErrorID)
        + ' Msg=' + CStr(pRspInfo^.ErrorMsg, SizeOf(pRspInfo^.ErrorMsg)));
    Push('[POS] --- 持仓查询结束 ---');
    Step('SummaryText', procedure begin Push(FBook.SummaryText); end);
  end;
end;
procedure TCtpWinTrader.OnRspQryInstrument(pInstrument: PThostFtdcInstrumentField;
  pRspInfo: PThostFtdcRspInfoField; bIsLast: Boolean);
var
  Retry: string;
  Failed: Boolean;
begin
  Failed := (pRspInfo <> nil) and (pRspInfo^.ErrorID <> 0);
  // 查询收口: 无论成败, 允许发下一笔; 失败则把合约重试(排回队列, 上限 3 次)
  FLock.Enter;
  try
    if Failed then
    begin
      Inc(FInstQryFails);
      if (FInstQrySending <> '') and (FInstQryFails <= 3)
         and (FInstQry.IndexOf(FInstQrySending) < 0) then
        Retry := FInstQrySending;
    end
    else
      FInstQryFails := 0;
    FInstQrySending := '';
  finally
    FLock.Leave;
  end;
  if Failed then
  begin
    if Retry <> '' then
      QueueInstQuery(Retry);      // QueueInstQuery 自己拿锁, 必须在 Leave 之后调
    Push('[SYS] 合约查询失败(将重试, 上限3次) ErrorID=' + IntToStr(pRspInfo^.ErrorID)
      + ' Msg=' + CStr(pRspInfo^.ErrorMsg, SizeOf(pRspInfo^.ErrorMsg)));
    Exit;
  end;
  if pInstrument <> nil then
    FBook.ApplyInstrument(pInstrument);
end;
procedure TCtpWinTrader.OnRtnOrder(pOrder: PThostFtdcOrderField);
var
  S, Instr: string;
begin
  S := FBook.ApplyOrder(pOrder);
  if S <> '' then
    Push(S);
  // 订单/成交回报也会在账本里建出持仓(登录时空仓、之后下单的场景),
  // 这条路径原来不查乘数也不订行情, 结果就是第一列没合约名、保证金/盈亏全 0
  if pOrder <> nil then
  begin
    Instr := CStr(pOrder^.InstrumentID, SizeOf(pOrder^.InstrumentID));
    if Instr <> '' then
      QueueInstQuery(Instr);
  end;
end;
procedure TCtpWinTrader.OnRtnTrade(pTrade: PThostFtdcTradeField);
var
  S, Instr: string;
begin
  S := FBook.ApplyTrade(pTrade);
  if S <> '' then
  begin
    Push(S);
    Push(FBook.SummaryText);   // 每笔成交后把权益/可用再报一条, 界面上就是"实时资金"
  end;
  if pTrade <> nil then
  begin
    Instr := CStr(pTrade^.InstrumentID, SizeOf(pTrade^.InstrumentID));
    if Instr <> '' then
    begin
      QueueInstQuery(Instr);
      QueueAutoSub(Instr);     // 成交出来的持仓, 自动订行情让浮动盈亏动起来
    end;
  end;
end;
procedure TCtpWinTrader.OnRspOrderInsert(pInput: PThostFtdcInputOrderField;
  pRspInfo: PThostFtdcRspInfoField);
begin
  if (pRspInfo <> nil) and (pRspInfo^.ErrorID <> 0) then
    Push('[订单] 报单被拒 ErrorID=' + IntToStr(pRspInfo^.ErrorID)
      + ' Msg=' + CStr(pRspInfo^.ErrorMsg, SizeOf(pRspInfo^.ErrorMsg)));
end;
procedure TCtpWinTrader.OnErrRtnOrderInsert(pInput: PThostFtdcInputOrderField;
  pRspInfo: PThostFtdcRspInfoField);
var
  ErrID: Integer;
  Msg: string;
begin
  if pRspInfo <> nil then
  begin
    ErrID := pRspInfo^.ErrorID;
    Msg := CStr(pRspInfo^.ErrorMsg, SizeOf(pRspInfo^.ErrorMsg));
  end
  else
  begin
    ErrID := 0;
    Msg := '';
  end;
  // 交易所拒单: 这笔委托根本不会进队列, 冻结要立刻释放。
  // (真正释放冻结走的是随后那条 OnRtnOrder(状态=已撤/未成交不在队列), 这里只留痕)
  if pInput <> nil then
    Push('[订单] 交易所拒单 合约=' + CStr(pInput^.InstrumentID, SizeOf(pInput^.InstrumentID))
      + ' 报单引用=' + CStr(pInput^.OrderRef, SizeOf(pInput^.OrderRef))
      + ' ErrorID=' + IntToStr(ErrID) + ' Msg=' + Msg)
  else if ErrID <> 0 then
    Push('[订单] 报单错误(无报单内容) ErrorID=' + IntToStr(ErrID) + ' Msg=' + Msg);
end;
{ 撤单回报(柜台受理结果)。成功时 ErrorID=0, 随后的 [订单] 回报会把状态改成
  "撤单"(53); 失败(最常见: 单子已成交/已被撤, ErrorID=25 等)只推一行日志。 }
procedure TCtpWinTrader.OnRspOrderAction(pInput: PThostFtdcInputOrderActionField;
  pRspInfo: PThostFtdcRspInfoField);
var
  ErrID: Integer;
  Msg, RefS: string;
begin
  if pRspInfo <> nil then
  begin
    ErrID := pRspInfo^.ErrorID;
    Msg := CStr(pRspInfo^.ErrorMsg, SizeOf(pRspInfo^.ErrorMsg));
  end
  else
  begin
    ErrID := 0;
    Msg := '';
  end;
  if pInput <> nil then
    RefS := CStr(pInput^.OrderRef, SizeOf(pInput^.OrderRef))
  else
    RefS := '';
  if ErrID <> 0 then
    Push('[订单] 撤单被拒 OrderRef=' + RefS + ' ErrorID=' + IntToStr(ErrID) + ' Msg=' + Msg)
  else
    Push('[订单] 撤单已受理 OrderRef=' + RefS);
end;

procedure TCtpWinTrader.OnMdFrontConnected;
var
  T: UInt64;
begin
  if FMdInitTick = 0 then
    Push('[MD] 行情前置连接成功')
  else
  begin
    T := TThread.GetTickCount64;
    if T >= FMdInitTick then
      Push('[MD] 行情前置连接成功 (Init 起等了 ' + IntToStr(Integer((T - FMdInitTick) div 1000)) + ' 秒)')
    else
      Push('[MD] 行情前置连接成功');
  end;
  if FWantMd and (FMdApi <> nil) then
    SendMdLogin;
end;
procedure TCtpWinTrader.OnMdFrontDisconnected(Reason: Integer);
begin
  FMdLoggedIn := False;
  Push('[MD] 行情前置连接断开, 原因=0x' + IntToHex(Reason, 4));
end;
procedure TCtpWinTrader.OnMdRspUserLogin(pRspInfo: PThostFtdcRspInfoField);
var
  Snap: TStringList;
begin
  if (pRspInfo = nil) or (pRspInfo^.ErrorID = 0) then
  begin
    FMdLoggedIn := True;
    Push('[MD] 行情登录成功');
    // FSubs 是"主线程改(订阅/退订) + 本回调(DLL 线程)读"的共享列表。
    // 直接 DoSubscribeList(FSubs) 时, 用户点订阅的瞬间会与本回调并发修改同一个
    // TStringList 的内部数组 → 堆被踩坏 → 几分钟后在任意位置崩(且不产生日志)。
    // 先在锁内拷一份快照, 再拿快照去订阅。
    Snap := TStringList.Create;
    try
      FLock.Enter;
      try
        Snap.Assign(FSubs);
      finally
        FLock.Leave;
      end;
      if Snap.Count > 0 then
        DoSubscribeList(Snap, True);   // 登录成功自动重订
    finally
      Snap.Free;
    end;
  end
  else
    Push('[MD] 行情登录失败 ErrorID=' + IntToStr(pRspInfo^.ErrorID)
      + ' Msg=' + CStr(pRspInfo^.ErrorMsg, SizeOf(pRspInfo^.ErrorMsg)));
end;
procedure TCtpWinTrader.OnMdRspSub(pSpecificInstrument: PThostFtdcSpecificInstrumentField;
  pRspInfo: PThostFtdcRspInfoField);
begin
  if (pRspInfo <> nil) and (pRspInfo^.ErrorID <> 0) then
    Push('[MD] 订阅回报错误 ErrorID=' + IntToStr(pRspInfo^.ErrorID)
      + ' Msg=' + CStr(pRspInfo^.ErrorMsg, SizeOf(pRspInfo^.ErrorMsg)));
end;
procedure TCtpWinTrader.DispatchTick(AData: PThostFtdcDepthMarketDataField);
var
  T0: UInt64;
begin
  { 把一笔行情交给用户策略。

    这里就在 CTP 的行情接收线程上同步跑完 —— 不开线程、不 Synchronize。
    旧写法是每笔 TThread.CreateAnonymousThread(... Synchronize ...).Start,
    换来三个问题:
      ① 每秒几百笔 = 每秒创建几百个线程(每个默认预留 1MB 栈),
         创建/销毁/唤醒的代价比"算一遍策略"高两个数量级;
      ② 所有 tick 共用同一块 FpData, 行情线程写下一笔时策略可能正在读上一笔,
         策略拿到的是重复值或撕成两半的数据;
      ③ 关窗时若还有排队中的 Synchronize, 主线程要等它们跑完, 进程卡在退出。
    改成同步调用后: 一笔也不丢、顺序天然正确、零线程开销。

    代价(必须让策略作者知道, 已写进 MainFmxU.GetOnRecDepthMarketData 的注释):
      · AData 指向 API 的内部缓冲, 回调返回后就失效 —— 策略里可以随便读,
        但绝不能把这个指针存下来, 要留就自己整个拷走;
      · 绝对不能碰界面(那是另一个线程), 要显示就存字段由 tmr1 读, 或调
        uCtpBook 的 LatestTick / FCtpWin.PostEvent(线程安全);
      · 策略必须快: 它跑在行情线程上, 慢 1ms 就是所有合约的行情一起延迟 1ms。 }
  if not Assigned(FOnRecDepthMarketData) then Exit;


  T0 := TThread.GetTickCount64;
  try
    FOnRecDepthMarketData(AData);
  except
    on E: Exception do
    begin
      // 策略里的异常绝不能穿过 SPI 边界: 那等于把 CTP 的行情线程带走,
      // 表现就是"行情突然全停了, 而且再也回不来"。这里吞掉并记一次。
      Inc(FOnTickErrCount);
      if FOnTickErrCount <= 5 then
        Push('[MD] 策略回调异常(第' + IntToStr(FOnTickErrCount) + '次) '
          + E.ClassName + ': ' + E.Message);
    end;
  end;

  { 耗时监控: 每 2000 笔结算一次。策略正常应是几微秒级, 2000 笔连 1ms 都用不到;
    一旦平均超过 0.5ms, 说明策略里有慢操作(循环字符串拼接、查数据库、发网络、
    OutputDebugString 之类), 必须挪到自己的线程去。 }
  Inc(FTickStatN);
  FTickStatMs := FTickStatMs + (TThread.GetTickCount64 - T0);
  if FTickStatN >= 2000 then
  begin
    if FTickStatMs * 2 > UInt64(FTickStatN) then
      Push('[MD] 策略回调偏慢: 最近 ' + IntToStr(FTickStatN) + ' 笔共 '
        + IntToStr(FTickStatMs) + 'ms(平均 ' + IntToStr(FTickStatMs * 1000 div UInt64(FTickStatN))
        + 'us), 会拖住行情线程, 重活请挪到自己的线程');
    FTickStatN := 0;
    FTickStatMs := 0;
  end;
end;
procedure TCtpWinTrader.OnRtnDepthMarketData(pData: PThostFtdcDepthMarketDataField);
var
  // 512 字符: 4(前缀) + 81(合约) + 16 个字段各约 20 字符, 余量充足
  B: array[0..511] of Char;
  P: Integer;
  S: string;
  { 把一段文本原样写进缓冲(只用于 '|' 分隔符和 'MDQ|' 前缀这类字面量) }
  procedure Lit(const T: string);
  var
    I: Integer;
  begin
    for I := 1 to Length(T) do
    begin
      B[P] := T[I];
      Inc(P);
    end;
  end;
begin
  if pData = nil then
    Exit;

  { 顺序很重要:
      ① 账本(纯算术, 含"最新行情快照"的写入)
      ② 用户策略(同步, 用同一个 pData)
      ③ MDQ 文本事件(给界面表格)
    策略放在 ① 之后, 是因为策略经常要读账本里的持仓/可用资金; 放在 ③ 之前,
    是因为拼字符串是这里最贵的一步, 让策略先拿到数据。 }
  try
    FBook.UpdateTick(pData);
  except
    on E: Exception do
      Push('[账本] 行情更新异常 ' + E.ClassName + ': ' + E.Message);
  end;

  DispatchTick(pData);

  { 与安卓 CtpBridge 完全同格式(一字段都不能动, HandleEvent 按 '|' 拆 17 段):
    MDQ|合约|最新|昨结|开|高|低|量|买1价|买1量|卖1价|卖1量|持仓|涨停|跌停|时间|毫秒
    性能说明: 本过程在 CTP 的接收线程上每秒跑几百次。原来的写法是十几个
    '+' 拼接, 每段一次堆分配(CStr 还要 SetString+Trim 两次), 一笔行情十几次
    GetMem/FreeMem; 现在全部直接写进栈上的 B, 整行只在最后 SetLength 一次 ——
    这也是"行情滞后"的一部分来源(分配越多, DLL 线程在内存管理器锁上排队越久)。 }
  P := 0;
  Lit('MDQ|');
  if NAsciiTo(B, P, pData^.InstrumentID, SizeOf(pData^.InstrumentID)) then
  begin
    Lit('|');  NFmtTo(B, P, pData^.LastPrice,          4, True, False);
    Lit('|');  NFmtTo(B, P, pData^.PreSettlementPrice, 4, True, False);
    Lit('|');  NFmtTo(B, P, pData^.OpenPrice,          4, True, False);
    Lit('|');  NFmtTo(B, P, pData^.HighestPrice,       4, True, False);
    Lit('|');  NFmtTo(B, P, pData^.LowestPrice,        4, True, False);
    Lit('|');  NIntTo(B, P, pData^.Volume);
    Lit('|');  NFmtTo(B, P, pData^.BidPrice1, 4, True, False);
    Lit('|');  NIntTo(B, P, pData^.BidVolume1);
    Lit('|');  NFmtTo(B, P, pData^.AskPrice1, 4, True, False);
    Lit('|');  NIntTo(B, P, pData^.AskVolume1);
    Lit('|');  NFmtTo(B, P, pData^.OpenInterest, 4, True, False);
    Lit('|');  NFmtTo(B, P, pData^.UpperLimitPrice, 4, True, False);
    Lit('|');  NFmtTo(B, P, pData^.LowerLimitPrice, 4, True, False);
    Lit('|');
    if NAsciiTo(B, P, pData^.UpdateTime, SizeOf(pData^.UpdateTime)) then
    begin
      Lit('|');  NIntTo(B, P, pData^.UpdateMillisec);
      SetLength(S, P);
      if P > 0 then
        Move(B[0], S[1], P * SizeOf(Char));
      Push(S);
      Exit;
    end;
  end;
  // 走到这说明合约名/时间里带非 ASCII 字节(GBK 中文等): 整体回退到通用拼法,
  // 走系统区域转换保证中文不乱码。正常期货合约全是 ASCII, 不会走到这里。
  S := 'MDQ|' + CStr(pData^.InstrumentID, SizeOf(pData^.InstrumentID))
    + '|' + FPx(pData^.LastPrice)
    + '|' + FPx(pData^.PreSettlementPrice)
    + '|' + FPx(pData^.OpenPrice)
    + '|' + FPx(pData^.HighestPrice)
    + '|' + FPx(pData^.LowestPrice)
    + '|' + IntToStr(pData^.Volume)
    + '|' + FPx(pData^.BidPrice1) + '|' + IntToStr(pData^.BidVolume1)
    + '|' + FPx(pData^.AskPrice1) + '|' + IntToStr(pData^.AskVolume1)
    + '|' + FPx(pData^.OpenInterest)
    + '|' + FPx(pData^.UpperLimitPrice)
    + '|' + FPx(pData^.LowerLimitPrice)
    + '|' + CStr(pData^.UpdateTime, SizeOf(pData^.UpdateTime))
    + '|' + IntToStr(pData^.UpdateMillisec)
    + '|' + CStr(pData^.InstrumentID, SizeOf(pData^.InstrumentID));
  Push(S);
end;
function TCtpWinTrader.SendMdLogin: Integer;
var
  Req: TThostFtdcReqUserLoginField;
  Fn: TApiReq2;
begin
  FillChar(Req, SizeOf(Req), 0);
  FBuf(Req.BrokerID, FBrokerID, SizeOf(Req.BrokerID));
  FBuf(Req.UserID, FUserID, SizeOf(Req.UserID));
  FBuf(Req.Password, FPassword, SizeOf(Req.Password));
  FBuf(Req.UserProductInfo, FProductInfo, SizeOf(Req.UserProductInfo));
  Fn := TApiReq2(Vt(FMdApi, VT_MdApi_ReqUserLogin));
  Result := Fn(FMdApi, @Req, FReqID);
  Inc(FReqID);
  if Result <> 0 then
    Push('[MD] 行情登录请求调用失败, 返回值=' + IntToStr(Result));
end;
end.
