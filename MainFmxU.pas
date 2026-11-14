unit MainFmxU;
interface
uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,system.IOUtils ,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.TabControl, FMX.DialogService, FMX.DialogService.Async,
  FMX.Controls.Presentation, FMX.StdCtrls,System.Permissions, MyShareUnit, MyShareProcedure,
  {$IFDEF ANDROID}
  Androidapi.JNIBridge, Androidapi.Helpers, Androidapi.JNI.JavaTypes,Androidapi.JNI.CtpBridge,FMX.Platform.Android,
  {$ENDIF}
  FMX.Memo.Types, FMX.ScrollBox, FMX.Memo, FMX.Layouts, FMX.Edit, FMX.ListBox,
  FMX.ListView.Types, FMX.ListView.Appearances, FMX.ListView.Adapters.Base, CtpWinApi,
  FMX.ListView, FMX.Objects,u_Toast, uNumFmt, FMX.Grid, FMX.Grid.Style,
  FireDAC.Stan.Intf, FireDAC.Stan.Option,
  {$IFDEF MSWINDOWS} CtpWinTrader, Winapi.PsAPI, uCrashGuard, uCtpBook, {$ENDIF}
  // TGetMDMsgThread 已停用(每笔行情开一个线程的老实现), 单元文件保留备查, 不再引入
  System.Diagnostics, System.Rtti,   // System.Rtti: Delphi 12 的 OnDrawColumnCell 带 TValue 参数
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.SQLite,
  FireDAC.Phys.SQLiteDef, FireDAC.Stan.ExprFuncs,
  FireDAC.Phys.SQLiteWrapper.Stat, FireDAC.FMXUI.Wait, FireDAC.Stan.Param,
  FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;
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
    // ---- 性能/诊断埋点(排查"几分钟后崩溃") ----
    FPerfTicks: Integer;       // tmr1 累计 tick 次数(每 150 次 ≈30s 汇总一条 PERF 日志)
    FPerfAccMs: Int64;         // tick 耗时累计
    FPerfMaxMs: Integer;       // tick 最大耗时
    FPerfEvents: Integer;      // 期间收到的事件条数
    FCrashLogFile: string;     // 异常日志文件(exe 旁 crashlog.txt)
    FTickBusy: Boolean;        // 正在 tmr1Timer 调用链内(崩溃现场判断用)
    FCrashBusy: Boolean;       // AppException 正在处理中(防重入: 处理异常时又崩会丢日志)
    FStep: Integer;            // 当前跑到 tick 的哪一步(崩溃现场判断用, 见 tmr1Timer 里的编号)
    FMdStarted: Boolean;       // 本次交易登录后是否已启动行情
    FMdUIBuilt: Boolean;       // 行情页顶部控件是否已创建
    FLastStatus: string;       // 上一次已写入日志的连接状态(仅变化时记录, 避免刷屏)
    edtMdInstr: TEdit;         // 行情页合约输入框(代码创建)
    // ---- 交易页: 账户资金 + 持仓现状(代码创建, 不写进 .fmx) ----
    FAccVal: array[0..7] of TLabel;  // 8 个资金格子的"数值"标签
    grdPos: TGrid;                   // 持仓表
    FPosRows: TStringList;           // 持仓表的行数据(TGrid 没有 Cells 属性, 自己存, Tab 分 8 列)
    lblPosHead: TLabel;              // 持仓标题行(合约数/总手数)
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
    FPIN: string;             // 数字证书 PIN(国密登录需要)
    procedure WinLogin;       // Windows 登录流程(先要 PIN, 再 StartTrading)
    {$ENDIF}
    // 注意: 方法声明统一放在所有 {$IFDEF} 块之后, 不要夹在字段/IFDEF 中间——
    // 夹在中间时 IDE 解析会出错, 表现为设计器里所有控件事件"无此事件过程"。

    {$IFDEF MSWINDOWS}
    function WinMemMB: Integer;  // 进程工作集 MB(判断内存是否在涨)
    {$ENDIF}
    procedure ReadDebugSwitches; // 读 exe 旁 ctpdbg.ini 的排查开关(改开关不用重编译)
    procedure AddLog(const AText: string); overload ;
    procedure AddLog(const AText: string;showited:Boolean); overload ;
    procedure FillIniList;              // 读数据库 CTPConFig 填充 cbbIniFLst/cbbIniFLst2
    function SelectedCfgId: Integer;    // 当前选中配置的 CTPConFig.id(未选返回 -1)
    procedure SyncIniCombo(Sender: TObject);            // 任一下拉框变化: 联动另一个并回填参数控件
    procedure ApplyCfgToControls(ACfgId: Integer);      // 按 id 读库(含前置地址表)回填参数控件
    procedure DoSaveCfg(const AName: string);           // AsyncInputQuery 回调后真正写数据库
    procedure DoDelCfg(const AName: string);
    function BuildLoginIni: string;                     // 用当前控件参数在私有目录生成登录 ini, 返回全路径
    procedure DeleteLoginIni;                           // 登录完成后删除私有目录的临时登录 ini
    // ---- 行情页 ----
    procedure BuildMdUI;                                // 行情页顶部: 合约输入 + 订阅/退订按钮(仅创建一次)
    procedure btnMdSubClick(Sender: TObject);
    procedure btnMdUnsubClick(Sender: TObject);
    procedure HandleEvent(const AEvent: string);        // 事件分发: MDQ→行情表刷新, 其它→日志
    function QuoteItem(const AInstr: string): TListViewItem; // 取/建合约对应的 item
    procedure UpdateQuote(const Parts: TArray<string>); // 把 MDQ 各字段写入 item 的 text
    procedure FlushQuotes;                              // 定时批量刷新: 每个合约只刷最新一条
    // ---- 交易页: 资金/持仓 ----
    procedure BuildBookUI;                              // 建资金格子 + 持仓表(只建一次)
    // Delphi 10.4+ (含 12) 的 TDrawColumnCellEvent: Sender 不带 const, 且多一个 Value: TValue
    procedure grdPosDrawColumnCell(Sender: TObject; const Canvas: TCanvas;
      const Column: TColumn; const Bounds: TRectF; const Row: Integer;
      const Value: TValue; const State: TGridDrawStates);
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
  end;
