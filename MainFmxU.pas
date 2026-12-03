unit MainFmxU;
interface
uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,system.IOUtils ,
  System.Generics.Collections,   // TList<TOrdRow>: 订单表格的数据源
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.TabControl, FMX.DialogService, FMX.DialogService.Async,
  FMX.Controls.Presentation, FMX.StdCtrls,System.Permissions, ShareVarUnit, MyShareProcedure,
  {$IFDEF ANDROID}
  Androidapi.Jni,Androidapi.JNIBridge, Androidapi.Helpers, Androidapi.JNI.JavaTypes,Androidapi.JNI.CtpBridge,FMX.Platform.Android,
  {$ENDIF}
  FMX.Memo.Types, FMX.ScrollBox, FMX.Memo, FMX.Layouts, FMX.Edit, FMX.ListBox,
  FMX.ListView.Types, FMX.ListView.Appearances, FMX.ListView.Adapters.Base, CtpWinApi,
  FMX.ListView, FMX.Objects, uNumFmt, FMX.Grid, FMX.Grid.Style,
  FireDAC.Stan.Intf, FireDAC.Stan.Option,
  {$IFDEF MSWINDOWS} CtpWinTrader, Winapi.PsAPI, uCrashGuard, uCtpBook, uStockMd,
    winapi.Messages,winapi.Windows, {$ENDIF}
  // TGetMDMsgThread 已停用(每笔行情开一个线程的老实现), 单元文件保留备查, 不再引入
  System.Diagnostics, System.Rtti,   // System.Rtti: Delphi 12 的 OnDrawColumnCell 带 TValue 参数
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.SQLite,
  FireDAC.Phys.SQLiteDef, FireDAC.Stan.ExprFuncs,
  FireDAC.Phys.SQLiteWrapper.Stat, FireDAC.FMXUI.Wait, FireDAC.Stan.Param,
  FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet
  ,u_Toast                          // 双端: 安卓走系统原生 Toast, 桌面转给 u_ToastWin 自绘
  {$IFDEF MSWINDOWS},u_ToastWin{$ENDIF}
  ,FireDAC.Comp.Client;
type
  { 下单面板取价的统一载体: Windows 来自本地账本(CtpWinTrader.Book.LatestTick),
    安卓来自 MDQ 事件缓存(FLastMq)。后面的刷新/穿越判定/下单只认这个记录,
    这样同一套逻辑两端都能用, 不必写两份。 }
  TOrdQuote = record
    Valid: Boolean;        // 至少有过一笔有效行情(Last > 0)
    Last: Double;          // 最新价
    Ask1, Bid1: Double;    // 卖一/买一(下单用对手价)
    AskVol, BidVol: Integer;
    HasDepth: Boolean;   // 新增：盘口有效(买一卖一都有价)。收盘/非交易时段为 False
    Vol: Int64;          // 由 Integer 改为 Int64：当日累计成交量
  end;

  { 订单表格的一行 = 一笔委托。两端来源不同:
      Windows —— 本地账本快照(TCtpBook.SnapshotOrders), 字段最全;
      安卓    —— Java 桥推上来的 [ORDER]/[TRADE] 文本事件。
    两边都归一成这个结构, 表格绘制与撤单只看它, 不再分平台。
    状态用 CTP 原始字符码(Ord('0')..Ord('5'), Ord('a')..Ord('d'))存,
    显示时再翻成中文, 免得两处各写一套判断。 }
  TOrdRow = record
    Key: string;          // 唯一键: 'S'+系统号 或 'R'+Front.Session.Ref
    Ref: string;          // 报单引用(OrderRef), 本会话内 + Front/Session 唯一
    SysID: string;        // 交易所系统号(报单被接受后才有)
    FrontID: Integer;
    SessionID: Integer;
    Inst: string;
    Dir: Char;            // '0' 买 / '1' 卖
    Off: Char;            // '0' 开 / '1' 平 / '3' 平今 / '4' 平昨
    Volume: Integer;      // 委托手数
    Traded: Integer;      // 已成交手数
    Price: Double;        // 委托价
    FillVol: Integer;     // 累计成交手数(自己加的, 算均价用)
    FillAmt: Double;      // 累计成交金额 Σ(价×量)
    Status: Integer;      // CTP 订单状态码
    Time: string;         // 报单时间 HH:MM:SS
    Seq: Integer;         // 到达顺序(大的更新, 新单插在最上面)
  end;

  { 计划策略表的一行, 对应 OrderPlanLST 表的一条记录。
    前 12 个字段与表列一一对应(全库保存); "运行时"之后的是引擎工作状态, 不存库。
    生命周期: 未完成(等待触发/追踪订单) -> 完成(成交) / 失败(超过重复次数或发单无回报)。 }
  TPlanRow = record
    Id: Integer;          // 数据库 id = 策略编号(grdPlan 第 0 列)
    AccName  :string;     // 账户名称
    OrderIns: string;     // 下单合约
    UnderIns: string;     // 标的合约(空则用下单合约自身判穿越)
    Trigger: string;      // '上穿' / '下穿'
    TrigPrice: Double;    // 触发价格
    IsBuy: Integer;       // 0 买 / 1 卖(约定同 APP_PARAMS 表: 0=买)
    IsOpen: Integer;      // 0 开 / 1 平(0=开)
    CancelSec: Integer;   // 下单后几秒未成交就撤单
    MaxRetry: Integer;    // 撤单重新下单最大次数
    IsOvered: string;     // '未完成' / '完成' / '失败' /等待触发  追踪订单
    Volume: Integer;      // 委托手数(重下时改为剩余手数)
    RunState: string;     // 启停状态: '启动中' / '暂停'(暂停的计划引擎不判定不下单)
    // ---- 运行时(不存库) ----
    State: Integer;       // 0 等待触发/追价  1 已发单待回报(安卓)  2 追踪订单中
    Retry: Integer;       // 已重下次数(发单失败与撤单重下都算)
    Traded: Integer;      // 本计划订单已成交手数(追踪中从订单行同步)
    Ref: string;          // 当前订单的报单引用
    SysID: string;        // 当前订单的交易所系统号
    FrontID: Integer;     // 回报里学到的前置/会话号(撤单要用)
    SessionID: Integer;
    SendTime: TDateTime;  // 最近一次发单时刻(超时撤单/冷却都按它算)
    CancelT: TDateTime;   // 最近一次撤单请求时刻(3 秒防连发)
    PrevPx: Double;       // 上一次标的最新价(穿越判定, <=0 表示还没观测过)
    Trigged: Boolean;     // 是否已经触发过(触发后进入追价模式, 3 秒一次)
  end;
type
  TMainFmx = class(TForm)
    tmr1: TTimer;
    tbc1: TTabControl;
    tbtmLogin: TTabItem;
    tbtmTrade: TTabItem;
    tbtmReq: TTabItem;
    tbtmIni: TTabItem;
    mmo1: TMemo;
    btnqryTradingAccount: TButton;
    btnqryInvestorPosition: TButton;
    lyt1: TLayout;
    lyt41: TLayout;
    edtusername: TEdit;
    lbl111: TLabel;
    lyt42: TLayout;
    edtpassword: TEdit;
    lbl112: TLabel;
    lyt431: TLayout;
    edtAuthCode: TEdit;
    lbl1131: TLabel;
    lyt44: TLayout;
    edtBrokerID: TEdit;
    lbl114: TLabel;
    lyt2: TLayout;
    lyt4: TLayout;
    edtProduct: TEdit;
    lbl11: TLabel;
    lyt43: TLayout;
    edtAppID: TEdit;
    lbl113: TLabel;
    lyt3: TLayout;
    lstTDFront: TListBox;
    lyt441: TLayout;
    edtTDFrontAddress: TEdit;
    btnTDFront: TButton;
    lyt: TLayout;
    lstMDFront: TListBox;
    lyt5: TLayout;
    edtMDFrontAddress: TEdit;
    btnMDFront: TButton;
    btn1: TButton;
    lyt6: TLayout;
    cbbIniFLst2: TComboBox;
    tbtmMarkData: TTabItem;
    lyt411: TLayout;
    lbl1111: TLabel;
    cbbIniFLst: TComboBox;
    lyt45: TLayout;
    lv11: TListView;
    lbl5: TLabel;
    RectMask: TRectangle;
    LayoutDialog: TLayout;
    RectBg: TRectangle;
    LabelTitle: TLabel;
    EditInput: TEdit;
    LayoutButtons: TLayout;
    BtnCancel: TButton;
    BtnOk: TButton;
    con1: TFDConnection;
    scrlbx1: TScrollBox;
    lyt7: TLayout;
    lyt8: TLayout;
    btnLogin: TButton;
    lbl62: TLabel;
    img31: TImage;
    lyt9: TLayout;
    lyt10: TLayout;
    btn2: TButton;
    btnMdSub: TButton;
    btnMdUnsub: TButton;
    edtMdInstr: TEdit;
    lyt16: TLayout;
    lyt17: TLayout;
    lyt18: TLayout;
    rctngl1: TRectangle;
    lyt19: TLayout;
    lbl2: TLabel;
    lblM0: TLabel;
    lyt191: TLayout;
    lbl21: TLabel;
    lblM3: TLabel;
    lyt192: TLayout;
    lbl22: TLabel;
    lblM2: TLabel;
    lyt193: TLayout;
    lbl23: TLabel;
    lblM1: TLabel;
    lyt194: TLayout;
    lbl24: TLabel;
    lblM4: TLabel;
    lyt195: TLayout;
    lbl25: TLabel;
    lblM7: TLabel;
    lyt196: TLayout;
    lbl26: TLabel;
    lblM6: TLabel;
    lyt197: TLayout;
    lbl27: TLabel;
    lblM5: TLabel;
    lyt20: TLayout;
    lblPosHead: TLabel;
    grdPos: TGrid;
    strngclmn1: TStringColumn;
    strngclmn2: TStringColumn;
    strngclmn3: TStringColumn;
    strngclmn4: TStringColumn;
    strngclmn5: TStringColumn;
    strngclmn6: TStringColumn;
    strngclmn7: TStringColumn;
    strngclmn8: TStringColumn;
    lytOrder: TLayout;
    lytOrdA: TLayout;
    lblOrdAInstLbl: TLabel;
    edtOrdAInst: TEdit;
    lblOrdAQtyLbl: TLabel;
    edtOrdAUnder: TEdit;
    lblOrdAUnderLbl: TLabel;
    edtOrdAQty: TEdit;
    lblOrdALastLbl: TLabel;
    edtOrdALast: TEdit;
    lblOrdAAskLbl: TLabel;
    edtOrdAAsk: TEdit;
    lblOrdAAskVol: TLabel;
    lblOrdABidLbl: TLabel;
    edtOrdABid: TEdit;
    lblOrdABidVol: TLabel;
    rbOrdABuy: TRadioButton;
    rbOrdASell: TRadioButton;
    rbOrdAOpen: TRadioButton;
    rbOrdAClose: TRadioButton;
    lblOrdACondLbl: TLabel;
    cmbOrdAPriceSrc: TComboBox;
    cmbOrdACond: TComboBox;
    edtOrdATrig: TEdit;
    btnOrdAExec: TButton;
    lytOrdB: TLayout;
    lblOrdBCondLbl: TLabel;
    cmbOrdBPriceSrc: TComboBox;
    cmbOrdBCond: TComboBox;
    edtOrdBTrig: TEdit;
    btnOrdBExec: TButton;
    stylbk1: TStyleBook;
    lyt25: TLayout;
    scrlbx2: TScrollBox;
    lyt26: TLayout;
    lyt27: TLayout;
    lyt28: TLayout;
    lyt29: TLayout;
    lyt30: TLayout;
    lyt31: TLayout;
    lyt32: TLayout;
    lyt40: TLayout;
    lyt46: TLayout;
    lyt47: TLayout;
    lyt48: TLayout;
    lyt33: TLayout;
    edtOrdBQty: TEdit;
    lblOrdAUnderLbl1: TLabel;
    lyt34: TLayout;
    edtOrdBLast: TEdit;
    lblOrdALastLbl1: TLabel;
    lyt35: TLayout;
    lyt36: TLayout;
    edtOrdBAsk: TEdit;
    lblOrdAAskLbl1: TLabel;
    lblOrdBAskVol: TLabel;
    lyt37: TLayout;
    edtOrdBBid: TEdit;
    lblOrdABidLbl1: TLabel;
    lblOrdBBidVol: TLabel;
    lyt38: TLayout;
    lyt39: TLayout;
    rbOrdBBuy: TRadioButton;
    rbOrdBSell: TRadioButton;
    lyt49: TLayout;
    rbOrdBClose: TRadioButton;
    rbOrdBOpen: TRadioButton;
    lyt50: TLayout;
    lyt51: TLayout;
    edtOrdBInst: TEdit;
    lblOrdAInstLbl1: TLabel;
    lyt52: TLayout;
    edtOrdBUnder: TEdit;
    lblOrdAQtyLbl1: TLabel;
    grdOrd: TGrid;
    strngclmn: TStringColumn;
    strngclmn9: TStringColumn;
    strngclmn10: TStringColumn;
    strngclmn11: TStringColumn;
    strngclmn12: TStringColumn;
    strngclmn13: TStringColumn;
    strngclmn14: TStringColumn;
    strngclmn15: TStringColumn;
    lyt54: TLayout;
    btnOrdBoth: TButton;
    btnOrdBoth1: TButton;
    lblOrdALastVol: TLabel;
    lblOrdBLastVol: TLabel;
    tbcOrderPLan: TTabControl;
    tbtmOrd: TTabItem;
    tbtmPlan: TTabItem;
    strngclmn16: TStringColumn;
    grdPlan: TGrid;
    strngclmn17: TStringColumn;
    strngclmn18: TStringColumn;
    strngclmn19: TStringColumn;
    strngclmn20: TStringColumn;
    strngclmn21: TStringColumn;
    strngclmn22: TStringColumn;
    strngclmn23: TStringColumn;
    strngclmn24: TStringColumn;
    strngclmn25: TStringColumn;
    tbcOrdPanAddP: TTabControl;
    tbtmOrder: TTabItem;
    tbcPosAcc: TTabControl;
    tbtmPos: TTabItem;
    tbtmAcc: TTabItem;
    lytAddPlan: TLayout;
    lblAddPlan1: TLabel;
    lblAddPlan2: TLabel;
    edtAddPlan1: TEdit;
    lytAddPlan1: TLayout;
    lytAddPlan2: TLayout;
    edtAddPlan2: TEdit;
    lblAddPlan3: TLabel;
    lblAddPlan4: TLabel;
    strngclmn26: TStringColumn;
    strngclmn27: TStringColumn;
    lyt511: TLayout;
    edtOrdPass: TEdit;
    lblOrdPass: TLabel;
    lyt301: TLayout;
    lblOrdATigLbl: TLabel;
    lyt3012: TLayout;
    lblOrdATigLbl2: TLabel;
    lyt3011: TLayout;
    edtOrdATigBid: TEdit;
    lblOrdATigLbl1: TLabel;
    edtOrdATigAsk: TEdit;
    edtOrdATigLast: TEdit;
    lytOrdATig: TLayout;
    lytOrdBTig: TLayout;
    lyt55: TLayout;
    lblOrdATigLbl3: TLabel;
    edtOrdBTigLast: TEdit;
    lyt56: TLayout;
    edtOrdBTigBid: TEdit;
    lblOrdATigLbl11: TLabel;
    lyt57: TLayout;
    lblOrdATigLbl21: TLabel;
    edtOrdBTigAsk: TEdit;
    lyt5111: TLayout;
    edtOrdABSum: TEdit;
    lblsum: TLabel;
    lyt64: TLayout;
    procedure tmr1Timer(Sender: TObject);
    procedure UpdateStatus;
    procedure btnqryTradingAccountClick(Sender: TObject);
    procedure btnqryInvestorPositionClick(Sender: TObject);
    procedure btnTDFrontClick(Sender: TObject);
    procedure lstTDFrontClick(Sender: TObject);
    procedure edtTDFrontAddressKeyUp(Sender: TObject; var Key: Word;
      var KeyChar: Char; Shift: TShiftState);
    procedure edtMDFrontAddressKeyUp(Sender: TObject; var Key: Word;
      var KeyChar: Char; Shift: TShiftState);
    procedure lstMDFrontClick(Sender: TObject);
    procedure btnMDFrontClick(Sender: TObject);
    procedure lv11Click(Sender: TObject);
    procedure BtnOkClick(Sender: TObject);
    procedure BtnCancelClick(Sender: TObject);
    procedure btn1Click(Sender: TObject);  //此方法默认添加在 private区 APP闪崩 移到 public区正常
    procedure FormKeyUp(Sender: TObject; var Key: Word; var KeyChar: Char;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure con1AfterConnect(Sender: TObject);
    procedure lv11Change(Sender: TObject);               // 保存配置: 参数控件 -> ini 文件
    procedure lv11ButtonClick(const Sender: TObject; const AItem: TListItem;
      const AObject: TListItemSimpleControl);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btnLoginClick(Sender: TObject);
    procedure edtBrokerIDChange(Sender: TObject);
            // item 上「退订」按钮: 退订并删行 此方法默认添加在 private区 APP闪崩 移到 public区正常
      {CreateForm 阶段流式加载 .fmx 时，遇到 OnClick = btn1Click，运行时会去窗体类的 published 方法表里按名字查找这个方法。而 Delphi 规定：
        TForm 子类声明中，写在 private/public 关键字之前的“默认区”成员 → 自动 published，有 RTTI，能被 fmx 按名找到；
        private 区的方法 → 没有 published RTTI，按名字查不到 → filer 错误 → 在桌面 IDE 上会弹 "Method Btn1Click not found"，但在安卓上就是 CreateForm 阶段直接 EExternalException 静默闪崩。
        规则统一记一条：fmx 里每一条 OnXxx = 方法名，方法都必须在 published 区真实存在，否则就是同样的静默闪崩。}
    procedure btnMdSubClick(Sender: TObject);
    procedure btnMdUnsubClick(Sender: TObject);
    procedure grdPosDrawColumnCell(Sender: TObject; const Canvas: TCanvas;
      const Column: TColumn; const Bounds: TRectF; const Row: Integer;
      const Value: TValue; const State: TGridDrawStates);
    { 订单表格双击 = 撤单。注意 FMX 的 TCellClick 没有 Sender 参数(VCL 才有),
      签名必须是 (const Column: TColumn; const Row: Integer)。 }
    procedure grdOrdCellDblClick(const Column: TColumn; const Row: Integer);
    procedure grdPlanCellDblClick(const Column: TColumn; const Row: Integer);
    { 安卓触屏通道(鸿蒙实测 OnCellClick 不触发, OnTap 也不一定每次都来):
      三条通道并行 —— OnTap(带坐标) / OnClick(带选中行列) / OnCellClick(老接口),
      用 150ms 去重把同一次触摸的重复事件合并成一下, 哪条通了都能用。
      都换算不出行列时兜底用 Selected/ColumnIndex。 }
    procedure grdOrdTap(Sender: TObject; const Point: TPointF);             // 安卓: 触摸点 -> 撤单判定
    procedure grdOrdClick(Sender: TObject);                                 // 安卓兜底: OnClick
    procedure grdOrdCellClick(const Column: TColumn; const Row: Integer);   // 安卓兜底: OnCellClick
    procedure grdOrdMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Single);                                    // 桌面: ssDouble 最可靠
    procedure OrdTapAt(ACol: TColumn; ARow: Integer; const ACh: string);    // 汇合: 双击判定=撤单
    procedure grdPlanTap(Sender: TObject; const Point: TPointF);            // 安卓: 触摸点 -> 启停判定
    procedure grdPlanClick(Sender: TObject);                                // 安卓兜底: OnClick
    procedure grdPlanCellClick(const Column: TColumn; const Row: Integer);  // 安卓兜底: OnCellClick
    procedure PlanTapAt(ACol: TColumn; ARow: Integer; const ACh: string);   // 汇合: 单击即切换启停
    { 安卓: 点订单行弹出的底部操作条(订单摘要 + 撤单 + 收起)。桌面仍是双击撤单。 }
    procedure BuildOrdActionBar(grdboth: tgrid);                        // 挂在 grdOrd 的父容器(tbtmOrd)底部
    procedure ShowOrdActionBar(const ARow: Integer);    // 点行时显示并填摘要
    procedure HideOrdActionBar;
    procedure OrdCancelBtnClick(Sender: TObject);       // 撤单按钮
    procedure OrdCloseBtnClick(Sender: TObject);        // 收起按钮
    procedure EnsureActionBarBuilt(AGrid: TGrid);       // 操作条两表共用: 换表格时释放重建
    procedure ShowPlanActionBar(const ARow: Integer);   // 点计划行: 显示操作条(删除/收起)
    procedure PlanDeleteBtnClick(Sender: TObject);      // 删除按钮
    procedure PlanDeleteAt(const AIdx: Integer);        // 删除一条计划(双端通用)
    procedure PlanDeleteDB(const AId: Integer);         // 从 OrderPlanLST 删记录(双端通用)
    procedure PlanPendSub(const AInst: string);         // 计划合约预存(去重, 双端通用)
    procedure PlanSubscribePending;                     // 行情登录成功: 统一订阅预存的计划合约
    procedure PlanEnsureSub(const AInst: string);       // 单合约兜底补订(引擎发现无行情时, 30 秒节流)
    procedure SubscribeSavedMdList(const AForStock: Boolean);
    procedure edtMdInstrDblClick(Sender: TObject);
    procedure edtMdInstrGesture(Sender: TObject;
      const EventInfo: TGestureEventInfo; var Handled: Boolean);
    procedure OrdTrigChange(Sender: TObject);           // 触发价被改动: 撤销"已触发"标志重新布防
    function OrdGetQuote(const AInst: string; out Q: TOrdQuote): Boolean; // 取该合约最新行情(两端实现不同)
    function OrderLoggedIn: Boolean;                    // 交易是否已登录(两端实现不同)
    function SendOrderRaw(const AInst: string; ABuy: Boolean; AOpen: Integer; // 真正发单(两端实现不同)
      APrice: Double; AVolume: Integer; out AErr: string;
      out ARef: string): Boolean;                       // ARef: 本笔报单号(安卓也返回)
    procedure RefreshOrderPanel;                        // tmr1 每 tick 调(主线程)
    procedure OrdExecute(const A: Boolean);             // 按面板当前选择执行一笔下单
    procedure OrdUpdateGroup(const Aint: Integer);         // 刷新一组(最新价/ASK1/BID1/量)显示
    procedure OrdCheckTrigger(const A: Boolean);
    procedure btnOrdAExecClick(Sender: TObject);
    procedure btnOrdBExecClick(Sender: TObject);
    procedure btnOrdBothClick(Sender: TObject);
    procedure mmo1Change(Sender: TObject);
    procedure grdPosCellClick(const Column: TColumn; const Row: Integer);
    procedure cmbOrdACondExit(Sender: TObject);
    procedure cmbOrdBCondExit(Sender: TObject);
    procedure edtOrdAAskChange(Sender: TObject);
    procedure edtOrdAAskEnter(Sender: TObject);
    procedure tbc1Change(Sender: TObject);
    procedure edtOrdAInstChange(Sender: TObject);
    procedure cbbIniFLst1Change(Sender: TObject);

  private
    { Private declarations }
    FCallback: TInputResultProc;
    loginInfo : TloginInfo ;
    FCfgIds: TStringList;      // 与 cbbIniFLst.ItemIndex 一一对应的 CTPConFig.id
    FCurProduction: Integer;   // 当前选中配置的 生产/评测 标志(1=生产, 默认1)
    FCurFlowPath: string;      // 当前选中配置的流文件目录(空=默认私有目录/ctpflow)
    FIniFilled: Boolean;      // 启动后是否已扫描过 ini 列表(只自动扫一次)
    FUpdatingIni: Boolean;    // 程序内联动两个下拉框时防 OnChange 递归
    FQuoteInstrs: TStringList; // 与 lv11.Items 平行: 每行对应的合约代码
    FQuotePending: TStringList; // 待刷新的行情快照: Values[合约] = 字段串, 每个合约只保留最新一条
    FQuoteFlush: Boolean;      // 正在批量刷 UI, 防重入
    // ---- 下单面板(穿越判定状态, 仅 Windows 用) ----
    FOrdAPrevPx, FOrdBPrevPx: Double;  // 上一轮判定价(>0 才开始判穿越, 避免启动瞬间误触发)
    FOrdAFired, FOrdBFired: Boolean;   // 本轮触发价已触发过(触发一次即锁定, 改触发价重新布防)

    // ---- 下单面板"现手"状态: 面板上那格原来显示当日累计成交量(动辄八位数, 看不懂),
    //      改成每轮刷新的增量(现手) = 本轮累计量 - 上轮累计量; 换合约自动归零重算 ----
    FOrdAVolInst, FOrdBVolInst: string;   // 上轮累计量对应的合约(换合约时重置)
    FOrdAVolPrev, FOrdBVolPrev: Int64;    // 上轮的当日累计成交量
    FOrdAVolTime, FOrdBVolTime: TDateTime; // 上次取"现手"的时刻(两端刷新节奏不同, 统一按 1 秒窗口)
    FMqLogged: TStringList;            // 已打印过原始 MDQ 的合约(每合约只打一次, 用于核对字段错位)
    FOrdHoldTicks: Integer;            // 刚切到下单视图/刚重新挂容器后的静默拍数(原生视图未就绪不写)
    // ---- 面板刷新诊断: Range check error 这类"看不出在哪一行"的异常, 靠步骤标记定位 ----
    FOrdStep: string;                  // 当前跑到面板刷新的哪一小步(异常日志里带出来)
    // ---- 订单表格(交易页 "订单列表" 分页) ----
    FOrdRows: TList<TOrdRow>;          // 一笔委托一行, 新的在最前面
    FOrdSeq: Integer;                  // 行序号(自增, 只用于排序)
    FOrdGridSig: string;               // 表格签名: 内容没变就不碰界面(手机上重绘很贵)
    FOrdCancelKey: string;             // 上一次撤单的订单键(连点保护)
    FOrdCancelTime: TDateTime;         // 上一次撤单请求时刻
    FOrdTapRow: Integer;               // 安卓双击模拟: 上一次点中的订单行/时刻
    FOrdTapTime: TDateTime;
    FPlanTapRow: Integer;              // 安卓双击模拟: 上一次点中的计划行/时刻
    FPlanTapTime: TDateTime;
    FOrdEvtTick: Cardinal;             // 手势去重: 同一次触摸 OnTap/OnClick/OnCellClick 都会来
    FPlanEvtTick: Cardinal;
    FOrdTapTick: Cardinal;             // 上一次单击订单行的时刻(双击判定用)
    FPlanSubPending: TStringList;      // 计划合约预存(下单合约+标的), 行情登录成功后统一订阅一次
    FPlanSubTry: TStringList;          // 兜底补订节流: 合约=上次补订Tick(ms), 防重复刷订阅
    FMdLoggedIn: Boolean;              // 行情是否已登录(收到 [MD] 行情登录成功), 断线/重连复位
    FOrdActionBar: TRectangle;         // 安卓: 点订单行弹出的底部操作条
    FOrdActionLyout ,FOrdActionBtnLyout: TLayout  ;
    FOrdActionLabel: TLabel;           // 操作条上的订单摘要
    FOrdCancelBtn: TButton;            // 撤单按钮
    FOrdCloseBtn: TButton;             // 收起按钮
    FOrdDelBtn: TButton;             // 删除按钮
    FOrdActionBarGrid: TGrid;          // 操作条当前挂在哪个表格的父容器(订单/计划共用)
    ERefSum, ENowSum: TEdit;
    FOrdActionKey: string;             // 操作条对应的唯一键: 订单=R.../S..., 计划=P+id(行号会漂移, 按键定位)
    FOrdErrLast: string;               // 上一次报过的面板异常(完全相同的就不再刷日志/弹提示)
    // ---- 计划策略(OrderPlanLST 表 + grdPlan 表格) ----
    FPlans: TList<TPlanRow>;           // 全部计划(含已完成的, 界面要显示历史)
    FPlanSig: string;                  // 表格签名: 内容没变就不碰界面
    // ---- 性能/诊断埋点(排查"几分钟后崩溃") ----
    FPerfTicks: Integer;       // tmr1 累计 tick 次数(每 150 次 ≈30s 汇总一条 PERF 日志)
    FPerfAccMs: Int64;         // tick 耗时累计
    FPerfMaxMs: Integer;       // tick 最大耗时
    FPerfEvents: Integer;      // 期间收到的事件条数
    FCrashLogFile: string;     // 异常日志文件(exe 旁 crashlog.txt)
    FTickBusy: Boolean;        // 正在 tmr1Timer 调用链内(崩溃现场判断用)
    FCrashBusy: Boolean;       // AppException 正在处理中(防重入: 处理异常时又崩会丢日志)
    FStep: Integer;            // 当前跑到 tick 的哪一步(崩溃现场判断用, 见 tmr1Timer 里的编号)
    FWidth: Single ;           //屏幕宽度
    FMdStarted: Boolean;       // 本次交易登录后是否已启动行情
    FMdUIBuilt: Boolean;       // 行情页顶部控件是否已创建
    FLastStatus: string;       // 上一次已写入日志的连接状态(仅变化时记录, 避免刷屏)
    // ---- 交易页: 账户资金 + 持仓现状(代码创建, 不写进 .fmx) ----
    FAccVal: array[0..7] of TLabel;  // 8 个资金格子的"数值"标签
    //grdPos: TGrid;                   // 持仓表
    FPosRows: TStringList;           // 持仓表的行数据(TGrid 没有 Cells 属性, 自己存, Tab 分 8 列)
    //lblPosHead: TLabel;              // 持仓标题行(合约数/总手数)
    {$IFDEF ANDROID}
    // 安卓没有本地账本(uCtpBook 只挂在 Windows 的 CtpWinTrader 上), 数据来自
    // CtpBridge 推上来的文本事件: [ACCT] 资金 / [POS] 持仓 / [INST] 合约乘数。
    // 解析后存这里, 刷界面与 Windows 共用同一套 BuildBookUI/grdPosDrawColumnCell。
    FAccVals: array[0..7] of Double; // 资金 8 值: 权益/可用/占用/风险度/持盈/平盈/手续费/冻结
    FAccReady: Boolean;              // 已收到过 [ACCT](False 时格子显示 '--')
    FAPosRows: TStringList;          // 持仓行: key=合约|方向, value=8 列 Tab 文本(与 FPosRows 同格式)
    FAMult: TStringList;             // [INST] 学到的乘数: 合约 -> 乘数(算持仓均价用)
    FAPriceSig: string;              // 最新价/浮盈列的签名(没变就不重绘)
    FARefreshPending: Integer;       // 待补发的查询数(成交/周期刷新共用, 每 tick 发一笔, 错开 CTP 流控)
    FALastQry: TDateTime;            // 上一笔补查询发出的时刻(两笔之间至少隔 1.3 秒)
    FAPosWait: TDateTime;            // 结算确认时刻: 超过 4 秒没见 [POS] 回报就自动补查
    FAPosSeen: Boolean;              // 结算确认后是否见过 [POS] 回报(含失败/结束标志)
    FALastTick: TDateTime;           // 最近一条行情快照时刻(行情活跃才启动周期刷新, 盘后自动停)
    FABookQry: TDateTime;            // 上一轮周期性资金+持仓刷新发起时刻(节流, 5 秒一轮)
    FLastPriceCache: TStringList;    // 持久最新价缓存: 合约 -> 最新价(FQuotePending 被 FlushQuotes
                                     // 处理完就清空, 持仓行/浮盈列要用的最新价必须单独存一份)
    FLastMq: TStringList;            // 每个合约最近一条 MDQ 事件原文: 下单面板要买一/卖一/量,
                                     // 最新价缓存只有一列不够, 所以整条留一份(合约数决定大小)

    {$ENDIF}
    FBookSig: string;                // 上次刷新的数据签名: 没变就不动界面
    FBookErrLogged: Boolean;         // 取账本出错只报一次, 免得每秒刷一条
    {$IFDEF ANDROID}
    FCtp: JCtpBridge;
    function Ctp: JCtpBridge;
    procedure RequestAndroidPermissions;
    {$ENDIF}
    {$IFDEF MSWINDOWS}
    FCtpWin: TCtpWinTrader;   // Windows 版交易/行情封装(与安卓 JCtpBridge 平行)
    FOrdSnap: TList<TMyPositionOrder>;  // 订单快照缓冲(每 tick 复用, 不再反复 new/free)
    FStockMd: TCtpStockMd;    // 股票/指数行情(华泰奇点 xmdapi.dll, 仅 Win64, 事件走同一 HandleEvent)
    FPIN: string;             // 数字证书 PIN(国密登录需要)
    procedure WinLogin;       // Windows 登录流程(先要 PIN, 再 StartTrading)
    {$ENDIF}
    // 注意: 方法声明统一放在所有 {$IFDEF} 块之后, 不要夹在字段/IFDEF 中间——
    // 夹在中间时 IDE 解析会出错, 表现为设计器里所有控件事件"无此事件过程"。
    {$IFDEF MSWINDOWS}
    function WinMemMB: Integer;  // 进程工作集 MB(判断内存是否在涨)
    {$ENDIF}
    // ---- 订单表格 ----
    procedure OrdTableInit;                             // 懒建 FOrdRows
    function OrdFindRow(const ARef, ASysID: string;
      AFrontID, ASessionID: Integer): Integer;          // 按系统号/报单引用查行
    procedure OrdUpsert(const ARow: TOrdRow);           // 有则合并, 无则插入
    {$IFDEF ANDROID}              // 解析 Java 桥文本事件, 只在安卓编译
    procedure OrdApplyOrderText(const AEvent: string);  // 安卓 [ORDER] 报单回报
    procedure OrdApplyTradeText(const AEvent: string);  // 安卓 [TRADE] 成交回报
    {$ENDIF}
    {$IFDEF MSWINDOWS}
    procedure OrdLoadWin;                               // Windows: 账本快照 -> 表格
    {$ENDIF}
    procedure OrdRefreshGrid;                           // 内容变了才重绘 grdOrd
    procedure OrdDrawCell(const Canvas: TCanvas; const Column: TColumn;
      const Bounds: TRectF; const Row: Integer; const State: TGridDrawStates);
    procedure OrdCancelAt(const ARow: Integer);          // 撤掉表格第 ARow 行那笔单
    // ---- 计划策略引擎(OrderPlanLST) ----
    procedure PlanLoadFromDB;                            // 启动/重连: 读表 -> FPlans + 表格
    procedure PlanInsertDB(var P: TPlanRow);             // 插库并回填 id
    procedure PlanMarkOver(const AId: Integer; const AStatus: string); // 写完成标志
    procedure PlanSaveFromPanel(const A: Boolean; ATrigPx: Double;IsOpen:Integer);    // 面板参数 -> 新计划
    procedure PlanRefreshGrid;                           // 内容变了才重绘 grdPlan
    procedure PlanDrawCell(const Canvas: TCanvas; const Column: TColumn;
      const Bounds: TRectF; const Row: Integer; const State: TGridDrawStates);
    procedure PlanFire(var P: TPlanRow);                 // 按计划发一笔单(失败计次数)
    procedure PlanCancel(var P: TPlanRow);               // 撤掉计划当前订单
    procedure PlanToggleRun(const ARow: Integer;var P: TPlanRow);        // 切换某行的启停状态(启动中<->暂停)并写库
    procedure PlanApplyToPanel(const P: TPlanRow);       // 点计划行: 先把A组控件复制到B组, 再把计划参数回填A组
    //procedure grdPlanCellDblClick(const Column: TColumn; const Row: Integer); // 双击计划行 = 启停切换
    procedure PlanTick;                                  // 引擎主循环(tmr1 每 tick 调, 主线程)
    procedure ReadDebugSwitches; // 读 exe 旁 ctpdbg.ini 的排查开关(改开关不用重编译)
    procedure AddLog(const AText: string); overload ;
    procedure AddLog(const AText: string;showited:Boolean); overload ;
    procedure SaveAppParam(edtmdintr: tedit;cbblst:TComboBox); // 程序参数写库(APP_PARAMS, 覆盖式)
    procedure LoadAppParam(edtmdintr: tedit;cbblst:TComboBox);  // 读程序参数(没有/出错返回空串)
    procedure FillIniList;              // 读数据库 CTPConFig 填充 cbbIniFLst/cbbIniFLst2
    function SelectedCfgId: Integer;    // 当前选中配置的 CTPConFig.id(未选返回 -1)
    procedure SyncIniCombo(Sender: TObject);            // 任一下拉框变化: 联动另一个并回填参数控件
    procedure ApplyCfgToControls(ACfgId: Integer);      // 按 id 读库(含前置地址表)回填参数控件
    procedure DoSaveCfg(const AName: string);           // AsyncInputQuery 回调后真正写数据库
    procedure DoDelCfg(const AName: string);
    // ---- QQSetIni 配置(股票页 tbc21): 名称下拉 + 参数读写 ----
    // 事件全部代码挂接(不依赖 .fmx), 挂接点在 QQSetFillList(由 FillIniList 末尾调用)。
    // MyQQSetIni: TQQSetIni 与结构体声明在 ShareVarUnit.pas。

    function BuildLoginIni: string;                     // 用当前控件参数在私有目录生成登录 ini, 返回全路径
    procedure DeleteLoginIni;                           // 登录完成后删除私有目录的临时登录 ini
    // ---- 行情页 ----
    procedure HandleEvent(const AEvent: string);        // 事件分发: MDQ→行情表刷新, 其它→日志
    function QuoteItem(const AInstr: string): TListViewItem; // 取/建合约对应的 item
    procedure UpdateQuote(const Parts: TArray<string>); // 把 MDQ 各字段写入 item 的 text
    procedure FlushQuotes;                              // 定时批量刷新: 每个合约只刷最新一条
    // ---- 交易页: 资金/持仓 ----
    procedure BuildBookUI;                              // 建资金格子 + 持仓表(只建一次)
    // Delphi 10.4+ (含 12) 的 TDrawColumnCellEvent: Sender 不带 const, 且多一个 Value: TValue

    {$IFDEF MSWINDOWS}
    procedure RefreshBookUI;                            // 每秒从账本取一次快照, 变了才刷
    {$ENDIF}
    {$IFDEF ANDROID}
    procedure AndroidBookEvent(const AEvent: string);   // 解析 [ACCT]/[POS]/[INST] 文本事件
    procedure AndroidBookRefresh;                       // 把解析结果写进资金格子 + 持仓表
    function AndroidLastPrice(const AInstr: string): Double;  // 行情缓冲里取最新价(要读 FQuotePending, 所以必须是方法)
    procedure AndroidPricesTick;                        // 用行情缓冲重算持仓行的最新价/浮盈列, 变了才重绘
    {$ENDIF}
  public
    { Public declarations }
    procedure AppException(Sender: TObject; E: Exception); // 全局异常 -> 日志 + crashlog.txt
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure GetLogMemoMsgAsync(vmsg:string);  //获取接收服务器信息调试信息返回结果的回调过程 得到调试信息信息。
    procedure GetReciveMsgAsync(Parts:TArray<string>);  //获取接收服务器信息调试信息返回结果的回调过程 得到调试信息信息。
    procedure GetOnRecDepthMarketData(pData: PThostFtdcDepthMarketDataField);
    procedure OrdSetLbl(C: TLabel; const S: string);
    procedure OrdSetEdt(C: TEdit; const S: string);
    procedure OrdClearGroup(ELast, EAsk, EBid: TEdit; LLv,LAv, LBv: TLabel);
    procedure OrdClearGroupNoLable(ELast, EAsk, EBid: TEdit);
    procedure ChangeWidth;
    {$IFDEF MSWINDOWS}
    procedure GetOnRecSDepthMarketData(pData: PTORATstpMarketDataField);  //PTORATstpMarketDataField
    {$ENDIF}
  end;