var
  MainFmx: TMainFmx;
implementation
{$R *.fmx}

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
  {$ENDIF}
end;
destructor TMainFmx.Destroy;
begin
  FreeAndNil(FQuotePending);
  {$IFDEF ANDROID}
  FreeAndNil(FAPosRows);
  FreeAndNil(FAMult);
  FreeAndNil(FLastPriceCache);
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
  {$IFDEF MSWINDOWS}
var
  P, Txt, Key, Val: string;
  Lines: TStringList;
  I, K: Integer;
  {$ENDIF}
begin
  {$IFDEF MSWINDOWS}
  try
    P := ExtractFilePath(ParamStr(0));
    P := P + 'ctpdbg.ini';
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
          GBookMarginRate := StrToFloatDef(Val, GBookMarginRate);
      end;
    finally
      Lines.Free;
    end;
  except
    // 开关文件读坏了不影响启动
  end;
  {$ENDIF}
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
  if showited then Toast(AText,TToastLength.ShortToast,TGravity.CENTER,50,50);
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
    FCtpWin.ReqQryTradingAccount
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
procedure TMainFmx.btnqryInvestorPositionClick(Sender: TObject);
begin
  {$IFDEF MSWINDOWS}
  if (FCtpWin <> nil) and FCtpWin.IsLoggedIn then
    FCtpWin.ReqQryInvestorPosition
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
    // 选中第一个; ItemIndex 赋值会触发 SyncIniCombo -> 联动第二个下拉框并回填参数控件
    cbbIniFLst.ItemIndex := 0;
    AddLog('[DB] 找到 ' + IntToStr(cbbIniFLst.Count) + ' 个配置, 默认: '
      + cbbIniFLst.Items[0]);
  end
  else
    AddLog('[DB] 数据库中没有配置, 登录将使用界面参数');
end;
procedure TMainFmx.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := false ;
  try
    if (lv11.Items.count>=1) then
      begin
        var tmpstr:string;
        tmpstr:='';
        for var i := 0 to lv11.Items.count-1 do
          begin
            var vAItem:TListViewItem;
            vAItem := lv11.Items[i];
            tmpstr := tmpstr+trim((vAItem.Objects.FindDrawable('Text1') as TListItemText).Text )+',';
          end;
        mmo1.Lines.Clear ;
        mmo1.Text := tmpstr ;
        mmo1.Lines.SaveToFile(HYLstFileName);
      end;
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
  {$IFDEF MSWINDOWS}
  if FMX.Forms.Screen.Size.Width>lv11.Width then lv11.Width:= FMX.Forms.Screen.Size.Width ;
  // Windows: 加载 CTP DLL(交易国密版 + 行情SE版), 加载失败只报日志不阻塞
  FCtpWin := TCtpWinTrader.Create(GetOnRecDepthMarketData);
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
  try
    BuildBookUI;
  except
    on E: Exception do
      AddLog('[UI] 建交易页界面失败: ' + E.ClassName + ': ' + E.Message, True);
  end;