var
  MainFmx: TMainFmx;
implementation
{$R *.fmx}
const
  // 代码版本标记: 启动时写一条日志。以后看日志就能确认手机上跑的 APK
  // 到底是哪份源码编的(以前吃过"日志格式和源码对不上"的亏, 排查方向全跑偏)。
  ORD_BUILD_TAG = '下单面板 v6 / 2026-11-20';
var
  // 排查开关, 初值即默认行为; ReadDebugSwitches 会用 exe 旁 ctpdbg.ini 覆盖。
  //   True  = 正常: 每秒把合并缓冲刷进 lv11
  //   False = 只收数据进缓冲, 完全不碰 lv11(连 BeginUpdate 都不做)
  GQuoteUIRefresh: Boolean = True;
  // 本地账本(uCtpBook)的手续费/保证金率: ctpdbg.ini 里的 Book* 键可覆盖。
  // 手续费不知道时留 0, 下一次资金查询会把柜台真实值带回来校准。
  GBookCommPerLot: Double = 0;      // 元/手
  GBookCommRate: Double = 0;        // 按成交金额比例(如 0.0001)
  GBookMarginRate: Double = 0.12;   // 保证金率兜底值
  // 下单面板单个控件写入失败时的去重标记(见 OrdSetEdt/OrdSetLbl)
  GOrdCtlErrLast: string = '';
  // 下单面板刷新总开关: ctpdbg.ini 写 ordpanel=0 可整体关掉(不用重装 APK)。
  GOrdPanelOn: Boolean = True;
  GOrdPanelNote: Boolean = False;    // "已关闭"只提示一次
  // 下单面板的小工具是单元级过程, 拿不到 Self; 写日志页走这个窗体引用(FormCreate 里赋值)。
  GOrdLogForm: TMainFmx = nil;
{$IFDEF MSWINDOWS}
// 调用栈回溯(Windows 7+ 自带), 用于崩溃时记录完整调用链
function RtlCaptureStackBackTrace(FramesToSkip, FramesToCapture: Cardinal;
  BackTrace: PPointer; BackTraceHash: PCardinal): Word; stdcall;
  external 'kernel32.dll' name 'RtlCaptureStackBackTrace';
{$ENDIF}
constructor TMainFmx.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  // 行情合并缓冲: 必须在窗件流式加载之前建好, FormCreate 里也可能用到
  FQuotePending := TStringList.Create;
  FQuotePending.NameValueSeparator := '=';
  {$IFDEF ANDROID}
  // 安卓账本缓存: [ACCT]/[POS]/[INST] 解析结果存这里, HandleEvent 随时可能用到
  FAPosRows := TStringList.Create;
  FAMult := TStringList.Create;
  FLastPriceCache := TStringList.Create;   // 最新价持久缓存(见字段注释)
  // 整条快照也留一份: 下单面板要买一/卖一/量, 只存最新价不够。
  // 每个合约覆盖式存一条, 条目数 = 订阅合约数, 不会涨。
  FLastMq := TStringList.Create;           // 整条 MDQ 缓存(下单面板取买一/卖一)
  FLastMq.NameValueSeparator := '=';
  FMqLogged := TStringList.Create;         // 已打印原始 MDQ 的合约(每合约一次, 两端都用)
  {$ENDIF}
end;
destructor TMainFmx.Destroy;
begin
  FreeAndNil(FQuotePending);
  {$IFDEF ANDROID}
  FreeAndNil(FAPosRows);
  FreeAndNil(FAMult);
  FreeAndNil(FLastPriceCache);
  FreeAndNil(FLastMq);
  FreeAndNil(FMqLogged);
  {$ENDIF}
  inherited;
end;
{ 全局异常钩子: 任何未处理异常都落到 crashlog.txt + 日志页, 再按原样弹窗。
  ⚠ 上一版这里自己崩了: crash-hard.txt 显示第二次崩溃就发生在本过程里
  (AppException → @UStrArrayClr → @FreeMem → SysFreeMem, 读地址 -1)。
  原因: 一长串 "+" 拼接(>4 个操作数)时编译器会在栈上建临时 string 数组,
  表达式求到一半就 AV 的话, 清理阶段会去 FreeMem 一堆没赋过值的垃圾指针。
  所以这里改成:
    - 每句最多 3 个操作数(走 @UStrCat3, 不产生临时数组);
    - 每段各自 try/except, 异常对象/控件被踩坏也能记下前面已拼好的部分;
    - 整段加重入保护, 处理异常时再崩就直接放弃, 绝不再写日志。 }
procedure TMainFmx.AppException(Sender: TObject; E: Exception);
var
  L, S: string;
  ESumm: string;            // 异常摘要(给日志页, 不能被后面的栈帧覆盖)
  Base: NativeUInt;
  {$IFDEF MSWINDOWS}
  Frames: array[0..31] of Pointer;
  N, K: Integer;
  P: NativeUInt;
  {$ENDIF}
begin
  if FCrashBusy then
    Exit;                      // 重入: 上一次还没写完, 直接放弃
  FCrashBusy := True;
  L := '';
  S := '';
  Base := 0;
  try
    // ---- 1) 时间 + 异常类名/消息(异常对象本身可能已经不可读) ----
    try
      Base := NativeUInt(HINSTANCE);
      L := FormatDateTime('yyyy-mm-dd hh:nn:ss', Now);
    except
    end;
    try
      S := E.ClassName;
      S := S + ': ' + E.Message;
    except
      S := '<异常对象不可读>';
    end;
    ESumm := S;
    L := L + '  ' + S;
    // ---- 2) 地址 / 基址 / RVA ----
    try
      S := IntToHex(NativeUInt(ExceptAddr), 12);
      S := S + '  映像基址=' + IntToHex(Base, 12);
      S := '    异常地址=' + S;
      L := L + sLineBreak + S;
    except
    end;
    // ---- 3) 现场快照 ----
    try
      S := '    lv11=';
      S := S + IntToStr(lv11.Items.Count) + '行 缓冲=';
      S := S + IntToStr(FQuotePending.Count) + ' 平行表=';
      S := S + IntToStr(FQuoteInstrs.Count);
      S := S + ' tick=' + IntToStr(FPerfTicks) + ' 步骤=';
      S := S + IntToStr(FStep) + ' 在定时器内=';
      S := S + BoolToStr(FTickBusy, True);
      S := '    现场: ' + S;
      L := L + sLineBreak + S;
    except
    end;
    // ---- 4) 调用栈(每帧 RVA, 配合同一次构建的 ctpapp.map) ----
    {$IFDEF MSWINDOWS}
    try
      N := RtlCaptureStackBackTrace(2, 32, @Frames[0], nil);
      for K := 0 to N - 1 do
      begin
        P := NativeUInt(Frames[K]);
        S := '    #' + IntToStr(K);
        if (P >= Base) and (P < Base + $02000000) then
          S := S + ' RVA=0x' + IntToHex(P - Base, 8)
        else
          S := S + ' ext=' + IntToHex(P, 12);
        L := L + sLineBreak + S;
      end;
    except
    end;
    {$ENDIF}
    L := L + sLineBreak;
    // ---- 5) 落盘 + 日志页 ----
    try
      if (FCrashLogFile <> '') and (L <> '') then
        TFile.AppendAllText(FCrashLogFile, L, TEncoding.UTF8);
    except
    end;
    try
      AddLog('[EXC] ' + ESumm, True);
    except
    end;
  finally
    FCrashBusy := False;
  end;
end;
{$IFDEF MSWINDOWS}
function TMainFmx.WinMemMB: Integer;
var
  PMC: TProcessMemoryCounters;
begin
  Result := -1;
  PMC.cb := SizeOf(PMC);
  // 当前进程伪句柄固定是 (HANDLE)-1, 不必引 Winapi.Windows 的 GetCurrentProcess
  if GetProcessMemoryInfo(THandle(-1), @PMC, SizeOf(PMC)) then
    Result := PMC.WorkingSetSize div (1024 * 1024);
end;
{$ENDIF}
{ 读 exe 旁的 ctpdbg.ini, 改排查开关不用重新编译。
  文件不存在就用默认值, 内容随便加注释行(以 ; 开头)。
     UIQuoteRefresh=0   → 行情只收数据, 完全不碰 lv11(二分崩溃点用) }
procedure TMainFmx.ReadDebugSwitches;
var
  P, Txt, Key, Val: string;
  Lines: TStringList;
  I, K: Integer;
begin
  try
    // 开关文件位置: Windows = exe 旁; 安卓 = 公共目录(与 CTPINI.db 同目录)。
    // 手机上放一个 ctpdbg.ini 写 ordpanel=0 即可整体关掉下单面板刷新, 不用重装 APK。
    {$IFDEF MSWINDOWS}
    P := ExtractFilePath(ParamStr(0)) + 'ctpdbg.ini';
    {$ELSE}
    P := System.IOUtils.TPath.Combine(System.IOUtils.TPath.GetPublicPath, 'ctpdbg.ini');
    {$ENDIF}
    if not TFile.Exists(P) then
      Exit;
    Lines := TStringList.Create;
    try
      Lines.Text := TFile.ReadAllText(P);
      for I := 0 to Lines.Count - 1 do
      begin
        Txt := Trim(Lines[I]);
        if Txt = '' then
          Continue;
        if Txt[1] = ';' then
          Continue;
        K := Pos('=', Txt);
        if K <= 1 then
          Continue;
        Key := LowerCase(Trim(Copy(Txt, 1, K - 1)));
        Val := Trim(Copy(Txt, K + 1, MaxInt));
        if Key = 'uiquoterefresh' then
          GQuoteUIRefresh := (Val <> '0')
        else if Key = 'bookcommperlot' then
          GBookCommPerLot := StrToFloatDef(Val, GBookCommPerLot)
        else if Key = 'bookcommrate' then
          GBookCommRate := StrToFloatDef(Val, GBookCommRate)
        else if Key = 'bookmarginrate' then
          GBookMarginRate := StrToFloatDef(Val, GBookMarginRate)
        else if Key = 'ordpanel' then
          GOrdPanelOn := (Val <> '0');
      end;
    finally
      Lines.Free;
    end;
  except
    // 开关文件读坏了不影响启动
  end;
end;
procedure TMainFmx.AddLog(const AText: string);
begin
  if mmo1 = nil then
    Exit;
  if mmo1.Lines.Count > 3000 then
    mmo1.Lines.Clear;
  mmo1.Lines.Add(NFmtTime(Now) + '  ' + AText);
end;
procedure TMainFmx.AddLog(const AText: string;showited:Boolean);
begin
  if mmo1 = nil then
    Exit;
  if mmo1.Lines.Count > 3000 then
    mmo1.Lines.Clear;
  mmo1.Lines.Add(NFmtTime(Now) + '  ' + AText);
  if showited then
    try
      {$IFDEF ANDROID}
      Toast(AText,TToastLength.ShortToast,TGravity.CENTER,50,50);
      {$ENDIF}
      {$IFDEF MSWINDOWS}
      ToastMsg(AText);
      {$ENDIF}


    except
      // Toast 走 JNI: 弹窗失败不能反过来把调用方(定时器/行情回调)带崩
    end;
end;
procedure TMainFmx.GetReciveMsgAsync(Parts:TArray<string>);  //获取接收服务器信息调试信息返回结果的回调过程 得到调试信息信息。
begin
  UpdateQuote(Parts);
end;
procedure TMainFmx.GetLogMemoMsgAsync(vmsg:string);  //获取接收服务器信息调试信息返回结果的回调过程 得到调试信息信息。
begin
  if mmo1 = nil then
    Exit;
  if mmo1.Lines.Count > 3000 then    // 不舍上限的话日志窗口会一直吃内存
    mmo1.Lines.Clear;
  mmo1.Lines.Add(vmsg);
end;
procedure TMainFmx.btnqryTradingAccountClick(Sender: TObject);
begin
  {$IFDEF MSWINDOWS}
  if (FCtpWin <> nil) and FCtpWin.IsLoggedIn then
  begin
    if FCtpWin.ReqQryTradingAccount <> 0 then
      FCtpWin.ScheduleQryAccount(1300);   // 被流控拒: tmr1 的 PumpQueries 错峰补发
  end
  else
    AddLog('[UI] 尚未登录, 不能查询资金', True);
  Exit;
  {$ENDIF}
  {$IFDEF ANDROID}
  try
    Ctp.qryTradingAccount;
  except
    on E: Exception do
      AddLog('[UI] 查询资金异常: ' + E.Message);
  end;
  {$ENDIF}
end;
procedure TMainFmx.btnTDFrontClick(Sender: TObject);
begin
  if (btnTDFront.Text = '添加') and (Trim(edtTDFrontAddress.Text)<>'') then
    begin
      lstTDFront.Items.Add(Trim(edtTDFrontAddress.Text));
    end;
  if (btnTDFront.Text = '删除') and (lstTDFront.ItemIndex>=0) then
    begin
      lstTDFront.Items.Delete(lstTDFront.ItemIndex);
      btnTDFront.Text := '';
      btnTDFront.Text := '添加' ;
    end;
  btn1.Text := '保存配置';
end;
procedure TMainFmx.btnOrdAExecClick(Sender: TObject);
begin
  OrdExecute(True);
end;

procedure TMainFmx.btnOrdBExecClick(Sender: TObject);
begin
  OrdExecute(False);
end;

procedure TMainFmx.btnOrdBothClick(Sender: TObject);
begin
  OrdExecute(True);
  OrdExecute(False);
end;

procedure TMainFmx.btnqryInvestorPositionClick(Sender: TObject);
begin
  {$IFDEF MSWINDOWS}
  if (FCtpWin <> nil) and FCtpWin.IsLoggedIn then
  begin
    // 被流控拒(返回非0)时登记补发, tmr1 的 PumpQueries 会错峰重发
    if FCtpWin.ReqQryInvestorPosition <> 0 then
      FCtpWin.ScheduleQryPosition(1300);
  end
  else
    AddLog('[UI] 尚未登录, 不能查询持仓', True);
  Exit;
  {$ENDIF}
  {$IFDEF ANDROID}
  try
    Ctp.qryInvestorPosition;
  except
    on E: Exception do
      AddLog('[UI] 查询持仓异常: ' + E.Message);
  end;
  {$ENDIF}
  
end;
{$IFDEF MSWINDOWS}
{ Windows 国密登录: 先要数字证书 PIN, 然后用界面参数启动交易 API。
  前置地址支持多前置(逐个 RegisterFront), 地址需为 SM 版 URL 格式:
  smk://服务器:端口/SSL前置   (smk/sms/smi 三选一, 与券商提供的一致) }
procedure TMainFmx.WinLogin;
var
  cp: TInputResultProc;
  NeedPIN: Boolean;
begin
  if FCtpWin = nil then
  begin
    AddLog('[WIN] CTP DLL 未加载, 无法登录', True);
    Exit;
  end;
  // 只有国密前置(smk:// sms:// smi:// sma://)才需要数字证书 PIN;
  // 普通 tcp:// 前置直接用账号密码登录, 不打扰用户输入 PIN。
  NeedPIN := (lstTDFront.Items.Count = 0) or TCtpWinTrader.IsSmFrontAddr(lstTDFront.Items[0]);
  if NeedPIN and (FPIN = '') then
  begin
    cp := procedure(const AResult: TModalResult; const AValue: string)
    begin
      if (AResult = mrOk) and (Trim(AValue) <> '') then
      begin
        FPIN := Trim(AValue);
        WinLogin;   // 拿到 PIN 后继续
      end
      else
        AddLog('[UI] 已取消登录(需要数字证书 PIN)', True);
    end;
    ShowInputDialog('请输入数字证书 PIN 码', '', cp, FCallback, LabelTitle, EditInput, RectMask,0);
    Exit;
  end;
  var vtmplst:TStringList  ;
  vtmplst := TStringList.Create ;
  vtmplst.Assign(lsttdfront.Items);
  FCtpWin.StartTrading(vtmplst,
    Trim(edtBrokerID.Text), Trim(edtusername.Text), Trim(edtpassword.Text),
    FPIN, Trim(edtAppID.Text), Trim(edtAuthCode.Text), Trim(edtProduct.Text),
    FCurProduction <> 0, Trim(FCurFlowPath));
end;
{$ENDIF}
{ ---- 程序参数表(APP_PARAMS) ----------------------------------------------
  键值对表, 保存跨启动要恢复的程序参数。目前两项:
    CFG_LAST_ID  上次选中的配置(CTPConFig.id) —— 启动时恢复下拉框选择
    MD_SUB_LIST  订阅的行情合约代码表(逗号分隔) —— 启动时回填订阅输入框
  新增参数直接加常量, 调 SaveAppParam/LoadAppParam 即可, 不用改表结构。 }
const
  APP_PN_CFG_LAST = 'CFG_LAST_ID';
  APP_PN_MD_SUBS  = 'MD_SUB_LIST';

{ 写一条程序参数: 先删后插(覆盖式), 避免 SQLite 低版本不支持 UPSERT }
procedure TMainFmx.SaveAppParam(edtmdintr: tedit;cbblst:TComboBox);
var
  Q: TFDQuery;
begin
  if (con1 = nil) or (not con1.Connected) then
    Exit;
  Q := TFDQuery.Create(nil);
  try
    try
      Q.Connection := con1;
      Q.SQL.Text := 'delete from APP_PARAMS ';
      Q.ExecSQL;
      var vedtlenok := length(Trim(edtmdintr.Text))>6;
      if vedtlenok  then
        begin
          Q.SQL.Text := 'insert into APP_PARAMS (cbblstindex, isbuy,isopen,vols,SubInsEdt,SubInsLST,cbbqqlstindex) values (:p, :b, :o, :v, :e, :s, :qq)';
        end
      else
        begin
          Q.SQL.Text := 'insert into APP_PARAMS (cbblstindex, isbuy,isopen,vols,SubInsEdt,cbbqqlstindex) values (:p, :b, :o, :v, :e, :qq)';
        end;

      Q.ParamByName('p').AsInteger := cbblst.ItemIndex;
      if vedtlenok then Q.ParamByName('s').AsString  := edtmdintr.Text;
      Q.ExecSQL;
      AddLog(format('[DB] 保存参数  成功: cbblst.ItemIndex:%d',[cbblst.ItemIndex]) , True);
    except
      on E: Exception do
        AddLog('[DB] 保存参数  失败: ' + E.Message, True);
    end;
  finally
    Q.Free;
  end;
end;

{ 读一条程序参数。没有该键 / 数据库未连接 / 出错 都返回空串, 调用方按空串处理。 }
procedure TMainFmx.LoadAppParam(edtmdintr:tedit;cbblst:TComboBox);
var
  Q: TFDQuery;
begin

  if (con1 = nil) or (not con1.Connected) then
    Exit;
  Q := TFDQuery.Create(nil);
  try
    try
      Q.Connection := con1;
      Q.SQL.Text := 'select cbblstindex, isbuy,isopen,vols,SubInsEdt,SubInsLST from APP_PARAMS where id >= 0 ';
      Q.Open;
      q.First ;
      if not Q.Eof then
        begin
          Q.Fields[0].AsString;
          var vci:integer;
          vci := q.FieldByName('cbblstindex').AsInteger;
          if (vci>=0) and (vci<cbblst.Count) then cbblst.ItemIndex := vci ;
          if Length(Trim(q.FieldByName('SubInsLST').AsString))>6 then  edtmdintr.Text :=  q.FieldByName('SubInsLST').AsString ;
          AddLog(format('[DB] 读取参数  成功: cbblst.ItemIndex:%d vci:%d',[cbblst.ItemIndex,vci]) , True);
        end;
    except
      on E: Exception do
        AddLog('[DB] 读取参数  失败: ' + E.Message, True);
    end;
  finally
    Q.Free;
  end;
end;

{ ---- QQSetIni 配置(股票页 tbc21) ------------------------------------------
  一套"价格梯度/止盈止损差值"参数按名称存 QQSetIni 表(setname 为键):
    btnLoadQQSet  读表填下拉框, 按 APP_PARAMS.cbbqqlstindex 恢复选中并回填;
    btnSaveQQSet  对话框输入名称, 无则插入有则覆盖;
    btnDelQQSet   对话框确认后按 setname 删除当前配置(不可恢复), 删后重填下拉框;
    cbbIniFLst1   选中即读该名称参数 -> MyQQSetIni(ShareVarUnit.pas) + 文本框。
  cbbqqlstindex 记住上次选中索引; SaveAppParam 是 delete+insert 覆盖式,
  已在它的 insert 里把 cbbqqlstindex 一并写入, 否则关窗保存参数会把它冲成默认 0。 }
procedure TMainFmx.cbbIniFLst1Change(Sender: TObject);
begin

end;

{ 读取数据库 CTPConFig, 同时填充 cbbIniFLst 与 cbbIniFLst2(两个下拉框联动)。
  FCfgIds 与下拉框 Items 按下标一一对应存放 CTPConFig.id。
  选中第一项后由 SyncIniCombo -> ApplyCfgToControls 自动回填参数控件,
  服务器地址在 ApplyCfgToControls 里按 CFGid 查 TDMDFrontLST。 }
procedure TMainFmx.FillIniList;
var
  Q: TFDQuery;
begin
  if cbbIniFLst = nil then
    Exit;
  cbbIniFLst.Items.BeginUpdate;
  cbbIniFLst2.Items.BeginUpdate;
  try
    cbbIniFLst.Items.Clear;
    cbbIniFLst2.Items.Clear;
    if FCfgIds = nil then
      FCfgIds := TStringList.Create;
    FCfgIds.Clear;
    if (con1 = nil) or (not con1.Connected) then
    begin
      AddLog('[DB] 数据库未连接, 配置列表为空');
      Exit;
    end;
    Q := TFDQuery.Create(nil);
    try
      Q.Connection := con1;
      Q.SQL.Text := 'select id, CFGNAME from CTPConFig order by id';
      Q.Open;
      while not Q.Eof do
      begin
        FCfgIds.Add(Q.FieldByName('id').AsString);
        cbbIniFLst.Items.Add(Trim(Q.FieldByName('CFGNAME').AsString));
        cbbIniFLst2.Items.Add(Trim(Q.FieldByName('CFGNAME').AsString));
        Q.Next;
      end;
      Q.Close;
    finally
      Q.Free;
    end;
  finally
    cbbIniFLst.Items.EndUpdate;
    cbbIniFLst2.Items.EndUpdate;
  end;
  // 事件全部代码挂接, 不依赖 .fmx
  cbbIniFLst.OnChange := SyncIniCombo;
  cbbIniFLst2.OnChange := SyncIniCombo;
  // 行情表: item 内「退订」按钮
  lv11.OnButtonClick := lv11ButtonClick;
  if cbbIniFLst.Count > 0 then
  begin
    // 恢复上次选中的配置(APP_PARAMS.CFG_LAST_ID, 关窗时保存);
    // 该配置已被删除/没保存过时回退到第一项。
    // ItemIndex 赋值会触发 SyncIniCombo -> 联动第二个下拉框并回填参数控件
    LoadAppParam(edtMdInstr,cbbIniFLst);
    cbbIniFLst.OnChange(cbbIniFLst);
    if cbbIniFLst.ItemIndex>=0 then AddLog('[DB] 找到 ' + IntToStr(cbbIniFLst.Count) + ' 个配置, 默认: '
      + cbbIniFLst.Items[cbbIniFLst.ItemIndex]);
  end
  else
    AddLog('[DB] 数据库中没有配置, 登录将使用界面参数');
  // 股票页 QQSetIni 配置下拉(顺带挂接三个事件; 走到这里数据库必已连接)

end;
procedure TMainFmx.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := false ;
  try
    var tmpstr := '';
    for var I := 0 to lv11.Items.count - 1 do
    begin
      try
        var vtmpins:string;
        vtmpins := trim((lv11.Items[I].Objects.FindDrawable('Text19') as TListItemText).Text);
        if pos('.',vtmpins)>=1 then
           tmpstr := tmpstr + vtmpins + ','
        else
           tmpstr := tmpstr + trim((lv11.Items[I].Objects.FindDrawable('Text1') as TListItemText).Text) + ',';
      except
        // 某行缺 Text1(异常状态)就跳过该行, 不影响其它参数保存
      end;
    end;
    edtMdInstr.Text := tmpstr ;
    SaveAppParam(edtMdInstr,cbbIniFLst);
    {$IFDEF MSWINDOWS}
    FreeAndNil(FStockMd);    // 断开华泰奇点行情前置(Release 内部线程后再关窗)
    {$ENDIF}
  except
  end;
  CanClose := true ;
end;
procedure TMainFmx.FormCreate(Sender: TObject);
{$IFDEF MSWINDOWS}
var
  S: string;
{$ENDIF}
begin
  GOrdLogForm := Self;   // 单元级 OrdErrLog 用它写日志页
  {$IFDEF MSWINDOWS}
  // 第一件事: 装"硬崩溃"捕获。它抓的是任意线程(含 CTP DLL 自建线程)的未处理异常,
  // 也就是那种只弹系统对话框、不产生任何日志的崩溃(如"0x... 指令引用的内存不能为 read")。
  // 必须在任何线程/回调启动之前装好。
  InstallCrashGuard;
  {$ENDIF}
  FCurProduction := 1;   // 默认生产环境, FillIniList->ApplyCfgToControls 会按库里的值覆盖
  FCurFlowPath := '';
  {$IFDEF MSWINDOWS}
  dbFileName := ExtractFilePath(ParamStr(0))+ 'CTPINI.db';
  HYLstFileName := ExtractFilePath(ParamStr(0))+ 'HYLst.ini';
  FCrashLogFile := ExtractFilePath(ParamStr(0))+ 'crashlog.txt';
  {$ENDIF}
  {$IFDEF ANDROID}
  dbFileName := System.IOUtils.TPath.Combine(System.IOUtils.TPath.GetPublicPath, 'CTPINI.db');
  HYLstFileName := System.IOUtils.TPath.Combine(System.IOUtils.TPath.GetPublicPath, 'HYLst.ini');
  FCrashLogFile := System.IOUtils.TPath.Combine(System.IOUtils.TPath.GetPublicPath, 'crashlog.txt');
  if Screen.Size.Width>lv11.Width then lv11.Width:= Screen.Size.Width ;
  {$ENDIF}
  // 全局异常都进 crashlog.txt, 崩溃时能拿到异常文本
  Application.OnException := AppException;
  // 排查开关(exe 旁 ctpdbg.ini): 改开关不用重新编译
  ReadDebugSwitches;
    // 下单面板代码版本: 排查"日志格式和源码对不上"这类问题时, 先看这一行。
  // 如果它和你手上源码的 ORD_BUILD_TAG 不一致, 说明手机上跑的是旧 APK,
  // 需要 Project > Build(不是 Compile) 后重新部署, 别在旧二进制上分析异常。
  AddLog('[ORD] ' + ORD_BUILD_TAG);
  AddLog('[CFG] 行情UI刷新=' + BoolToStr(GQuoteUIRefresh, True));
  // 这一行用来确认"内存管理器线程保护"确实生效(必须是 True)。
  // 若显示 False, 说明运行的还是旧 exe, 或者 InstallCrashGuard 没被调用 ——
  // 那种情况下 CTP 的 DLL 线程会和主线程并发操作无锁堆, 几十分钟内必崩。
  AddLog('[CFG] 内存线程保护(IsMultiThread)=' + BoolToStr(System.IsMultiThread, True));
  // 记下主线程 ID: 崩溃日志里那条"线程=xxxx"跟它一比, 就知道崩在主线程(界面)
  // 还是崩在 CTP DLL 的回调线程(数据通道) —— 这两个方向的修法完全不同。
  // 用 RTL 的 MainThreadID(启动时进程主线程), 不用 GetCurrentThreadId,
  // 免得为了一个 Win32 API 去动 uses。
  AddLog('[CFG] 主线程ID=' + IntToStr(MainThreadID));
  AddLog(dbFileName);
  con1.Params.Clear ;
  con1.Connected := False ;
  con1.Params.Add('DriverID=SQLite');
  con1.Params.Add('Database='+dbFileName  ); //本地数据库模式    //
  con1.Params.Add('Password='+Format('%s', [DBKeyConStr]));//
  con1.Connected := True ;
  try
    BuildBookUI;
  except
    on E: Exception do
      AddLog('[UI] 建交易页界面失败: ' + E.ClassName + ': ' + E.Message, True);
  end;
  {$IFDEF MSWINDOWS}
  if FMX.Forms.Screen.Size.Width>lv11.Width then lv11.Width:= FMX.Forms.Screen.Size.Width ;
  // Windows: 加载 CTP DLL(交易国密版 + 行情SE版), 加载失败只报日志不阻塞
  FCtpWin := TCtpWinTrader.Create(GetOnRecDepthMarketData);
  // 若股票行情先于期货登录启动(此时 FCtpWin 还是 nil 没接上钩子), 这里补接
  if FStockMd <> nil then
    GStockTickSink := FCtpWin.Book.UpdateTick;
  // 本地账本参数(手续费/兜底保证金率): 来自 ctpdbg.ini, 没有就用默认值
  FCtpWin.Book.SetRates(GBookCommPerLot, GBookCommRate, GBookMarginRate);
  AddLog('[CFG] 账本 手续费=' + NFmt(GBookCommPerLot, 2) + '元/手 + '
    + NFmt(GBookCommRate, 6) + '比例, 兜底保证金率=' + NFmt(GBookMarginRate * 100, 1) + '%');
  // LoadDlls 是同步阻塞调用: 它返回的那一刻就是"DLL 加载完成"的时刻,
  // 返回值 S 为空串即成功, 不需要回调机制。
  S := FCtpWin.LoadDlls('');
  if S = '' then
    AddLog('[WIN] DLL 加载成功 交易API=' + FCtpWin.TradeApiVersion
      + ' 行情API=' + FCtpWin.MdApiVersion)
  else
    AddLog('[WIN] DLL 加载失败: ' + S, True);
  // 注意: 不要在运行时改 tmr1.Interval(实测 200ms 会直接崩溃), 保持 .fmx 默认 1000ms。
  // 提速轮询的正确做法: 在 CtpWinTrader 内部用独立线程轮询, 或把轮询间隔做成编译期常量另行验证。
  {$ENDIF}
  // 交易页的两个面板: 账户资金 + 持仓现状(代码建, 与 .fmx 无关)。
  // 界面两端一样: Windows 数据来自本地账本(RefreshBookUI),
  // 安卓来自 [ACCT]/[POS] 事件解析(AndroidBookEvent), 所以两端都要建。
  lytOrdATig.Visible := false ;
  lytOrdBTig.Visible := false ;
  try
    if FileExists(HYLstFileName) then
      begin
        var tmplst:TStringList;
        tmplst := TStringList.Create  ;
        tmplst.LoadFromFile(HYLstFileName);
        edtMdInstr.Text := trim(tmplst.Text) ;
        tmplst.Clear ;
        tmplst.Free ;
      end;
  except
  end;
end;
procedure TMainFmx.ChangeWidth;
begin
  if Screen.Width >= ScreenWidthW then
    begin
      tbc1.Align := TAlignLayout.None ;
      tbc1.Height := 736 ;

      lytOrdB.Align := TAlignLayout.None ;
      lytOrdA.Align := TAlignLayout.None ;
      tbcOrdPanAddP.Align:= TAlignLayout.None ;
      tbcOrdPanAddP.Height := 198 + 30 +20;
      lytOrdA.Align := TAlignLayout.Left ;
      //lytOrdA.Height := 198 ;
      lytOrdA.Width := 380 ;
      lytOrdB.Align := TAlignLayout.Left ;
      lytOrdB.Width := 700 ;
      //lytOrdB.Height := lytOrdA.Height ;
      lytAddPlan.Height := 30 ;
      lytAddPlan2.Align := TAlignLayout.None ;
      lytAddPlan1.Align := TAlignLayout.None ;


      lytAddPlan1.Width := lblAddPlan1.Width + edtAddPlan1.Width + lblAddPlan2.Width  ;
      lytAddPlan1.Align := TAlignLayout.Left ;

      lytAddPlan2.Align := TAlignLayout.Left ;
      lytAddPlan2.Width := lytAddPlan1.Width ;

      tbcposacc.Height := 240;
      tbcOrderPLan.Height := 240 ;
      //tbcOrdPanAddP.Align:= TAlignLayout.None ;     //同样不能用 TAlignLayout.top  控件的宽度。宽度不是定值
      MainFmx.Height :=  Trunc(tbc1.Height) ;  //198 + 不能用 TAlignLayout.Left  控件的高度。高度不是定值
      tbc1.Align :=  TAlignLayout.Client ;
      lyt25.height := 736;
      tbcOrdPanAddP.Align:= TAlignLayout.Client ;
      //AddLog(Format('W MainFmx.Height:%d tbcOrdPanAddP.Height:%.2f lyt25.height:%.2f',
      //  [MainFmx.Height,tbcOrdPanAddP.Height,lyt25.height]),True);
    end
  else
    begin
      lytOrdB.Align := TAlignLayout.None ;
      lytOrdA.Align := TAlignLayout.None ;
      lytOrdA.Align := TAlignLayout.top ;
      lytOrdA.Height := 198 ;
      lytOrdB.Align := TAlignLayout.top ;
      lytOrdB.Height := 198 ;
      lytOrdA.Width  := ScreenWidthW ;
      lytOrdB.Width := lytOrdA.Width ;

      lytAddPlan.Height := 60 ;
      lytAddPlan2.Align := TAlignLayout.None ;
      lytAddPlan1.Align := TAlignLayout.None ;


      lytAddPlan1.Height := 30 ;
      lytAddPlan1.Width := lblAddPlan1.Width + edtAddPlan1.Width + lblAddPlan2.Width  ;
      lytAddPlan1.Align := TAlignLayout.top ;

      lytAddPlan2.Align := TAlignLayout.top ;
      lytAddPlan2.Height := 30 ;
      lytAddPlan2.Width := lytAddPlan1.Width ;
      tbcOrdPanAddP.Align:= TAlignLayout.None ;
      //tbcOrdPanAddP.Height := lytOrdA.Height + lytOrdB.Height + lytAddPlan.Height ;
      tbcposacc.Height := 240;
      tbcOrderPLan.Height := 240 ;
      tbc1.Align := TAlignLayout.None ;
      tbc1.Height := Trunc(tbcOrderPLan.Height + lytOrdA.Height + lytOrdB.Height + lytAddPlan1.Height + tbcposacc.Height) ;
      MainFmx.Height :=  Trunc(tbc1.Height);
      lyt25.height := tbc1.Height+60;
      tbc1.Align:= TAlignLayout.Client ;
      tbcOrdPanAddP.Align:= TAlignLayout.Client ;
      //AddLog(Format('H MainFmx.Height:%d tbcOrdPanAddP.Height:%.2f lyt25.height:%.2f',
      //  [MainFmx.Height,tbcOrdPanAddP.Height,lyt25.height]),True);
    end;
  //==================================================
end;
{$IFDEF MSWINDOWS}
procedure TMainFmx.GetOnRecSDepthMarketData(pData: PTORATstpMarketDataField); //股票行情回调
begin
  //
end;
{$ENDIF}

procedure TMainFmx.GetOnRecDepthMarketData(pData: PThostFtdcDepthMarketDataField);  //期货行情回调
begin
  //TTGetMDMsgThread.Create(pData,1);
  { ============================ 这个回调跑在哪 ============================
    运行在 CTP 的**行情接收线程**上(不是主线程), 每笔 tick 调用一次。
    框架这边已经做过的事: 调用本过程之前, 账本(持仓浮盈/动态权益/最新价快照)
    已经更新完了, 所以这里可以直接用 FCtpWin.Book.AccountOf / PositionsOf /
    LatestTick 读。
    ✔ 可以: 纯计算、读写本窗体的普通字段(不碰控件)、FCtpWin.PostEvent(线程安全,
            内容会进事件队列由主线程打进日志页)、发布下单请求。
    ✘ 不可以: 任何界面操作 —— AddLog、Label.Text、lv11.Items、ShowMessage,
              哪怕是读控件属性也不行。需要显示就把结果存进字段,
              在 tmr1Timer 里(主线程)读出来刷界面。
    ✘ 不可以: 把 pData 存起来。它指向 API 的内部缓冲, 回调返回后马上会被
              下一笔覆盖。要留就自己拷: LocalTick := pData^;  (584 字节值拷贝)
    ⚠ 必须快: 它堵在行情线程上, 这里花 1ms, 所有合约的行情就一起晚 1ms,
              柜台侧还可能因为来不及收而丢包。重活(落库/发网络/算大模型)
              请丢给自己建的队列线程。
    旧实现是每笔都 TThread.CreateAnonymousThread + Synchronize, 已经去掉了,
    原因见 CtpWinTrader.OnRtnDepthMarketData 上方的注释。 }
  // ---- 策略写在这里 ----
  // 注意: 想显示/记录什么, 先在 TMainFmx 里声明字段, 这里只赋值。
  //
  // if pData^.InstrumentID = 'rb2601' then
  // begin
  //   FLastRb := pData^.LastPrice;        // FLastRb: Double, 需先在类里声明
  //   FCtpWin.PostEvent('[策略] rb 最新=' + FloatToStrF(FLastRb, ffFixed, 18, 2));
  // end;
end;
procedure TMainFmx.FormKeyUp(Sender: TObject; var Key: Word; var KeyChar: Char;
  Shift: TShiftState);
begin
  {$IFDEF ANDROID}
  if (Key = 137) then // 如果按了虚拟键:返回键
    begin
      if backi =0 then
        begin

          {$IFDEF ANDROID}
          Toast('再按一次退出键退出APP！',TToastLength.ShortToast,TGravity.CENTER,50,50);
          {$ENDIF}

          {$IFDEF MSWINDOWS}
          TToast.Show('再按一次退出键退出APP！');
          {$ENDIF}
          key := 0 ;
          inc(backi);
          exit;
        end;
      MainActivity.finish;
      application.Terminate;
    end;
  {$ENDIF}
end;
procedure TMainFmx.FormShow(Sender: TObject);
begin
  // 订单表/计划表的"双击"操作。这里用代码绑定, 不写进 .fmx —— .fmx 里写错属性名在
  // 安卓上是表单载入就失败(表现为静默闪崩), 而代码写错只是编译不过, 好定位。
  // 安卓: 鸿蒙实测 OnCellClick/OnTap 都可能不来, 三条通道全绑上,
  // 由 150ms 去重保证同一次触摸只算一下(详见 OrdTapAt/PlanTapAt)。
  if grdOrd <> nil then
  begin
    {$IFDEF ANDROID}
    //grdOrd.OnTap := grdOrdTap;                      // 触摸点换算行列
    //grdOrd.OnClick := grdOrdClick;                  // 兜底: 选中行列
    grdOrd.OnCellClick := grdOrdCellClick;          // 兜底: 老接口
    {$ELSE}
    // 桌面双击撤单: 三个通道全绑, 哪一个先到就撤哪一次(OrdCancelAt 有 3 秒同单保护)。
    // 1) OnMouseDown + ssDouble —— 最可靠: 双击第二下的按下事件一定带 ssDouble;
    // 2) OnCellDblClick —— TGrid 自己的双击(部分版本/样式下不触发, 来了就用);
    // 3) OnCellClick —— 自己按 CellDbClickMaxTick(750ms) 判两下同格(兼容老版本)。
    grdOrd.OnMouseDown := grdOrdMouseDown;
    grdOrd.OnCellDblClick := grdOrdCellDblClick;
    grdOrd.OnCellClick := grdOrdCellClick;
    {$ENDIF}
  end;
  // 计划表: 双击某一行 = 切换该计划的启停状态(启动中 <-> 暂停)
  if grdPlan <> nil then
  begin
    {$IFDEF ANDROID}
    //grdPlan.OnTap := grdPlanTap;    // 这两个事件启用点击有误击事件
    //grdPlan.OnClick := grdPlanClick;
    grdPlan.OnCellClick := grdPlanCellClick;
    {$ELSE}
    grdPlan.OnCellDblClick := grdPlanCellDblClick;
    {$ENDIF}
  end;
  RectMask.Visible := False ;
  FWidth := 0;//Screen.Width ;
  {$IFDEF ANDROID}
    FOrdHoldTicks := 2;

  {$ELSE}
  MainFmx.tmr1.Interval := 100;  //在安卓模式下程序闪崩
  {$ENDIF}

end;
function TMainFmx.SelectedCfgId: Integer;
begin
  Result := -1;
  if (cbbIniFLst <> nil) and (cbbIniFLst.ItemIndex >= 0)
    and (FCfgIds <> nil) and (FCfgIds.Count > cbbIniFLst.ItemIndex) then
    Result := StrToIntDef(FCfgIds[cbbIniFLst.ItemIndex], -1);
end;
{ 任一下拉框选择变化: 先把另一个下拉框同步到同一项(防递归), 再按选中配置的
  CTPConFig.id 从数据库读参数回填 tbtmIni 页的各参数控件。 }
procedure TMainFmx.SyncIniCombo(Sender: TObject);
var
  Idx: Integer;
begin
  if FUpdatingIni then
    Exit;
  if not ((Sender = cbbIniFLst) or (Sender = cbbIniFLst2)) then
    Exit;
  Idx := TComboBox(Sender).ItemIndex;
  FUpdatingIni := True;
  try
    // 两个下拉框保持同一选中项
    cbbIniFLst.ItemIndex := Idx;
    cbbIniFLst2.ItemIndex := Idx;
  finally
    FUpdatingIni := False;
  end;
  if (Idx >= 0) and (FCfgIds <> nil) and (FCfgIds.Count > Idx) then
  begin
    AddLog('[DB] 已选择配置: ' + cbbIniFLst.Items[Idx]);
    ApplyCfgToControls(StrToIntDef(FCfgIds[Idx], -1));
    btn1.Text := '删除配置';
  end;
end;
{ 按配置号 ACfgId 读数据库回填参数控件:
  1) CTPConFig: BrokerID/UserID/UserProductInfo/AuthCode/AppID(密码不在库中, 保留登录页输入);
  2) TDMDFrontLST: 按 CFGid 取服务器地址, FrontName=TDFRONT 进交易前置列表,
     MDFRONT 进行情前置列表, 第一个地址同时放进输入框。 }
procedure TMainFmx.ApplyCfgToControls(ACfgId: Integer);
var
  Q: TFDQuery;
  Addr, CfgName: string;
begin
  if ACfgId < 0 then
    Exit;
  if (con1 = nil) or (not con1.Connected) then
  begin
    AddLog('[DB] 数据库未连接, 无法回填配置');
    Exit;
  end;
  Q := TFDQuery.Create(nil);
  try
    // 1) 主表参数 -> 控件
    Q.Connection := con1;
    Q.SQL.Text := 'select CFGNAME, BrokerID, UserID, UserProductInfo, AuthCode, AppID,'
      + ' Production, FlowPath from CTPConFig where id = :id';
    Q.ParamByName('id').AsInteger := ACfgId;
    Q.Open;
    if Q.Eof then
    begin
      AddLog('[DB] 找不到配置 id=' + IntToStr(ACfgId));
      Exit;
    end;
    CfgName := Trim(Q.FieldByName('CFGNAME').AsString);
    edtBrokerID.Text := Trim(Q.FieldByName('BrokerID').AsString);
    edtusername.Text := Trim(Q.FieldByName('UserID').AsString);
    edtProduct.Text  := Trim(Q.FieldByName('UserProductInfo').AsString);
    edtAuthCode.Text := Trim(Q.FieldByName('AuthCode').AsString);
    edtAppID.Text    := Trim(Q.FieldByName('AppID').AsString);
    // Production: NULL 按生产(1)处理; 显式存 0 才是评测
    if Q.FieldByName('Production').IsNull then
      FCurProduction := 1
    else
      FCurProduction := Q.FieldByName('Production').AsInteger;
    FCurFlowPath := Trim(Q.FieldByName('FlowPath').AsString);
    Q.Close;
    // 2) 前置地址
    lstTDFront.Items.BeginUpdate;
    lstMDFront.Items.BeginUpdate;
    try
      lstTDFront.Items.Clear;
      lstMDFront.Items.Clear;
      Q.SQL.Text := 'select FrontName, FrontAddress from TDMDFrontLST'
        + ' where CFGid = :id order by id';
      Q.ParamByName('id').AsInteger := ACfgId;
      Q.Open;
      while not Q.Eof do
      begin
        Addr := Trim(Q.FieldByName('FrontAddress').AsString);
        if Addr <> '' then
        begin
          if SameText(Trim(Q.FieldByName('FrontName').AsString), 'TDFRONT') then
            lstTDFront.Items.Add(Addr)
          else
            lstMDFront.Items.Add(Addr);
        end;
        Q.Next;
      end;
      Q.Close;
    finally
      lstTDFront.Items.EndUpdate;
      lstMDFront.Items.EndUpdate;
    end;

  finally
    Q.Free;
  end;
  // 第一个前置地址放进输入框, 添加/删除按钮复位为添加态
  if lstTDFront.Items.Count > 0 then
    edtTDFrontAddress.Text := lstTDFront.Items[0]
  else
    edtTDFrontAddress.Text := '';
  if lstMDFront.Items.Count > 0 then
    edtMDFrontAddress.Text := lstMDFront.Items[0]
  else
    edtMDFrontAddress.Text := '';
  btnTDFront.Text := '添加';
  btnMDFront.Text := '添加';
  AddLog('[DB] 已回填 ' + CfgName + ': BrokerID=' + edtBrokerID.Text
    + ' UserID=' + edtusername.Text
    + ' 交易前置 ' + IntToStr(lstTDFront.Items.Count) + ' 个, 行情前置 '
    + IntToStr(lstMDFront.Items.Count) + ' 个');
end;
{ 保存配置到数据库(不再是 ini 文件):
  同名配置覆盖(UPDATE), 否则新增(INSERT); 先写 CTPConFig 主表,
  再按 CFGid 重建 TDMDFrontLST 里的前置地址。密码不入库(表无该字段)。 }
procedure TMainFmx.DoDelCfg(const AName: string);
var
  Q: TFDQuery;
  I, CfgId: Integer;
  Name1, S: string;
begin
  Name1 := Trim(AName);
  if Name1 = '' then
    Exit;
  Q := TFDQuery.Create(nil);
  try
    try
      Q.Connection := con1;
      // 已存在同名 -> 覆盖; 否则新增。char(30) 字段可能带尾部空格, 用 upper(trim()) 比较
      CfgId := -1;
      Q.SQL.Text := 'select id from CTPConFig where upper(trim(CFGNAME)) = :n order by id';
      Q.ParamByName('n').AsString := UpperCase(Name1);
      Q.Open;
      if not Q.Eof then
        CfgId := Q.FieldByName('id').AsInteger;
      Q.Close;
      if CfgId >= 0 then
      begin
        Q.SQL.Text := 'delete from  CTPConFig where id = :id ';
        Q.ParamByName('id').AsInteger  := CfgId;
        Q.ExecSQL;
      end;
      // 前置地址: 先删旧再插新, 顺序即优先级
      Q.SQL.Text := 'delete from TDMDFrontLST where CFGid = :id';
      Q.ParamByName('id').AsInteger := CfgId;
      Q.ExecSQL;
    except
      on e:Exception do  AddLog('[DB] 删除配置: ' + Name1 + ' (' + S + ')出错：'+e.Message, True);
    end;
  finally
    Q.Free;
  end;
  S := 'id=' + IntToStr(CfgId);
  AddLog('[DB] 已删除配置: ' + Name1 + ' (' + S + ')', True);
  // 刷新两个下拉框并选中新保存的配置(触发回填, 立即看到保存结果)
  FillIniList;
end;
{ 保存配置到数据库(不再是 ini 文件):
  同名配置覆盖(UPDATE), 否则新增(INSERT); 先写 CTPConFig 主表,
  再按 CFGid 重建 TDMDFrontLST 里的前置地址。密码不入库(表无该字段)。 }
procedure TMainFmx.DoSaveCfg(const AName: string);
var
  Q: TFDQuery;
  I, CfgId: Integer;
  Name1, S: string;
begin
  Name1 := Trim(AName);
  if Name1 = '' then
    Exit;
  Q := TFDQuery.Create(nil);
  try
    try
      Q.Connection := con1;
      // 已存在同名 -> 覆盖; 否则新增。char(30) 字段可能带尾部空格, 用 upper(trim()) 比较
      CfgId := -1;
      Q.SQL.Text := 'select id from CTPConFig where upper(trim(CFGNAME)) = :n order by id';
      Q.ParamByName('n').AsString := UpperCase(Name1);
      Q.Open;
      if not Q.Eof then
        CfgId := Q.FieldByName('id').AsInteger;
      Q.Close;
      if CfgId < 0 then
      begin
        Q.SQL.Text := 'insert into CTPConFig (CFGNAME, BrokerID, UserID, InvestorID,'
          + ' UserProductInfo, AuthCode, AppID, Production, FlowPath)'
          + ' values (:n, :b, :u, :i, :p, :a, :ap, :prod, :f)';
        Q.ParamByName('n').AsString    := Name1;
        Q.ParamByName('b').AsString    := Trim(edtBrokerID.Text);
        Q.ParamByName('u').AsString    := Trim(edtusername.Text);
        Q.ParamByName('i').AsString    := Trim(edtusername.Text);  // InvestorID = UserID
        Q.ParamByName('p').AsString    := Trim(edtProduct.Text);
        Q.ParamByName('a').AsString    := Trim(edtAuthCode.Text);
        Q.ParamByName('ap').AsString   := Trim(edtAppID.Text);
        Q.ParamByName('prod').AsInteger := FCurProduction;
        Q.ParamByName('f').AsString    := FCurFlowPath;
        Q.ExecSQL;
        CfgId := con1.ExecSQLScalar('select last_insert_rowid()');
      end
      else
      begin
        Q.SQL.Text := 'update CTPConFig set BrokerID=:b, UserID=:u, InvestorID=:i,'
          + ' UserProductInfo=:p, AuthCode=:a, AppID=:ap, Production=:prod, FlowPath=:f'
          + ' where id = :id';
        Q.ParamByName('b').AsString    := Trim(edtBrokerID.Text);
        Q.ParamByName('u').AsString    := Trim(edtusername.Text);
        Q.ParamByName('i').AsString    := Trim(edtusername.Text);
        Q.ParamByName('p').AsString    := Trim(edtProduct.Text);
        Q.ParamByName('a').AsString    := Trim(edtAuthCode.Text);
        Q.ParamByName('ap').AsString   := Trim(edtAppID.Text);
        Q.ParamByName('prod').AsInteger := FCurProduction;
        Q.ParamByName('f').AsString    := FCurFlowPath;
        Q.ParamByName('id').AsInteger  := CfgId;
        Q.ExecSQL;
      end;
      // 前置地址: 先删旧再插新, 顺序即优先级
      Q.SQL.Text := 'delete from TDMDFrontLST where CFGid = :id';
      Q.ParamByName('id').AsInteger := CfgId;
      Q.ExecSQL;
      Q.SQL.Text := 'insert into TDMDFrontLST (CFGid, FrontName, FrontAddress)'
        + ' values (:id, :n, :a)';
      for I := 0 to lstTDFront.Items.Count - 1 do
      begin
        Q.ParamByName('id').AsInteger := CfgId;
        Q.ParamByName('n').AsString   := 'TDFRONT';
        Q.ParamByName('a').AsString   := Trim(lstTDFront.Items[I]);
        Q.ExecSQL;
      end;
      for I := 0 to lstMDFront.Items.Count - 1 do
      begin
        Q.ParamByName('id').AsInteger := CfgId;
        Q.ParamByName('n').AsString   := 'MDFRONT';
        Q.ParamByName('a').AsString   := Trim(lstMDFront.Items[I]);
        Q.ExecSQL;
      end;
    except
      on e:Exception do  AddLog('[DB] 保存配置: ' + Name1 + ' (' + S + ')出错：'+e.Message, True);
    end;
  finally
    Q.Free;
  end;
  S := 'id=' + IntToStr(CfgId);
  AddLog('[DB] 已保存配置: ' + Name1 + ' (' + S + ')'
    + ' 交易前置 ' + IntToStr(lstTDFront.Items.Count) + ' 个', True);
  // 刷新两个下拉框并选中新保存的配置(触发回填, 立即看到保存结果)
  FillIniList;
  if FCfgIds <> nil then
  begin
    I := FCfgIds.IndexOf(IntToStr(CfgId));
    if I >= 0 then
      cbbIniFLst.ItemIndex := I;
  end;
end;
{ 用当前控件参数在程序私有目录生成登录 ini(Java 侧解析器格式不变):
  Front1..N 交易前置, MdFront1..N 行情前置。返回全路径, 失败返回空串。 }
function TMainFmx.BuildLoginIni: string;
var
  Lines: TStringList;
  I: Integer;
  Path: string;
begin
  Result := '';
  if lstTDFront.Items.Count = 0 then
  begin
    AddLog('[INI] 交易前置列表为空, 无法生成登录配置', True);
    Exit;
  end;
  Path := System.IOUtils.TPath.Combine(System.IOUtils.TPath.GetDocumentsPath, 'ctp_login.ini');
  Lines := TStringList.Create;
  try
    Lines.Add('; CTP 登录配置 - 由 APP 界面生成 '
      + FormatDateTime('yyyy-mm-dd hh:nn:ss', Now));
    Lines.Add('; 键名不区分大小写; 以 ; 或 # 开头是注释');
    Lines.Add('[Login]');
    // 交易前置(顺序即优先级)
    for I := 0 to lstTDFront.Items.Count - 1 do
      Lines.Add(Format('Front%d = %s', [I + 1, lstTDFront.Items[I]]));
    // 行情前置
    for I := 0 to lstMDFront.Items.Count - 1 do
      Lines.Add(Format('MdFront%d = %s', [I + 1, lstMDFront.Items[I]]));
    Lines.Add('BrokerID = ' + Trim(edtBrokerID.Text));
    Lines.Add('UserID = ' + Trim(edtusername.Text));
    Lines.Add('Password = ' + edtpassword.Text);
    Lines.Add('InvestorID = ' + Trim(edtusername.Text));
    Lines.Add('UserProductInfo = ' + Trim(edtProduct.Text));
    Lines.Add('AuthCode = ' + Trim(edtAuthCode.Text));
    Lines.Add('AppID = ' + Trim(edtAppID.Text));
    Lines.Add('; 1 = 生产环境, 0 = 评测环境');
    Lines.Add('Production = ' + IntToStr(FCurProduction));
    Lines.Add('; 流文件目录, 留空 = 应用私有目录/ctpflow');
    Lines.Add('FlowPath = ' + FCurFlowPath);
    try
      // UTF-8 无 BOM; Java 侧解析器对 BOM/CRLF 均兼容
      System.IOUtils.TFile.WriteAllText(Path, Lines.Text, TEncoding.UTF8);
      Result := Path;
    except
      on E: Exception do
        AddLog('[INI] 生成登录配置失败: ' + E.Message, True);
    end;
  finally
    Lines.Free;
  end;
end;
{ 登录完成后删除私有目录的临时登录 ini(一次性凭据文件, 不留在设备上)。 }
procedure TMainFmx.DeleteLoginIni;
var
  Path: string;
begin
  Path := System.IOUtils.TPath.Combine(System.IOUtils.TPath.GetDocumentsPath, 'ctp_login.ini');
  try
    if System.IOUtils.TFile.Exists(Path) then
    begin
      System.IOUtils.TFile.Delete(Path);
      AddLog('[INI] 已删除临时登录配置: ' + Path);
    end;
  except
    on E: Exception do
      AddLog('[INI] 删除临时登录配置失败: ' + E.Message);
  end;
end;
procedure TMainFmx.cmbOrdACondExit(Sender: TObject);
begin
  MycmbOrdCondExit(cmbOrdACond,rbOrdAClose);
end;

procedure TMainFmx.cmbOrdBCondExit(Sender: TObject);
begin
  MycmbOrdCondExit(cmbOrdBCond,rbOrdBClose);
end;