end;
procedure TMainFmx.GetOnRecDepthMarketData(pData: PThostFtdcDepthMarketDataField);
begin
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
          Toast('再按一次退出键退出APP！',TToastLength.ShortToast,TGravity.CENTER,50,50);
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
  RectMask.Visible := False ;
  {$IFDEF MSWINDOWS}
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
{ ==================== 行情页 ==================== }
{ 行情页顶部: 合约输入框 + 订阅/退订 按钮。Align=Left 的按钮先建, Align=Client
  的输入框后建, FMX 自动把剩余宽度给输入框。只在第一次交易登录后创建一次。 }
procedure TMainFmx.BuildMdUI;
var
  btn: TButton;
begin
  if FMdUIBuilt then
    Exit;
  FMdUIBuilt := True;
  btn := TButton.Create(lyt7);
  btn.Name := 'btnMdSub';
  btn.Parent := lyt7;
  btn.Align := TAlignLayout.Left;
  btn.Width := 64;
  btn.Margins.Rect := TRectF.Create(6, 6, 2, 6);
  btn.Text := '订阅';
  btn.OnClick := btnMdSubClick;
  btn := TButton.Create(lyt7);
  btn.Name := 'btnMdUnsub';
  btn.Parent := lyt7;
  btn.Align := TAlignLayout.Left;
  btn.Width := 64;
  btn.Margins.Rect := TRectF.Create(2, 6, 2, 6);
  btn.Text := '退订';
  btn.OnClick := btnMdUnsubClick;
  edtMdInstr := TEdit.Create(lyt7);
  edtMdInstr.Name := 'edtMdInstr';
  edtMdInstr.Parent := lyt7;
  edtMdInstr.Align := TAlignLayout.Client;
  edtMdInstr.Margins.Rect := TRectF.Create(2, 6, 6, 6);
  edtMdInstr.TextPrompt := '合约代码, 可多个: rb2601,cu2508';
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
procedure TMainFmx.con1AfterConnect(Sender: TObject);
begin
  try
    con1.ExecSQL(Format('create table if not exists CTPConFig (id integer primary key autoincrement,CFGNAME char(30) ,'+
                        'BrokerID char(9),UserID char(30) ,InvestorID char(30),'+
                        'UserProductInfo char(40),AuthCode char(40),AppID char(40),Production integer DEFAULT (1),'+
                        'FlowPath char(240))', []),false );
    con1.ExecSQL(Format('create table if not exists TDMDFrontLST (id integer primary key autoincrement,CFGid integer,'+
                          'FrontName char(8),FrontAddress char(30))', []),false );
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
  if FCtpWin <> nil then
    FCtpWin.Subscribe(S)
  else
    AddLog('[MD] 行情未就绪', True);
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
      {$ENDIF}
      // 同一个合约反复覆盖, 缓冲里最多只有"合约个数"条, 永远不会涨。
      // 存的是**整条原始事件**, 刷新时直接 Split 即可 —— 不要再自己拼 "MDQ|" + 片段,
      // 那样会漏掉合约名, Parts 整体前移一位, 表格里"合约名"就显示成最新价了。
      if FQuotePending <> nil then
        FQuotePending.Values[Copy(AEvent, P1 + 1, P2 - P1 - 1)] := AEvent;
    end;
    Exit;
  end;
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
  // [SYS] 登录成功 → 删除临时登录 ini + 启动行情
  if (not FMdStarted) and (Pos('[SYS] 登录成功', AEvent) > 0) then
  begin
    FMdStarted := True;
    DeleteLoginIni;   // 登录完成, 私有目录的一次性登录 ini 立即删除
    try
      BuildMdUI;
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
    except
      on E: Exception do
        AddLog('[MD] 启动行情异常: ' + E.Message);
    end;
  end;
  // 交易会话结束(释放/断开)后, 允许下次登录重新启动行情
  if (Pos('API 已释放', AEvent) > 0) or (Pos('[SYS] 前置连接断开', AEvent) > 0) then
    FMdStarted := False;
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
procedure TMainFmx.UpdateQuote(const Parts: TArray<string>);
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
      Result := NFmt(V, 2)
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
  if Pre <= 0 then
  begin
    ColMain := TAlphaColors.Black;
    ColChg := TAlphaColors.Dimgray;
  end
  else if Last > Pre then
  begin
    ColMain := TAlphaColors.Red;
    ColChg := TAlphaColors.Red;
  end
  else if Last < Pre then
  begin
    ColMain := TAlphaColors.Green;
    ColChg := TAlphaColors.Green;
  end
  else
  begin
    ColMain := TAlphaColors.Black;
    ColChg := TAlphaColors.Dimgray;
  end;
  SetText(1, 'Text1', Parts[1], TAlphaColors.Null); // 合约名颜色用外观默认(steelblue)
  SetText(2, 'Text2', '现价 ' + NV(Parts[2]), ColMain);
  SetText(3, 'Text3', '涨跌 ' + NFmtSigned(Chg, 2), ColChg);
  if Pre > 0 then
    SetText(4, 'Text4', '幅度 ' + NFmtSigned(Chg / Pre * 100, 2) + '%', ColChg)
  else
    SetText(5, 'Text4', '--', ColChg);
  SetText(6, 'Text5', '现手 ' + Parts[7], TAlphaColors.Dimgray);
  SetText(7, 'Text6', '持仓 ' + Parts[12], TAlphaColors.Dimgray);
  SetText(8, 'Text7', Parts[15], TAlphaColors.Dimgray);
  SetText(9, 'Text8', '买一 ' + NV(Parts[8]), TAlphaColors.Red);
  SetText(10, 'Text9', Parts[9], TAlphaColors.Red);
  SetText(11, 'Text10', '卖一 ' + NV(Parts[10]), TAlphaColors.Green);
  SetText(12, 'Text11', Parts[11], TAlphaColors.Green);
  SetText(13, 'Text12', '开盘 ' + NV(Parts[4]), TAlphaColors.Dimgray);
  SetText(14, 'Text13', '最高 ' + NV(Parts[5]), TAlphaColors.Dimgray);
  SetText(15, 'Text14', '最低 ' + NV(Parts[6]), TAlphaColors.Dimgray);
  SetText(16, 'Text15', '涨停 ' + NV(Parts[13]), TAlphaColors.Dimgray);
  SetText(17, 'Text16', '跌停 ' + NV(Parts[14]), TAlphaColors.Dimgray);
  SetText(18, 'Text18', '昨收 ' + NV(Parts[3]), TAlphaColors.Dimgray);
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
const
  CAPS: array[0..7] of string = (
    '客户权益', '可用资金', '占用保证金', '风险度',
    '持仓盈亏', '平仓盈亏', '手续费', '冻结资金');