procedure TMainFmx.con1AfterConnect(Sender: TObject);
begin
  try
    con1.ExecSQL(Format('create table if not exists CTPConFig (id integer primary key autoincrement,CFGNAME char(30) ,'+
                        'BrokerID char(9),UserID char(30) ,InvestorID char(30),'+
                        'UserProductInfo char(40),AuthCode char(40),AppID char(40),Production integer DEFAULT (1),'+
                        'FlowPath char(240))', []),false );

    con1.ExecSQL(Format('create table if not exists TDMDFrontLST (id integer primary key autoincrement,CFGid integer,'+
                          'FrontName char(8),FrontAddress char(30))', []),false );

    con1.ExecSQL(Format('create table if not exists APP_PARAMS (id integer primary key autoincrement,'+
                        'cbblstindex integer default(0),isbuy integer default (0),isopen integer default (0),'+
                        'vols integer default (1),SubInsEdt char(32),cbbqqlstindex integer default(0),'+
                        'SubInsLST char(250) default ''000001.sh,399001.sz,000300.sh,510300.sh,588000.sh,159915.sz,rb2707,c2707,m2707'')',
                         []),false );
    con1.ExecSQL(Format('create table if not exists OrderPlanLST (id integer primary key autoincrement,AccName char(80),'+
                          'OrderInsName char(80),UnderInsName char(80),Trigger char(8),TrigPrice real,isbuy integer default (-1),isopen integer default (-1),'+
                          'volume integer default (1),cancleordertime integer default (5),ordercount integer default (5),'+
                          'IsOvered char(8) default ''未完成'',RunState char(8) default ''启动中'')', []),false );

    con1.ExecSQL(Format('create table if not exists QQSetIni (id integer primary key autoincrement,setname char(36),BaseJgint real,'+
                          'isbuy integer ,isopen integer ,OpenJgint real,priceunit real,priceunit2 integer,zyzxdou real,zyzxdou2 real,'+
                          'zyzxdou3 real)', []),false );

    try
      con1.ExecSQL('alter table OrderPlanLST add column AccName char(80)');
    except
    end;
    try
      con1.ExecSQL('alter table APP_PARAMS add column cbbqqlstindex integer default(0)');
    except
    end;
    try
      con1.ExecSQL('alter table APP_PARAMS add column vols integer default (1)');
    except
    end;
    try
      con1.ExecSQL('alter table APP_PARAMS add column cbblstindex integer default (0)');
    except
    end;
    try
      con1.ExecSQL('alter table APP_PARAMS add column SubInsEdt char(32)');
    except
    end;
    try
      con1.ExecSQL('alter table APP_PARAMS add column SubInsLST char(250) '+
                    'default ''000001.sh,399001.sz,000300.sh,510300.sh,588000.sh,159915.sz,rb2707,c2707,m2707''');
    except
    end;
    try
      con1.ExecSQL('alter table QQSetIni add column OpenJgint real');
    except
    end;
    // 老库升级: 用 pragma 查列, 缺哪列补哪列(表已存在时 create 不会加列)。 SubInsEdt
    // 单独 try 包住: 补列失败也不能挡住后面的 PlanLoadFromDB。
    try
      var qcol := TFDQuery.Create(nil);
      try
        qcol.Connection := con1;
        var hasVol := False;
        var hasRun := False;
        qcol.SQL.Text := 'pragma table_info(OrderPlanLST)';
        qcol.Open;
        while not qcol.Eof do
        begin
          if SameText(qcol.FieldByName('name').AsString, 'volume') then
            hasVol := True;
          if SameText(qcol.FieldByName('name').AsString, 'RunState') then
            hasRun := True;
          qcol.Next;
        end;
        qcol.Close;
        if not hasVol then
          con1.ExecSQL('alter table OrderPlanLST add column volume integer default (1)');
        if not hasRun then
          con1.ExecSQL('alter table OrderPlanLST add column RunState char(8) default ''启动中''');
        
      finally
        qcol.Free;
      end;
    except
      on E: Exception do
        AddLog('[计划] 检查/补列失败: ' + E.Message);
    end;

    var vsqltext:= 'insert into CTPConFig (CFGNAME ,BrokerID ,UserID ,InvestorID,UserProductInfo ,AuthCode ,AppID ,'+
                        'Production ,FlowPath) select ''CTP开放平台7_24小时'',''9999'',''11566'',''11566'',''TopViewv'','+
                        '''0000000000000000'',''simnow_client_test'',1,''flow'' where not exists (select * from CTPConFig)';
    con1.ExecSQL(vsqltext);
    vsqltext:= 'insert into TDMDFrontLST (CFGid ,FrontName ,FrontAddress ) select 1,''TDFRONT'',''tcp://724.openctp.cn:30001'' '+
                'where not exists (select * from TDMDFrontLST)';
    con1.ExecSQL(vsqltext);
    vsqltext:= 'insert into TDMDFrontLST (CFGid ,FrontName ,FrontAddress ) select 1,''MDFRONT'',''tcp://724.openctp.cn:30011'' '+
                'where not exists (select * from TDMDFrontLST where id=2)';
    con1.ExecSQL(vsqltext);

    vsqltext:= 'insert into QQSetIni (setname,isbuy,isopen,BaseJgint,OpenJgint,priceunit ,priceunit2,zyzxdou,zyzxdou2,zyzxdou3 ) '+
                'select ''科创50期权卖方参数'',0,1,0.05,0.1,1000,50,0.0,0.0,0.0 where not exists (select * from QQSetIni where id=1)';
    con1.ExecSQL(vsqltext);

    vsqltext:= 'insert into QQSetIni (setname,isbuy,isopen,BaseJgint,OpenJgint,priceunit ,priceunit2,zyzxdou,zyzxdou2,zyzxdou3 ) '+
                'select ''科创50期权买方参数'',1,1,0.1,0.1,1000,50,0.0,0.0,0.0 where not exists (select * from QQSetIni where id=2)';
    con1.ExecSQL(vsqltext);

    vsqltext:= 'insert into QQSetIni (setname,isbuy,isopen,BaseJgint,OpenJgint,priceunit ,priceunit2,zyzxdou,zyzxdou2,zyzxdou3 ) '+
                'select ''科创50期权卖方老参数'',0,1,0.1,0.1,1000,50,0.005,0.006,0.015 where not exists (select * from QQSetIni where id=3)';
    con1.ExecSQL(vsqltext);
  except
    on e:Exception do
      begin
        AddLog(Format('创建数据表错误 %s',[e.Message]),True);
      end;
  end;
end;
procedure TMainFmx.btnMdSubClick(Sender: TObject);
var
  S: string;
begin
  if edtMdInstr = nil then
    Exit;
  S := Trim(edtMdInstr.Text);
  if S = '' then
  begin
    AddLog('[MD] 请先输入合约代码',True);
    Exit;
  end;
  {$IFDEF MSWINDOWS}
  if FStockMd <> nil then
    begin
      FStockMd.Subscribe(S);
      FStockMd.SubscribeSP(S);
    end
  else
    AddLog('[STK] 股票行情未就绪', True);
  Sleep(300);
  if FCtpWin <> nil then
    FCtpWin.Subscribe(S)
  else
    AddLog('[MD] 期货行情未就绪', True);
  

  {$ELSE}
  try
    Ctp.mdSubscribe(StringToJString(S));
  except
    on E: Exception do
      AddLog('[MD] 订阅异常: ' + E.Message,True);
  end;
  {$ENDIF}
end;

procedure TMainFmx.btnMdUnsubClick(Sender: TObject);
var
  S: string;
begin
  if edtMdInstr = nil then
    Exit;
  S := Trim(edtMdInstr.Text);
  if S = '' then
  begin
    AddLog('[MD] 请先输入要退订的合约代码(或点行内「退订」按钮)');
    Exit;
  end;
  {$IFDEF MSWINDOWS}
  if FCtpWin <> nil then
    FCtpWin.UnSubscribe(S)
  else
    AddLog('[MD] 行情未就绪', True);
  if FStockMd <> nil then
    FStockMd.UnSubscribe(S)
  else
    AddLog('[STK] 股票行情未就绪', True);
  {$ELSE}
  try
    Ctp.mdUnsubscribe(StringToJString(S));
  except
    on E: Exception do
      AddLog('[MD] 退订异常: ' + E.Message);
  end;
  {$ENDIF}
end;
procedure TMainFmx.BtnOkClick(Sender: TObject);
begin
  // 示例校验：非空
  if Trim(EditInput.Text) = '' then
  begin
    AddLog('配置名不能为空',true);
    Exit;
  end;
  CloseDialog(mmo1,EditInput,mrOk,FCallback,RectMask);
end;
{ 事件统一分发: 行情快照(MDQ|)不进日志, 只把"该合约最新一条"塞进合并缓冲,
  由 tmr1Timer 调 FlushQuotes 一次性刷 UI; 其它照常进日志。
  说明: HandleEvent 只在主线程(tmr1Timer)里被调用, 所以这里不需要加锁。
  绝对不要在每条 MDQ 上开线程: 一个合约每秒 2 笔, 10 个合约 3 分钟就是上千个线程,
  且 TThread.Queue 会把每条快照排成 UI 队列, 队列只会越积越多 → 内存涨、界面卡死。 }
procedure TMainFmx.HandleEvent(const AEvent: string);
var
  P1, P2, P3: Integer;
begin
  if AEvent.StartsWith('MDQ|', True) then
  begin
    {$IFDEF ANDROID}
    FALastTick := Now;              // 行情活跃标志: tmr1 据此决定是否周期重查资金/持仓
    {$ENDIF}
    P1 := Pos('|', AEvent);                 // MDQ 之后第 1 个分隔符
    P2 := Pos('|', AEvent, P1 + 1);         // 合约名之后的分隔符
    if (P1 > 0) and (P2 > P1 + 1) then
    begin
      {$IFDEF ANDROID}
      // 持久最新价缓存: FQuotePending 会被 FlushQuotes 处理完清空, 持仓行/浮盈列
      // 要用的最新价必须存在这里, 否则两次 tick 之间 AndroidLastPrice 几乎总是 0。
      // 原文形如 MDQ|合约|最新|买一|卖一|...  → 取第 3 段(最新价)原文。
      if FLastPriceCache <> nil then
      begin
        P3 := Pos('|', AEvent, P2 + 1);
        if P3 > P2 + 1 then
          FLastPriceCache.Values[Copy(AEvent, P1 + 1, P2 - P1 - 1)] :=
            Copy(AEvent, P2 + 1, P3 - P2 - 1);
      end;
      // 整条快照也留一份: 下单面板要买一/卖一/量, 只存最新价不够。
      // 每个合约覆盖式存一条, 条目数 = 订阅合约数, 不会涨。
      if FLastMq <> nil then
        FLastMq.Values[Copy(AEvent, P1 + 1, P2 - P1 - 1)] := AEvent;
      {$ENDIF}
      // 同一个合约反复覆盖, 缓冲里最多只有"合约个数"条, 永远不会涨。
      // 存的是**整条原始事件**, 刷新时直接 Split 即可 —— 不要再自己拼 "MDQ|" + 片段,
      // 那样会漏掉合约名, Parts 整体前移一位, 表格里"合约名"就显示成最新价了。
      if FQuotePending <> nil then
        FQuotePending.Values[Copy(AEvent, P1 + 1, P2 - P1 - 1)] := AEvent;
    end;
    Exit;
  end;
  // 订单表: [ORDER](报单回报) / [TRADE](成交回报) 是安卓 Java 桥推上来的文本,
  // Windows 端订单直接来自账本快照(OrdLoadWin), 不会进这两个分支。
  // 单条解析出错只影响这一行, 不能把后面的日志/状态机带断。
  {$IFDEF ANDROID}   // [ORDER]/[TRADE] 只有安卓 Java 桥会推, Windows 走账本快照
  if AEvent.StartsWith('[ORDER]', True) then
  begin
    try
      OrdApplyOrderText(AEvent);
    except
      on E: Exception do
        AddLog('[订单表] 解析报单回报异常: ' + E.ClassName + ': ' + E.Message);
    end;
  end
  else if AEvent.StartsWith('[TRADE]', True) then
  begin
    try
      OrdApplyTradeText(AEvent);
    except
      on E: Exception do
        AddLog('[订单表] 解析成交回报异常: ' + E.ClassName + ': ' + E.Message);
    end;
  end;
  {$ENDIF}
  {$IFDEF ANDROID}
  // 安卓: 资金/持仓 UI 的数据源就是这些文本事件, 解析+刷界面在异常时也不能断轮询
  try
    AndroidBookEvent(AEvent);
  except
    on E: Exception do
      AddLog('[账本] 安卓事件解析异常: ' + E.Message);
  end;
  {$ENDIF}
  AddLog(AEvent);
  // 行情登录成功(两端文本一致: Windows 由 CtpWinTrader, 安卓由 Java 桥推)
  // → 把计划里预存的合约统一订阅一次
  if Pos('[MD] 行情登录成功', AEvent) > 0 then
  begin
    FMdLoggedIn := True;
    SubscribeSavedMdList(False);       // 上次保存的行情表合约(期货部分)
    PlanSubscribePending;
  end;
  // 股票行情登录成功(Windows 华泰奇点; 安卓没有股票行情) → 补订列表里的股票/指数
  if Pos('[STK] 股票行情登录成功', AEvent) > 0 then
    SubscribeSavedMdList(True);
  // [SYS] 登录成功 → 删除临时登录 ini + 启动行情
  if (not FMdStarted) and (Pos('[SYS] 登录成功', AEvent) > 0) then
  begin
    FMdStarted := True;
    edtusername.Enabled := false ; //登录成功完成后禁用账户名称输入框
    DeleteLoginIni;   // 登录完成, 私有目录的一次性登录 ini 立即删除
    try
      FMdLoggedIn := False;           // 新会话: 等 [MD] 行情登录成功 再补订计划合约
      {$IFDEF MSWINDOWS}
      var tmplst:TStringList ;
      tmplst := TStringList.Create ;
      tmplst.Assign(lstMDFront.Items);
      FCtpWin.StartMD(tmplst, Trim(edtBrokerID.Text),
        Trim(edtusername.Text), Trim(edtpassword.Text));
      AddLog('[MD] 已请求启动行情, 等待行情前置连接...');
      tmplst.Clear ;
      tmplst.Free ;
      {$ELSE}
      Ctp.mdStart;
      AddLog('[MD] 已请求启动行情, 等待行情前置连接...');
      {$ENDIF}
      // 启动(或重连)后把未完成的计划读回来继续跑; 已完成的也读进来做历史展示
      PlanLoadFromDB;
    except
      on E: Exception do
        AddLog('[MD] 启动行情异常: ' + E.Message);
    end;
  end;
  // 交易会话结束(释放/断开)后, 允许下次登录重新启动行情
  if (Pos('API 已释放', AEvent) > 0) or (Pos('[SYS] 前置连接断开', AEvent) > 0)
    or (Pos('[MD] 行情前置断开', AEvent) > 0) then
  begin
    FMdStarted := False;
    FMdLoggedIn := False;              // 行情断了: 下次登录成功再统一补订
  end;
end;
{ 取合约对应的 item, 不存在则新建一行并放入行情表。FQuoteInstrs 与
  lv11.Items 按下标一一对应。 }
function TMainFmx.QuoteItem(const AInstr: string): TListViewItem;
var
  I: Integer;
begin
  if FQuoteInstrs = nil then
    FQuoteInstrs := TStringList.Create;
  I := FQuoteInstrs.IndexOf(AInstr);
  if I >= 0 then
  begin
    if I < lv11.Items.Count then
      Exit(lv11.Items[I]);
    // 表里已经没有这一行(用户清过/退订时序错位): 丢掉旧记录, 下面重建
    FQuoteInstrs.Delete(I);
  end;
  //if lv11.ItemHeight < 50 then
  //  lv11.ItemHeight := 52;
  // 只建行, 不预填内容:
  // 原来这里写 Item.Data['Text1..4'] := ... 用的是 TValue 字典, 而 UpdateQuote 又是
  // 通过 Objects.FindDrawable(...).Text 写 —— 两套机制混用(崩溃栈里正好出现
  // System.Rtti.TValue.Destroy / TListViewItem.CreateObjects)。现在统一只走 drawable,
  // 建行时不再写任何字符串, 第一帧行情进来就会把 17 个字段全部填满。
  {$IFDEF MSWINDOWS} CgMark(50); {$ENDIF}
  Result := lv11.Items.Add;
  FQuoteInstrs.Add(AInstr);
end;

{ 把 MDQ 事件的字段写入 item:
  Parts: 0=MDQ 1=合约 2=最新 3=昨结/昨收 4=开 5=高 6=低 7=成交量
         8=买一 9=买一量 10=卖一 11=卖一量 12=持仓 13=涨停 14=跌停 15=时间 16=毫秒
  颜色遵循国内惯例: 红涨绿跌。 }
procedure TMainFmx.UpdateQuote(const Parts: TArray<string>);  //刷新行情LISTVIEW事件
var
  Item: TListViewItem;
  Last, Pre, Chg: Double;
  ColMain, ColChg: TAlphaColor;
  function F(const S: string): Double;
  var
    Ok: Boolean;
  begin
    // 不用 StrToFloatDef: 它读 FormatSettings(区域设置), 而且非数字串要走转换分支
    Result := NFloat(S, 0, Ok);
  end;
  { 显示用: 字段本身不是有效数字(CTP 用 1.79E308 / 空串 表示"无此值"),
    统一显示 '--', 而不是一个 300 多位的大数。 }
  function NV(const S: string): string;
  var
    Ok: Boolean;
    V: Double;
  begin
    V := NFloat(S, 0, Ok);
    if Ok then
      begin
        if v<100 then Result := NFmt(V, 4)
        else Result := NFmt(V, 2);
      end
    else
      Result := '--';
  end;
  procedure SetText(ACode: Integer; const AName, AText: string;
    const AColor: TAlphaColor);
  var
    D: TListItemDrawable;
    T: TListItemText;
  begin
    {$IFDEF MSWINDOWS} CgMark(ACode); {$ENDIF}   // 崩溃日志里的"面包屑"= 正在写哪个字段
    // 原来写的是 FindDrawable(AName) as TListItemText:
    //   - 找不到时 as 对 nil 是安全的, 但如果找到的是别的类型的 drawable
    //     (外观被改过 / 正处在重建过程中), as 会抛 EInvalidCast,
    //     异常又是在 FMX 内部遍历 item 的过程中抛的, 收尾很容易踩到已释放对象;
    //   - 抛异常本身在高频路径上是纯开销。
    // 改成 is 判定: 类型不对就当没这个字段, 直接跳过, 不抛任何异常。
    D := Item.Objects.FindDrawable(AName);
    if (D = nil) or (not (D is TListItemText)) then
      Exit;
    T := TListItemText(D);
    // 内容没变就不赋: FMX 每次写 Text 都会把该行标记为脏并触发重排,
    // 行情每秒几十条时这一层 churn 是白烧的(闪、卡、堆碎片都由此而来)。
    if T.Text <> AText then
      T.Text := AText;
    if (AColor <> TAlphaColors.Null) and (T.TextColor <> AColor) then
      T.TextColor := AColor;
    if Length(AText)>12 then
      begin
        t.WordWrap := true ;
        t.Font.Size := 11 ;
      end;
  end;
begin
  if Length(Parts) < 16 then
    Exit;
  Item := QuoteItem(Parts[1]);
  Last := F(Parts[2]);
  Pre := F(Parts[3]);
  Chg := 0;
  if Pre > 0 then
    Chg := Last - Pre;
  var vfdstr,zdstr:string;
  vfdstr := '幅度 ';
  zdstr := '涨跌 ';
  if Pre <= 0 then
  begin
    ColMain := TAlphaColors.Black;
    ColChg := TAlphaColors.Dimgray;
  end
  else if Last > Pre then
  begin
    ColMain := TAlphaColors.Red;
    ColChg := TAlphaColors.Red;
    vfdstr := '涨 ';
    zdstr := '涨 ';
  end
  else if Last < Pre then
  begin
    ColMain := TAlphaColors.Green;
    ColChg := TAlphaColors.Green;
    vfdstr := '跌 ';
    zdstr := '跌 ';
  end
  else
  begin
    ColMain := TAlphaColors.Black;
    ColChg := TAlphaColors.Dimgray;
  end;
  if Length(Parts) > 17 then
    begin
      SetText(1, 'Text1', Parts[17], TAlphaColors.Null);
       // 合约名颜色用外观默认(steelblue)
    end
  else SetText(1, 'Text1', Parts[1], TAlphaColors.Null) ;

  SetText(2, 'Text2', '现价 ' + NV(Parts[2]), ColMain);
  //SetText(3, 'Text3', Format('%s%.2f',[zdstr,Chg]), ColChg); // NFmtSigned
  SetText(3, 'Text3', zdstr + NFmtSigned(Chg,4), ColChg); // NFmtSigned
  if Pre > 0 then
    begin
      SetText(4, 'Text4', vfdstr + NFmtSigned(Chg / Pre * 100,2) + '%', ColChg)
      //SetText(4, 'Text4', Format('%s%.2f',[vfdstr,Chg / Pre * 100]) + '%', ColChg)
    end
  else
    SetText(5, 'Text4', '--', ColChg);
  SetText(6, 'Text5', '现手 ' + Parts[7], TAlphaColors.Dimgray);
  SetText(7, 'Text6', '持仓 ' + Parts[12], TAlphaColors.Dimgray);
  SetText(8, 'Text7', Parts[15], TAlphaColors.Dimgray);
  SetText(9, 'Text8', '买一 ' + NV(Parts[8]), TAlphaColors.Red);
  SetText(10, 'Text9', Parts[9], TAlphaColors.Red);
  SetText(11, 'Text10', '卖一 ' + NV(Parts[10]), TAlphaColors.Green);
  SetText(12, 'Text11', Parts[11], TAlphaColors.Green);
  SetText(13, 'Text12', '昨收 ' + NV(Parts[3]), TAlphaColors.Dimgray);
  SetText(14, 'Text13', '最高 ' + NV(Parts[5]), TAlphaColors.Dimgray);
  SetText(15, 'Text14', '最低 ' + NV(Parts[6]), TAlphaColors.Dimgray);
  SetText(16, 'Text15', '涨停 ' + NV(Parts[13]), TAlphaColors.Dimgray);
  SetText(17, 'Text16', '跌停 ' + NV(Parts[14]), TAlphaColors.Dimgray);
  SetText(18, 'Text18', '开盘 ' + NV(Parts[4]), TAlphaColors.Dimgray);
  if Length(Parts) > 17 then SetText(19, 'Text19',  Parts[1], TAlphaColors.Null)
  else SetText(19, 'Text19',  '', TAlphaColors.Null);
end;
{ 批量刷新行情表: 每个合约只处理合并缓冲里的最新一条, 一次 BeginUpdate 刷完。
  tmr1 多久来一次, 界面就多久刷一次 —— 行情再快也不会堆积。 }
// 排查"几分钟后堆损坏崩溃"的二分开关见单元顶部 GQuoteUIRefresh
// (可从 exe 旁 ctpdbg.ini 的 UIQuoteRefresh=0 覆盖, 不用重编译)
procedure TMainFmx.FlushQuotes;
var
  I, N: Integer;
  S: string;
  Rows: array of TArray<string>;
begin
  if FQuoteFlush or (FQuotePending = nil) or (FQuotePending.Count = 0) then
    Exit;
  if not GQuoteUIRefresh then
  begin
    // 实验模式: 数据照收(供 [PERF] 观察事件量), 只是不刷 UI
    FQuotePending.Clear;
    Exit;
  end;
  if lv11 = nil then
    Exit;
  FQuoteFlush := True;
  try
    // ---- 第一遍: 先把"还没有行"的合约建出来, 必须在 BeginUpdate 之外 ----
    // 批量更新期间新增行时, FMX 要在这条新行上重建 ItemAppearance / TValue 字典,
    // 紧接着又被写入 17 个字符串 —— 崩溃栈里 CreateObjects → TValue.Destroy →
    // UStrClr → FreeMem(-1) 那一段就是这么来的。把建行挪出来, 两件事彻底分开。
    {$IFDEF MSWINDOWS} CgMark(61); {$ENDIF}
    N := FQuotePending.Count;
    SetLength(Rows, N);
    for I := 0 to N - 1 do
    begin
      // Values 里存的就是整条 "MDQ|合约|最新|..." 原文, 直接用, 保证 Parts 下标与原事件一致
      S := FQuotePending.ValueFromIndex[I];
      Rows[I] := S.Split(['|']);
      if (Length(Rows[I]) > 1) and SameText(Rows[I][0], 'MDQ') then
        QuoteItem(Rows[I][1]);
    end;
    // ---- 第二遍: 批量写值 ----
    {$IFDEF MSWINDOWS} CgMark(62); {$ENDIF}
    lv11.BeginUpdate;
    try
      for I := 0 to N - 1 do
        if Length(Rows[I]) > 1 then
          UpdateQuote(Rows[I]);
    finally
      lv11.EndUpdate;
    end;
  except
    // 刷新异常不能让定时器断掉; 但要留痕, 否则永远不知道是哪一类异常在偷偷发生
    on E: Exception do
      AddLog('[MD] 行情刷新异常(已忽略): ' + E.ClassName + ': ' + E.Message);
  end;
  {$IFDEF MSWINDOWS} CgMark(63); {$ENDIF}
  // 无论个别条解析是否出错, 处理完就清空, 保证缓冲不累积
  FQuotePending.Clear;
  FQuoteFlush := False;
end;
{ ==================== 交易页: 账户资金 + 持仓现状 ====================
  为什么用代码建、不画进 .fmx:
    · TGrid 的列与外观写进 .fmx 是几百行 XML, IDE 每次保存还会重排;
    · 列宽要按窗口宽度算, 代码里好调。
      (注意: 注释里绝对不能再出现左花括号加美元号, 那个右花括号会提前结束注释)
  数据来源分两路, 界面同一套:
  - Windows: FCtpWin.Book(本地账本)。它以上午登录后的柜台查询为基准, 之后由
    成交回报 + 行情逐笔推进 —— 所以这里是"实时"的, 不是查询时点的快照。
    刷新节奏: 每个 tick(1s) 取一次; 数值没变就整块跳过(签名比对), 不做无谓重绘。
  - 安卓: 没有本地账本, 数据来自 CtpBridge 推上来的文本事件([ACCT]/[POS]/[INST]),
    AndroidBookEvent 解析后经 AndroidBookRefresh 写进同一套控件。 }
procedure TMainFmx.BuildBookUI;
{const
  CAPS: array[0..7] of string = (
    '客户权益', '可用资金', '占用保证金', '风险度',
    '持仓盈亏', '平仓盈亏', '手续费', '冻结资金');
var
  Box, R1, R2, Head: TLayout;
  Line: TRectangle;
  I: Integer;
  // 一个资金格子: 上面灰色小标题, 下面黑色大数字
  function NewCell(AParent: TControl; const ATitle: string): TLabel;
  var
    Cell: TLayout;
    Cap: TLabel;
  begin
    Cell := TLayout.Create(Self);
    Cell.Parent := AParent;
    Cell.Align := TAlignLayout.Left;
    Cell.Width := 245;
    Cap := TLabel.Create(Self);
    Cap.Parent := Cell;
    Cap.Align := TAlignLayout.Top;
    Cap.Height := 20;
    Cap.Margins.Rect := TRectF.Create(16, 6, 4, 0);
    Cap.StyledSettings := [];
    Cap.TextSettings.Font.Family := 'Microsoft YaHei';
    Cap.TextSettings.Font.Size := 12;
    Cap.TextSettings.FontColor := $FF8A8A8A;
    Cap.Text := ATitle;
    Result := TLabel.Create(Self);
    Result.Parent := Cell;
    Result.Align := TAlignLayout.Client;
    Result.Margins.Rect := TRectF.Create(16, 0, 4, 4);
    Result.StyledSettings := [];
    Result.TextSettings.Font.Family := 'Microsoft YaHei';
    Result.TextSettings.Font.Size := 20;
    Result.TextSettings.Font.Style := [TFontStyle.fsBold];
    Result.TextSettings.FontColor := $FF1F1F1F;
    Result.TextSettings.VertAlign := TTextAlign.Center;
    Result.Text := '--';
  end;
  procedure AddCol(const AHeader: string; AWidth: Single);
  var
    C: TStringColumn;
  begin
    C := TStringColumn.Create(grdPos);
    C.Header := AHeader;
    C.Width := AWidth;
    grdPos.AddObject(C);
  end; }
begin
  if (tbtmTrade = nil) then
    Exit;
  // ---- ① 资金条: 两行, 每行 4 格 ----  or (grdPos <> nil)
  {Box := TLayout.Create(Self);
  Box.Parent := tbtmTrade;
  Box.Align := TAlignLayout.Top;
  Box.Height := 112;
  R1 := TLayout.Create(Self);
  R1.Parent := Box;
  R1.Align := TAlignLayout.Top;
  R1.Height := 55;
  R2 := TLayout.Create(Self);
  R2.Parent := Box;
  R2.Align := TAlignLayout.Top;
  R2.Height := 55;
  Line := TRectangle.Create(Self);
  Line.Parent := Box;
  Line.Align := TAlignLayout.Bottom;
  Line.Height := 1;
  Line.Fill.Color := $FFE3E3E3;
  Line.Stroke.Kind := TBrushKind.None;  }

  FAccVal[0] := lblM0 ;
  FAccVal[1] := lblM1 ;
  FAccVal[2] := lblM2 ;
  FAccVal[3] := lblM3 ;
  FAccVal[4] := lblM4 ;
  FAccVal[5] := lblM5 ;
  FAccVal[6] := lblM6 ;
  FAccVal[7] := lblM7 ;

  {for I := 0 to 3 do
    FAccVal[I] := NewCell(R1, CAPS[I]);
  for I := 4 to 7 do
    FAccVal[I] := NewCell(R2, CAPS[I]);
  // ---- ② 持仓标题 ----
  Head := TLayout.Create(Self);
  Head.Parent := tbtmTrade;
  Head.Align := TAlignLayout.Top;
  Head.Height := 32;
  lblPosHead := TLabel.Create(Self);
  lblPosHead.Parent := Head;
  lblPosHead.Align := TAlignLayout.Client;
  lblPosHead.Margins.Rect := TRectF.Create(16, 0, 8, 0);
  lblPosHead.StyledSettings := [];
  lblPosHead.TextSettings.Font.Family := 'Microsoft YaHei';
  lblPosHead.TextSettings.Font.Size := 13;
  lblPosHead.TextSettings.FontColor := $FF606060;
  lblPosHead.TextSettings.VertAlign := TTextAlign.Center;
  lblPosHead.Text := '持仓现状  —  登录后自动从柜台取基准, 行情驱动实时盈亏';  }
  // ---- ③ 持仓表 ----
  {grdPos := TGrid.Create(Self);
  grdPos.Parent := tbtmTrade;
  grdPos.Align := TAlignLayout.Client;
  grdPos.Margins.Rect := TRectF.Create(8, 0, 8, 8);
  // 只动这两项: Editing 去掉(只读), RowSelect 加上(整行高亮); 其余保持默认
  grdPos.Options := grdPos.Options - [TGridOption.Editing] + [TGridOption.RowSelect];
  grdPos.RowHeight := 30;
  grdPos.DefaultDrawing := False;      // 自己画: 多红/空绿、盈亏红绿
  grdPos.OnDrawColumnCell := grdPosDrawColumnCell;
  // 行数据容器: 新版 TGrid 没有 Cells 属性, 显示内容自己存这里(先建好再动 RowCount,
  // 否则设置 RowCount 触发重绘时自绘事件会读到空指针)
  FPosRows := TStringList.Create;
  grdPos.RowCount := 0;
  AddCol('合约',       150);
  AddCol('方向',        70);
  AddCol('今仓',        70);
  AddCol('昨仓',        70);
  AddCol('持仓均价',   120);
  AddCol('最新价',     120);
  AddCol('浮动盈亏',   150);
  AddCol('占用保证金', 150);  }
  FPosRows := TStringList.Create;
  grdPos.RowCount := 0;
end;
{$IFDEF MSWINDOWS}
procedure TMainFmx.RefreshBookUI;
var
  A: TAccountSnap;
  Ps: TArray<TPositionSnap>;
  Sig: string;
  I, R, NCnt, Lots: Integer;
  function Money(V: Double): string;
  begin
    Result := FormatFloat('#,##0.00', V);
  end;
  function Signed(V: Double): string;
  begin
    if V > 0 then
      Result := '+' + Money(V)
    else
      Result := Money(V);
  end;
  procedure PutRow(ARow: Integer; const Instr, Dir: string; TD, YD: Integer;
    Avg, Last, Pl, Mgn: Double);
  begin
    // 新版 TGrid 没有 Cells, 写到 FPosRows(每行 8 格用 Tab 分隔), 自绘时再拆
    while FPosRows.Count <= ARow do
      FPosRows.Add('');
    FPosRows[ARow] := Instr + #9 + Dir + #9 + IntToStr(TD) + #9 + IntToStr(YD) + #9 +
      FormatFloat('#,##0.0##', Avg) + #9 + FormatFloat('#,##0.0##', Last) + #9 +
      Signed(Pl) + #9 + Money(Mgn);
  end;
begin
  if (FCtpWin = nil) or (grdPos = nil) or (lblPosHead = nil) then
    Exit;
  try
    A := FCtpWin.Book.AccountOf;
    Ps := FCtpWin.Book.PositionsOf;
  except
    on E: Exception do
    begin
      if not FBookErrLogged then
      begin
        FBookErrLogged := True;
        AddLog('[账户] 取本地账本异常: ' + E.Message);
      end;
      Exit;
    end;
  end;
  { 数据签名: 把会显示出来的数值拼成一个串, 与上次比较。
    一样就直接返回 —— 每秒无脑重写几十个单元格, 界面会闪, 也白费 CPU。
    只拼数值不拼时间, 所以"行情没动、也没成交"时这里一次都不会进来。 }
  Sig := Format('%.2f|%.2f|%.2f|%.1f|%.2f|%.2f|%.2f|%.2f|%d',
    [A.Balance, A.Available, A.CurrMargin, A.RiskDegree, A.PositionProfit,
     A.CloseProfit, A.Commission, A.FrozenMargin + A.FrozenCommission,
     Length(Ps)]);
  for I := 0 to High(Ps) do
    Sig := Sig + Format('#%s,%d,%d,%d,%d,%.4f,%.4f,%.4f,%.4f,%.4f',
      [Ps[I].InstrumentID, Ps[I].LongVol, Ps[I].LongTD, Ps[I].LongYD,
       Ps[I].ShortVol, Ps[I].LongPrice, Ps[I].ShortPrice, Ps[I].LastPrice,
       Ps[I].LongProfit + Ps[I].ShortProfit, Ps[I].Margin]);
  if Sig = FBookSig then
    Exit;
  FBookSig := Sig;
  // ---- 资金 ----
  try
    if A.Ready then
    begin
      FAccVal[0].Text := Money(A.Balance);
      FAccVal[1].Text := Money(A.Available);
      FAccVal[2].Text := Money(A.CurrMargin);
      FAccVal[3].Text := FormatFloat('0.0', A.RiskDegree) + '%';
      FAccVal[4].Text := Signed(A.PositionProfit);
      FAccVal[5].Text := Signed(A.CloseProfit);
      FAccVal[6].Text := Money(A.Commission);
      FAccVal[7].Text := Money(A.FrozenMargin + A.FrozenCommission);
      for I := 0 to 7 do
        FAccVal[I].TextSettings.FontColor := $FF1F1F1F;
      // 风险度单独上色: 用"橙/红"三档, 不用交易的红绿 —— 否则 0% 也红, 反而误导
      if A.RiskDegree >= 100 then
        FAccVal[3].TextSettings.FontColor := $FFC62828
      else if A.RiskDegree >= 80 then
        FAccVal[3].TextSettings.FontColor := $FFEF6C00;
    end
    else
      for I := 0 to 7 do
      begin
        FAccVal[I].Text := '--';
        FAccVal[I].TextSettings.FontColor := $FF9E9E9E;
      end;
  except
    on E: Exception do
      AddLog('[账户] 刷资金异常: ' + E.Message);
  end;
  // ---- 持仓: 一个"合约+方向"一行, 多空都有就两行(锁仓要看得出两边) ----
  try
    R := 0;
    for I := 0 to High(Ps) do
      if Ps[I].LongVol > 0 then Inc(R);
    for I := 0 to High(Ps) do
      if Ps[I].ShortVol > 0 then Inc(R);
    // 先清空数据容器、填好行数据, 最后才动 RowCount —— RowCount 一变立刻触发重绘,
    // 此时数据必须已经在 FPosRows 里, 否则自绘会读到旧行/越界
    FPosRows.Clear;
    R := 0;
    Lots := 0;
    for I := 0 to High(Ps) do
      if Ps[I].LongVol > 0 then
      begin
        PutRow(R, Ps[I].InstrumentID, '多', Ps[I].LongTD, Ps[I].LongYD,
          Ps[I].LongPrice, Ps[I].LastPrice, Ps[I].LongProfit, Ps[I].LongMargin);
        Inc(R);
        Inc(Lots, Ps[I].LongVol);
      end;
    for I := 0 to High(Ps) do
      if Ps[I].ShortVol > 0 then
      begin
        PutRow(R, Ps[I].InstrumentID, '空', Ps[I].ShortTD, Ps[I].ShortYD,
          Ps[I].ShortPrice, Ps[I].LastPrice, Ps[I].ShortProfit, Ps[I].ShortMargin);
        Inc(R);
        Inc(Lots, Ps[I].ShortVol);
      end;
    NCnt := 0;
    if grdPos.RowCount = R then
      // 行数没变: 赋值不触发重绘, 但最新价/盈亏等数值可能已变(FPosRows 是自存数据,
      // Grid 对它一无所知), 必须手动请求重画 —— 否则鼠标划过才刷新
      grdPos.Repaint
    else
      grdPos.RowCount := R;   // 行数据已就位, 现在才允许表格改行数触发重绘
    for I := 0 to High(Ps) do
      if (Ps[I].LongVol > 0) or (Ps[I].ShortVol > 0) then
        Inc(NCnt);
    if NCnt = 0 then
      lblPosHead.Text := '持仓现状  —  当前无持仓'
    else
      lblPosHead.Text := Format(
        '持仓现状  —  %d 个合约 / 共 %d 手    (盈亏=逐日盯市口径, 与客户权益同源)',
        [NCnt, Lots]);
  except
    on E: Exception do
      AddLog('[账户] 刷持仓异常: ' + E.Message);
  end;
end;
{$ENDIF}
{$IFDEF ANDROID}
{ ==================== 安卓: 从文本事件解析资金/持仓 ====================
  安卓侧没有本地账本, CtpBridge 把柜台数据推成一行行文本事件:
    [ACCT] 账户=.. 可用=.. 权益=.. 占用保证金=.. 冻结保证金=.. 手续费=.. 平仓盈亏=.. 持仓盈亏=.. 风险度≈x%
    [POS]  合约=.. 方向=多/空/净 今仓=.. 昨仓=.. 总持仓=.. 开仓成本=.. 占用保证金=.. 持仓盈亏=..
    [INST] 合约=.. 乘数=.. 最小变动=.. 多头保证金率=.. 空头保证金率=..
    [SYS]  查询持仓...   ← 一轮持仓查询的开始标记, 此前的行全部作废
  这里只做解析+缓存, 界面刷新走 AndroidBookRefresh(与 Windows 共用同一套控件)。 }
{ 从事件文本里取 "键=值" 的值部分(值到下一个空格为止)。找不到返回空串。 }
function BookField(const AEvent, AKey: string): string;
var
  P, Q: Integer;
begin
  Result := '';
  P := Pos(AKey + '=', AEvent);
  if P <= 0 then
    Exit;
  Inc(P, Length(AKey) + 1);
  Q := P;
  while (Q <= Length(AEvent)) and (AEvent[Q] <> ' ') do
    Inc(Q);
  Result := Copy(AEvent, P, Q - P);
end;
{ 取"键≈值"形态的值(资金行里的 风险度≈12.34%), 去掉百分号。 }
function BookFieldTilde(const AEvent, AKey: string): string;
var
  P, Q: Integer;
begin
  Result := '';
  P := Pos(AKey, AEvent);
  if P <= 0 then
    Exit;
  Inc(P, Length(AKey));
  Q := P;
  while (Q <= Length(AEvent)) and (AEvent[Q] <> ' ') do
    Inc(Q);
  Result := Copy(AEvent, P, Q - P);
  Result := StringReplace(Result, '%', '', [rfReplaceAll]);
end;
{ 持久最新价缓存里取该合约的最新价(HandleEvent 每条 MDQ 都会更新)。
  不能直接读 FQuotePending: 它被 FlushQuotes 处理完就清空, 绝大多数时刻是空的。
  没有订阅/还没有 tick 时返回 0。 }
function TMainFmx.AndroidLastPrice(const AInstr: string): Double;
begin
  Result := 0;
  if (FLastPriceCache = nil) or (AInstr = '') then
    Exit;
  Result := StrToFloatDef(FLastPriceCache.Values[AInstr], 0);
end;
procedure TMainFmx.AndroidBookEvent(const AEvent: string);
var
  Instr, Dir, Key, S, LastTxt, OldRow: string;
  TD, YD, Tot: Integer;
  Cost, Margin, Profit, Mult, LastV: Double;
  OParts: TArray<string>;
begin
  // ---- 新一轮持仓查询开始: 上一轮的行全部作废(查询是整体替换不是增量) ----
  // 界面这里不刷新: 周期性刷新(行情活跃时每 5 秒一轮)时若先清表会闪一下空表,
  // 保留旧数据 1~2 秒, 等新一轮 [POS]/[ACCT] 到达后自然覆盖成新值。
  if AEvent.StartsWith('[SYS] 查询持仓', True) then
  begin
    FAPosRows.Clear;
    Exit;
  end;
  // ---- [INST] 合约乘数: 算持仓均价要用(开仓成本 = 均价×手数×乘数) ----
  if AEvent.StartsWith('[INST]', True) then
  begin
    Instr := BookField(AEvent, '合约');
    S := BookField(AEvent, '乘数');
    if (Instr <> '') and (S <> '') then
    begin
      if FAMult = nil then
        FAMult := TStringList.Create;
      FAMult.Values[Instr] := S;
    end;
    Exit;
  end;
  // ---- [ACCT] 资金(8 格与 Windows 同序) ----
  // 注意: '[ACCT] --- 资金查询结束 ---' 和 '[ACCT] 查询失败 ErrorID=..' 也以
  // [ACCT] 开头, 直接解析会把 8 个格子全部清成 0 —— 只认带 '账户=' 的数据行。
  if AEvent.StartsWith('[ACCT]', True) then
  begin
    if Pos('账户=', AEvent) <= 0 then
      Exit;
    FAccVals[0] := StrToFloatDef(BookField(AEvent, '权益'), 0);
    FAccVals[1] := StrToFloatDef(BookField(AEvent, '可用'), 0);
    FAccVals[2] := StrToFloatDef(BookField(AEvent, '占用保证金'), 0);
    FAccVals[3] := StrToFloatDef(BookFieldTilde(AEvent, '风险度≈'), 0);
    FAccVals[4] := StrToFloatDef(BookField(AEvent, '持仓盈亏'), 0);
    FAccVals[5] := StrToFloatDef(BookField(AEvent, '平仓盈亏'), 0);
    FAccVals[6] := StrToFloatDef(BookField(AEvent, '手续费'), 0);
    FAccVals[7] := StrToFloatDef(BookField(AEvent, '冻结保证金'), 0);
    FAccReady := True;
    AndroidBookRefresh;
    Exit;
  end;
  // ---- [POS] 持仓: key=合约|方向, 多空两行分开(锁仓看得清) ----
  if AEvent.StartsWith('[POS] 合约=', True) then
  begin
    Instr := BookField(AEvent, '合约');
    Dir := BookField(AEvent, '方向');
    if Instr = '' then
      Exit;
    TD := StrToIntDef(BookField(AEvent, '今仓'), 0);
    YD := StrToIntDef(BookField(AEvent, '昨仓'), 0);
    Tot := StrToIntDef(BookField(AEvent, '总持仓'), 0);
    Cost := StrToFloatDef(BookField(AEvent, '开仓成本'), 0);
    Margin := StrToFloatDef(BookField(AEvent, '占用保证金'), 0);
    Profit := StrToFloatDef(BookField(AEvent, '持仓盈亏'), 0);
    // 持仓均价 = 开仓成本 / (总持仓 × 乘数); 乘数没查到(异常)时显示 0
    Mult := StrToFloatDef(FAMult.Values[Instr], 0);
    if (Mult > 0) and (Tot > 0) then
      S := FormatFloat('#,##0.0##', Cost / (Tot * Mult))
    else
      S := '0';
    Key := Instr + '|' + Dir;
    // 最新价: 取不到(该合约还没 tick)时保留旧行的值, 别写 0 —— 写 0 就是
    // "最新价显示一下马上变回 0"的来源之一
    LastV := AndroidLastPrice(Instr);
    if LastV > 0 then
      LastTxt := FormatFloat('#,##0.0##', LastV)
    else
    begin
      LastTxt := '';
      OldRow := FAPosRows.Values[Key];
      if OldRow <> '' then
      begin
        OParts := OldRow.Split([#9]);
        if Length(OParts) >= 8 then
          LastTxt := OParts[5];
      end;
      if LastTxt = '' then
        LastTxt := '0';
    end;
    // 8 列与 Windows 的 FPosRows 同格式: 合约/方向/今/昨/均价/最新/盈亏/保证金
    FAPosRows.Values[Key] := Instr + #9 + Dir + #9 + IntToStr(TD) + #9 + IntToStr(YD)
      + #9 + S + #9 + LastTxt
      + #9 + FormatFloat('#,##0.00', Profit) + #9 + FormatFloat('#,##0.00', Margin);
    AndroidBookRefresh;
    Exit;
  end;
  // ---- [TRADE] 成交: 错开流控补发两笔查询(持仓先、资金后, tmr1 至少隔 1.3 秒发一笔) ----
  if AEvent.StartsWith('[TRADE]', True) then
    FARefreshPending := 2;
  // ---- 登录自动查询的自愈兜底: 结算确认后 Java 会发资金+持仓(持仓延迟 1.5 秒错峰),
  //      若 4 秒后还没见到任何 [POS] 回报(含失败标志), tmr1 自动补发一对 ----
  if AEvent.StartsWith('[SYS] 结算单确认成功', True) then
  begin
    FAPosWait := Now;
    FAPosSeen := False;
  end;
  if AEvent.StartsWith('[POS]', True) then
  begin
    FAPosSeen := True;
    // 空仓回报: [SYS] 已清缓存但没刷界面, 这里补一次, 让表头/空态立即反映出来
    if AEvent.StartsWith('[POS] 无持仓', True) then
      AndroidBookRefresh;
  end;
end;
procedure TMainFmx.AndroidBookRefresh;
var
  I, R, Lots: Integer;
  Parts: TArray<string>;
  V, Risk: Double;
begin
  if (grdPos = nil) or (FPosRows = nil) or (lblPosHead = nil) then
    Exit;
  try
    // ---- 持仓表: 从 FAPosRows(缓存) 重建 FPosRows(显示), 再动 RowCount/Repaint ----
    FPosRows.Clear;
    Lots := 0;
    for I := 0 to FAPosRows.Count - 1 do
    begin
      FPosRows.Add(FAPosRows.ValueFromIndex[I]);
      Parts := FAPosRows.ValueFromIndex[I].Split([#9]);
      // 今仓+昨仓 = 该方向总手(第 3/4 列)
      if Length(Parts) >= 4 then
        Lots := Lots + StrToIntDef(Parts[2], 0) + StrToIntDef(Parts[3], 0);
    end;
    R := FPosRows.Count;
    if grdPos.RowCount = R then
      grdPos.Repaint      // 行数没变也要重画: 数值可能变了(FPosRows 是自存数据)
    else
      grdPos.RowCount := R;
    if R = 0 then
      lblPosHead.Text := '持仓现状  —  当前无持仓'
    else
      lblPosHead.Text := Format('持仓现状  —  %d 行 / 共 %d 手    (数据来自柜台查询)',
        [R, Lots]);
    // ---- 资金 8 格 ----
    if FAccReady then
    begin
      for I := 0 to 7 do
      begin
        V := FAccVals[I];
        if I = 4 then
          FAccVal[I].Text := FormatFloat('+#,##0.00;-#,##0.00;0.00', V)
        else if I = 5 then
          FAccVal[I].Text := FormatFloat('+#,##0.00;-#,##0.00;0.00', V)
        else
          FAccVal[I].Text := FormatFloat('#,##0.00', V);
        FAccVal[I].TextSettings.FontColor := $FF1F1F1F;
      end;
      // 风险度三档上色, 与 Windows 一致: <80 黑, 80~100 橙, >=100 红
      Risk := FAccVals[3];
      if Risk >= 100 then
        FAccVal[3].TextSettings.FontColor := $FFC62828
      else if Risk >= 80 then
        FAccVal[3].TextSettings.FontColor := $FFEF6C00;
      FAccVal[3].Text := FormatFloat('0.0', Risk) + '%';
    end
    else
      for I := 0 to 7 do
      begin
        FAccVal[I].Text := '--';
        FAccVal[I].TextSettings.FontColor := $FF9E9E9E;
      end;
  except
    on E: Exception do
      AddLog('[账户] 安卓刷界面异常: ' + E.Message);
  end;
end;
{ 行情驱动的"最新价/浮动盈亏"两列: 安卓没有本地账本, 这两列来自查询时点的
  快照, tick 进来后不会自己动。这里每个 tick(tmr1) 用行情缓冲重算一遍:
    最新价 = AndroidLastPrice(合约)          (没 tick 时保持原值不写 0)
    浮盈   = (最新 - 均价) × 总手 × 乘数      (开仓价口径, 乘数没查到就保持查询值)
  有变化才改行数据 + 重绘(签名比对), 行情不动时零开销。 }
procedure TMainFmx.AndroidPricesTick;
var
  I, J, Tot: Integer;
  Key, Instr, Row, NewPrice, NewProfit, Sig: string;
  Last, AvgV, Mult: Double;
  Parts: TArray<string>;
  Chg: Boolean;
begin
  if (FAPosRows = nil) or (FAPosRows.Count = 0) then
    Exit;
  Sig := '';
  for I := 0 to FAPosRows.Count - 1 do
  begin
    Key := FAPosRows.Names[I];
    J := Pos('|', Key);
    Instr := Copy(Key, 1, J - 1);
    Parts := FAPosRows.ValueFromIndex[I].Split([#9]);
    if Length(Parts) < 8 then
      Continue;
    Chg := False;
    Last := AndroidLastPrice(Instr);
    if Last > 0 then
    begin
      NewPrice := FormatFloat('#,##0.0##', Last);
      if Parts[5] <> NewPrice then
      begin
        Parts[5] := NewPrice;
        Chg := True;
      end;
      // 浮盈(开仓价口径): (最新 - 均价) × 总手 × 乘数
      AvgV := StrToFloatDef(Parts[4], 0);
      Tot := StrToIntDef(Parts[2], 0) + StrToIntDef(Parts[3], 0);
      Mult := StrToFloatDef(FAMult.Values[Instr], 0);
      if (Mult > 0) and (Tot > 0) then
      begin
        NewProfit := FormatFloat('+#,##0.00;-#,##0.00;0.00', (Last - AvgV) * Tot * Mult);
        if Parts[6] <> NewProfit then
        begin
          Parts[6] := NewProfit;
          Chg := True;
        end;
      end;
    end;
    if Chg then
    begin
      Row := Parts[0];
      for J := 1 to High(Parts) do
        Row := Row + #9 + Parts[J];
      FAPosRows.ValueFromIndex[I] := Row;
    end;
    Sig := Sig + Parts[5] + '/' + Parts[6] + ';';
  end;
  if Sig <> FAPriceSig then
  begin
    FAPriceSig := Sig;
    AndroidBookRefresh;
  end;
end;
{$ENDIF}
{ 持仓表的自绘: TGrid 默认绘制没法逐格上色, 所以 DefaultDrawing=False 全部自己画。
  只依赖 Canvas.Fill / Font / FillText 三个最基本的 API, 跨版本稳定。
  注意 Delphi 12 的签名: Sender 不带 const、多一个 Value: TValue 参数;
  Value 是按列数据给的, 我们的内容存在自己的 FPosRows 里, 所以不用它。 }
procedure TMainFmx.grdPosCellClick(const Column: TColumn; const Row: Integer);
var
  r:TOrdRow ;
  Line: string;
  Parts: TArray<string>;
begin
  if (FPosRows = nil) or (Row < 0) or (Row >= FPosRows.Count) then
    Exit;
  Line := FPosRows[Row];
  Parts := Line.Split([#9]);
  if Length(Parts)>0 then
  begin
    edtOrdBInst.Text := edtOrdAInst.Text ;
    edtOrdAInst.Text := Parts[0];
  end;

end;

procedure TMainFmx.grdPosDrawColumnCell(Sender: TObject; const Canvas: TCanvas;
  const Column: TColumn; const Bounds: TRectF; const Row: Integer;
  const Value: TValue; const State: TGridDrawStates);
var
  S, Line: string;
  Parts: TArray<string>;
  R: TRectF;
  TC: TAlphaColor;
begin
  if (Column = nil) or (Row < 0) then
    Exit;
  // 三个表(持仓/订单/策略)在 .fmx 里都指向这一个绘制事件, 按 Sender 分流。
  // 订单表有自己的数据结构和列义, 不能走持仓那套(列数都不一样)。
  if Sender = grdOrd then
  begin
    OrdDrawCell(Canvas, Column, Bounds, Row, State);
    Exit;
  end;
  if Sender = grdPlan then
  begin
    PlanDrawCell(Canvas, Column, Bounds, Row, State);
    Exit;
  end;
  if (grdPos = nil) or (grdPos.RowCount <= Row) then
    Exit;
  if (FPosRows = nil) or (Row >= FPosRows.Count) then
    Exit;
  // 从 FPosRows 拆出该行第 Column.Index 格(每行 8 格, Tab 分隔)
  Line := FPosRows[Row];
  S := '';
  Parts := Line.Split([#9]);
  if Column.Index < Length(Parts) then
    S := Parts[Column.Index];
  // 背景: 选中 > 斑马纹 > 白
  if TGridDrawState.Selected in State then
    Canvas.Fill.Color := $FFDCEBFF
  else if Odd(Row) then
    Canvas.Fill.Color := $FFF7F8FA
  else
    Canvas.Fill.Color := $FFFFFFFF;
  Canvas.FillRect(Bounds, 1);   // 第二参数是不透明度: 0=全透明, 必须给 1
  // 文字颜色: 国内习惯"多=红 / 空=绿", 盈亏同理(赚红亏绿)
  TC := $FF1F1F1F;
  if Column.Index = 1 then
  begin
    if S = '多' then
      TC := $FFC62828
    else if S = '空' then
      TC := $FF1B7F3B;
  end
  else if (Column.Index = 6) and (S <> '') then
  begin
    if S[1] = '-' then
      TC := $FF1B7F3B
    else if S[1] = '+' then
      TC := $FFC62828;
  end;
  // FMX 的文字颜色不走 Font(没有 Font.Fill), FillText 用当前 Canvas.Fill 笔刷画字
  Canvas.Fill.Color := TC;
  Canvas.Font.Family := 'Microsoft YaHei';
  Canvas.Font.Size := 13;
  R := TRectF.Create(Bounds.Left + 8, Bounds.Top + 1, Bounds.Right - 8, Bounds.Bottom - 1);
  // 数字列右对齐(个位对齐才看得出量级), 文本列左对齐
  if Column.Index >= 2 then
    Canvas.FillText(R, S, False, 1, [], TTextAlign.Trailing, TTextAlign.Center)
  else
    Canvas.FillText(R, S, False, 1, [], TTextAlign.Leading, TTextAlign.Center);
end;
{ 行内「退订」按钮(TextButton3): 退订该行合约并把该行从行情表移除。 }
procedure TMainFmx.lv11ButtonClick(const Sender: TObject; const AItem: TListItem;
  const AObject: TListItemSimpleControl);
var
  I: Integer;
  Instr: string;
begin
  if (AObject = nil) or (AItem = nil) then
    Exit;
  if AObject.Name <> 'TextButton3' then
    Exit;
  var vAItem := lv11.Items[lv11.ItemIndex];
  Instr := trim((vAItem.Objects.FindDrawable('Text1') as TListItemText).Text ) ;
  {$IFDEF MSWINDOWS}
  if FCtpWin <> nil then
    FCtpWin.UnSubscribe(Instr);
  {$ELSE}
  try
    if FCtp <> nil then
      FCtp.mdUnsubscribe(StringToJString(Instr));
  except
    on E: Exception do
      AddLog('[MD] 退订异常: ' + E.Message);
  end;
  {$ENDIF}
  // 原来这里有一句 Sleep(200): 在 UI 线程上硬睡 200ms, 会让整个界面卡住,
  // 而且删除行本来就是交给 tmr1 做的, 不需要等。
  {I := (AItem as TListViewItem).Index;
  if (FQuoteInstrs = nil) or (I < 0) or (I >= FQuoteInstrs.Count) then
    Exit;
  Instr := FQuoteInstrs[I];
  var vAItem := lv11.Items[lv11.ItemIndex];
  Instr := trim((vAItem.Objects.FindDrawable('Text1') as TListItemText).Text ) ;
  try
    if FCtp <> nil then
      FCtp.mdUnsubscribe(StringToJString(Instr));
  except
    on E: Exception do
      AddLog('[MD] 退订异常: ' + E.Message);
  end;  }
  try
    LvItemBeDeleteIndex := (AItem as TListViewItem).Index;
    {
    lv11.BeginUpdate;
    try
      lv11.Items.Delete(I); //由定时器删除 在lv中删除出错。
    finally
      lv11.EndUpdate;
    end;
    AddLog('[MD] 已退订并移除: ' + Instr);
    }
  except
    on E: Exception do AddLog('[MD] 已退订并移除: ' + Instr+' 异常: ' + E.Message);
  end;
end;
{ 保存配置: 把 tbtmIni 页参数控件 + 登录页账号密码写入数据库
  (CTPConFig 主表 + TDMDFrontLST 前置地址表), 同名配置覆盖。 }
procedure TMainFmx.btn1Click(Sender: TObject);
var
  Name1: string;
  Idx: Integer;
begin
  Name1 := 'ctp_new';
  Idx := cbbIniFLst.ItemIndex;
  if Idx >= 0 then
    Name1 := cbbIniFLst.Items[Idx]; // 默认覆盖当前选中项
  if btn1.Text='保存配置' then
    begin
      // 基本完整性检查: 缺了这些登录必失败, 存了也是废数据
      if lstTDFront.Items.Count = 0 then
      begin
        AddLog('交易前置列表为空, 请先在上方输入地址后点「添加」',True);
        Exit;
      end;
      if (Trim(edtBrokerID.Text) = '') or (Trim(edtusername.Text) = '')
        or (Trim(edtpassword.Text) = '') then
      begin
        AddLog('BrokerID / 账号 / 密码不能为空(账号密码在登录页)',True);
        Exit;
      end;
      var cp:TInputResultProc ;
      cp := procedure(const AResult: TModalResult; const AValue: string)
        begin
          if (AResult = mrOk) and (Trim(AValue) <> '') then DoSaveCfg(Trim(AValue));
        end;
      ShowInputDialog('请输入配置名(同名覆盖)', Name1, cp,FCallback,LabelTitle,EditInput,RectMask,0);
    end
  else
    begin
      var cp:TInputResultProc ;
      cp := procedure(const AResult: TModalResult; const AValue: string)
        begin
          if (AResult = mrOk) then DoDelCfg(Trim(AValue));
        end;
      ShowInputDialog('请确认是否删除配置(删除不可恢复)', Name1, cp,FCallback,LabelTitle,EditInput,RectMask,1);
    end;
end;
procedure TMainFmx.btnLoginClick(Sender: TObject);
var
  FlowPath, IniPath: string;
begin
  {$IFDEF MSWINDOWS}
  WinLogin;
  Exit;
  {$ENDIF}
  {$IFDEF ANDROID}
  try
    // 1) 用当前界面参数(选中配置回填或手工修改后的值)在私有目录生成登录 ini
    IniPath := BuildLoginIni;
    // 2) 文件正确存在 -> 按 ini 登录(Java 侧解析, 支持多个前置故障切换)
    if (IniPath <> '') and System.IOUtils.TFile.Exists(IniPath) then
    begin
      AddLog('[UI] 按配置登录: ' + IniPath);
      Ctp.startFromIni(StringToJString(IniPath));
      Exit;
    end;
    // 3) ini 生成失败 -> 按参数控件中的参数直接登录(取第一个交易前置)
    if lstTDFront.Items.Count = 0 then
    begin
      AddLog('[UI] 没有交易前置地址, 无法登录', True);
      Exit;
    end;
    FlowPath := Trim(FCurFlowPath);
    if FlowPath = '' then
      FlowPath := System.IOUtils.TPath.Combine(System.IOUtils.TPath.GetDocumentsPath, 'ctpflow');
    Ctp.start(
      StringToJString(lstTDFront.Items[0]),
      StringToJString(FlowPath),
      FCurProduction <> 0,
      StringToJString(Trim(edtBrokerID.Text)),
      StringToJString(Trim(edtusername.Text)),
      StringToJString(Trim(edtpassword.Text)),
      StringToJString(Trim(edtusername.Text)),
      StringToJString(Trim(edtProduct.Text)),
      StringToJString(Trim(edtAppID.Text)),
      StringToJString(Trim(edtAuthCode.Text)));
    AddLog('[UI] 已发起连接(界面参数)');
  except
    on E: Exception do
      AddLog('[UI] 连接异常: ' + E.Message);
  end;
  {$ENDIF}
  
end;
procedure TMainFmx.BtnCancelClick(Sender: TObject);
begin
  CloseDialog(mmo1,EditInput,mrCancel,FCallback,RectMask);
end;
procedure TMainFmx.btnMDFrontClick(Sender: TObject);
begin
  if (btnMDFront.Text = '添加') and (Trim(edtMDFrontAddress.Text)<>'') then
    begin
      lstMDFront.Items.Add(Trim(edtMDFrontAddress.Text));
    end;
  if (btnMDFront.Text = '删除') and (lstMDFront.ItemIndex>=0) then
    begin
      lstMDFront.Items.Delete(lstMDFront.ItemIndex);
      btnMDFront.Text := '';
      btnMDFront.Text := '添加' ;
    end;
  btn1.Text := '保存配置';
end;
{$IFDEF ANDROID}
function TMainFmx.Ctp: JCtpBridge;
begin
  if FCtp = nil then
    FCtp := TJCtpBridge.JavaClass.init;
  Result := FCtp;
end;
{$ENDIF}
procedure TMainFmx.edtMdInstrDblClick(Sender: TObject);
begin
  edtMdInstr.Text := edtMdInstr.TextPrompt ;
end;

procedure TMainFmx.edtMdInstrGesture(Sender: TObject;
  const EventInfo: TGestureEventInfo; var Handled: Boolean);
begin
  if EventInfo.GestureID = igiDoubleTap then
  begin
    // 在这里编写你的双击响应逻辑
    edtMdInstr.Text := edtMdInstr.TextPrompt ;
    Handled := True; // 标记已处理，避免事件继续传递
  end;
end;
procedure TMainFmx.edtOrdAAskChange(Sender: TObject);
begin
  var vrefsum,vnowsum:double ;
  try
    vrefsum := StrToFloat(trim(ERefSum.Text)) ;
  except
    vrefsum := 0.0 ;
  end;
  try
    vnowsum := StrToFloat(trim(ENowSum.Text)) ;
  except
    vrefsum := 0.0 ;
  end;
  edtOrdABSum.Text := Format('%.4f',[vnowsum+vrefsum]) ;
end;

procedure TMainFmx.edtOrdAAskEnter(Sender: TObject);
begin
  if Assigned(ENowSum) then ERefSum := ENowSum;
  ENowSum := (Sender as TEdit );
  if ENowSum.Tag = 0 then
    begin
      Refedtins := nowedtinst ;
      nowedtinst := edtOrdAInst.Text ;
    end
  else
    begin
      Refedtins := nowedtinst ;
      nowedtinst := edtOrdBInst.Text ;
    end;

  if Assigned(ENowSum) and Assigned(ERefSum) then
    begin
      var vrn,vnn:string;
      vrn := StringReplace(ERefSum.Name,'edtOrd','',[rfReplaceAll]);
      vnn := StringReplace(ENowSum.Name,'edtOrd','',[rfReplaceAll]);

      lblsum.Text := format('%s.%s+%s.%s',[nowedtinst,vnn,Refedtins,vrn]);
    end;
end;

procedure TMainFmx.edtOrdAInstChange(Sender: TObject);
begin
  var vrn,vnn:string;
  vrn := '';
  vnn := '';
  if Assigned(ERefSum) then
    begin
      if pos('AAsk',ERefSum.Name)>=1 then vrn := 'AAsk'
      else if pos('BAsk',ERefSum.Name)>=1 then vrn := 'BAsk'
      else if pos('ABid',ERefSum.Name)>=1 then vrn := 'ABid'
      else if pos('BBid',ERefSum.Name)>=1 then vrn := 'BBid';
    end;
  if Assigned(ENowSum) then
    begin
      if pos('AAsk',ENowSum.Name)>=1 then vnn := 'AAsk'
      else if pos('BAsk',ENowSum.Name)>=1 then vnn := 'BAsk'
      else if pos('ABid',ENowSum.Name)>=1 then vnn := 'ABid'
      else if pos('BBid',ENowSum.Name)>=1 then vnn := 'BBid';
    end;
  Refedtins := nowedtinst;
  nowedtinst := (Sender as TEdit).Text;
  lblsum.Text := format('%s.%s+%s.%s',[nowedtinst,vnn,Refedtins,vrn]);

end;

{ ---- 平台层异常的收尾(仅安卓) ----
  EExternalException 在安卓上绝大多数来自"JNI 调用时 Java 侧抛了异常"。
  Delphi 把它接住包成异常, 但 ART 里的 pending exception **不会自动清** ——
  只要它还挂着, 下一次任何 JNI 调用(行情轮询/登录检查/Toast)都会让 ART 直接
  abort 整个进程, 表现为"闪崩"。所以凡是抓到平台层异常, 第一件事就是清 pending。 }
{$IFDEF ANDROID}
procedure OrdClearPendingJNI;
var
  Env: PJNIEnv;
begin
  try
    Env := TJNIResolver.GetJNIEnv;
    // JBoolean 不是 Boolean, 必须显式 <> 0, 否则编译不过
    if (Env <> nil) and (Env^.ExceptionCheck(Env) <> 0) then
      Env^.ExceptionClear(Env);
  except
    ;  // 清理本身出问题也只能忽略, 不能再往上抛
  end;
end;
{$ENDIF}

{ ORD 面板的异常同时落一份到公共目录 ordlog.txt: 手机上 Memo 不好选中复制,
  这个文件与 CTPINI.db 同目录(Android/data/<包名>/files), USB/文件管理器直接取。 }
procedure OrdFileLog(const S: string);
var
  P: string;
begin
  try
    {$IFDEF MSWINDOWS}
    P := ExtractFilePath(ParamStr(0)) + 'ordlog.txt';
    {$ELSE}
    P := System.IOUtils.TPath.Combine(System.IOUtils.TPath.GetPublicPath, 'ordlog.txt');
    {$ENDIF}
    TFile.AppendAllText(P, NFmtTime(Now) + '  ' + S + sLineBreak, TEncoding.UTF8);
  except
    ;  // 落盘失败不影响主流程
  end;
end;

{ 去重错误日志: 同一个 key 只记一次(写到日志页 + ordlog.txt 文件)。
  下单面板每秒刷一次, 不去重的话一个持续故障会刷爆两处。 }
procedure OrdErrLog(const AKey, AText: string);
begin
  if (AKey = '') or (AKey = GOrdCtlErrLast) then
    Exit;
  GOrdCtlErrLast := AKey;
  if GOrdLogForm <> nil then
    GOrdLogForm.AddLog(AText);
  OrdFileLog(AText);
end;
{ ==================== 下单面板(面板控件在 .fmx: tbtmTrade 底部 lytOrder) ====================
  两端同一套逻辑, 只有三个薄封装按平台分叉:
    OrdGetQuote   Windows: FCtpWin.Book.LatestTick(账本在行情回调里已值拷贝, 主线程取值安全)
                  安卓:    FLastMq[合约] 里那条 MDQ 原文(HandleEvent 缓存)
    OrderLoggedIn Windows: FCtpWin.IsLoggedIn;  安卓: Ctp.isLoggedIn(JNI)
    SendOrderRaw  Windows: CtpWinTrader.SendOrder(虚表 ReqOrderInsert)
                  安卓:    CtpBridge.insertOrder(Java 侧组包 ReqOrderInsert)
  下单价格: 买用 ASK1(对手价), 卖用 BID1(对手价); 单边无价(涨跌停)回退最新价。
  开平: 统一发 '1'(平仓), 上期所/原油"平今"柜台一般自动优先, 需要精确平今再加选项。
  注意: 标的合约要先在行情页订阅才有行情, 没行情时拒绝下单(不盲发)。 }

{ 取该合约最新行情。没有订阅/还没有 tick 时返回 False(Q 全 0)。 }
function TMainFmx.OrdGetQuote(const AInst: string; out Q: TOrdQuote): Boolean;
{$IFDEF MSWINDOWS}
var
  Tk: TThostFtdcDepthMarketDataField;
{$ENDIF}
{$IFDEF ANDROID}
var
  S: string;
  P: TArray<string>;
  { 价格字段: 非数字/非法值一律按 0。CTP 用 1.79E308(DBL_MAX) 表示"无此值",
    Java 侧 fmtP 会把它转成 "0", 两种都要兜住。 }
  function PFld(const AText: string): Double;
  var
    Ok: Boolean;
  begin
    Result := NFloat(AText, 0, Ok);
    // V <> V 是 NaN 判断: NFloat 遇到 "0E999" 这种(0 乘 Inf)会算出 NaN,
    // 而 NaN 参与比较全是 False, 会一路漏到界面/格式化里, 所以必须在这里挡掉。
    if (not Ok) or (Result <> Result) or (Result < 0) or (Result > 1.0E15) then
      Result := 0;
  end;
  
  { 手数字段: 同上, 并且挡掉负数/超大值 —— 字段错位时这里会读到时间串、价格串 }
  function QFld(const AText: string): Integer;
  var
    V: Double;
    Ok: Boolean;
  begin
    V := NFloat(AText, 0, Ok);
    // 注意: 不能只判 V > 2.0E9 —— 若 V 是 NaN, 两个比较都 False 会直接进 Round(),
    // Round(NaN) 返回 Int64 最小值, 再转 Integer 就是 "Range check error"。
    if (not Ok) or (V <> V) or (V < 0) or (V > 2.0E9) then
      Result := 0
    else
      Result := Round(V);
  end;
{$ENDIF}
begin
  Q.Valid := False;
  Q.Last := 0;  Q.Ask1 := 0;  Q.Bid1 := 0;
  Q.AskVol := 0;  Q.BidVol := 0;  Q.Vol := 0;
  Result := False;
  if AInst = '' then
    Exit;
  {$IFDEF MSWINDOWS}
  if FCtpWin = nil then
    Exit;
  if not FCtpWin.Book.LatestTick(AInst, Tk) then
    Exit;
  FOrdStep := FOrdStep + '/账本值';
  Q.Last := Tk.LastPrice;
  Q.Ask1 := Tk.AskPrice1;   Q.AskVol := Tk.AskVolume1;
  Q.Bid1 := Tk.BidPrice1;   Q.BidVol := Tk.BidVolume1;
  Q.Vol := Tk.Volume;
  Q.Valid := (Q.Last > 0) and (Q.Last <= 1.0E15);
  Q.HasDepth := (Q.Ask1 > 0) and (Q.Ask1 <= 1.0E15)
            and (Q.Bid1 > 0) and (Q.Bid1 <= 1.0E15);
  Result := Q.Valid;
  {$ENDIF}
  {$IFDEF ANDROID}
  // FLastMq[合约] = 最近一条 "MDQ|合约|最新|昨收|开|高|低|量|买一|买一量|卖一|卖一量|持仓|涨停|跌停|时间|毫秒"
  // (字段顺序见 CtpBridge.java 的 OnRtnDepthMarketData, 与 Windows 版 CtpWinTrader 同格式)
  // 解析统一用 NFloat, 不用 StrToFloatDef: 后者读系统区域设置, 手机的 DecimalSeparator
  // 不是 '.' 时 "3710.0" 会解析失败直接变 0 —— 表现出来就是"价格不刷新/量是怪数"。
  try
    S := FLastMq.Values[AInst];    // TStringList 默认不区分大小写, 期货合约大小写都能取到
    FOrdStep := FOrdStep + '/缓存';
    if S = '' then
      Exit;
    P := S.Split(['|']);
    FOrdStep := FOrdStep + '/拆分(' + IntToStr(Length(P)) + ')';
    if Length(P) < 12 then
      Exit;
    FOrdStep := FOrdStep + '/解析';
    Q.Last := PFld(P[2]);
    Q.Vol := QFld(P[7]);                  // 7=当日累计成交量
    Q.Bid1 := PFld(P[8]);                 // 8=买一价
    Q.BidVol := QFld(P[9]);               // 9=买一量
    Q.Ask1 := PFld(P[10]);                // 10=卖一价
    Q.AskVol := QFld(P[11]);              // 11=卖一量
    FOrdStep := FOrdStep + '/结果1';
    Q.Valid := Q.Last > 0;
    FOrdStep := FOrdStep + '/结果2';
    Q.HasDepth := (Q.Ask1 > 0) and (Q.Bid1 > 0);
    FOrdStep := FOrdStep + '/结果3';
    Result := Q.Valid;
    // 每个合约只打一次原始快照: 万一 Java 桥换过版本、字段顺序变了, 日志里能直接看出来,
    // 不用再靠"截图猜"。顺路做一次比例自检, 明显错位就单独提醒。
    if (FMqLogged <> nil) and (FMqLogged.IndexOf(AInst) < 0) then
    begin
      FOrdStep := FOrdStep + '/日志';
      FMqLogged.Add(AInst);
      AddLog('[MDQ] ' + AInst + ' 原始: ' + S);
      if Q.HasDepth and ((Q.Ask1 < Q.Last * 0.7) or (Q.Ask1 > Q.Last * 1.3)) then
        AddLog('[MDQ] ' + AInst + ' 卖一价与最新价差距过大, 字段可能错位(对照上一条原始行)', True);
    end;
  except
    on E: Exception do
    begin
      {$IFDEF ANDROID} OrdClearPendingJNI; {$ENDIF}
      // 同一处错误只记一次(带步骤名和原始行情串), 否则每秒一条会把日志刷爆
      OrdErrLog('GQ|' + E.ClassName + '|' + E.Message + '|' + FOrdStep,
        '[ORD] 取行情异常[' + FOrdStep + '] ' + E.ClassName + ': ' + E.Message
        + ' 原文=' + Copy(S, 1, 120));
      Q.Valid := False;
      Result := False;
    end;
  end;

  {$ENDIF}
end;
{ ==================== 下单面板的防护小工具 ====================
  这几个函数存在的唯一目的: 让"脏浮点"不可能走到界面和下单接口上去。
  背景: 手机上出现过 EInvalidOp(Invalid floating point operation) 和
  Range check error, 日志里带出来的 Last/Ask/Bid 是 2.7E-312、4.4E-323
  这种栈上的残留值 —— 这类数不是行情, 是"没人给它赋值"的残渣。 }

{ 浮点是否"干净": NaN、±Inf、超过 1E15 的哨兵值(CTP 用 DBL_MAX 表示无此值)全算脏。
  必须单独写 V <> V: NaN 参与任何比较都返回 False, 所以
  "if (V <= 0) or (V > 1E15)" 这种双条件拦不住 NaN(两个比较都 False), 它会一路
  漏到 NFmt/比较/下单价格里 —— 这正是 EInvalidOp 最常见的入口。 }
function OrdFinite(const V: Double): Boolean;
begin
  Result := (V = V) and (Abs(V) <= 1.0E15);
end;

{ 取到行情后统一消毒: 价格类字段非法或小到不像价格(<1E-6, 含 denormal 残渣)
  一律归零; 量类字段做合理性截断。返回后 Q 里的每个数都可以放心直接参与运算。 }
procedure OrdCleanQ(var Q: TOrdQuote);
begin
  if (not OrdFinite(Q.Last)) or (Q.Last < 1.0E-6) then Q.Last := 0;
  if (not OrdFinite(Q.Ask1)) or (Q.Ask1 < 1.0E-6) then Q.Ask1 := 0;
  if (not OrdFinite(Q.Bid1)) or (Q.Bid1 < 1.0E-6) then Q.Bid1 := 0;
  if (Q.AskVol < 0) or (Q.AskVol > 1000000000) then Q.AskVol := 0;
  if (Q.BidVol < 0) or (Q.BidVol > 1000000000) then Q.BidVol := 0;
  if (Q.Vol < 0) or (Q.Vol > 1000000000000) then Q.Vol := 0;
  if Q.Last <= 0 then Q.Valid := False;
  if (Q.Ask1 <= 0) or (Q.Bid1 <= 0) then Q.HasDepth := False;
end;

{ 界面写入统一走这两层。三条防线:
  ① nil 兜底: 控件可能还没建好(安卓下单面板是运行时组装的)或已被释放。
  ② 内容没变就不写: 面板每秒刷一次, 但绝大多数 tick 显示值根本没变, 而安卓的
    TEdit 背后挂着原生视图, 每写一次都要走一遍 JNI 更新 —— 没变化的写入既浪费
    又增加踩平台层故障的概率。
  ③ 写失败只记一条带控件名的日志(去重), 绝不让异常往外冒: 应用刚启动、或控件
    刚被挪进运行时 ScrollBox(BuildBookUI 里 lytOrdA/B.SetParent)时, 原生视图
    可能还没就绪, Android 上表现为 EExternalException: External exception 0,
    属一次性故障, 隔一秒再写通常就好 —— 不能因为它把整个面板刷新打断。 }
procedure TMainFmx.OrdSetEdt(C: TEdit; const S: string);
begin
  if C = nil then Exit;
  try
    if C.Text <> S then
      C.Text := S;
  except
    on E: Exception do
    begin
      {$IFDEF ANDROID} OrdClearPendingJNI; {$ENDIF}
      OrdErrLog(C.Name + '|' + E.ClassName + '|' + E.Message,
        '[ORD] Edt写控件 [' + C.Name + ']=['+S+'] 异常 ' + E.ClassName + ': ' + E.Message);
    end;
  end;
end;

procedure TMainFmx.OrdSetLbl(C: TLabel; const S: string);
begin
  if C = nil then Exit;
  try
    if C.Text <> S then
      C.Text := S;
  except
    on E: Exception do
    begin
      {$IFDEF ANDROID} OrdClearPendingJNI; {$ENDIF}
      OrdErrLog(C.Name + '|' + E.ClassName + '|' + E.Message,
        '[ORD] Lbl写控件 [' + C.Name + ']=['+S+']异常 ' + E.ClassName + ': ' + E.Message);
    end;
  end;
end;


{ 无行情 / 空合约: 六个格子一起写 '--', 不留上一合约的旧数字 }
procedure TMainFmx.OrdClearGroup(ELast, EAsk, EBid: TEdit; LLv, LAv, LBv: TLabel);
begin
  OrdSetEdt(ELast, '--');  if LLv<>nil then OrdSetLbl(LLv, '--');
  OrdSetEdt(EAsk, '--');   if LAv<>nil then OrdSetLbl(LAv, '--');
  OrdSetEdt(EBid, '--');   if LBv<>nil then OrdSetLbl(LBv, '--');
end;
procedure TMainFmx.OrdClearGroupNoLable(ELast, EAsk, EBid: TEdit);
begin
  OrdSetEdt(ELast, '--');
  OrdSetEdt(EAsk, '--');
  OrdSetEdt(EBid, '--');
end;

{ 异常日志里打印行情记录: 只打 IEEE754 位模式, 不走任何浮点转字符串。
  FloatToStr 在脏值上虽然一般不炸, 但一旦 FPU 处于非屏蔽状态就会二次抛异常,
  把我们真正的错误信息吃掉。位模式还能直接看出是 0、是 NaN 还是栈残渣。 }
function OrdDbgQ(const Q: TOrdQuote): string;
var
  B: Int64;
begin
  B := 0;  Move(Q.Last, B, 8);
  Result := 'Last[0x' + IntToHex(B, 16) + ']';
  Move(Q.Ask1, B, 8);
  Result := Result + ' Ask[0x' + IntToHex(B, 16) + ']';
  Move(Q.Bid1, B, 8);
  Result := Result + ' Bid[0x' + IntToHex(B, 16) + ']';
  Result := Result + ' Vol=' + IntToStr(Q.Vol)
    + ' Vld=' + BoolToStr(Q.Valid, True)
    + ' Dpt=' + BoolToStr(Q.HasDepth, True);
end;

{ 交易是否已登录(下单前置条件)。两端实现不同, 空实现兜底防调用点写 ifdef。 }
function TMainFmx.OrderLoggedIn: Boolean;
begin
  Result := False;
  {$IFDEF MSWINDOWS}
  Result := (FCtpWin <> nil) and FCtpWin.IsLoggedIn;
  {$ENDIF}
  {$IFDEF ANDROID}
  if FCtp = nil then
    Exit;                        // 还没登录过, 桥对象都没建
  try
    Result := FCtp.isLoggedIn;
  except
    Result := False;             // JNI 异常不能冒到界面线程
  end;
  {$ENDIF}
end;
{ 真正发单。成功返回 True(AErr 空), 并通过 ARef 带回本笔报单号(两端都有):
    Windows = CtpWinTrader 自增的 OrderRef; 安卓 = Java 桥 insertOrder 的返回值。
  柜台应答(成交/拒单)看 [SYS]/[ERR]/[ORDER] 事件。 }
function TMainFmx.SendOrderRaw(const AInst: string; ABuy: Boolean; AOpen: Integer;
  APrice: Double; AVolume: Integer; out AErr: string;
  out ARef: string): Boolean;
{$IFDEF ANDROID}
var
  SDir, SOff: string;
{$ENDIF}
begin
  AErr := '';
  ARef := '';
  Result := False;
  {$IFDEF MSWINDOWS}
  if FCtpWin = nil then
  begin
    AErr := '交易通道未初始化';
    Exit;
  end;
  AErr := FCtpWin.SendOrder(AInst, ABuy, AOpen, APrice, AVolume);
  Result := AErr = '';
  if Result then
    ARef := FCtpWin.LastOrderRef;      // Windows: 发单时就自增好了引用号
  {$ENDIF}
  {$IFDEF ANDROID}
  if FCtp = nil then
  begin
    AErr := '交易通道未初始化';
    Exit;
  end;
  if ABuy then SDir := '0' else SDir := '1';      // THOST_FTDC_D_Buy / Sell
  case AOpen of
    0: SOff := '0' ;         // THOST_FTDC_OFEN_Open 开仓
    1: SOff := '1';         // THOST_FTDC_OFEN_Close 平仓(上期所平今需 '3')
    3: SOff := '3';         // THOST_FTDC_OFEN_Close 平仓(上期所平今需 '3')
  end;

  try
    // 桥返回本笔 OrderRef: 空 = 未登录/本地校验失败/异常, 非空 = 已交给柜台
    ARef := Trim(JStringToString(Ctp.insertOrder(StringToJString(AInst), StringToJString(SDir),
      StringToJString(SOff), APrice, AVolume)));
    Result := ARef <> '';
    if not Result then
      AErr := '报单被桥拒绝(详见 [SYS]/[ERR])';
  except
    on E: Exception do
    begin
      AErr := E.ClassName + ': ' + E.Message;
      Result := False;
    end;
  end;
  {$ENDIF}
end;
procedure TMainFmx.OrdUpdateGroup(const Aint: Integer);
var
  Inst: string;
  Q: TOrdQuote;
  ELast, EAsk, EBid: TEdit;
  LLv,LAv, LBv: TLabel;
  PrevVol: Int64;
  TickVol: Int64;
  Grp: string;
  SLast, SVol, SAsk, SAskV, SBid, SBidV: string;
begin
  case Aint of
    1: Grp := 'A组';
    2: Grp := 'B组';
    3: Grp := 'M组';
    4: Grp := 'N组';
  end;

  // ① 整条记录物理清零。以前是逐字段赋 0, 只要其中一步没跑到(典型情况: 手机上
  //    跑的 APK 不是这份源码编出来的), 异常日志就会打出 2.7E-312 / 4.4E-323
  //    这种栈上的残留浮点 —— 看着像"取价算出了脏数", 其实只是从来没人给它赋值。
  //    FillChar 一步到位: 以后日志里再看到非 0 值, 就一定是真的取到了行情。
  FillChar(Q, SizeOf(Q), 0);
  // ② 面板每秒都在跑, 一次异常不能把交易页的定时器带崩, 所以整体包 try。
  //    步骤标记把"读控件 / 取行情 / 算数字 / 写界面"分开, 出错时日志直接指到段。
  try
    FOrdStep := Grp + '/控件';
    case Aint of
      1:
        begin
          if edtOrdAInst <> nil then Inst := Trim(edtOrdAInst.Text) else Inst := '';
          ELast := edtOrdALast; EAsk := edtOrdAAsk; EBid := edtOrdABid;
          LLv := lblOrdALastVol;LAv := lblOrdAAskVol; LBv := lblOrdABidVol;
        end;
      2:
        begin
          if edtOrdBInst <> nil then Inst := Trim(edtOrdBInst.Text) else Inst := '';
          ELast := edtOrdBLast; EAsk := edtOrdBAsk; EBid := edtOrdBBid;
          LLv := lblOrdBLastVol;LAv := lblOrdBAskVol; LBv := lblOrdBBidVol;
        end;
      3:
        begin
          if edtOrdAUnder <> nil then
            begin
              Inst := Trim(edtOrdAUnder.Text) ;
              if not lytOrdATig.Visible  then lytOrdATig.Visible:= true ;
            end
          else
            begin
              Inst := '';
            end;
          ELast := edtOrdATigLast; EAsk := edtOrdATigAsk; EBid := edtOrdATigBid;
        end;
      4:
        begin
          if edtOrdBUnder <> nil then
            begin
              Inst := Trim(edtOrdBUnder.Text) ;
              if not lytOrdBTig.Visible  then lytOrdBTig.Visible:= true ;
            end
          else
            begin
              Inst := '';
            end;
          ELast := edtOrdBTigLast; EAsk := edtOrdBTigAsk; EBid := edtOrdBTigBid;
        end;
    end;
    if (Inst = '') and (EAsk.Text <>'--') then
    begin
      // 合约框被清空: Windows 把残留数字擦掉; 安卓什么都不写 —— 写 '--' 要走
      // 原生视图更新, 而这恰恰是 EExternalException 的触发点, 清残留只是美观问题,
      // 不值得为它每秒冒一次平台层异常。
      {$IFDEF MSWINDOWS}
      FOrdStep := Grp + '/写界面(空合约)';
      case Aint of
        1,2: OrdClearGroup(ELast, EAsk, EBid, LLv, LAv, LBv);
        3:
          begin
            OrdClearGroupNoLable(ELast, EAsk, EBid);
            if lytOrdATig.Visible  then lytOrdATig.Visible:= False ;
          end;
        4:
          begin
            OrdClearGroupNoLable(ELast, EAsk, EBid);
            if lytOrdBTig.Visible  then lytOrdBTig.Visible:= False ;
          end;
      end;
      {$ENDIF}
      Exit;
    end;
    FOrdStep := Grp + '/取行情';
    if not OrdGetQuote(Inst, Q) and (EAsk.Text <>'--')  then
    begin
      // 还没订阅/还没有 tick: 明确显示占位符, 不要留着旧数字误导
      FOrdStep := Grp + '/写界面(无行情)';
      case Aint of
        1,2: OrdClearGroup(ELast, EAsk, EBid, LLv, LAv, LBv);
        3,4: OrdClearGroupNoLable(ELast, EAsk, EBid);
      end;
      Exit;
    end;

    // ③ 消毒: NaN / Inf / denormal 残渣 / 越界负数一律归零。
    //    这类值 NFmt 系列不会炸, 但比较运算会全部失真(NaN 比谁都 False), 下单侧
    //    甚至会把它当价格发出去 —— 所以必须在"刚取到"这里就掐掉。
    FOrdStep := Grp + '/消毒';
    OrdCleanQ(Q);
    // ④ 先把要显示的文字全部算好(纯计算), 最后一次性写界面。
    //    这样"算"出错和"写"出错在日志里是两个步骤名, 不会再糊在一起。
    FOrdStep := Grp + '/最新价';
    SLast := NFmtTrim(Q.Last, 4);
    SVol := '';                      // '' = 本次不重算(1 秒窗口未到), 保持屏上原值
    // ---- 现手: 原来这一格显示的是"当日累计成交量"(八位数), 没有参照意义, 所以看不懂。
    //      改成增量 = 本轮累计量 - 上轮累计量。两端刷新节奏不同(Win 100ms / 安卓 1s),
    //      统一按"距上次取现手满 1 秒才重算", 否则 Windows 上大部分时间是 0。
    FOrdStep := Grp + '/现手';
  except
    on E: Exception do
    begin
      // 同一处错误只记一次(面板每秒都会刷, 不去重日志会被刷爆)。
      // 这里不再弹 Toast: 交易页每秒刷一次, 弹窗会盖住面板, 反而没法操作;
      // 真要看就是日志页里这一行, 或者"下单面板代码版本"标记对不对得上。
      // 数值只打 IEEE754 位模式(OrdDbgQ), 不走 FloatToStr: 脏值 + 非屏蔽 FPU
      // 会让格式化本身再抛一次异常, 把真正的错误信息吃掉。
      {$IFDEF ANDROID} OrdClearPendingJNI; {$ENDIF}
      // 同一处错误只记一次(面板每秒都会刷, 不去重日志会被刷爆)。
      // 数值只打 IEEE754 位模式(OrdDbgQ), 不走 FloatToStr: 脏值 + 非屏蔽 FPU
      // 会让格式化本身再抛一次异常, 把真正的错误信息吃掉。
      OrdErrLog('UG|' + E.ClassName + '|' + E.Message + '|' + FOrdStep,
        '[ORD0] 刷新' + Grp + '异常[' + FOrdStep + '] ' + E.ClassName + ': ' + E.Message
        + ' | Inst=' + Inst + ' ' + OrdDbgQ(Q));
    end;
  end;
  try
    case Aint of
      1:
        begin
          if not SameText(FOrdAVolInst, Inst) then
          begin
            FOrdAVolInst := Inst;          // 换合约: 重新起算, 显示 0 而不是上一条合约的差值
            FOrdAVolPrev := Q.Vol;
            FOrdAVolTime := Now;
            SVol := '0';
          end
          else if (Now - FOrdAVolTime) * 86400 >= 1.0 then
          begin
            PrevVol := FOrdAVolPrev;
            TickVol := Q.Vol - PrevVol;
            if TickVol < 0 then
              TickVol := 0;                // 夜盘换日/柜台重置时累计量会变小
            FOrdAVolPrev := Q.Vol;
            FOrdAVolTime := Now;
            SVol := IntToStr(TickVol);
          end;
        end;
      2:
        begin
          if not SameText(FOrdBVolInst, Inst) then
          begin
            FOrdBVolInst := Inst;
            FOrdBVolPrev := Q.Vol;
            FOrdBVolTime := Now;
            SVol := '0';
          end
          else if (Now - FOrdBVolTime) * 86400 >= 1.0 then
          begin
            PrevVol := FOrdBVolPrev;
            TickVol := Q.Vol - PrevVol;
            if TickVol < 0 then
              TickVol := 0;
            FOrdBVolPrev := Q.Vol;
            FOrdBVolTime := Now;
            SVol := IntToStr(TickVol);
          end;
        end;
    end;


    case Aint of
      1,2:
        begin
          // ---- 盘口: 收盘后/非交易时段的快照里买一卖一是 0(CTP 表示"无此值"),
          //      以前直接写成 "0" 看着像不刷新; 现在无盘口显示 "--", 有盘口才写价+挂单量。
          FOrdStep := Grp + '/卖一';
          if Q.Ask1 > 0 then
          begin
            SAsk := NFmtTrim(Q.Ask1, 4);
            SAskV := IntToStr(Q.AskVol);
          end
          else
          begin
            SAsk := '--';
            SAskV := '--';
          end;
          FOrdStep := Grp + '/买一';
          if Q.Bid1 > 0 then
          begin
            SBid := NFmtTrim(Q.Bid1, 4);
            SBidV := IntToStr(Q.BidVol);
          end
          else
          begin
            SBid := '--';
            SBidV := '--';
          end;
          FOrdStep := Grp + '/写界面';
          OrdSetEdt(ELast, SLast);
          if SVol <> '' then                // 现手没重算就保留屏上原值, 别闪成 '--'
            OrdSetLbl(LLv, SVol);
          OrdSetEdt(EAsk, SAsk);  OrdSetLbl(LAv, SAskV);
          OrdSetEdt(EBid, SBid);  OrdSetLbl(LBv, SBidV);
        end;
      3,4:
        begin
          FOrdStep := Grp + '/卖一';
          if Q.Ask1 > 0 then
          begin
            SAsk := NFmtTrim(Q.Ask1, 4);
          end
          else
          begin
            SAsk := '--';
          end;
          FOrdStep := Grp + '/买一';
          if Q.Bid1 > 0 then
          begin
            SBid := NFmtTrim(Q.Bid1, 4);
          end
          else
          begin
            SBid := '--';
          end;
          FOrdStep := Grp + '/写界面';
          OrdSetEdt(ELast, SLast);
          OrdSetEdt(EAsk, SAsk);
          OrdSetEdt(EBid, SBid);
        end;

    end;

  except
    on E: Exception do
    begin
      // 同一处错误只记一次(面板每秒都会刷, 不去重日志会被刷爆)。
      // 这里不再弹 Toast: 交易页每秒刷一次, 弹窗会盖住面板, 反而没法操作;
      // 真要看就是日志页里这一行, 或者"下单面板代码版本"标记对不对得上。
      // 数值只打 IEEE754 位模式(OrdDbgQ), 不走 FloatToStr: 脏值 + 非屏蔽 FPU
      // 会让格式化本身再抛一次异常, 把真正的错误信息吃掉。
      {$IFDEF ANDROID} OrdClearPendingJNI; {$ENDIF}
      // 同一处错误只记一次(面板每秒都会刷, 不去重日志会被刷爆)。
      // 数值只打 IEEE754 位模式(OrdDbgQ), 不走 FloatToStr: 脏值 + 非屏蔽 FPU
      // 会让格式化本身再抛一次异常, 把真正的错误信息吃掉。
      OrdErrLog('UG|' + E.ClassName + '|' + E.Message + '|' + FOrdStep,
        '[ORD1] 刷新' + Grp + '异常[' + FOrdStep + '] ' + E.ClassName + ': ' + E.Message
        + ' | Inst=' + Inst + ' ' + OrdDbgQ(Q));
    end;
  end;
end;
{ 穿越判定: 条件组合框 0=立即(只手动) 1=上穿 2=下穿;
  价格源组合框 0=标的价格 1=合约价格。价格源自身必须有 tick(先订阅)。
  判定规则: 上一轮价 Prev 与本轮价 Px 跨过触发价 Trig 才算"穿越",
  只比大小(Px >= Trig)会在程序启动/改合约的第一笔就误触发, 所以要求 Prev 有效。
  触发一次后 Fired 锁定, 用户改触发价(OnChange)重新布防。 }
procedure TMainFmx.OrdCheckTrigger(const A: Boolean);
var
  SrcInst: string;
  Q: TOrdQuote;
  Px, Trig, Prev: Double;
  Ok: Boolean;
  Cond: Integer;
begin
  FOrdStep := FOrdStep + '/条件';
  if A then
  begin
    Cond := cmbOrdACond.ItemIndex;
    if Cond = 0 then
    begin
      FOrdAPrevPx := 0;              // 立即模式: 不判定, 清历史价
      Exit;
    end;
    if cmbOrdAPriceSrc.ItemIndex = 0 then
      SrcInst := Trim(edtOrdAUnder.Text)
    else
      SrcInst := Trim(edtOrdAInst.Text);
    if SrcInst = '' then
      Exit;
    if not OrdGetQuote(SrcInst, Q) then
      Exit;
    Px := Q.Last;
    // 注意: NaN 参与比较全返回 False, 所以 "(Px <= 0) or (Px > 1E15)" 拦不住 NaN。
    // 统一用 OrdFinite 判: 脏价在这里就退出判定, 不会拿它跟触发价比大小。
    if (not OrdFinite(Px)) or (Px <= 0) then
      Exit;
    Trig := NFloat(Trim(edtOrdATrig.Text), 0, Ok);
    if (not Ok) or (Trig <= 0) then
    begin
      FOrdAPrevPx := Px;             // 触发价没填好: 只记录现价, 不判定
      Exit;
    end;
    Prev := FOrdAPrevPx;
    FOrdAPrevPx := Px;
    if (Prev <= 0) or FOrdAFired then
      Exit;
    if (Cond = 1) and (((Prev < Trig) and (Px >= Trig)) or ((Prev <= Trig) and (Px > Trig))) then
    begin
      FOrdAFired := True;
      AddLog('[ORD] 合约A 上穿触发: ' + NFmt(Prev, 4) + ' -> ' + NFmt(Px, 4)
        + ' >= ' + NFmt(Trig, 4) + ', 自动下单');
      OrdExecute(True);
    end
    else if (Cond = 2) and (((Prev > Trig) and (Px <= Trig)) or ((Prev >= Trig) and (Px < Trig))) then
    begin
      FOrdAFired := True;
      AddLog('[ORD] 合约A 下穿触发: ' + NFmt(Prev, 4) + ' -> ' + NFmt(Px, 4)
        + ' <= ' + NFmt(Trig, 4) + ', 自动下单');
      OrdExecute(True);
    end;
  end
  else
  begin
    Cond := cmbOrdBCond.ItemIndex;
    if Cond = 0 then
    begin
      FOrdBPrevPx := 0;
      Exit;
    end;
    if cmbOrdBPriceSrc.ItemIndex = 0 then
      SrcInst := Trim(edtOrdBUnder.Text)
    else
      SrcInst := Trim(edtOrdBInst.Text);
    if SrcInst = '' then
      Exit;
    if not OrdGetQuote(SrcInst, Q) then
      Exit;
    Px := Q.Last;
    // 注意: NaN 参与比较全返回 False, 所以 "(Px <= 0) or (Px > 1E15)" 拦不住 NaN。
    // 统一用 OrdFinite 判: 脏价在这里就退出判定, 不会拿它跟触发价比大小。
    if (not OrdFinite(Px)) or (Px <= 0) then
      Exit;
    Trig := NFloat(Trim(edtOrdBTrig.Text), 0, Ok);
    if (not Ok) or (Trig <= 0) then
    begin
      FOrdBPrevPx := Px;
      Exit;
    end;
    Prev := FOrdBPrevPx;
    FOrdBPrevPx := Px;
    if (Prev <= 0) or FOrdBFired then
      Exit;
    if (Cond = 1) and (((Prev < Trig) and (Px >= Trig)) or ((Prev <= Trig) and (Px > Trig))) then
    begin
      FOrdBFired := True;
      AddLog('[ORD] 合约B 上穿触发: ' + NFmt(Prev, 4) + ' -> ' + NFmt(Px, 4)
        + ' >= ' + NFmt(Trig, 4) + ', 自动下单');
      OrdExecute(False);
    end
    else if (Cond = 2) and (((Prev > Trig) and (Px <= Trig)) or ((Prev >= Trig) and (Px < Trig))) then
    begin
      FOrdBFired := True;
      AddLog('[ORD] 合约B 下穿触发: ' + NFmt(Prev, 4) + ' -> ' + NFmt(Px, 4)
        + ' <= ' + NFmt(Trig, 4) + ', 自动下单');
      OrdExecute(False);
    end;
  end;
end;
procedure TMainFmx.OrdExecute(const A: Boolean);
var
  Inst: string;
  Buy, Opn,vchecked,vquickord: Boolean;
  Qty: Integer;
  Q: TOrdQuote;
  Px: Double;
  vPx: Double;
  Err, DirS: string;
  OrdRef: string;
begin
  // 登录检查只看登录状态。原写法 "not OrderLoggedIn or (rbOrdBBuy.IsChecked)..."
  // 是笔误: B 组碰巧选着"买"时会把 A 组的下单也拦掉, 两个重复条件也没有意义。
  if edtOrdPass.Text  <> OrderPassConStr then
  begin
    AddLog('[ORD] 交易确认密码不正确, 不能下单！', True);
    Exit;
  end;
  if not OrderLoggedIn then
  begin
    AddLog('[ORD] 交易未登录, 不下单', True);
    Exit;
  end;
  var vopen:Integer;
  if A then
  begin
    Inst := Trim(edtOrdAInst.Text);
    Buy := rbOrdABuy.IsChecked;
    Opn := rbOrdAOpen.IsChecked;
    if rbOrdAOpen.IsChecked then  vopen := 0
    else
      begin
        if cmbOrdACond.Items[平仓索引]='平仓' then vopen := 1
        else vopen := 3 ;
      end;

    vchecked := (rbOrdABuy.IsChecked or rbOrdASell.IsChecked) and (rbOrdAOpen.IsChecked or rbOrdAClose.IsChecked) ;
    vquickord := cmbOrdACond.ItemIndex=0;
    Qty := StrToIntDef(Trim(edtOrdAQty.Text), 0);
    try
      vPx := StrToFloat(trim(edtOrdATrig.Text));
    except
      vPx := 0 ;
    end;
  end
  else
  begin
    Inst := Trim(edtOrdBInst.Text);
    Buy := rbOrdBBuy.IsChecked;
    if rbOrdBOpen.IsChecked then  vopen := 0
    else
      begin
        if cmbOrdBCond.Items[平仓索引]='平仓' then vopen := 1
        else vopen := 3 ;
      end;
    vchecked := (rbOrdBBuy.IsChecked or rbOrdBSell.IsChecked ) and (rbOrdBOpen.IsChecked or rbOrdBClose.IsChecked);
    vquickord := cmbOrdBCond.ItemIndex=0;
    Qty := StrToIntDef(Trim(edtOrdBQty.Text), 0);
    try
      vPx := StrToFloat(trim(edtOrdBTrig.Text));
    except
      vPx := 0 ;
    end;
  end;
  if (Inst = '') then
  begin
    AddLog('[ORD] 合约代码为空，不下单', True);
    Exit;
  end;
  if (not vchecked) then
  begin
    AddLog('[ORD] 未选择买卖开平，不下单', True);
    Exit;
  end;
  if Qty <= 0 then
  begin
    AddLog('[ORD] 下单数量无效: ' + Inst, True);
    Exit;
  end;
  // 非立即模式(上穿/下穿): 保存为计划策略, 触发/追单交给计划引擎(PlanTick),
  // 这里不当场下单。立即模式走原有直发路径。
  if not vquickord then
  begin
    PlanSaveFromPanel(A, vPx,vopen);
    Exit;
  end;
  if not OrdGetQuote(Inst, Q) then
  begin
    AddLog('[ORD] ' + Inst + ' 无行情(先在行情页订阅), 拒绝盲下单', True);
    Exit;
  end;
  OrdCleanQ(Q);                   // 下单前再消毒一次: 价格字段只认干净数
  if (vPx>0) and vquickord then
    begin
      Px := vPx  ;//如果触发价格有数据时，且是立即下单则按此价格下单
    end
  else
    begin
      if Buy then
        Px := Q.Ask1                  // 买吃卖一(对手价)
      else
        Px := Q.Bid1;                 // 卖吃买一
    end;

  // 同上: 必须用 OrdFinite, 否则 NaN/Inf 会骗过区间判断, 被当成价格直接发出去。
  if (not OrdFinite(Px)) or (Px <= 0) then Px := Q.Last;                 // 涨跌停单边: 回退最新价
  if (not OrdFinite(Px)) or (Px <= 0) then
  begin
    AddLog('[ORD] ' + Inst + ' 无有效价格, 不下单', True);
    Exit;
  end;
  if Buy then DirS := '买' else DirS := '卖';
  case vopen of
      0:
        begin
          DirS := DirS + '开' ;         // THOST_FTDC_OFEN_Open 开仓
        end;
      1:
        begin
          DirS := DirS + '平';         // THOST_FTDC_OFEN_Close 平仓(上期所平今需 '3')
        end;
      3:
       begin
         DirS := DirS + '平今';         // THOST_FTDC_OFEN_Close 平仓(上期所平今需 '3')
       end;
  end;
  if SendOrderRaw(Inst, Buy, vopen, Px, Qty, Err, OrdRef) then
  begin
    {$IFDEF ANDROID}
    // 手机上用 Toast 把报单号直接弹出来, 顺手提示撤单手势
    AddLog('[ORD] ' + Inst + ' ' + DirS + ' ' + IntToStr(Qty) + '手 @'
      + NFmt(Px, 4) + ' 已报单 OrderRef=' + OrdRef + '(订单行连点两下=撤单)', True);
    {$ELSE}
    AddLog('[ORD] ' + Inst + ' ' + DirS + ' ' + IntToStr(Qty) + '手 @'
      + NFmt(Px, 4) + ' 已报单 OrderRef=' + OrdRef + '(成交/状态看订单表)');
    {$ENDIF}
  end
  else
    AddLog('[ORD] ' + Inst + ' 下单失败: ' + Err, True);
end;

procedure TMainFmx.OrdTrigChange(Sender: TObject);
begin
  if Sender = edtOrdATrig then
    FOrdAFired := False
  else if Sender = edtOrdBTrig then
    FOrdBFired := False;
end;

procedure TMainFmx.RefreshOrderPanel;
begin
  if (lytOrder = nil) or (not lytOrder.Visible) then
    Exit;              // 面板收起时不刷(安卓默认持仓视图, 切到下单视图才开始跑)
  // 总开关: ctpdbg.ini 写 ordpanel=0 可整体关掉(安卓公共目录/exe 旁), 不用重装
  if not GOrdPanelOn then
  begin
    if not GOrdPanelNote then
    begin
      GOrdPanelNote := True;
      AddLog('[ORD] 下单面板刷新已关闭(ctpdbg.ini: ordpanel=0)');
    end;
    Exit;
  end;
  // 刚切到下单视图/刚把 A,B 组重新挂进 ScrollBox 时, 安卓原生视图要几拍才就绪,
  // 这几拍先不写界面(直写会抛 EExternalException, 还会挂起 Java 异常导致闪崩)
  if FOrdHoldTicks > 0 then
  begin
    Dec(FOrdHoldTicks);
    Exit;
  end;
  try
    // 这里只给"哪一组/哪一段"的起点名, 具体段名由被调过程自己接在后面
    // (例如 A组/控件、A组/取行情、A组/写界面), 日志里不会出现重复的前缀。
    FOrdStep := 'A组';
    OrdUpdateGroup(1);
    FOrdStep := 'B组';
    OrdUpdateGroup(2);

    FOrdStep := 'M组';
    OrdUpdateGroup(3);
    FOrdStep := 'N组';
    OrdUpdateGroup(4);

    // 穿越判定不再在这里做: 面板上"点执行"会存成计划策略(OrderPlanLST),
    // 由 tmr1 里的 PlanTick 对每条未完成计划统一判定并下单(见计划引擎)。
    FOrdErrLast := '';               // 本轮全过: 清掉上次的错误, 下次出错能重新报
  except
    on E: Exception do
    begin
      // 面板每秒刷 10 次(安卓 1 次), 同一个错误不去重的话日志会被刷爆。
      // 这里只写日志、不弹 Toast: 交易页上的弹窗会挡住下单面板, 越修越没法用。
      {$IFDEF ANDROID} OrdClearPendingJNI; {$ENDIF}
      // 这里只写日志、不弹 Toast: 交易页上的弹窗会挡住下单面板, 越修越没法用。
      OrdErrLog(E.ClassName + '|' + E.Message + '|' + FOrdStep,
        '[ORD] 面板刷新异常[' + FOrdStep + '] ' + E.ClassName + ': ' + E.Message);
    end;
  end;
end;
{ ========================= 订单表格 =========================
  需求: 下过单之后, 所有委托都在 "订单列表" 分页里一行一笔, 状态随回报更新;
        挂着的单双击可以撤单。
  数据来源两端不同, 但都归一成 TOrdRow:
    Windows —— 每 tick 从本地账本拍一张快照(字段最全, 含 FrontID/SessionID/时间);
    安卓    —— Java 桥推上来的 [ORDER](报单回报) / [TRADE](成交回报) 文本事件。
  状态码不翻译存储(存 CTP 原字符码), 显示时才翻中文, 这样两端判断逻辑完全一样。 }

{ CTP 订单状态 -> 中文。48全部成交 49部分成交(在队列) 50部分成交(不在队列)
  51挂单(未成交在队列) 52未成交(不在队列) 53已撤 97已报 98未触发 99已触发 100尝试 }
function OrdStatusText(AStatus: Integer): string;
begin
  case AStatus of
    48: Result := '全部成交';
    49: Result := '部分成交';
    50: Result := '部分成交';
    51: Result := '挂单';
    52: Result := '未成交';
    53: Result := '已撤单';
    97: Result := '已报';
    98: Result := '未触发';
    99: Result := '已触发';
    100: Result := '尝试';
  else
    Result := '状态' + IntToStr(AStatus);
  end;
end;

{ 这笔单还撤得掉吗: 只有"还在队列里"的才可能撤成(97 已报是柜台受理但还没拿到
  交易所确认, 也允许尝试; 48/50/52/53 已经是终态)。 }
function OrdStatusActive(AStatus: Integer): Boolean;
begin
  Result := (AStatus = 97) or (AStatus = 49) or (AStatus = 51)
    or (AStatus = 98) or (AStatus = 99) or (AStatus = 100);
end;

function OrdDirText(C: Char): string;
begin
  if C = '1' then
    Result := '卖'
  else
    Result := '买';
end;

function OrdOffText(C: Char): string;
begin
  case C of
    '1': Result := '平';
    '3': Result := '平今';
    '4': Result := '平昨';
  else
    Result := '开';
  end;
end;

{ 订单唯一键。优先用交易所系统号(跨会话都不变); 还没有系统号时(刚报出去、
  柜台还没回)用 会话+报单引用 —— 这两者合起来在 CTP 里同样唯一。 }
function OrdKeyOf(const ARef, ASysID: string; AFrontID, ASessionID: Integer): string;
begin
  if Trim(ASysID) <> '' then
    Result := 'S' + Trim(ASysID)
  else if Trim(ARef) <> '' then
    Result := 'R' + IntToStr(AFrontID) + '.' + IntToStr(ASessionID) + '.' + Trim(ARef)
  else
    Result := '';
end;

{ 逐字段清零。记录里有 string 字段, 绝对不能用 FillChar(会把字符串指针直接抹掉:
  旧串泄漏, 之后赋值又踩在清零后的内存上)。 }
procedure OrdRowClear(var R: TOrdRow);
begin
  R.Key := '';
  R.Ref := '';
  R.SysID := '';
  R.FrontID := 0;
  R.SessionID := 0;
  R.Inst := '';
  R.Dir := #0;
  R.Off := #0;
  R.Volume := 0;
  R.Traded := 0;
  R.Price := 0;
  R.FillVol := 0;
  R.FillAmt := 0;
  R.Status := 0;
  R.Time := '';
  R.Seq := 0;
end;

{$IFDEF MSWINDOWS}
{ CTP 定长 char 数组 -> string(与 uCtpBook.SF 同实现, 那个是单元私有的拿不到)。 }
function OrdChr(const Buf; AMax: Integer): string;
var
  P: PAnsiChar;
  L: Integer;
begin
  P := PAnsiChar(@Buf);
  L := 0;
  while (L < AMax) and (P[L] <> #0) do
    Inc(L);
  if L > 0 then
    SetString(Result, P, L)
  else
    Result := '';
  Result := Trim(Result);
end;
{$ENDIF}

procedure TMainFmx.OrdTableInit;
begin
  if FOrdRows = nil then
    FOrdRows := TList<TOrdRow>.Create;
end;

function TMainFmx.OrdFindRow(const ARef, ASysID: string;
  AFrontID, ASessionID: Integer): Integer;
var
  I: Integer;
  K: string;
begin
  Result := -1;
  if FOrdRows = nil then
    Exit;
  K := OrdKeyOf(ARef, ASysID, AFrontID, ASessionID);
  if K <> '' then
    for I := 0 to FOrdRows.Count - 1 do
      if FOrdRows[I].Key = K then
        Exit(I);
  // 报单被交易所接受后才会有系统号: 那一行的键从 R... 变成 S..., 必须再按
  // 报单引用找一遍, 否则同一笔单会出现两行(一行"已报"永远不会更新)。
  if Trim(ARef) <> '' then
    for I := 0 to FOrdRows.Count - 1 do
      if (FOrdRows[I].Ref = Trim(ARef))
        and ((AFrontID = 0) or (FOrdRows[I].FrontID = 0) or (FOrdRows[I].FrontID = AFrontID))
        and ((ASessionID = 0) or (FOrdRows[I].SessionID = 0)
             or (FOrdRows[I].SessionID = ASessionID)) then
        Exit(I);
  if Trim(ASysID) <> '' then
    for I := 0 to FOrdRows.Count - 1 do
      if FOrdRows[I].SysID = Trim(ASysID) then
        Exit(I);
end;

{ 有则合并, 无则插到最前面(最新单在最上面, 和交易软件习惯一致)。
  合并原则: 回报里为空的字段不覆盖已经学到的东西 —— 安卓的 [ORDER] 有时系统号/
  时间为空, 直接整体替换会把之前拿到的值擦掉。 }
procedure TMainFmx.OrdUpsert(const ARow: TOrdRow);
var
  I: Integer;
  R: TOrdRow;
begin
  OrdTableInit;
  I := OrdFindRow(ARow.Ref, ARow.SysID, ARow.FrontID, ARow.SessionID);
  if I < 0 then
  begin
    R := ARow;
    // Seq 是"谁更新"的排序键。Windows 用账本自增号(订单真正的报出顺序,
    // 和遍历持仓的先后无关); 安卓没有号, 就用到达顺序顶上。
    if R.Seq <= 0 then
      R.Seq := FOrdSeq + 1;
    FOrdSeq := R.Seq;
    if R.Key = '' then
      R.Key := 'Q' + IntToStr(R.Seq);
    // 按 Seq 倒序插: 新单在最上面, 老单被挤到下面(不能一味 Insert(0), Windows 的
    // 快照是按持仓顺序遍历的, 一味插 0 会让"最新"变成"最后遍历到的那笔")
    I := 0;
    while (I < FOrdRows.Count) and (FOrdRows[I].Seq > R.Seq) do
      Inc(I);
    FOrdRows.Insert(I, R);
    // 上限保护: 一天下来几千笔也撑得住, 界面只画可见的几行
    while FOrdRows.Count > 500 do
      FOrdRows.Delete(FOrdRows.Count - 1);
    Exit;
  end;
  R := FOrdRows[I];
  if Trim(ARow.SysID) <> '' then
    R.SysID := Trim(ARow.SysID);
  if Trim(ARow.Ref) <> '' then
    R.Ref := Trim(ARow.Ref);
  if ARow.FrontID <> 0 then
    R.FrontID := ARow.FrontID;
  if ARow.SessionID <> 0 then
    R.SessionID := ARow.SessionID;
  if Trim(ARow.Inst) <> '' then
    R.Inst := ARow.Inst;
  if ARow.Dir <> #0 then
    R.Dir := ARow.Dir;
  if ARow.Off <> #0 then
    R.Off := ARow.Off;
  if ARow.Volume > 0 then
    R.Volume := ARow.Volume;
  if ARow.Traded > 0 then
    R.Traded := ARow.Traded;
  if ARow.Price > 0 then
    R.Price := ARow.Price;
  // 成交手数/金额是"累计量", 只增不减: 安卓的成交回报和订单回报先后顺序不固定,
  // 用 > 判断可以避免被后到的旧值改小。
  if ARow.FillVol > R.FillVol then
  begin
    R.FillVol := ARow.FillVol;
    R.FillAmt := ARow.FillAmt;
  end;
  if ARow.Status <> 0 then
    R.Status := ARow.Status;
  if Trim(ARow.Time) <> '' then
    R.Time := ARow.Time;
  R.Key := OrdKeyOf(R.Ref, R.SysID, R.FrontID, R.SessionID);
  if R.Key = '' then
    R.Key := 'Q' + IntToStr(R.Seq);
  FOrdRows[I] := R;
end;

{$IFDEF ANDROID}
{ 安卓: [ORDER] 合约=rb2701 OrderRef=1 方向=0 开平=0 价格=3500.0
  已成交/总量=0/1 状态=3 系统号= 时间=21:30:00 [说明=...] }
procedure TMainFmx.OrdApplyOrderText(const AEvent: string);
var
  R: TOrdRow;
  S: string;
  P: Integer;
begin
  OrdRowClear(R);
  R.Inst := BookField(AEvent, '合约');
  if R.Inst = '' then
    Exit;
  R.Ref := BookField(AEvent, 'OrderRef');
  S := BookField(AEvent, '方向');
  if S <> '' then
    R.Dir := S[1];
  S := BookField(AEvent, '开平');
  if S <> '' then
    R.Off := S[1];
  R.Price := StrToFloatDef(BookField(AEvent, '价格'), 0);
  // "已成交/总量=1/3" 一格两个数
  S := BookField(AEvent, '已成交/总量');
  P := Pos('/', S);
  if P > 0 then
  begin
    R.Traded := StrToIntDef(Copy(S, 1, P - 1), 0);
    R.Volume := StrToIntDef(Copy(S, P + 1, Length(S)), 0);
  end;
  // 状态是单个字符(0..5 / a..d), 必须取字符码, 不能 StrToInt('a')
  S := BookField(AEvent, '状态');
  if S <> '' then
    R.Status := Ord(S[1]);
  R.SysID := BookField(AEvent, '系统号');
  R.Time := BookField(AEvent, '时间');
  R.Key := OrdKeyOf(R.Ref, R.SysID, 0, 0);
  OrdUpsert(R);
  OrdRefreshGrid;
end;

{ 安卓: [TRADE] 成交 合约=rb2701 方向=0 开平=0 价格=3500.0 手数=1 成交号=...
  OrderRef=1 系统号= 时间=21:30:01
  成交回报只用来累计"成交均价"(订单状态/已成交手数由 [ORDER] 给, 那个更权威)。 }
procedure TMainFmx.OrdApplyTradeText(const AEvent: string);
var
  Inst, Ref1, Sys1, S: string;
  C: Char;
  Idx, I, K, V: Integer;
  Pr, Amt: Double;
  R: TOrdRow;
begin
  Inst := BookField(AEvent, '合约');
  if Inst = '' then
    Exit;
  Ref1 := BookField(AEvent, 'OrderRef');
  Sys1 := BookField(AEvent, '系统号');
  S := BookField(AEvent, '方向');
  if S <> '' then C := S[1] else C := #0;
  Pr := StrToFloatDef(BookField(AEvent, '价格'), 0);
  V := StrToIntDef(BookField(AEvent, '手数'), 0);
  if (Pr <= 0) or (V <= 0) then
    Exit;
  Idx := OrdFindRow(Ref1, Sys1, 0, 0);
  if Idx < 0 then
  begin
    // 兜底: 老版本桥的 [TRADE] 没带 OrderRef, 或者成交先于订单回报到 ——
    // 按"同合约+同方向+同开平、还在队列里、且没成交满"的最近一笔单去认。
    S := BookField(AEvent, '开平');
    if FOrdRows <> nil then
      for I := 0 to FOrdRows.Count - 1 do
      begin
        R := FOrdRows[I];
        if (R.Inst = Inst) and (R.Dir = C) and ((S = '') or (R.Off = S[1]))
           and OrdStatusActive(R.Status) and ((R.Volume <= 0) or (R.Traded < R.Volume)) then
        begin
          Idx := I;
          Break;
        end;
      end;
  end;
  if Idx < 0 then
    Exit;
  R := FOrdRows[Idx];
  Amt := Pr * V;
  Inc(R.FillVol, V);
  R.FillAmt := R.FillAmt + Amt;
  // 订单回报可能会晚到一步, 这里顺手把"已成交手数"也推进去(取大值, 不回退)
  K := R.Traded + V;
  if R.FillVol > K then
    K := R.FillVol;
  if K > R.Traded then
    R.Traded := K;
  FOrdRows[Idx] := R;
  OrdRefreshGrid;
end;

{$ENDIF}
{$IFDEF MSWINDOWS}
{ Windows: 账本里已经有一份完整订单表(每个合约的多/空各一张), 每 tick 拍平一次。
  比解析日志文本可靠得多: 字段全, 而且柜台查询/成交回报都会同步进去。 }
procedure TMainFmx.OrdLoadWin;
var
  I: Integer;
  O: TMyPositionOrder;
  R: TOrdRow;
begin
  if (FCtpWin = nil) or (FCtpWin.Book = nil) then
    Exit;
  if FOrdSnap = nil then
    FOrdSnap := TList<TMyPositionOrder>.Create;
  FCtpWin.Book.SnapshotOrders(FOrdSnap);
  for I := 0 to FOrdSnap.Count - 1 do
  begin
    O := FOrdSnap[I];
    OrdRowClear(R);
    R.Ref := OrdChr(O.OrderRef, SizeOf(O.OrderRef));
    R.SysID := OrdChr(O.OrderSysID, SizeOf(O.OrderSysID));
    R.FrontID := O.FrontID;
    R.SessionID := O.SessionID;
    R.Inst := OrdChr(O.InstrumentID, SizeOf(O.InstrumentID));
    R.Dir := Chr(O.IsBuy);        // 48='0' 买 / 49='1' 卖
    R.Off := Chr(O.IsOpen);       // 48='0' 开 / 49='1' 平 / 51='3' 平今 / 52='4' 平昨
    R.Volume := O.Volume;
    R.Traded := O.TradeVolume;
    R.Price := O.Price;
    R.FillVol := O.FilledVol;
    R.FillAmt := O.FilledAmt;
    R.Status := O.OrderStatus;
    R.Time := OrdChr(O.InsertTime, SizeOf(O.InsertTime));
    R.Seq := O.Id;                // 账本自增号 = 真正的报单先后
    R.Key := OrdKeyOf(R.Ref, R.SysID, R.FrontID, R.SessionID);
    OrdUpsert(R);
  end;
end;
{$ENDIF}

{ 表格内容没变就不动界面: 安卓上每改一次 RowCount 都要重建原生列表, 很贵。 }
procedure TMainFmx.OrdRefreshGrid;
var
  I: Integer;
  Sig: string;
  R: TOrdRow;
begin
  if (grdOrd = nil) or (FOrdRows = nil) then
    Exit;
  Sig := IntToStr(FOrdRows.Count);
  for I := 0 to FOrdRows.Count - 1 do
  begin
    R := FOrdRows[I];
    Sig := Sig + '|' + R.Key + ':' + IntToStr(R.Status) + ',' + IntToStr(R.Volume) + ','
      + IntToStr(R.Traded) + ',' + IntToStr(R.FillVol) + ',' + R.Time;
  end;
  if Sig = FOrdGridSig then
    Exit;
  FOrdGridSig := Sig;
  try
    if grdOrd.RowCount <> FOrdRows.Count then
      grdOrd.RowCount := FOrdRows.Count;   // 行数变了才赋值, 否则只重绘
    grdOrd.Repaint;
  except
    on E: Exception do
      AddLog('[订单表] 刷界面异常 ' + E.ClassName + ': ' + E.Message);
  end;
end;

{ 订单表的一格。列序(与 .fmx 里 TStringColumn 顺序一致):
  0编号 1合约 2买卖 3开平 4手数 5状态 6已成交 7成交均价 8报单时间 }
procedure TMainFmx.OrdDrawCell(const Canvas: TCanvas; const Column: TColumn;
  const Bounds: TRectF; const Row: Integer; const State: TGridDrawStates);
var
  R: TOrdRow;
  S: string;
  TC: TAlphaColor;
  Rt: TRectF;
begin
  if (FOrdRows = nil) or (Row < 0) or (Row >= FOrdRows.Count) or (Column = nil) then
    Exit;
  R := FOrdRows[Row];
  case Column.Index of
    0: if R.Ref <> '' then S := R.Ref else S := R.SysID;
    1: S := R.Inst;
    2: S := OrdDirText(R.Dir);
    3: S := OrdOffText(R.Off);
    4: S := IntToStr(R.Volume);
    5: S := OrdStatusText(R.Status);
    6: S := IntToStr(R.Traded);
    7: if (R.FillVol > 0) and (R.FillAmt > 0) then
         S := NFmtTrim(R.FillAmt / R.FillVol, 4)
       else
         S := '--';
    8: S := R.Time;
  else
    S := '';
  end;
  // 背景: 选中 > 斑马纹 > 白(与持仓表同风格)
  if TGridDrawState.Selected in State then
    Canvas.Fill.Color := $FFDCEBFF
  else if Odd(Row) then
    Canvas.Fill.Color := $FFF7F8FA
  else
    Canvas.Fill.Color := $FFFFFFFF;
  Canvas.FillRect(Bounds, 1);
  // 文字颜色: 买红卖绿(国内习惯); 已撤/未成交整行灰掉, 一眼能分出哪些还在挂着
  TC := $FF1F1F1F;
  if Column.Index = 2 then
  begin
    if R.Dir = '1' then
      TC := $FF1B7F3B
    else
      TC := $FFC62828;
  end
  else if (Column.Index = 5) and not OrdStatusActive(R.Status) then
    TC := $FF9E9E9E;
  Canvas.Fill.Color := TC;
  Canvas.Font.Family := 'Microsoft YaHei';
  Canvas.Font.Size := 12;
  Rt := TRectF.Create(Bounds.Left + 6, Bounds.Top + 1, Bounds.Right - 6, Bounds.Bottom - 1);
  // 前 4 列(编号/合约/买卖/开平)左对齐, 后面的数字和时间右对齐
  if Column.Index >= 4 then
    Canvas.FillText(Rt, S, False, 1, [], TTextAlign.Trailing, TTextAlign.Center)
  else
    Canvas.FillText(Rt, S, False, 1, [], TTextAlign.Leading, TTextAlign.Center);
end;

{ 双击一行 = 撤掉这一笔。不可撤的状态直接提示, 不发请求(发了也必然被柜台拒,
  还白占一次流控); 同一笔 3 秒内重复双击只发一次。 }
procedure TMainFmx.OrdCancelAt(const ARow: Integer);
var
  R: TOrdRow;
  Err: string;
  T0: TDateTime;
begin
  if (FOrdRows = nil) or (ARow < 0) or (ARow >= FOrdRows.Count) then
    Exit;
  R := FOrdRows[ARow];
  if R.Inst = '' then
    Exit;
  if not OrdStatusActive(R.Status) then
  begin
    AddLog('[订单] ' + R.Ref+' '+ R.Inst + ' 当前状态=' + OrdStatusText(R.Status) + ', 不可撤单');
    Toast('该单' + OrdStatusText(R.Status) + ', 不可撤单');
    Exit;
  end;
  T0 := Now;
  if (R.Key = FOrdCancelKey) and ((T0 - FOrdCancelTime) * 86400 < 3) then
    begin
      FOrdCancelTime := T0;
      OrdFileLog('[CANCEL] 3 秒内重复, 忽略 ' + R.Ref);
      Exit;                                  // 连点保护: 撤单请求刚发过
    end;
  FOrdCancelKey := R.Key;
  FOrdCancelTime := T0;
  {$IFDEF MSWINDOWS}
  if FCtpWin = nil then
  begin
    AddLog('[订单] 撤单失败: 交易未初始化');
    Exit;
  end;
  Err := FCtpWin.SendCancelOrder(R.Inst, R.Ref, R.FrontID, R.SessionID, '', R.SysID);
  {$ELSE}
  Err := '';
  try
    if FCtp = nil then
      Err := '交易未初始化'
    else
      // 安卓桥用登录时记住的 FrontID/SessionID(传 0 = 用会话自己的)
      Ctp.cancelOrder(StringToJString(R.Inst), StringToJString(R.Ref), 0, 0);
  except
    on E: Exception do
      Err := E.ClassName + ': ' + E.Message;
  end;
  {$ENDIF}
  if Err <> '' then
  begin
    AddLog('[订单] 撤单失败 ' + R.Inst + ' OrderRef=' + R.Ref + ': ' + Err);
    Toast('撤单失败: ' + Err);
  end
  else
  begin
    AddLog('[订单] 已请求撤单 ' + R.Inst + ' OrderRef=' + R.Ref
      + ' 剩余=' + IntToStr(R.Volume - R.Traded) + '手');
    Toast('已请求撤单 ' + R.Ref);
  end;
end;

procedure TMainFmx.grdOrdCellDblClick(const Column: TColumn; const Row: Integer);
begin
  OrdCancelAt(Row);
end;

{ 安卓触屏: OnTap 的 Point 是表格本地坐标, 用 ColumnByPoint/RowByPoint 换算行列。
  换算不出来(有的 ROM/版本返回 -1 或 nil)就退回"当前选中格"。 }
procedure TMainFmx.grdOrdTap(Sender: TObject; const Point: TPointF);
var
  Col: TColumn;
  Row: Integer;
begin
  {$IFDEF ANDROID}
  if grdOrd = nil then
    Exit;
  Col := grdOrd.ColumnByPoint(Point.X, Point.Y);
  Row := grdOrd.RowByPoint(Point.X, Point.Y);
  if Row < 0 then
    Row := grdOrd.Selected;
  if (Col = nil) and (grdOrd.ColumnIndex >= 0)
    and (grdOrd.ColumnIndex < grdOrd.ColumnCount) then
    Col := grdOrd.Columns[grdOrd.ColumnIndex];
  OrdTapAt(Col, Row, 'tap');
  {$ENDIF}
end;

{ 安卓兜底通道 1: OnClick。触屏单击在 FMX 里也会走 Click, 带不了坐标,
  用表格当前选中行列(点一下表格会先选中那一格)。 }
procedure TMainFmx.grdOrdClick(Sender: TObject);
var
  Col: TColumn;
  Row: Integer;
begin
  {$IFDEF ANDROID}
  if grdOrd = nil then
    Exit;
  Row := grdOrd.Selected;
  if (grdOrd.ColumnIndex >= 0) and (grdOrd.ColumnIndex < grdOrd.ColumnCount) then
    Col := grdOrd.Columns[grdOrd.ColumnIndex]
  else
    Col := nil;
  OrdTapAt(Col, Row, 'click');
  {$ENDIF}
end;

{ 安卓兜底通道 2: OnCellClick(老接口, 某些版本其实会触发)。 }
{ 订单表"双击撤单"的唯一入口(双端)。
  安卓: 交给 OrdTapAt(多通道 150ms 去重 + 单击弹操作条 + 点两下撤单)。
  桌面: TGrid 的 OnCellDblClick 在部分 FMX 版本/样式下不触发(双击没反应),
        这里用 OnCellClick + CellDbClickMaxTick 自己判: 同一行 750ms 内点两下 = 撤单;
        单击只记下行号, 不做别的。 }
procedure TMainFmx.grdOrdCellClick(const Column: TColumn; const Row: Integer);
{$IFNDEF ANDROID}
var
  NowTick: Cardinal;
{$ENDIF}
begin
  {$IFDEF ANDROID}
  OrdTapAt(Column, Row, 'cellclick');
  {$ELSE}
  if (FOrdRows = nil) or (Row < 0) or (Row >= FOrdRows.Count) then
    Exit;
  NowTick := TThread.GetTickCount64;
  if (Row = FOrdTapRow) and (NowTick - FOrdTapTick <= CellDbClickMaxTick) then
  begin
    FOrdTapRow := -1;
    OrdFileLog('[TAP] win dblclick row=' + IntToStr(Row));
    OrdCancelAt(Row);                // 3 秒连点保护在 OrdCancelAt 里
    Exit;
  end;
  FOrdTapRow := Row;
  FOrdTapTick := NowTick;
  {$ENDIF}
end;

{ 桌面通道 2: MouseDown + ssDouble —— 最可靠的一条。双击的第二下按下时, Shift 里
  一定带 ssDouble(FMX 在 MouseDown 阶段就判好并置位), 不依赖 OnCellClick 是否因为
  "选中格没变"被跳过, 也不依赖各版本行为不一致的 OnCellDblClick。
  只用坐标换算行号, 不用 Selected 兜底 —— 万一双击落在表头上, 宁可什么都不做,
  也不能把上一次选中的那笔单撤掉。 }
procedure TMainFmx.grdOrdMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Single);
var
  Row: Integer;
begin
  {$IFDEF MSWINDOWS}
  if (Button <> TMouseButton.mbLeft) or (not (ssDouble in Shift)) then
    Exit;
  if grdOrd = nil then
    Exit;
  Row := grdOrd.RowByPoint(X, Y);     // 表头/空白处返回 -1
  if Row < 0 then
    Exit;
  OrdFileLog('[TAP] win MouseDown ssDouble row=' + IntToStr(Row));
  OrdCancelAt(Row);                   // 3 秒连点保护在 OrdCancelAt 里
  {$ENDIF}
end;

{ 三条通道的汇合点。单击一行 = 底部弹出操作条(订单摘要 + 撤单/收起按钮);
  CellDbClickMaxTick(750ms) 内再点同一行 = 直接撤单(保留原双击习惯)。
  150ms 去重: 同一次触摸可能同时触发 OnTap/OnClick/OnCellClick, 不能算成两下。 }
procedure TMainFmx.OrdTapAt(ACol: TColumn; ARow: Integer; const ACh: string);
var
  NowTick: Cardinal;
  Cs: string;
begin
  {$IFDEF ANDROID}
  if grdOrd = nil then
    Exit;
  NowTick := TThread.GetTickCount64;

  if (ARow < 0) or (FOrdRows = nil) or (ARow >= FOrdRows.Count) then
  begin
    OrdFileLog('[TAP] ord ch=' + ACh + ' row=' + IntToStr(ARow) + ' 丢(行无效)');
    Exit;
  end;
  if ACol <> nil then
    Cs := IntToStr(ACol.Index)
  else
    Cs := '-1';

  // 同一次触摸的重复事件(多通道都会来)去重, 只算一下
  if NowTick - FOrdEvtTick < 150 then
    Exit;
  FOrdEvtTick := NowTick;
  OrdFileLog('[TAP] ord ch=' + ACh + ' row=' + IntToStr(ARow) + ' col=' + Cs);

  // CellDbClickMaxTick 内再点同一行 = 直接撤单
  if (ARow = FOrdTapRow) and (NowTick - FOrdTapTick <= CellDbClickMaxTick) then
  begin
    FOrdTapRow := -1;
    OrdCancelAt(ARow);
    HideOrdActionBar;
    Exit;
  end;

  // 单击: 弹出底部操作条
  FOrdTapRow := ARow;
  FOrdTapTick := NowTick;
  ShowOrdActionBar(ARow);
  {$ENDIF}
end;

{ 安卓: 订单行下方的操作条。挂在 grdOrd 的父容器(tbtmOrd)上, Align=Bottom,
  显示时把网格压缩出一条空间。先建右侧两个按钮(先建的靠最右),
  摘要标签最后建、Align=Client 吃剩余宽度。 }
procedure TMainFmx.BuildOrdActionBar(grdboth: tgrid);
var
  Host: TFmxObject;
begin
  // 双端通用: 订单页只显 撤单/收起, 计划页只显 删除/收起(由调用者决定)。
  // 操作条挂在"调用者表格的父容器"(所在页签)里, 所以两个页签要各建一份,
  // 换表格显示时由 EnsureActionBarBuilt 释放重建。
  if (grdboth = nil) or (FOrdActionBar <> nil) then
    Exit;
  Host := grdboth.Parent;
  if Host = nil then
    Exit;

  var isshowbtno,isshowbtnp:Boolean ;
  isshowbtno := grdboth = grdOrd;
  isshowbtnp := grdboth = grdPlan;

  FOrdActionBar := TRectangle.Create(Self);
  FOrdActionBar.Parent := grdboth.Parent;
  FOrdActionBar.Align := TAlignLayout.Bottom;
  FOrdActionBar.Height := 56;
  FOrdActionBar.Margins.Left := 4;
  FOrdActionBar.Margins.Top := 4;
  FOrdActionBar.Margins.Right := 4;
  FOrdActionBar.Margins.Bottom := 4;
  FOrdActionBar.XRadius := 10;
  FOrdActionBar.YRadius := 10;
  FOrdActionBar.Fill.Color := $FFEDEDED;   // 浅灰底, 不抢表格视觉
  FOrdActionBar.Stroke.Kind := TBrushKind.None;
  FOrdActionBar.Visible := False;

  FOrdActionLyout := TLayout.Create(FOrdActionBar);
  FOrdActionLyout.Parent := FOrdActionBar;
  FOrdActionLyout.Align := TAlignLayout.Left;
  FOrdActionLyout.width := 260;

  FOrdActionLabel := TLabel.Create(FOrdActionLyout);
  FOrdActionLabel.Parent := FOrdActionLyout;
  FOrdActionLabel.Align := TAlignLayout.Client;
  FOrdActionLabel.Margins.Left := 14;
  FOrdActionLabel.Margins.Right := 4;
  FOrdActionLabel.HitTest := False;
  FOrdActionLabel.WordWrap := True;
  FOrdActionLabel.StyledSettings := FOrdActionLabel.StyledSettings
    - [TStyledSetting.Size, TStyledSetting.Style, TStyledSetting.FontColor];
  FOrdActionLabel.Font.Size := 14;
  FOrdActionLabel.FontColor := $FF1F1F1F;
  FOrdActionLabel.Text := '';

  FOrdActionBtnLyout := TLayout.Create(FOrdActionBar);
  FOrdActionBtnLyout.Parent := FOrdActionBar;
  FOrdActionBtnLyout.Align := TAlignLayout.Left;
  FOrdActionBtnLyout.width := 90;

  FOrdCancelBtn := TButton.Create(FOrdActionBtnLyout);
  FOrdCancelBtn.Parent := FOrdActionBtnLyout;
  FOrdCancelBtn.Height := 30 ;
  FOrdCancelBtn.Align := TAlignLayout.Top; // Right
  FOrdCancelBtn.Visible := isshowbtno;
  FOrdCancelBtn.Margins.Left := 3;
  FOrdCancelBtn.Margins.Top := 1;
  FOrdCancelBtn.Margins.Bottom := 1;
  FOrdCancelBtn.Margins.Right := 3;
  FOrdCancelBtn.Text := '撤单';
  FOrdCancelBtn.OnClick := OrdCancelBtnClick;

  FOrdCloseBtn := TButton.Create(FOrdActionBtnLyout);
  FOrdCloseBtn.Parent := FOrdActionBtnLyout;
  FOrdCloseBtn.Align := TAlignLayout.client;
  FOrdCloseBtn.Visible := isshowbtno;
  FOrdCloseBtn.Margins.Left := 3;
  FOrdCloseBtn.Margins.Top := 1;
  FOrdCloseBtn.Margins.Bottom := 3;
  FOrdCloseBtn.Margins.Right := 3;
  FOrdCloseBtn.Text := '收起';
  FOrdCloseBtn.TextSettings.Font.Size := 6 ;
  FOrdCloseBtn.OnClick := OrdCloseBtnClick;

  FOrdDelBtn := TButton.Create(FOrdActionBtnLyout);
  FOrdDelBtn.Parent := FOrdActionBtnLyout;
  FOrdDelBtn.Height := 30 ;
  FOrdDelBtn.Align := TAlignLayout.Top;
  FOrdDelBtn.Visible := isshowbtnp;
  FOrdDelBtn.Margins.Left := 3;
  FOrdDelBtn.Margins.Top := 1;
  FOrdDelBtn.Margins.Bottom := 3;
  FOrdDelBtn.Margins.Right := 3;
  FOrdDelBtn.Text := '删除';
  FOrdDelBtn.OnClick := PlanDeleteBtnClick;

  FOrdActionKey := '';
  FOrdActionBarGrid := grdboth;      // 记住挂在谁那里, 换表格显示时要重建
end;

{ 显示操作条并填当前订单摘要。行号会因新单插入而漂移, 所以记住 Key,
  撤单按钮按下时再按 Key 重新定位。 }
procedure TMainFmx.ShowOrdActionBar(const ARow: Integer);
var
  R: TOrdRow;
begin
  {$IFDEF ANDROID}
  if (FOrdRows = nil) or (ARow < 0) or (ARow >= FOrdRows.Count) then
    Exit;
  EnsureActionBarBuilt(grdOrd);
  if FOrdActionBar = nil then
    Exit;
  FOrdCloseBtn.Visible := True;      // 从计划模式切回订单模式: 按钮可见性复位
  FOrdCancelBtn.Visible := True;
  FOrdDelBtn.Visible := False;
  R := FOrdRows[ARow];
  FOrdActionKey := R.Key;
  FOrdActionLabel.Text := R.Inst + '  ' + OrdDirText(R.Dir) + OrdOffText(R.Off)
    + ' ' + IntToStr(R.Volume) + '手 @' + NFmtTrim(R.Price, 4) + '  '
    + OrdStatusText(R.Status) + '  #' + R.Ref;
  FOrdCancelBtn.Enabled := OrdStatusActive(R.Status);
  FOrdActionBar.Visible := True;
  FOrdActionBar.BringToFront;
  {$ENDIF}
end;

procedure TMainFmx.HideOrdActionBar;
begin
  // 双端通用(计划表的删除按钮在 Windows 上也要用它收起面板)
  FOrdActionKey := '';
  if FOrdActionBar <> nil then
    FOrdActionBar.Visible := False;
end;

{ 撤单按钮: 按 Key 重新定位当前行(刷新后行号可能已变), 再走原有撤单流程。 }
procedure TMainFmx.OrdCancelBtnClick(Sender: TObject);
var
  I: Integer;
begin
  if (FOrdRows <> nil) and (FOrdActionKey <> '') then
    for I := 0 to FOrdRows.Count - 1 do
      if FOrdRows[I].Key = FOrdActionKey then
      begin
        OrdCancelAt(I);
        Break;
      end;
  HideOrdActionBar;
end;

procedure TMainFmx.OrdCloseBtnClick(Sender: TObject);
begin
  HideOrdActionBar;
end;

{ 操作条是订单/计划两个表格共用的, 但它挂在"调用者表格的父容器"(所在页签)里。
  如果上一次显示是在另一个页签, 这里先释放旧的再重建, 否则操作条会留在
  别的页签里看不见。子控件(布局/标签/按钮)的 Owner 都归操作条本体,
  释放它就全部释放了, 这里只清字段引用。 }
procedure TMainFmx.EnsureActionBarBuilt(AGrid: TGrid);
begin
  if FOrdActionBar <> nil then
  begin
    if FOrdActionBarGrid = AGrid then
      Exit;
    FOrdActionBar.Free;
    FOrdActionBar := nil;
    FOrdActionLyout := nil;
    FOrdActionBtnLyout := nil;
    FOrdActionLabel := nil;
    FOrdCloseBtn := nil;
    FOrdCancelBtn := nil;
    FOrdDelBtn := nil;
    FOrdActionBarGrid := nil;
  end;
  BuildOrdActionBar(AGrid);
end;

{ 点计划行: 操作条切到"计划模式" —— 只显示 删除/收起, 不显示撤单
  (撤单是订单表的事, 计划的挂单撤单由引擎自己管理)。
  摘要按 Key='P'+id 记住, 删除按钮按下时按 id 重新定位(刷新后行号可能已变)。 }
procedure TMainFmx.ShowPlanActionBar(const ARow: Integer);
var
  P: TPlanRow;
begin
  if (FPlans = nil) or (ARow < 0) or (ARow >= FPlans.Count) then
    Exit;
  EnsureActionBarBuilt(grdPlan);
  if FOrdActionBar = nil then
    Exit;
  P := FPlans[ARow];
  FOrdActionKey := 'P' + IntToStr(P.Id);
  FOrdActionLabel.Text := '#' + IntToStr(P.Id) + '  ' + P.OrderIns + '  '
    + P.Trigger + ' @' + NFmtTrim(P.TrigPrice, 4)
    + '  ' + OrdDirText(Chr(48 + P.IsBuy)) + OrdOffText(Chr(48 + P.IsOpen))
    + ' ' + IntToStr(P.Volume) + '手  ' + P.RunState + '/' + P.IsOvered;
  FOrdCancelBtn.Visible := False;    // 计划模式没有"撤单"
  FOrdDelBtn.Visible := True;
  FOrdCloseBtn.Visible := True;
  FOrdActionBar.Visible := True;
  FOrdActionBar.BringToFront;
end;

{ 删除按钮: 按 Key('P'+id) 重新定位当前计划行, 再走删除流程(双端通用)。 }
procedure TMainFmx.PlanDeleteBtnClick(Sender: TObject);
var
  Id, I: Integer;
begin
  if (FOrdActionKey <> '') and (FOrdActionKey[1] = 'P') then
  begin
    Id := StrToIntDef(Copy(FOrdActionKey, 2, MaxInt), 0);
    if (FPlans <> nil) and (Id > 0) then
      for I := 0 to FPlans.Count - 1 do
        if FPlans[I].Id = Id then
        begin
          PlanDeleteAt(I);
          Break;
        end;
  end;
  HideOrdActionBar;
end;

{ 删除一条计划(双端通用):
  1. 该计划还有没走完的订单时先尽力撤一次单(撤不掉也不拦着删除);
  2. 从 OrderPlanLST 删记录;
  3. 从内存列表移除 + 刷新表格。 }
procedure TMainFmx.PlanDeleteAt(const AIdx: Integer);
var
  P: TPlanRow;
  HasOrder: Boolean;
begin
  if (FPlans = nil) or (AIdx < 0) or (AIdx >= FPlans.Count) then
    Exit;
  P := FPlans[AIdx];
  HasOrder := (P.IsOvered = '未完成') and (P.RunState = '启动中')
    and ((P.State = 1) or (P.State = 2)) and (P.Ref <> '');
  if HasOrder then
    PlanCancel(P);                   // 尽力撤一次, 结果看订单表
  PlanDeleteDB(P.Id);
  FPlans.Delete(AIdx);
  PlanRefreshGrid;
  if HasOrder then
    AddLog('[计划] 已删除计划 #' + IntToStr(P.Id) + ' ' + P.OrderIns
      + '(删除前已请求撤单 ' + P.Ref + ', 结果看订单表)')
  else
    AddLog('[计划] 已删除计划 #' + IntToStr(P.Id) + ' ' + P.OrderIns);
  Toast('计划 #' + IntToStr(P.Id) + ' 已删除');
end;

{ 从 OrderPlanLST 删记录(双端通用, con1 两端连的是同一个库)。 }
procedure TMainFmx.PlanDeleteDB(const AId: Integer);
var
  Q: TFDQuery;
begin
  if (AId <= 0) or (con1 = nil) or (not con1.Connected) then
    Exit;
  Q := TFDQuery.Create(nil);
  try
    try
      Q.Connection := con1;
      Q.SQL.Text := 'delete from OrderPlanLST where id = :id';
      Q.ParamByName('id').AsInteger := AId;
      Q.ExecSQL;
    except
      on E: Exception do
        AddLog('[计划] 删除记录失败 id=' + IntToStr(AId) + ': ' + E.Message, True);
    end;
  finally
    Q.Free;
  end;
end;

{ 计划合约预存(去重): 读库/新增计划时把"下单合约"和"标的合约"记进来。
  不在读取时订阅 —— 那时行情还没登录, 订阅会失败; 统一等 [MD] 行情登录成功
  后由 PlanSubscribePending 一次性订阅(用户要求: 预存 -> 登录成功后统一订一次)。 }
procedure TMainFmx.PlanPendSub(const AInst: string);
var
  S: string;
begin
  S := Trim(AInst);
  if S = '' then
    Exit;
  if FPlanSubPending = nil then
    FPlanSubPending := TStringList.Create;
  if FPlanSubPending.IndexOf(S) < 0 then
    FPlanSubPending.Add(S);
end;

{ 行情登录成功后统一订阅计划里用到的合约(拼成一条逗号分隔, 一次请求)。 }
procedure TMainFmx.PlanSubscribePending;
var
  S: string;
  I: Integer;
begin
  if (FPlanSubPending = nil) or (FPlanSubPending.Count = 0) then
    Exit;
  S := '';
  for I := 0 to FPlanSubPending.Count - 1 do
  begin
    if S <> '' then
      S := S + ',';
    S := S + FPlanSubPending[I];
  end;
  try
    {$IFDEF MSWINDOWS}
    if FStockMd <> nil then
      FStockMd.Subscribe(S);           // 计划里一般只有期货, 顺带股票行情
    if FCtpWin <> nil then
      FCtpWin.Subscribe(S);
    {$ELSE}
    if not FMdLoggedIn then
      Exit;                          // 安卓: 行情没登录 Java 桥会直接拒绝, 保留队列等登录后再订
    Ctp.mdSubscribe(StringToJString(S));
    {$ENDIF}
    AddLog('[计划] 已统一订阅计划合约(' + IntToStr(FPlanSubPending.Count) + '个): ' + S);
    FPlanSubPending.Clear;
  except
    on E: Exception do
      AddLog('[计划] 统一订阅异常: ' + E.ClassName + ': ' + E.Message, True);
  end;
end;

{ 单合约兜底补订: 计划引擎发现"启动中"的计划拿不到行情时调用。
  为什么要这一层: 登录后的批量订阅可能漏(计划是登录后才加的)、安卓断线重连后
  Java 侧订阅表被清、合约名改过 —— 这些情况下计划会一直"无行情"永不触发。
  同一合约 30 秒内只补订一次(引擎 500ms 一拍, 不节流会刷爆订阅请求);
  行情没登录时只记进预存队列, 等 [MD] 行情登录成功 后由 PlanSubscribePending 统一订。 }
procedure TMainFmx.PlanEnsureSub(const AInst: string);
var
  S: string;
  I: Integer;
  Tick: UInt64;
begin
  S := Trim(AInst);
  if S = '' then
    Exit;
  if not FMdLoggedIn then
  begin
    PlanPendSub(S);
    Exit;
  end;
  if FPlanSubTry = nil then
    FPlanSubTry := TStringList.Create;
  Tick := TThread.GetTickCount64;
  I := FPlanSubTry.IndexOfName(S);
  if I >= 0 then
  begin
    if Tick - StrToUInt64Def(FPlanSubTry.ValueFromIndex[I], 0) < 30000 then
      Exit;                          // 30 秒内补订过, 这次不发
    FPlanSubTry[I] := S + '=' + UIntToStr(Tick);
  end
  else
    FPlanSubTry.Add(S + '=' + UIntToStr(Tick));
  try
    {$IFDEF MSWINDOWS}
    if FStockMd <> nil then
      FStockMd.Subscribe(S);           // 标的里可能是股指/股票
    if FCtpWin <> nil then
      FCtpWin.Subscribe(S);
    {$ELSE}
    Ctp.mdSubscribe(StringToJString(S));   // 安卓: 走 Java 桥补订(已登录才发)
    {$ENDIF}
    AddLog('[计划] 补订行情 ' + S);
  except
    on E: Exception do
      AddLog('[计划] 补订行情异常 ' + S + ': ' + E.ClassName + ': ' + E.Message);
  end;
end;

{ 登录成功后补订"上次关窗时保存的行情列表"。
  保存链路: FormCloseQuery 把 lv11 行情表里的合约名拼成逗号串写进 edtMdInstr,
  再 SaveAppParam 存到 APP_PARAMS.SubInsLST; 启动时 LoadAppParam / HYLst.ini 回填。
  以前只有手动点「订阅」才会用到这份列表, 重启后行情表就空着 —— 这里在行情登录时
  自动补订一次, 和计划表的 PlanSubscribePending 各管各的。
  过滤: 输入框里可能混着灰色提示文字/中文说明, 只认纯 ASCII 的合约代码;
  分派: 带 .SH/.SZ/.BJ/.HK 后缀或纯 6 位数字 = 股票/指数 → 股票行情(华泰奇点);
        其余(rb2701/IF2601/...) = 期货 → CTP 行情(安卓只有 CTP 行情)。 }
procedure TMainFmx.SubscribeSavedMdList(const AForStock: Boolean);
var
  Parts: TArray<string>;
  Tok: string;
  Stk, Fut: TStringList;
  I, J: Integer;
  Bad: Boolean;

  { 股票/指数判定: 带交易所后缀, 或纯 6 位数字(000300.SH 这类已带后缀)。 }
  function IsStockCode(const U: string): Boolean;
  var
    T: string;
    K: Integer;
  begin
    T := UpperCase(U);                // 后缀可能是小写 .sh
    if (Pos('.SH', T) > 0) or (Pos('.SZ', T) > 0)
      or (Pos('.BJ', T) > 0) or (Pos('.HK', T) > 0) then
      Exit(True);
    if Length(T) <> 6 then
      Exit(False);
    for K := 1 to Length(T) do
      if not CharInSet(T[K], ['0'..'9']) then
        Exit(False);
    Result := True;
  end;

begin
  if edtMdInstr = nil then
    Exit;
  Stk := TStringList.Create;
  Fut := TStringList.Create;
  try
    Stk.Delimiter := ',';  Stk.StrictDelimiter := True;  Stk.QuoteChar := #0;
    Fut.Delimiter := ',';  Fut.StrictDelimiter := True;  Fut.QuoteChar := #0;
    Parts := Trim(edtMdInstr.Text).Split([',', ';', ' ', #13, #10],
      TStringSplitOptions.ExcludeEmpty);
    for I := 0 to High(Parts) do
    begin
      Tok := Trim(Parts[I]);
      if Tok = '' then
        Continue;
      if Tok = Trim(edtMdInstr.TextPrompt) then
        Continue;                     // 输入框的灰色提示文字, 不是合约
      Bad := False;
      for J := 1 to Length(Tok) do
        if Ord(Tok[J]) > 127 then
        begin
          Bad := True;                // 含中文/全角字符 → 不是合约代码
          Break;
        end;
      if Bad then
        Continue;
      // 注意: 不要改大小写 —— CTP 的合约代码是按原样认的(rb2701 不能写成 RB2701)。
      // 去重交给 TStringList(默认 CaseSensitive=False, IndexOf 不分大小写)。
      if IsStockCode(Tok) then
      begin
        if Stk.IndexOf(Tok) < 0 then
          Stk.Add(Tok);
      end
      else if Fut.IndexOf(Tok) < 0 then
        Fut.Add(Tok);
    end;

    if AForStock then
    begin
      if Stk.Count = 0 then
        Exit;
      {$IFDEF MSWINDOWS}
      if (FStockMd <> nil) and FStockMd.IsLoggedIn then
      begin
        FStockMd.Subscribe(Stk.DelimitedText);
        AddLog('[MD] 已补订保存的行情列表-股票(' + IntToStr(Stk.Count) + '个): '
          + Stk.DelimitedText);
      end;
      {$ENDIF}
    end
    else
    begin
      if Fut.Count = 0 then
        Exit;
      {$IFDEF MSWINDOWS}
      if (FCtpWin <> nil) and FCtpWin.IsMdLoggedIn then
      begin
        FCtpWin.Subscribe(Fut.DelimitedText);
        AddLog('[MD] 已补订保存的行情列表-期货(' + IntToStr(Fut.Count) + '个): '
          + Fut.DelimitedText);
      end;
      {$ELSE}
      if FMdLoggedIn then
      begin
        Ctp.mdSubscribe(StringToJString(Fut.DelimitedText));
        AddLog('[MD] 已补订保存的行情列表-期货(' + IntToStr(Fut.Count) + '个): '
          + Fut.DelimitedText);
      end;
      {$ENDIF}
    end;
  finally
    Stk.Free;
    Fut.Free;
  end;
end;

{ 安卓触屏: 同 OrdTap 的换算逻辑。 }
procedure TMainFmx.grdPlanTap(Sender: TObject; const Point: TPointF);
var
  Col: TColumn;
  Row: Integer;
begin
  {$IFDEF ANDROID}
  if grdPlan = nil then
    Exit;
  Col := grdPlan.ColumnByPoint(Point.X, Point.Y);
  Row := grdPlan.RowByPoint(Point.X, Point.Y);
  if Row < 0 then
    Row := grdPlan.Selected;
  if (Col = nil) and (grdPlan.ColumnIndex >= 0)
    and (grdPlan.ColumnIndex < grdPlan.ColumnCount) then
    Col := grdPlan.Columns[grdPlan.ColumnIndex];
  PlanTapAt(Col, Row, 'tap');
  {$ENDIF}
end;

procedure TMainFmx.grdPlanClick(Sender: TObject);
var
  Col: TColumn;
  Row: Integer;
begin
  {$IFDEF ANDROID}
  if grdPlan = nil then
    Exit;
  Row := grdPlan.Selected;
  if (grdPlan.ColumnIndex >= 0) and (grdPlan.ColumnIndex < grdPlan.ColumnCount) then
    Col := grdPlan.Columns[grdPlan.ColumnIndex]
  else
    Col := nil;
  PlanTapAt(Col, Row, 'click');
  {$ENDIF}
end;

procedure TMainFmx.grdPlanCellClick(const Column: TColumn; const Row: Integer);
begin
  PlanTapAt(Column, Row, 'cellclick');
  {$IFDEF MSWINDOWS}
  if (Row >= 0) and (FPlans <> nil) and (Row < FPlans.Count) then
    ShowPlanActionBar(Row);            // 桌面: 单击即弹操作条(删除/收起)
  {$ENDIF}
end;

{ 三条通道的汇合点。安卓改成"单击即切换"—— 触屏双击在鸿蒙上根本收不到,
  与桌面"双击任意列切换"语义对齐; 点哪一列都行, 切换后 Toast 报新状态。
  已完成/失败的行 PlanToggleRun 自己会拒绝并写日志。 }
procedure TMainFmx.PlanTapAt(ACol: TColumn; ARow: Integer; const ACh: string);
var
  NowTick: Cardinal;
  Cs: string;
  P: TPlanRow;
begin
  if grdPlan = nil then
    Exit;
  if (ARow < 0) or (FPlans = nil) or (ARow >= FPlans.Count) then
  begin
    OrdFileLog('[TAP] plan ch=' + ACh + ' row=' + IntToStr(ARow) + ' 丢(行无效)');
    Exit;
  end;
  P := FPlans[ARow];
  {$IFDEF ANDROID}
  NowTick := TThread.GetTickCount64;
  if NowTick - FPlanEvtTick > CellDbClickMaxTick then
    begin
      FPlanEvtTick := NowTick;
      ShowPlanActionBar(ARow);       // 单击: 弹出操作条(删除/收起)
      Exit;
    end
  else FPlanEvtTick := NowTick;

  if ACol <> nil then
    Cs := IntToStr(ACol.Index)
  else
    Cs := '-1';
  OrdFileLog('[TAP] plan ch=' + ACh + ' row=' + IntToStr(ARow) + ' col=' + Cs);
  PlanToggleRun(ARow,P);
  {$ENDIF}
  PlanApplyToPanel(P);                   // 并把计划参数回填下单面板(A组->B组, 本行->A组)
  {$IFDEF ANDROID}
  //更新到计划参数中。
  if (P.IsOvered = '完成') or (P.IsOvered = '失败') then  //完成' / '失败
  begin
    Toast('该计划已' + P.IsOvered + ', 启停状态不可改', TToastLength.ShortToast, TGravity.CENTER, 50, 50);
  end
  else Toast('#' + IntToStr(P.Id) + ' ' +P.RunState, TToastLength.ShortToast, TGravity.CENTER, 50, 50);

  {$ENDIF}
end;

{ ========================= 计划策略引擎(OrderPlanLST) =========================
  需求: 下单面板选好参数后, "立即下单"之外的(上穿/下穿)保存为计划策略:
        存 OrderPlanLST 表 + 显示在 grdPlan; 程序启动时把未完成的读回来继续跑;
        引擎在 tmr1 里逐条分析(不起线程, 主线程安全):
          等待触发 -> 标的最新价上穿/下穿触发价 -> 按对手价下单
          -> 订单未成交超过 N 秒 -> 撤单 -> 立即按最新价重下(剩余手数)
          -> 直到全部成交(完成) 或 超过重复次数(失败), 都写完成标志。
  订单追踪两端口径统一: Windows 发单后从 CtpWinTrader.LastOrderRef 直接拿到引用号;
  安卓 Java 桥不回传引用号, 等 [ORDER] 回报按"合约+方向+发单时间"认领。 }

{ 表格签名: 行数 + 每行的状态相关字段。状态没变的行不触发重绘。 }
function PlanSigOf(AList: TList<TPlanRow>): string;
var
  I: Integer;
  P: TPlanRow;
begin
  Result := IntToStr(AList.Count);
  for I := 0 to AList.Count - 1 do
  begin
    P := AList[I];
    Result := Result + '|' + IntToStr(P.Id) + ':' + P.IsOvered + ','
      + IntToStr(P.State) + ',' + IntToStr(P.Retry) + ',' + IntToStr(P.Traded)
      + ',' + IntToStr(P.Volume) + ',' + P.RunState;
  end;
end;

procedure TMainFmx.PlanLoadFromDB;
var
  Q: TFDQuery;
  P: TPlanRow;
begin
  if (con1 = nil) or (not con1.Connected) then
    Exit;
  if FPlans = nil then
    FPlans := TList<TPlanRow>.Create;
  FPlans.Clear;
  Q := TFDQuery.Create(nil);
  try
    try
      Q.Connection := con1;
      // Trigger 是 SQLite 的关键字, SQL 里一律加引号, 稳妥
      Q.SQL.Text := format('select id,OrderInsName,UnderInsName,"Trigger",TrigPrice,isbuy,isopen,'
        + 'cancleordertime,ordercount,IsOvered,volume,RunState from OrderPlanLST '+
        'where accname = ''%s'' and IsOvered = ''%s'' order by id desc',
          [trim(edtusername.Text),'未完成']);
      Q.Open;
      AddLog(Format('[DB] 读取该账户[%s]下计划表成功！ 数量:%d',[edtusername.Text,Q.RecordCount]),True);
      while not Q.Eof do
      begin
        P := Default(TPlanRow);
        P.Id := Q.FieldByName('id').AsInteger;
        P.OrderIns := Trim(Q.FieldByName('OrderInsName').AsString);
        P.UnderIns := Trim(Q.FieldByName('UnderInsName').AsString);
        P.Trigger := Trim(Q.FieldByName('Trigger').AsString);
        P.TrigPrice := Q.FieldByName('TrigPrice').AsFloat;
        P.IsBuy := Q.FieldByName('isbuy').AsInteger;
        P.IsOpen := Q.FieldByName('isopen').AsInteger;
        P.CancelSec := Q.FieldByName('cancleordertime').AsInteger;
        P.MaxRetry := Q.FieldByName('ordercount').AsInteger;
        P.IsOvered := Trim(Q.FieldByName('IsOvered').AsString);
        P.Volume := Q.FieldByName('volume').AsInteger;
        P.RunState := Trim(Q.FieldByName('RunState').AsString);
        if P.CancelSec <= 0 then
          P.CancelSec := 5;              // 默认值兜底
        if P.MaxRetry <= 0 then
          P.MaxRetry := 5;
        if P.Volume <= 0 then
          P.Volume := 1;
        if P.IsOvered = '' then
          P.IsOvered := '未完成';
        if (P.RunState <> '启动中') and (P.RunState <> '暂停') then
          P.RunState := '启动中';          // 老记录没有这列: 默认启动, 保持原行为
        FPlans.Add(P);
        Q.Next;
      end;
      // 读到就把合约预存起来(下单合约 + 标的), 不在这里订阅 ——
      // 此刻行情还没登录, 订阅必然失败; 等 [MD] 行情登录成功 后统一订阅一次。
      for var i := 0 to FPlans.Count - 1 do
      begin
        PlanPendSub(FPlans[i].OrderIns);
        PlanPendSub(FPlans[i].UnderIns);
      end;
      if FMdLoggedIn then
        PlanSubscribePending;            // 重连后重读: 行情已登录, 立即补订
      PlanRefreshGrid;
      AddLog('[计划] 已从数据库读取 ' + IntToStr(FPlans.Count) + ' 条计划策略');
    except
      on E: Exception do
        AddLog('[计划] 读取数据库失败: ' + E.ClassName + ': ' + E.Message, True);
    end;
  finally
    Q.Free;
  end;
end;

procedure TMainFmx.PlanInsertDB(var P: TPlanRow);
var
  Q: TFDQuery;
begin
  if (con1 = nil) or (not con1.Connected) then
    Exit;
  Q := TFDQuery.Create(nil);
  try
    try
      Q.Connection := con1;
      Q.SQL.Text := 'insert into OrderPlanLST (AccName,OrderInsName,UnderInsName,Trigger,TrigPrice,'
        + 'isbuy,isopen,cancleordertime,ordercount,IsOvered,volume,RunState) '
        + 'values (:a,:o,:u,:t,:p,:b,:k,:c,:n,''未完成'',:v,:r)';
      Q.ParamByName('a').AsString := P.accname;
      Q.ParamByName('o').AsString := P.OrderIns;
      Q.ParamByName('u').AsString := P.UnderIns;
      Q.ParamByName('t').AsString := P.Trigger;
      Q.ParamByName('p').AsFloat := P.TrigPrice;
      Q.ParamByName('b').AsInteger := P.IsBuy;
      Q.ParamByName('k').AsInteger := P.IsOpen;
      Q.ParamByName('c').AsInteger := P.CancelSec;
      Q.ParamByName('n').AsInteger := P.MaxRetry;
      Q.ParamByName('v').AsInteger := P.Volume;
      if P.RunState = '' then
        P.RunState := '启动中';
      Q.ParamByName('r').AsString := P.RunState;
      Q.ExecSQL;
      P.Id := con1.ExecSQLScalar('select last_insert_rowid()');
    except
      on E: Exception do
      begin
        P.Id := 0;                     // 没入库: 只跑本次会话, 不至于崩
        AddLog('[计划] 保存数据库失败: ' + E.ClassName + ': ' + E.Message, True);
      end;
    end;
  finally
    Q.Free;
  end;
end;

procedure TMainFmx.PlanMarkOver(const AId: Integer; const AStatus: string);
var
  Q: TFDQuery;
begin
  if (AId <= 0) or ((con1 = nil) or (not con1.Connected)) then
    Exit;
  Q := TFDQuery.Create(nil);
  try
    try
      Q.Connection := con1;
      Q.SQL.Text := 'update OrderPlanLST set IsOvered = :s where id = :id';
      Q.ParamByName('s').AsString := AStatus;
      Q.ParamByName('id').AsInteger := AId;
      Q.ExecSQL;
    except
      on E: Exception do
        AddLog('[计划] 写完成标志失败 id=' + IntToStr(AId) + ': ' + E.Message, True);
    end;
  finally
    Q.Free;
  end;
end;

{ 面板参数 -> 一条新计划。ATrigPx 是 OrdExecute 里已解析好的触发价。
  只在"非立即"分支被调(立即分支直接下单, 不进这里)。 }
procedure TMainFmx.PlanSaveFromPanel(const A: Boolean; ATrigPx: Double;IsOpen:Integer);
var
  P: TPlanRow;
  SrcInst: string;
begin
  P := Default(TPlanRow);
  if A then
  begin
    SrcInst := Trim(edtOrdAInst.Text);
    if cmbOrdAPriceSrc.ItemIndex = 0 then
      P.UnderIns := Trim(edtOrdAUnder.Text)
    else
      P.UnderIns := SrcInst;
  end
  else
  begin
    SrcInst := Trim(edtOrdBInst.Text);
    if cmbOrdBPriceSrc.ItemIndex = 0 then
      P.UnderIns := Trim(edtOrdBUnder.Text)
    else
      P.UnderIns := SrcInst;
  end;
  if SrcInst = '' then
    Exit;                              // OrdExecute 已挡过, 双保险
  if (not OrdFinite(ATrigPx)) or (ATrigPx <= 0) then
  begin
    AddLog('[计划] 触发价格无效, 计划未保存', True);
    Exit;
  end;

  P.OrderIns := SrcInst;
  if P.UnderIns = '' then P.UnderIns := SrcInst;             // 标的为空: 用下单合约自身判穿越
  if A then
  begin
    if cmbOrdACond.ItemIndex = 1 then
      P.Trigger := '上穿'
    else
      P.Trigger := '下穿';
    if rbOrdABuy.IsChecked then P.IsBuy := 0 else P.IsBuy := 1;   // 0=买 1=卖
    P.IsOpen := IsOpen; // 0=开 1=平 3=平今
    P.Volume := StrToIntDef(Trim(edtOrdAQty.Text), 0);
    P.CancelSec := StrToIntDef(Trim(edtAddPlan1.Text), 5);
    P.MaxRetry := StrToIntDef(Trim(edtAddPlan2.Text), 5);
  end
  else
  begin
    if cmbOrdBCond.ItemIndex = 1 then
      P.Trigger := '上穿'
    else
      P.Trigger := '下穿';
    if rbOrdBBuy.IsChecked then P.IsBuy := 0 else P.IsBuy := 1;
    P.IsOpen := IsOpen; // 0=开 1=平 3=平今
    P.Volume := StrToIntDef(Trim(edtOrdBQty.Text), 0);
    P.CancelSec := StrToIntDef(Trim(edtAddPlan1.Text), 5);
    P.MaxRetry := StrToIntDef(Trim(edtAddPlan2.Text), 5);
  end;
  if P.Volume <= 0 then
    P.Volume := 1;
  p.AccName := Trim(edtusername.Text);
  P.TrigPrice := ATrigPx;
  P.IsOvered := '未完成';
  P.RunState := '启动中';               // 新建的计划默认启动, 要停就双击这一行
  P.PrevPx := 0;                       // 首个行情到达只记价, 不判穿越
  PlanInsertDB(P);
  if FPlans = nil then
    FPlans := TList<TPlanRow>.Create;
  FPlans.Insert(0, P);                 // 新计划显示在最上面
  PlanRefreshGrid;
  // 新计划用到的合约也要有行情: 行情已登录就立即补订, 否则进预存队列等登录后统一订阅
  PlanPendSub(P.OrderIns);
  PlanPendSub(P.UnderIns);
  if FMdLoggedIn then
    PlanSubscribePending;
  AddLog('[计划] 已保存计划 #' + IntToStr(P.Id) +' 标的合约:'+P.UnderIns+ ': ' + P.OrderIns
    + ' ItemIndex:' + IntToStr(cmbOrdAPriceSrc.ItemIndex) + ' ' + IntToStr(cmbOrdBPriceSrc.ItemIndex)
    + ' ' + P.Trigger + ' ' + NFmtTrim(P.TrigPrice, 4)
    + ' ' + OrdDirText(Chr(48 + P.IsBuy)) + OrdOffText(Chr(48 + P.IsOpen))
    + ' ' + IntToStr(P.Volume) + '手, 未成交' + IntToStr(P.CancelSec) + '秒撤单重下, 最多'
    + IntToStr(P.MaxRetry) + '次');
end;

procedure TMainFmx.PlanRefreshGrid;
var
  Sig: string;
begin
  if (grdPlan = nil) or (FPlans = nil) then
    Exit;
  Sig := PlanSigOf(FPlans);
  if Sig = FPlanSig then
    Exit;
  FPlanSig := Sig;
  try
    if grdPlan.RowCount <> FPlans.Count then
      grdPlan.RowCount := FPlans.Count;
    grdPlan.Repaint;
  except
    on E: Exception do
      AddLog('[计划表] 刷界面异常 ' + E.ClassName + ': ' + E.Message);
  end;
end;

{ grdPlan 的一格。列序(与 .fmx 里 TStringColumn 顺序一致):
  0策略编号 1启停状态 2下单合约 3标的合约 4上穿/下穿 5触发价格 6买卖 7开平
  8数量 9撤单间隔 10重复次数 11完成状态
  启停状态列只显示文字, 双击这一行切换(见 grdPlanCellDblClick) }
procedure TMainFmx.PlanDrawCell(const Canvas: TCanvas; const Column: TColumn;
  const Bounds: TRectF; const Row: Integer; const State: TGridDrawStates);
var
  P: TPlanRow;
  S: string;
  TC: TAlphaColor;
  Rt: TRectF;
begin
  if (FPlans = nil) or (Row < 0) or (Row >= FPlans.Count) or (Column = nil) then
    Exit;
  P := FPlans[Row];
  case Column.Index of
    0: S := IntToStr(P.Id);
    1: begin
         // 暂停时给个标记, 一眼能看出这条不参与判定
         if P.RunState = '暂停' then
           S := '暂停'
         else
           S := '启动中';
         if P.IsOvered <> '未完成' then
           S := '-';                   // 已结束的计划没有启停可言
       end;
    2: S := P.OrderIns;
    3: S := P.UnderIns;
    4: S := P.Trigger;
    5: S := NFmtTrim(P.TrigPrice, 4);
    6: S := OrdDirText(Chr(48 + P.IsBuy));
    7: S := OrdOffText(Chr(48 + P.IsOpen));
    8: S := IntToStr(P.Volume) + '手';   // 委托数量(追踪中随重下变为剩余手数)
    9: S := IntToStr(P.CancelSec) + '秒';
    10: S := IntToStr(P.Retry) + '/' + IntToStr(P.MaxRetry);
    11: begin
         // 完成标志之外, 顺带显示引擎正在干什么, 用户不用猜
         if P.IsOvered <> '未完成' then
           S := P.IsOvered
         else if P.RunState = '暂停' then
           S := '已暂停'
         else if P.State = 1 then
           S := '已发单'
         else if P.State = 2 then
           S := '追踪中'
         else if P.Trigged then
           S := '追价中'
         else
           S := '等待触发';
       end;
  else
    S := '';
  end;
  // 背景: 选中 > 斑马纹 > 白
  if TGridDrawState.Selected in State then
    Canvas.Fill.Color := $FFDCEBFF
  else if Odd(Row) then
    Canvas.Fill.Color := $FFF7F8FA
  else
    Canvas.Fill.Color := $FFFFFFFF;
  Canvas.FillRect(Bounds, 1);
  TC := $FF1F1F1F;
  if Column.Index = 1 then
  begin
    if P.RunState = '暂停' then
      TC := $FF1B7F3B                  // 暂停: 绿
    else
      TC := $FFC62828;                 // 启动中: 红
    if P.IsOvered <> '未完成' then
      TC := $FF9E9E9E;
  end
  else if Column.Index = 6 then
  begin
    if P.IsBuy = 1 then
      TC := $FF1B7F3B                  // 卖绿
    else
      TC := $FFC62828;                 // 买红
  end
  else if (Column.Index = 11) and (P.IsOvered <> '未完成') then
    TC := $FF9E9E9E;                   // 已完结的行灰掉
  Canvas.Fill.Color := TC;
  Canvas.Font.Family := 'Microsoft YaHei';
  Canvas.Font.Size := 12;
  Rt := TRectF.Create(Bounds.Left + 6, Bounds.Top + 1, Bounds.Right - 6, Bounds.Bottom - 1);
  if Column.Index = 1 then
    Canvas.FillText(Rt, S, False, 1, [], TTextAlign.Center, TTextAlign.Center)
  else if Column.Index >= 5 then
    Canvas.FillText(Rt, S, False, 1, [], TTextAlign.Trailing, TTextAlign.Center)
  else
    Canvas.FillText(Rt, S, False, 1, [], TTextAlign.Leading, TTextAlign.Center);
end;

{ 按计划发一笔单。价格: 买吃卖一 / 卖吃买一(对手价), 无盘口回退最新价。
  发单失败也计一次 Retry, 3 秒冷却后由 PlanTick 再试。 }
procedure TMainFmx.PlanFire(var P: TPlanRow);
var
  Q: TOrdQuote;
  Px: Double;
  Err: string;
  NRef: string;
begin
  P.SendTime := Now;                   // 无论成没成, 冷却从现在起算
  if not OrdGetQuote(P.OrderIns, Q) then
  begin
    PlanEnsureSub(P.OrderIns);         // 下单合约没行情: 补订一次(30 秒节流)
    AddLog('[计划] #' + IntToStr(P.Id) + ' ' + P.OrderIns + ' 无行情, 稍后重试');
    Exit;
  end;
  OrdCleanQ(Q);
  if P.IsBuy = 0 then              // 买吃卖一(对手价)
    Px := Q.Ask1
  else
    Px := Q.Bid1;                  // 卖吃买一
  if (not OrdFinite(Px)) or (Px <= 0) then
    Px := Q.Last;
  if (not OrdFinite(Px)) or (Px <= 0) then
  begin
    AddLog('[计划] #' + IntToStr(P.Id) + ' ' + P.OrderIns + ' 无有效价格, 稍后重试');
    Exit;
  end;
  if SendOrderRaw(P.OrderIns, P.IsBuy = 0, P.IsOpen, Px, P.Volume, Err, NRef) then
  begin
    // 两端发单时都能拿到报单号(安卓: Java 桥 insertOrder 返回值),
    // 有号就直接进"追踪订单", 不必再等 [ORDER] 回报去认领。
    P.Ref := NRef;
    P.SysID := '';
    P.FrontID := 0;
    P.SessionID := 0;
    if P.Ref <> '' then
      P.State := 2
    else
      P.State := 1;                    // 桥没给号(异常/本地拒绝): 退回等 [ORDER] 认领
    AddLog('[计划] #' + IntToStr(P.Id) + ' 触发下单 ' + P.OrderIns
      + ' ' + OrdDirText(Chr(48 + P.IsBuy)) + OrdOffText(Chr(48 + P.IsOpen))
      + ' ' + IntToStr(P.Volume) + '手 @' + NFmtTrim(Px, 4)
      + ' 第' + IntToStr(P.Retry + 1) + '笔 OrderRef=' + P.Ref);
  end
  else
  begin
    P.Retry := P.Retry + 1;
    AddLog('[计划] #' + IntToStr(P.Id) + ' 发单失败(' + Err + '), 3秒后重试(第'
      + IntToStr(P.Retry) + '/' + IntToStr(P.MaxRetry) + '次)');
  end;
end;

procedure TMainFmx.PlanCancel(var P: TPlanRow);
var
  Err: string;
begin
  {$IFDEF MSWINDOWS}
  if FCtpWin = nil then
    Exit;
  Err := FCtpWin.SendCancelOrder(P.OrderIns, P.Ref, P.FrontID, P.SessionID, '', P.SysID);
  {$ELSE}
  Err := '';
  try
    if FCtp <> nil then
      Ctp.cancelOrder(StringToJString(P.OrderIns), StringToJString(P.Ref), 0, 0)
    else
      Err := '交易未初始化';
  except
    on E: Exception do
      Err := E.ClassName + ': ' + E.Message;
  end;
  {$ENDIF}
  if Err <> '' then
    AddLog('[计划] #' + IntToStr(P.Id) + ' 撤单失败: ' + Err)
  else
    AddLog('[计划] #' + IntToStr(P.Id) + ' ' + P.OrderIns
      + ' 超时未成交, 请求撤单 OrderRef=' + P.Ref);
end;

{ 切换某条计划的启停状态: 启动中 <-> 暂停。双击 grdPlan 的一行就是这里。
  暂停只影响引擎是否继续判定/追踪, 不会自动撤掉已经发出去的挂单 ——
  要撤挂单请在订单表双击。状态同时写回 OrderPlanLST, 重启后保持。 }
procedure TMainFmx.PlanToggleRun(const ARow: Integer;var P: TPlanRow);
var
  NewState: string;
  Q: TFDQuery;
begin
  if (FPlans = nil) or (ARow < 0) or (ARow >= FPlans.Count) then
    Exit;
  //P := FPlans[ARow];
  if P.IsOvered <> '未完成' then
  begin
    AddLog('[计划] #' + IntToStr(P.Id) + ' 已' + P.IsOvered + ', 启停状态不可改');
    Exit;
  end;
  if P.RunState = '暂停' then
    NewState := '启动中'
  else
    NewState := '暂停';
  P.RunState := NewState;
  FPlans[ARow] := P;
  if (con1 <> nil) and con1.Connected and (P.Id > 0) then
  begin
    Q := nil;
    try
      Q := TFDQuery.Create(nil);
      Q.Connection := con1;
      Q.SQL.Text := 'update OrderPlanLST set RunState = :s where id = :id';
      Q.ParamByName('s').AsString := P.RunState;
      Q.ParamByName('id').AsInteger := P.Id;
      Q.ExecSQL;
    except
      on E: Exception do
        AddLog('[计划] 写启停状态失败 id=' + IntToStr(P.Id) + ': ' + E.Message, True);
    end;
    Q.Free;
  end;
  AddLog('[计划] #' + IntToStr(P.Id) + ' ' + P.OrderIns + ' 启停状态改为: ' + P.RunState);
  FPlanSig := '';                      // 签名里已含 RunState, 这里再清一次保证立刻重绘
  PlanRefreshGrid;
end;

{ 点计划行 -> 下单面板。更新思路(用户指定):
  1. 先把 A 组控件当前值复制到 B 组(B 组变成上一条计划/上次面板参数);
  2. 再把本行计划参数回填到 A 组。以后每点一行都这样轮转, 点另一行时
     上一条的内容自动挪到 B 组, A 组永远显示最近点中的那条计划。
  撤单间隔(edtAddPlan1)/重复次数(edtAddPlan2)是 A/B 共用的, 直接按计划值回填。 }
procedure TMainFmx.PlanApplyToPanel(const P: TPlanRow);
begin
  // ---- 1. A 组 -> B 组 ----
  edtOrdBInst.Text := edtOrdAInst.Text;
  edtOrdBUnder.Text := edtOrdAUnder.Text;
  cmbOrdBPriceSrc.ItemIndex := cmbOrdAPriceSrc.ItemIndex;
  cmbOrdBCond.ItemIndex := cmbOrdACond.ItemIndex;
  edtOrdBTrig.Text := edtOrdATrig.Text;
  rbOrdBBuy.IsChecked := rbOrdABuy.IsChecked;
  rbOrdBSell.IsChecked := rbOrdASell.IsChecked;
  rbOrdBOpen.IsChecked := rbOrdAOpen.IsChecked;
  rbOrdBClose.IsChecked := rbOrdAClose.IsChecked;
  edtOrdBQty.Text := edtOrdAQty.Text;

  // ---- 2. 计划行 -> A 组 ----
  edtOrdAInst.Text := P.OrderIns;
  // 标的: 计划里标的=下单合约 <=> 保存时选的是"合约价格"; 否则是"标的价格"
  if SameText(Trim(P.UnderIns), Trim(P.OrderIns)) then
    cmbOrdAPriceSrc.ItemIndex := 1
  else
    cmbOrdAPriceSrc.ItemIndex := 0;
  edtOrdAUnder.Text := P.UnderIns;
  if P.Trigger = '上穿' then
    cmbOrdACond.ItemIndex := 1
  else
    cmbOrdACond.ItemIndex := 2;
  edtOrdATrig.Text := NFmtTrim(P.TrigPrice, 4);
  rbOrdABuy.IsChecked := P.IsBuy = 0;     // 0=买 1=卖
  rbOrdASell.IsChecked := P.IsBuy = 1;
  rbOrdAOpen.IsChecked := P.IsOpen = 0;   // 0=开 1=平
  if P.IsOpen=1 then cmbOrdACond.Items[平仓索引] :='平仓'
  else cmbOrdACond.Items[平仓索引] :='平今' ;

  rbOrdAClose.IsChecked := P.IsOpen = 1;
  edtOrdAQty.Text := IntToStr(P.Volume);
  edtAddPlan1.Text := IntToStr(P.CancelSec);
  edtAddPlan2.Text := IntToStr(P.MaxRetry);
end;

procedure TMainFmx.grdPlanCellDblClick(const Column: TColumn; const Row: Integer);
var
  P:TPlanRow ;
begin
  if Column = nil then
    Exit;
  if (Row < 0) or (FPlans = nil) or (Row >= FPlans.Count) then
  begin
    OrdFileLog(format('[TAP] plan ch= %d row= %d 丢(行无效)',[Column,Row]));
    Exit;
  end;
  P := FPlans[Row];
  PlanToggleRun(Row,P);                  // 双击哪一列都行, 按行切换
  PlanApplyToPanel(P);                   // 并把计划参数回填下单面板(A组->B组, 本行->A组)
end;

{ 引擎主循环。在 tmr1 里每个 tick 调一次(主线程, 不起线程 —— CTP 的 API 调用和
  界面控件都不允许跨线程)。没有未完成计划时直接返回, 开销几乎为零。 }
procedure TMainFmx.PlanTick;
var
  I: Integer;
  P: TPlanRow;
  Q: TOrdQuote;
  R: TOrdRow;
  Idx: Integer;
  SrcInst, TmS: string;
  Px, Prev: Double;
  Crossed: Boolean;
  K: Integer;

  { 收尾: 写完成标志 + 日志。直接改外层的 P(嵌套过程可访问), 调用方随后
    FPlans[I] := P 写回列表, 不用再按 Id 找一遍。 }
  procedure Finish(const AStatus, AWhy: string);
  begin
    P.IsOvered := AStatus;
    PlanMarkOver(P.Id, AStatus);
    if AWhy <> '' then
      AddLog('[计划] #' + IntToStr(P.Id) + ' ' + P.OrderIns + ' ' + AWhy);
  end;

begin
  if (FPlans = nil) or (FPlans.Count = 0) then
    Exit;
  if not OrderLoggedIn then
    Exit;                              // 未登录不跑引擎, 防止盲发单
  for I := 0 to FPlans.Count - 1 do
  begin
    P := FPlans[I];
    if P.IsOvered <> '未完成' then
      Continue;
    if P.RunState = '暂停' then
      Continue;                        // 暂停的计划: 不判穿越、不下单、不追踪(双击行可恢复)
    try
      // ---------- 状态 2: 追踪已发出去的订单 ----------
      if P.State = 2 then
      begin
        Idx := OrdFindRow(P.Ref, P.SysID, P.FrontID, P.SessionID);
        if Idx >= 0 then
        begin
          R := FOrdRows[Idx];
          if R.Traded > P.Traded then
            P.Traded := R.Traded;
          // 顺路把撤单要用的会话信息补齐(首笔回报后才有的字段)
          if R.FrontID <> 0 then P.FrontID := R.FrontID;
          if R.SessionID <> 0 then P.SessionID := R.SessionID;
          if Trim(R.SysID) <> '' then P.SysID := R.SysID;
          if (R.Status = 48) or (R.Traded >= P.Volume) or (P.Traded >= P.Volume) then
          begin
            Finish('完成', '全部成交(' + IntToStr(P.Traded) + '手), 计划完成');
            FPlans[I] := P;
            Continue;
          end;
          if (R.Status = 53) or (R.Status = 52) then
          begin
            // 已撤/不在队列: 剩余手数重新下单(追价), 超次数则失败收场
            if P.Retry >= P.MaxRetry then
            begin
              Finish('失败', '成交' + IntToStr(P.Traded) + '/'
                + IntToStr(P.Volume + P.Traded) + '手后超过重复次数'
                + IntToStr(P.MaxRetry) + ', 计划终止');
            end
            else
            begin
              P.Retry := P.Retry + 1;
              P.Volume := P.Volume - P.Traded;   // 只追剩余部分, 已成交的不重复
              if P.Volume <= 0 then
                Finish('完成', '剩余手数为0, 计划完成')
              else
              begin
                P.State := 0;
                P.SendTime := 0;
                AddLog('[计划] #' + IntToStr(P.Id) + ' 已撤, 剩余' + IntToStr(P.Volume)
                  + '手将重新下单(第' + IntToStr(P.Retry) + '/' + IntToStr(P.MaxRetry) + '次)');
              end;
            end;
          end
          else if OrdStatusActive(R.Status)
            and ((Now - P.SendTime) * 86400 >= P.CancelSec) then
          begin
            // 还挂在队列里且超过 N 秒未成交完: 撤单(3 秒防连发)
            if (Now - P.CancelT) * 86400 >= 3 then
            begin
              P.CancelT := Now;
              PlanCancel(P);
            end;
          end;
        end
        else if (Now - P.SendTime) * 86400 > 60 then
        begin
          // 订单行丢了(重启后引用号对不上/安卓行被挤出500行): 超时认输
          Finish('失败', '超过60秒未收到订单回报, 计划终止');
        end;
        FPlans[I] := P;
        Continue;
      end;
      // ---------- 状态 1: 安卓已发单, 等回报认领引用号 ----------
      if P.State = 1 then
      begin
        TmS := FormatDateTime('hh:nn:ss', P.SendTime);
        if FOrdRows <> nil then
          for Idx := 0 to FOrdRows.Count - 1 do
          begin
            R := FOrdRows[Idx];
            if (R.Inst <> P.OrderIns) or (R.Dir <> Chr(48 + P.IsBuy)) then
              Continue;
            if R.Time < TmS then
              Continue;                // 发单之前的旧单, 不是本计划的
            // 引用号已被其它计划认领过的不再认
            for K := 0 to FPlans.Count - 1 do
              if (K <> I) and (FPlans[K].Ref = R.Ref) and (FPlans[K].Ref <> '') then
              begin
                R.Ref := '';
                Break;
              end;
            if R.Ref = '' then
              Continue;
            P.Ref := R.Ref;
            P.SysID := R.SysID;
            P.FrontID := R.FrontID;
            P.SessionID := R.SessionID;
            P.State := 2;
            AddLog('[计划] #' + IntToStr(P.Id) + ' 订单已认领 OrderRef=' + P.Ref);
            Break;
          end;
        if (P.State = 1) and ((Now - P.SendTime) * 86400 > 15) then
          Finish('失败', '发单后15秒未收到订单回报, 计划终止');
        FPlans[I] := P;
        Continue;
      end;
      // ---------- 状态 0: 等待触发 / 触发后追价 ----------
      SrcInst := P.UnderIns;
      if SrcInst = '' then
        SrcInst := P.OrderIns;
      if not OrdGetQuote(SrcInst, Q) then
      begin
        PlanEnsureSub(SrcInst);        // 触发合约没 tick: 补订一次(登录批量订阅漏了/断线重连)
        Continue;                      // 下一拍再看
      end;
      Px := Q.Last;
      if (not OrdFinite(Px)) or (Px <= 0) then
        Continue;
      if P.PrevPx <= 0 then
      begin
        P.PrevPx := Px;                // 首次观测: 只记价, 不判穿越
        FPlans[I] := P;
        Continue;
      end;
      Prev := P.PrevPx;
      P.PrevPx := Px;
      Crossed := (P.Trigger = '上穿')
        and (((Prev < P.TrigPrice) and (Px >= P.TrigPrice))
             or ((Prev <= P.TrigPrice) and (Px > P.TrigPrice)));
      if not Crossed then
        Crossed := (P.Trigger = '下穿')
          and (((Prev > P.TrigPrice) and (Px <= P.TrigPrice))
               or ((Prev >= P.TrigPrice) and (Px < P.TrigPrice)));
      if Crossed and (not P.Trigged) then
      begin
        P.Trigged := True;
        AddLog('[计划] #' + IntToStr(P.Id) + ' ' + SrcInst + ' ' + P.Trigger + '触发: '
          + NFmtTrim(Prev, 4) + ' -> ' + NFmtTrim(Px, 4) + ' (触发价 '
          + NFmtTrim(P.TrigPrice, 4) + ')');
      end;
      // 触发后进入追价模式: 每 3 秒尝试一笔, 发单失败/撤单重下都走这里
      if P.Trigged and ((Now - P.SendTime) * 86400 >= 3) then
      begin
        if P.Retry > P.MaxRetry then
          Finish('失败', '超过重复次数' + IntToStr(P.MaxRetry) + ', 计划终止')
        else
          PlanFire(P);
      end;
      FPlans[I] := P;
    except
      on E: Exception do
        AddLog('[计划] #' + IntToStr(P.Id) + ' 引擎异常 ' + E.ClassName + ': ' + E.Message);
    end;
  end;
  PlanRefreshGrid;
end;

procedure TMainFmx.edtBrokerIDChange(Sender: TObject);
begin
  btn1.Text := '保存配置';
end;
procedure TMainFmx.edtMDFrontAddressKeyUp(Sender: TObject; var Key: Word;
  var KeyChar: Char; Shift: TShiftState);
begin
  btnMDFront.Text := '添加';
end;
procedure TMainFmx.edtTDFrontAddressKeyUp(Sender: TObject; var Key: Word;
  var KeyChar: Char; Shift: TShiftState);
begin
  btnTDFront.Text := '添加';
end;
procedure TMainFmx.lstMDFrontClick(Sender: TObject);
begin
  if lstMDFront.ItemIndex>=0 then
    begin
      edtMDFrontAddress.Text := lstMDFront.Items[lstMDFront.ItemIndex];
      btnMDFront.Text := '删除';
    end;
end;
procedure TMainFmx.lstTDFrontClick(Sender: TObject);
begin
  if lstTDFront.ItemIndex>=0 then
    begin
      edtTDFrontAddress.Text := lstTDFront.Items[lstTDFront.ItemIndex];
      btnTDFront.Text := '删除';
    end;
end;
procedure TMainFmx.lv11Change(Sender: TObject);
begin
  if (edtMdInstr<>nil) and (lv11.ItemIndex>=0) and (lv11.ItemIndex<lv11.Items.Count) then
    begin
      var vAItem:TListViewItem;
      vAItem := lv11.Items[lv11.ItemIndex];
      var vinstname:string;
      vinstname := trim((vAItem.Objects.FindDrawable('Text1') as TListItemText).Text );
      edtMdInstr.Text := vinstname;
      edtOrdBInst.Text :=  edtOrdAInst.Text;
      edtOrdAInst.Text := vinstname;
    end;
end;
procedure TMainFmx.lv11Click(Sender: TObject);
begin
  {
  AItem := lv12.Items.Add;
                            (AItem.Objects.FindDrawable('Text1') as TListItemText).Text := trim(fdqry1.FieldByname('序号').AsString);
                            (AItem.Objects.FindDrawable('Text2') as TListItemText).Text := '住址:'+trim(fdqry1.FieldByname('住址').AsString);
                            (AItem.Objects.FindDrawable('Text4') as TListItemText).Text := trim(fdqry1.FieldByname('姓名').AsString);
                            (AItem.Objects.FindDrawable('Text10') as TListItemText).Text := trim(fdqry1.FieldByname('性别').AsString);
                            (AItem.Objects.FindDrawable('Text5') as TListItemText).Text := trim(fdqry1.FieldByname('身份证号').AsString);
                            (AItem.Objects.FindDrawable('Text6') as TListItemText).Text := trim(fdqry1.FieldByname('电话').AsString);
                            (AItem.Objects.FindDrawable('Text7') as TListItemText).Text := '楼号:'+trim(fdqry1.FieldByname('楼号').AsString);
                            (AItem.Objects.FindDrawable('Text8') as TListItemText).Text := '单元号:'+trim(fdqry1.FieldByname('单元号').AsString);
                            (AItem.Objects.FindDrawable('Text9') as TListItemText).Text := '门牌号:'+trim(fdqry1.FieldByname('门牌号').AsString);
                            (AItem.Objects.FindDrawable('Text11') as TListItemText).Text := '备注:'+trim(fdqry1.FieldByname('备注').AsString);
                            (AItem.Objects.FindDrawable('Text12') as TListItemText).Text := trim(fdqry1.FieldByname('姓名缩写').AsString);
                            (AItem.Objects.FindDrawable('Text13') as TListItemText).Text := trim(fdqry1.FieldByname('js').AsString);
  }
end;

procedure TMainFmx.mmo1Change(Sender: TObject);
begin
  OrdErrLog('GQ||' + FOrdStep,mmo1.Text );
end;

{$IFDEF ANDROID}
procedure TMainFmx.RequestAndroidPermissions;
begin
  // 看穿式监管的采集模块需要位置与设备状态权限, 否则登录可能被柜台拒绝
  try
    PermissionsService.RequestPermissions(
      ['android.permission.ACCESS_FINE_LOCATION',
       'android.permission.ACCESS_COARSE_LOCATION',
       'android.permission.READ_PHONE_STATE'], nil);
  except
    // 权限申请失败不阻塞启动
  end;
end;
{$ENDIF}
procedure TMainFmx.UpdateStatus;
var
  Txt: string;
begin
  {$IFDEF MSWINDOWS}
  if FCtpWin = nil then
    Txt := '未连接'
  else if FCtpWin.IsLoggedIn then
    Txt := '已登录  交易日 ' + FCtpWin.GetTradingDay
  else
    Txt := '未连接';
  {$ENDIF}
  {$IFDEF ANDROID}
  if FCtp = nil then
    Txt := '未连接'
  else
    try
      if FCtp.isLoggedIn then
        Txt := '已登录  交易日 ' + JStringToString(FCtp.getTradingDay)
          + '  FrontID=' + IntToStr(FCtp.getFrontId)
          + '  SessionID=' + IntToStr(FCtp.getSessionId)
      else if FCtp.isConnected then
        Txt := '前置已连接, 正在登录...'
      else
        Txt := '未连接';
    except
      Txt := '状态未知';
    end;
  {$ENDIF}
  
  // 定时器每 tick 都会调到这里, 状态没变就不再写日志, 否则日志页会被"未连接"刷满
  if Txt <> FLastStatus then
  begin
    FLastStatus := Txt;
    AddLog(Txt);


  end;
end;
procedure TMainFmx.tbc1Change(Sender: TObject);
begin
  if tbc1.ActiveTab = tbtmMarkData then
    begin
      lyt5111.Align := TAlignLayout.Left ;
      lyt5111.Width := 210 ;
      lyt5111.Parent := lyt7 ;
    end;
  if tbc1.ActiveTab = tbtmTrade then
    begin
      lyt5111.Align := TAlignLayout.top ;
      lyt5111.Height := 65 ;
      lyt5111.Parent := lyt64 ;
    end;
end;

procedure TMainFmx.tmr1Timer(Sender: TObject);
var
  {$IFDEF ANDROID}
  Arr: TJavaObjectArray<JString>;
  {$ENDIF}
  {$IFDEF MSWINDOWS}
  Ev: TStringList;
  MemMB, NCnt, NBuf: Integer;   // PERF 汇总: 先各自取好再拼串, 便于定位卡在哪一步
  {$ENDIF}
  I: Integer;
  LastMsg: string;
  SW: TStopwatch;
begin
  // FStep = 本次 tick 跑到哪一步, 崩溃时会被 AppException / crash-hard 里带出来。
  //   1=进 tick  2=FillIniList  3=PollEvents  4=HandleEvent循环  5=UpdateStatus
  //   6=FlushQuotes  7=退订删行  8=PERF汇总  0=结束
  if (FWidth <> Screen.Width) then
    begin
      FWidth := Screen.Width;
      ChangeWidth;
    end;

  FStep := 1;
  {$IFDEF MSWINDOWS} CgBeat(FStep); {$ENDIF}   // 心跳: 卡死看门狗靠这个判断主线程还活着
  FTickBusy := True;           // 崩溃现场判断: 异常逃出本过程时该标志仍为 True
  SW := TStopwatch.StartNew;   // 诊断埋点: 统计每个 tick 的耗时
  // 启动后首个 tick 扫描一次应用目录下的 ini, 填充 cbbIniFLst
  if not FIniFilled then
  begin
    FIniFilled := True;
    FStep := 2;
    try
      FillIniList;
    except
      on E: Exception do
        AddLog('[INI] 扫描 ini 列表异常: ' + E.Message);
    end;
  end;
  {$IFDEF MSWINDOWS}
  // Windows: 从 CtpWinTrader 队列取事件。
  // 200ms 快轮询会立刻崩、1000ms 要几分钟才崩 → 崩溃点就在 tick 路径里且与触发频率相关,
  // 所以整个轮询体包上保护: 任何异常都带地址写日志, 不再让程序直接死掉。
  if FCtpWin <> nil then
  begin
    try
      FStep := 3;
      {$IFDEF MSWINDOWS} CgBeat(FStep); {$ENDIF}
      FCtpWin.WaitNote;          // 连不上前置时每 10s 报一次"已等 N 秒", 和卡死区分开
      FCtpWin.PumpQueries;       // CTP 查询流控自愈: 到点补发被拒的资金/持仓查询
      Ev := FCtpWin.PollEvents;
      try
        FStep := 4;
        for I := 0 to Ev.Count - 1 do
          HandleEvent(Ev[I]);
        Inc(FPerfEvents, Ev.Count);
        FStep := 5;
        {$IFDEF MSWINDOWS} CgBeat(FStep); {$ENDIF}
        if Ev.Count > 0 then
          UpdateStatus;
      finally
        Ev.Free;
      end;
    except
      on E: Exception do
        AddLog('[TICK] 轮询异常 ' + E.ClassName + ': ' + E.Message
          + ' 步骤=' + IntToStr(FStep) + ' @0x' + IntToHex(NativeUInt(ExceptAddr), 8), True);
    end;
  end;
  // 股票行情(华泰奇点): 事件队列同样走 HandleEvent(MDQ| 同格式, 合约名带 .SH/.SZ)
  if FStockMd <> nil then
  begin
    try
      Ev := FStockMd.PollEvents;
      try
        for I := 0 to Ev.Count - 1 do
          HandleEvent(Ev[I]);
        Inc(FPerfEvents, Ev.Count);
      finally
        Ev.Free;
      end;
    except
      on E: Exception do
        AddLog('[TICK] 股票行情轮询异常 ' + E.ClassName + ': ' + E.Message, True);
    end;
  end;
  {$ELSE}
  if FCtp = nil then
  begin
    FTickBusy := False;
    Exit;
  end;
  try
    Arr := FCtp.pollEvents;
    if (Arr <> nil) and (Arr.Length > 0) then
    begin
      LastMsg := '';
      for I := 0 to Arr.Length - 1 do
      begin
        LastMsg := JStringToString(Arr[I]);
        HandleEvent(LastMsg);
      end;
      Inc(FPerfEvents, Arr.Length);
      // 注意: 循环结束后 I 已经等于 Arr.Length, 再取 Arr[I] 会越界。
      // JNI 的 GetObjectArrayElement 越界会抛 ArrayIndexOutOfBoundsException,
      // Delphi 不会清除该 pending 异常, 下一次调用 isLoggedIn 时 ART 直接 abort。
      // 这里改用循环里缓存的最后一条消息, 不再二次访问数组。
      if (LastMsg <> '') and not LastMsg.StartsWith('MDQ|', True) then
        UpdateStatus;
    end;
  except
    // 轮询期间忽略异常, 避免定时器中断
  end;
  {$ENDIF}
   // 下单面板: 行情显示刷新 + 上穿/下穿穿越判定(自动触发下单)。两端共用。
  // 独立 try/except: 面板出错绝不能拖垮事件轮询主通道。
  FStep := 9;
  try
    RefreshOrderPanel;
  except
    on E: Exception do
      AddLog('[ORD] 面板刷新异常 ' + E.ClassName + ': ' + E.Message, True);
  end;
  // 计划策略引擎: 对 OrderPlanLST 里未完成的计划逐条判定/下单/追踪(主线程, 不起线程)。
  // 放在 tmr1 而不是 RefreshOrderPanel 里, 因为面板收起时计划也必须继续跑。
  FStep := 91;
  try
    PlanTick;  // 非立即模式(上穿/下穿): 保存为计划策略, 触发/追单交给计划引擎(PlanTick),
  except
    on E: Exception do
      AddLog('[计划] 引擎异常 ' + E.ClassName + ': ' + E.Message, True);
  end;
  // 行情合并缓冲统一在这里刷: 一次 tick 刷一遍, 与收到多少条快照无关
  FStep := 6;
  {$IFDEF MSWINDOWS} CgBeat(FStep); {$ENDIF}
  FlushQuotes;
  // 资金/持仓: 每个 tick 取一次账本快照, 数值没变就不动界面(内部签名比对)
  FStep := 64;
  {$IFDEF MSWINDOWS} CgBeat(FStep); {$ENDIF}
  {$IFDEF MSWINDOWS}
  RefreshBookUI;
  // 订单表格: 账本里的订单表每 tick 拍一份快照同步过去(安卓在回报事件里更新)
  try
    OrdLoadWin;
    OrdRefreshGrid;
  except
    on E: Exception do
      AddLog('[订单表] 刷新异常 ' + E.ClassName + ': ' + E.Message);
  end;
  {$ENDIF}
  {$IFDEF ANDROID}
  // 最新价/浮盈列随行情跳: 安卓无本地账本, 查询快照 + 行情缓冲合成"准实时"
  try
    AndroidPricesTick;
  except
    on E: Exception do
      AddLog('[账户] 行情刷列异常: ' + E.Message);
  end;
  // 行情驱动的周期刷新: 15 秒内有过行情 tick 就每 5 秒重查一轮资金+持仓。
  // 安卓无本地账本, 资金格/持仓盈亏/保证金列只有柜台查询才能更新(行情只能动
  // 最新价/浮盈两列); 复用 FARefreshPending 通道, 两笔查询仍按 1.3 秒错峰,
  // 不会撞流控; 盘后无行情自动停止, 不做无谓查询。
  if (FARefreshPending = 0) and (FALastTick > 0)
    and (Now - FALastTick < 15000 / MSecsPerDay)
    and ((FABookQry = 0) or (Now - FABookQry >= 5000 / MSecsPerDay)) then
  begin
    FABookQry := Now;
    FARefreshPending := 2;
  end;
  // 自愈兜底: 结算确认后 4 秒仍无 [POS] 回报(Java 侧的延迟查询被拒且没回报),
  // 补发一对查询 —— 补查的两笔内部也走 1.3 秒错峰, 不会再撞流控
  if (FAPosWait > 0) and (not FAPosSeen) and (Now - FAPosWait >= 4000 / MSecsPerDay) then
  begin
    FAPosWait := 0;               // 一次性: 补查结果如何, 日志里都有 [POS] 行可查
    FARefreshPending := 2;
  end;
  // 成交后补查询: CTP 查询流控约 1 笔/秒, 两笔之间至少隔 1.3 秒(tmr1 是 100ms 级 tick)
  if FARefreshPending > 0 then
  begin
    if (FALastQry = 0) or (Now - FALastQry >= 1300 / MSecsPerDay) then
    begin
      FALastQry := Now;
      try
        if FARefreshPending = 2 then
        begin
          Ctp.qryInvestorPosition;    // 先持仓: 界面主要等它出数据
          FARefreshPending := 1;
        end
        else
        begin
          Ctp.qryTradingAccount;
          FARefreshPending := 0;
        end;
      except
        on E: Exception do
          AddLog('[UI] 成交后补查询异常: ' + E.Message);
      end;
    end;
  end;
  {$ENDIF}
  if (LvItemBeDeleteIndex >= 0) and (LvItemBeDeleteIndex < lv11.Items.Count) then
    begin
      try
        var vAItem := lv11.Items[LvItemBeDeleteIndex];
        var Instr := '';
        var pDraw := vAItem.Objects.FindDrawable('Text1');
        if pDraw <> nil then
          Instr := (pDraw as TListItemText).Text;
        FStep := 7;
        lv11.BeginUpdate;
        try
          lv11.Items.Delete(LvItemBeDeleteIndex);//由定时器删除 在lv中删除出错。
          if FQuoteInstrs <> nil then
            FQuoteInstrs.Delete(LvItemBeDeleteIndex);
          // 退订后该合约不会再推送, 缓冲里若还留着一条要一起清掉
          if FQuotePending <> nil then
          begin
            var kIdx := FQuotePending.IndexOfName(Trim(Instr));
            if kIdx >= 0 then
              FQuotePending.Delete(kIdx);
          end;
          AddLog('[MD] 已退订并移除: ' + Instr);
        finally
          lv11.EndUpdate;
        end;
      except
        on E: Exception do AddLog('[MD] 已退订并移除异常: ' + E.Message);
      end;
      LvItemBeDeleteIndex := -1 ;
    end
  else
    if LvItemBeDeleteIndex >= 0 then
      LvItemBeDeleteIndex := -1;   // 下标已失效(例如用户手工清过行), 丢弃即可
  // ---- 性能汇总: 每 150 个 tick(1s 节奏下 2.5 分钟)输出一条, 用来判断
  // 是主线程被拖慢(均值/最大耗时大)、事件积压(事件条数异常多)还是内存泄漏(内存涨) ----
  Inc(FPerfTicks);
  FStep := 8;
  {$IFDEF MSWINDOWS} CgBeat(FStep); {$ENDIF}
  FPerfAccMs := FPerfAccMs + SW.ElapsedMilliseconds;
  if SW.ElapsedMilliseconds > FPerfMaxMs then
    FPerfMaxMs := SW.ElapsedMilliseconds;
  if FPerfTicks >= 150 then
  begin
    {$IFDEF MSWINDOWS}
    // 81/82/83 是给卡死看门狗用的更细的步骤号: 万一正好卡在汇总这条日志上,
    // 看门狗记下的"最后一步"能直接区分是 取内存/拼串 还是 写 Memo 卡住的。
    FStep := 81; CgBeat(FStep);
    MemMB := WinMemMB;
    NCnt  := lv11.Items.Count;
    NBuf  := FQuotePending.Count;
    FStep := 82; CgBeat(FStep);
    AddLog(Format('[PERF] 30s: tick均值%dms/最大%dms 事件%d条 lv11=%d行 缓冲=%d 内存=%dMB',
      [FPerfAccMs div FPerfTicks, FPerfMaxMs, FPerfEvents, NCnt, NBuf, MemMB]));
    FStep := 83; CgBeat(FStep);
    {$ENDIF}
    {$IFDEF ANDROID}
    AddLog(Format('[PERF] 30s: tick均值%dms/最大%dms 事件%d条 lv11=%d行 缓冲=%d',
      [FPerfAccMs div FPerfTicks, FPerfMaxMs, FPerfEvents,
       lv11.Items.Count, FQuotePending.Count]));
    {$ENDIF}
    FPerfTicks := 0;  FPerfAccMs := 0;  FPerfMaxMs := 0;  FPerfEvents := 0;
  end;
  // 99 = 本次 tick 的业务已经跑完, 正在退出本过程(含局部变量清理)。
  // 若进 crashlog 的现场是"步骤=99 在定时器内=False", 说明崩在函数收尾/返回 FMX 的路上,
  // 而不是崩在我们写的任何一句业务代码里 —— 那就是 FMX 内部或栈被踩坏。
  FStep := 99;
  {$IFDEF MSWINDOWS} CgBeat(FStep); {$ENDIF}
  FTickBusy := False;
end;
end.