var
  Box, R1, R2, Head: TLayout;
  Line: TRectangle;
  I: Integer;

  { 一个资金格子: 上面灰色小标题, 下面黑色大数字 }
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
  end;

begin
  if (tbtmTrade = nil) or (grdPos <> nil) then
    Exit;

  // ---- ① 资金条: 两行, 每行 4 格 ----
  Box := TLayout.Create(Self);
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
  Line.Stroke.Kind := TBrushKind.None;

  for I := 0 to 3 do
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
  lblPosHead.Text := '持仓现状  —  登录后自动从柜台取基准, 行情驱动实时盈亏';

  // ---- ③ 持仓表 ----
  grdPos := TGrid.Create(Self);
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
  AddCol('占用保证金', 150);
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
procedure TMainFmx.grdPosDrawColumnCell(Sender: TObject; const Canvas: TCanvas;
  const Column: TColumn; const Bounds: TRectF; const Row: Integer;
  const Value: TValue; const State: TGridDrawStates);
var
  S, Line: string;
  Parts: TArray<string>;
  R: TRectF;
  TC: TAlphaColor;
begin
  if (grdPos = nil) or (Column = nil) or (Row < 0) then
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
      edtMdInstr.Text := trim((vAItem.Objects.FindDrawable('Text1') as TListItemText).Text );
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
  // 行情合并缓冲统一在这里刷: 一次 tick 刷一遍, 与收到多少条快照无关
  FStep := 6;
  {$IFDEF MSWINDOWS} CgBeat(FStep); {$ENDIF}
  FlushQuotes;
  // 资金/持仓: 每个 tick 取一次账本快照, 数值没变就不动界面(内部签名比对)
  FStep := 64;
  {$IFDEF MSWINDOWS} CgBeat(FStep); {$ENDIF}
  {$IFDEF MSWINDOWS}
  RefreshBookUI;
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
