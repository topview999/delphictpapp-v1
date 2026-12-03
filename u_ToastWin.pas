unit u_ToastWin;

{ Windows(FMX) 版的 Toast —— 模仿安卓 Toast 的浮层提示, 用来在桌面上给
  下单/撤单/连服务器/计划触发这类操作做即时反馈。

  和安卓 Toast 一样的几个特点:
    * 非阻塞: 调 Show 立刻返回, 提示自己淡入 -> 停留 -> 淡出;
    * 不抢焦点: 不新建窗口, 直接把圆角白底黑字(浅灰描边 + 投影 + 轻微半透明)的浮层贴到当前窗体最上层;
    * 点不到: 浮层 HitTest=False, 不挡下面的按钮和表格;
    * 可排队: 上一条没消失时再 Show 会排在后面依次显示(最多 8 条);
    * 线程安全: 后台线程调 Show 只往带锁的队列里塞, 由主线程的定时器取出来显示。

  用法:
    uses u_ToastWin;
    TFMXToast.Show('已报单 OrderRef=5');                 // 底部, 1.8 秒
    TFMXToast.Show('计划 #3 触发下单', 2500, tpCenter);  // 居中, 2.5 秒
    TFMXToast.Show('断线重连中', 3000, tpTop, 40);       // 距顶 40
    ToastMsg('一句调用');                                // 默认参数版

  说明: u_Toast 在非安卓平台已经转到本单元, 所以项目里直接调 Toast(...)
  在 Windows 上也有提示, 调用处不用再写平台条件编译。

  实现要点(只为兼容各版本 Delphi, 全部用最保守的 API):
    * 浮层是 TRectangle 的子类, 自己重写 Paint 画字, 不挂 OnPaint 事件;
    * 量字用 TTextLayout, 只设 WordWrap=False + Text 后读 Width(这些属性各版本都有);
    * 折行自己做(逐字累加, 优先断在空格/斜杠处), 画字用带 TFillTextFlags 的重载;
    * 投影不用 TShadowEffect(FMX 的 FX 效果会被控件自身 bounds 裁掉),
      改成在卡片下面垫两层错开的半透明圆角矩形, 边缘自然渐淡;
    * 不用 TThread.Queue, 跨线程靠"临界区 + 常驻低频定时器"取队列。 }

interface

uses
  System.SysUtils, System.Types, System.Classes, System.UITypes;

type
  /// <summary>浮层出现的位置</summary>
  TToastPos = (tpTop, tpCenter, tpBottom);

  /// <summary>FMX 通用 Toast(桌面端用)</summary>
  TFMXToast = class sealed
  public
    /// <param name="AMsg">提示文字, 支持换行</param>
    /// <param name="ADuration">停留毫秒(400~10000), 默认 1800</param>
    /// <param name="APos">位置: 顶部/居中/底部(默认)</param>
    /// <param name="AOffsetY">tpTop 为距顶距离, tpBottom 为距底距离(逻辑像素)</param>
    class procedure Show(const AMsg: string; ADuration: Integer = 1800;
      APos: TToastPos = tpBottom; AOffsetY: Single = 110); overload;
    /// <summary>立即收起当前提示并清空排队</summary>
    class procedure Hide;
    /// <summary>是否还有提示在显示/排队</summary>
    class function Showing: Boolean;
  end;

/// <summary>图省事的一行调用(默认底部 1.8 秒)</summary>
procedure ToastMsg(const AMsg: string; ADuration: Integer = 1800);

implementation

uses
  System.SyncObjs, System.Generics.Collections,
  FMX.Types, FMX.Controls, FMX.Objects, FMX.Graphics, FMX.Forms, FMX.TextLayout;

const
  FadeInMs = 120;              // 淡入时长
  FadeOutMs = 180;             // 淡出时长
  PadH = 20;                   // 左右内边距
  PadV = 11;                   // 上下内边距
  ToastFontSz = 15;            // 字号(逻辑像素)
  LineHFactor = 1.45;          // 行高 = 字号 * 该系数
  MaxQueue = 8;                // 最多排几条, 超了丢最早的
  MinHeight = 34;              // 浮层最小高度
  MaxTextW = 460;              // 单行文字最大宽度
  IdleTick = 120;              // 空闲时的轮询间隔(毫秒)
  LiveTick = 16;               // 动画中的帧间隔(毫秒)
  ShadowRad1 = 14;             // 近层投影圆角
  ShadowRad2 = 17;             // 远层投影圆角

type
  TToastItem = record
    Msg: string;
    Dur: Integer;
    Pos: TToastPos;
    OffY: Single;
  end;

  { 浮层本体: 圆角矩形 + 自己画的多行文字。重写 Paint 而不是挂 OnPaint 事件,
    省得不同 Delphi 版本的 TOnPaintEvent 签名对不上。 }
  TToastBox = class(TRectangle)
  private
    FLines: TStringList;
    FLineH: Single;
    procedure DrawLines;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure SetContent(ALines: TStrings; ALineH: Single);
    procedure Paint; override;
  end;

  TToastEngine = class;

  { 宿主窗体被释放时给我们打个招呼, 否则 FBox/FHost 会变成野指针 }
  TToastWatcher = class(TComponent)
  private
    FEngine: TToastEngine;
  public
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  end;

  { 引擎: 单例。定时器常驻, 空闲时 120ms 醒一次(没活就直接 return),
    动画期间切到 16ms。所有界面操作都只在主线程做。 }
  TToastEngine = class
  private
    FHost: TCommonCustomForm;      // 当前贴在哪张窗体上
    FBox: TToastBox;               // 浮层正面(白底黑字)
    FSh1: TRectangle;              // 投影近层(贴得近, 略深)
    FSh2: TRectangle;              // 投影远层(铺得宽, 很淡)
    FTimer: TTimer;                // 动画/取队列驱动
    FWatch: TToastWatcher;         // 监听宿主窗体释放
    FLock: TCriticalSection;       // 保护 FQueue(可能被后台线程 Push)
    FQueue: TList<TToastItem>;     // 等待显示的提示
    FLines: TStringList;           // 折行结果(复用的临时表)
    FLayout: TTextLayout;          // 量字用的排版对象
    FPhase: Integer;               // 0 淡入 / 1 停留 / 2 淡出
    FPhaseAt: Cardinal;            // 当前阶段开始时刻
    FHoldMs: Integer;              // 停留时长
    procedure BuildBox(AHost: TCommonCustomForm);
    procedure ReleaseBox;
    procedure SetBoxAlpha(const A: Single);   // 正面+两层投影一起改透明度
    procedure DoShow(const AItem: TToastItem);
    function TakeNext(out AItem: TToastItem): Boolean;
    procedure Tick(Sender: TObject);
  public
    constructor Create;
    destructor Destroy; override;
    procedure Push(const AItem: TToastItem);
    procedure Clear;
    procedure HostGone;            // 宿主窗体没了: 只清引用, 不能再 Free
    function Busy: Boolean;
    property HostForm: TCommonCustomForm read FHost;
  end;

var
  GEngine: TToastEngine = nil;

{ -------------------------------------------------------------- 折行与量宽 }

{ 量一段文字的单行宽度。只依赖 TTextLayout 的 Font / WordWrap / Text / Width,
  这几个属性各版本 Delphi 都有; 不用 MaxWidth(有的版本没有)。 }
function MeasureLine(ALayout: TTextLayout; const S: string): Single;
begin
  if S = '' then
    Exit(0);
  ALayout.BeginUpdate;
  try
    ALayout.Text := S;
  finally
    ALayout.EndUpdate;
  end;
  Result := ALayout.Width;
end;

{ 贪心折行: 按字逐个累加, 超过 AMaxW 就断; 有空格/连字符/斜杠时优先断在那儿。
  换行符(#13/#10)当硬换行处理。 }
procedure WrapText(ALayout: TTextLayout; const AText: string; AMaxW: Single;
  ALines: TStrings; out AMaxLineW: Single);
var
  Para: string;
  I, J, N: Integer;
  LW: Single;

  procedure WrapPara(const S: string);
  var
    Line, Cand: string;
    K, P: Integer;
  begin
    if S = '' then
    begin
      ALines.Add('');
      Exit;
    end;
    Line := '';
    for K := 1 to Length(S) do
    begin
      Cand := Line + S[K];
      if (Line <> '') and (MeasureLine(ALayout, Cand) > AMaxW) then
      begin
        P := LastDelimiter(' -/', Line);
        if (P > 1) and (P < Length(Line)) then
        begin
          ALines.Add(TrimRight(Copy(Line, 1, P)));
          Line := TrimLeft(Copy(Line, P + 1, MaxInt)) + S[K];
        end
        else
        begin
          ALines.Add(Line);
          Line := S[K];
        end;
      end
      else
        Line := Cand;
    end;
    ALines.Add(Line);
  end;

begin
  ALines.Clear;
  AMaxLineW := 0;
  Para := '';
  N := Length(AText);
  // 用 while 而不是 for: CRLF 要吃两个字符, for 循环变量不允许再赋值(E2081)
  I := 1;
  while I <= N do
  begin
    if (AText[I] = #13) or (AText[I] = #10) then
    begin
      WrapPara(Para);
      Para := '';
      if (AText[I] = #13) and (I < N) and (AText[I + 1] = #10) then
        Inc(I);                      // CRLF 只当一个换行
    end
    else
      Para := Para + AText[I];
    Inc(I);
  end;
  WrapPara(Para);                    // 收尾: 最后一段(末尾无换行时也要落一行)
  for J := 0 to ALines.Count - 1 do
  begin
    LW := MeasureLine(ALayout, ALines[J]);
    if LW > AMaxLineW then
      AMaxLineW := LW;
  end;
end;

{ ------------------------------------------------------------------ 浮层 }

constructor TToastBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FLines := TStringList.Create;
  FLineH := ToastFontSz * LineHFactor;
  HitTest := False;                // 浮在最上面但点不到, 不挡操作
  // 白底黑字卡片的"正面": 浅灰描边 + 白底轻微半透明。投影由引擎另画两层
  // (不用 FMX 的 TShadowEffect —— TRectangle 填满自身 bounds, 偏移出来的
  //  阴影会被控件边界裁掉, 基本看不见)
  Stroke.Kind := TBrushKind.Solid;
  Stroke.Color := $FFBFBFBF;
  Stroke.Thickness := 1;
  Fill.Kind := TBrushKind.Solid;
  Fill.Color := $EBFFFFFF;         // 白底 92% 不透明(8% 透明), 靠 Opacity 整体淡入淡出
  XRadius := 13;
  YRadius := 13;
end;

destructor TToastBox.Destroy;
begin
  FLines.Free;
  inherited;
end;

procedure TToastBox.SetContent(ALines: TStrings; ALineH: Single);
begin
  FLines.Assign(ALines);
  FLineH := ALineH;
  Repaint;
end;

procedure TToastBox.Paint;
begin
  inherited;                       // 先画圆角底/边
  DrawLines;                       // 再画文字
end;

procedure TToastBox.DrawLines;
var
  I: Integer;
  Y, TH, A: Single;
  R: TRectF;
begin
  if (FLines = nil) or (FLines.Count = 0) then
    Exit;
  A := AbsoluteOpacity;            // 跟着淡入淡出一起变, 文字不能单独不透明
  if A <= 0 then
    Exit;
  Canvas.Fill.Color := $FF1F1F1F;  // 黑字(不用纯黑, 稍柔和一点)
  Canvas.Font.Family := 'Microsoft YaHei';
  Canvas.Font.Size := ToastFontSz;
  Canvas.Font.Style := [];
  TH := FLineH * FLines.Count;
  Y := (Height - TH) / 2;
  for I := 0 to FLines.Count - 1 do
  begin
    R := TRectF.Create(PadH, Y + I * FLineH, Width - PadH, Y + (I + 1) * FLineH);
    Canvas.FillText(R, FLines[I], False, A, [], TTextAlign.Center, TTextAlign.Center);
  end;
end;

{ ------------------------------------------------------------------ 引擎 }

{ 造一层投影: 与卡片同高、略微外扩或下移的圆角矩形, 纯色半透明黑。
  两层错开叠在卡片下面 = 边缘渐淡的柔和投影。
  不用 FMX 的 TShadowEffect: 它是把控件自身画进一张等大的位图再偏移贴回,
  而 TRectangle 填满自身 bounds, 偏移出的那部分会被裁掉, 几乎看不到。 }
function NewShadowBox(AParent: TCommonCustomForm; ARad: Single;
  AColor: TAlphaColor): TRectangle;
begin
  Result := TRectangle.Create(AParent);
  Result.Parent := AParent;
  Result.HitTest := False;          // 点不到
  Result.Stroke.Kind := TBrushKind.None;
  Result.Fill.Kind := TBrushKind.Solid;
  Result.Fill.Color := AColor;
  Result.XRadius := ARad;
  Result.YRadius := ARad;
  Result.Opacity := 0;
  Result.Visible := False;
end;

procedure TToastWatcher.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited;
  if (Operation = opRemove) and (FEngine <> nil) and (AComponent = FEngine.HostForm) then
    FEngine.HostGone;
end;

constructor TToastEngine.Create;
begin
  inherited Create;
  FWatch := TToastWatcher.Create(nil);
  FWatch.FEngine := Self;
  FLock := TCriticalSection.Create;
  FQueue := TList<TToastItem>.Create;
  FLines := TStringList.Create;

  FLayout := TTextLayoutManager.DefaultTextLayout.Create;
  FLayout.BeginUpdate;
  try
    FLayout.Font.Family := 'Microsoft YaHei';
    FLayout.Font.Size := ToastFontSz;
    FLayout.Font.Style := [];
    FLayout.WordWrap := False;
  finally
    FLayout.EndUpdate;
  end;

  FTimer := TTimer.Create(nil);
  FTimer.Interval := IdleTick;
  FTimer.OnTimer := Tick;
  try
    FTimer.Enabled := True;        // 单元初始化就跑在主线程, 这时平台定时器已就绪
  except
    FTimer.Enabled := False;       // 极端情况留个后路, 第一次 Show 时再开
  end;
  FPhase := 1;
end;

destructor TToastEngine.Destroy;
begin
  FTimer.Enabled := False;
  FTimer.OnTimer := nil;
  ReleaseBox;
  if FHost <> nil then
  begin
    FHost.RemoveFreeNotification(FWatch);
    FHost := nil;
  end;
  FWatch.FEngine := nil;
  FWatch.Free;
  FTimer.Free;
  FLayout.Free;
  FLines.Free;
  FQueue.Free;
  FLock.Free;
  inherited;
end;

function TToastEngine.Busy: Boolean;
begin
  Result := (FBox <> nil) or (FQueue.Count > 0);
end;

procedure TToastEngine.HostGone;
begin
  // 浮层/投影都是窗体的子控件, 已经跟窗体一起释放了, 这里只把引用清掉
  FBox := nil;
  FSh1 := nil;
  FSh2 := nil;
  FHost := nil;
  FLock.Enter;
  try
    FQueue.Clear;
  finally
    FLock.Leave;
  end;
  FTimer.Interval := IdleTick;
end;

procedure TToastEngine.BuildBox(AHost: TCommonCustomForm);
begin
  FHost := AHost;
  FHost.FreeNotification(FWatch);  // 窗体被释放时回调 HostGone

  // 先建两层投影, 再建卡片: 同一父控件的子控件按创建顺序叠放, 后建的在上面
  FSh2 := NewShadowBox(AHost, ShadowRad2, $12000000);   // 远层: 铺得宽, 很淡
  FSh1 := NewShadowBox(AHost, ShadowRad1, $22000000);   // 近层: 贴得近, 略深
  FBox := TToastBox.Create(AHost);
  FBox.Parent := AHost;
  FBox.Align := TAlignLayout.None;
  FBox.Visible := False;
end;

procedure TToastEngine.ReleaseBox;
var
  B: TToastBox;
  S1, S2: TRectangle;
begin
  B := FBox;
  S1 := FSh1;
  S2 := FSh2;
  FBox := nil;
  FSh1 := nil;
  FSh2 := nil;
  // 宿主还在才由我们释放; 宿主已经没了的话这些控件早随窗体释放, 直接丢引用
  if FHost <> nil then
  begin
    if B <> nil then
    begin
      B.Parent := nil;
      B.Free;
    end;
    if S1 <> nil then
    begin
      S1.Parent := nil;
      S1.Free;
    end;
    if S2 <> nil then
    begin
      S2.Parent := nil;
      S2.Free;
    end;
  end;
  if FHost <> nil then
  begin
    FHost.RemoveFreeNotification(FWatch);
    FHost := nil;
  end;
end;

procedure TToastEngine.SetBoxAlpha(const A: Single);
begin
  if FBox <> nil then
    FBox.Opacity := A;
  if FSh1 <> nil then
    FSh1.Opacity := A;             // 投影跟着一起淡入淡出, 不然会出现硬边黑影
  if FSh2 <> nil then
    FSh2.Opacity := A;
end;

procedure TToastEngine.DoShow(const AItem: TToastItem);
var
  Host: TCommonCustomForm;
  MaxW, TW, TH, W, H, X, Y, LineH: Single;
begin
  Host := Screen.ActiveForm;
  if Host = nil then
    Host := Application.MainForm;
  if Host = nil then
    Exit;                          // 还没窗体可贴, 直接丢掉

  if FHost <> Host then
  begin
    ReleaseBox;                    // 换了窗体: 先收掉贴在旧窗体上的浮层
    BuildBox(Host);
  end
  else if FBox = nil then
    BuildBox(Host);

  // 宽度上限: 最多占窗体 86%, 单行不超过 460
  MaxW := Host.ClientWidth * 0.86 - PadH * 2;
  if MaxW > MaxTextW then
    MaxW := MaxTextW;
  if MaxW < 60 then
    MaxW := 60;

  WrapText(FLayout, AItem.Msg, MaxW, FLines, TW);

  LineH := ToastFontSz * LineHFactor;
  TH := LineH * FLines.Count;
  W := TW + PadH * 2;
  H := TH + PadV * 2;
  if H < MinHeight then
    H := MinHeight;

  X := (Host.ClientWidth - W) / 2;
  case AItem.Pos of
    tpTop:
      Y := AItem.OffY;
    tpCenter:
      Y := (Host.ClientHeight - H) / 2;
  else
    Y := Host.ClientHeight - H - AItem.OffY;
  end;
  if X < 6 then
    X := 6;
  if Y < 6 then
    Y := 6;

  // 两层投影: 都是"跟卡片同高、略微下移/外扩"的圆角黑块, 叠起来边缘才柔
  if FSh2 <> nil then
    FSh2.SetBounds(X - 3, Y + 6, W + 6, H);
  if FSh1 <> nil then
    FSh1.SetBounds(X - 1, Y + 2, W + 2, H);

  FBox.SetContent(FLines, LineH);
  FBox.SetBounds(X, Y, W, H);
  SetBoxAlpha(0);
  if FSh2 <> nil then
    FSh2.Visible := True;
  if FSh1 <> nil then
    FSh1.Visible := True;
  FBox.Visible := True;
  // 依次提到最前, 保证叠放顺序: 远影 -> 近影 -> 卡片
  if FSh2 <> nil then
    FSh2.BringToFront;
  if FSh1 <> nil then
    FSh1.BringToFront;
  FBox.BringToFront;

  FHoldMs := AItem.Dur;
  FPhase := 0;
  FPhaseAt := TThread.GetTickCount;
end;

function TToastEngine.TakeNext(out AItem: TToastItem): Boolean;
begin
  Result := False;
  FLock.Enter;
  try
    if FQueue.Count > 0 then
    begin
      AItem := FQueue[0];
      FQueue.Delete(0);
      Result := True;
    end;
  finally
    FLock.Leave;
  end;
end;

procedure TToastEngine.Push(const AItem: TToastItem);
begin
  // 主线程且当前没有浮层: 直接显示, 零延迟
  if (TThread.CurrentThread.ThreadID = MainThreadID) and (FBox = nil) then
  begin
    if not FTimer.Enabled then
      FTimer.Enabled := True;
    DoShow(AItem);
    FTimer.Interval := LiveTick;
    Exit;
  end;
  FLock.Enter;
  try
    if FQueue.Count >= MaxQueue then
      FQueue.Delete(0);            // 积压太多丢最早的, 保证看到的是新消息
    FQueue.Add(AItem);
  finally
    FLock.Leave;
  end;
end;

procedure TToastEngine.Clear;
begin
  FLock.Enter;
  try
    FQueue.Clear;
  finally
    FLock.Leave;
  end;
  if TThread.CurrentThread.ThreadID = MainThreadID then
  begin
    ReleaseBox;
    FTimer.Interval := IdleTick;
  end;
end;

procedure TToastEngine.Tick(Sender: TObject);
var
  El, NowTick: Cardinal;
  Item: TToastItem;
begin
  // 双保险: 万一没收到窗体释放通知(极端时序), 也别去碰野指针
  if (FHost <> nil) and (csDestroying in FHost.ComponentState) then
    HostGone;

  if FBox = nil then
  begin
    if TakeNext(Item) then
    begin
      DoShow(Item);
      FTimer.Interval := LiveTick;
    end
    else
      FTimer.Interval := IdleTick;
    Exit;
  end;

  NowTick := TThread.GetTickCount;
  El := NowTick - FPhaseAt;
  case FPhase of
    0:                             // 淡入
      if El >= Cardinal(FadeInMs) then
      begin
        SetBoxAlpha(1);
        FPhase := 1;
        FPhaseAt := NowTick;
      end
      else
        SetBoxAlpha(El / FadeInMs);
    1:                             // 停留
      if El >= Cardinal(FHoldMs) then
      begin
        FPhase := 2;
        FPhaseAt := NowTick;
      end;
    2:                             // 淡出
      if El >= Cardinal(FadeOutMs) then
      begin
        ReleaseBox;
        if TakeNext(Item) then
        begin
          DoShow(Item);
          FTimer.Interval := LiveTick;
        end
        else
          FTimer.Interval := IdleTick;
      end
      else
        SetBoxAlpha(1 - El / FadeOutMs);
  end;
end;

{ ---------------------------------------------------------- 对外接口 }

class procedure TFMXToast.Show(const AMsg: string; ADuration: Integer;
  APos: TToastPos; AOffsetY: Single);
var
  Item: TToastItem;
begin
  if Trim(AMsg) = '' then
    Exit;
  if ADuration < 400 then
    ADuration := 400;
  if ADuration > 10000 then
    ADuration := 10000;
  if GEngine = nil then
    Exit;                          // 引擎在单元初始化时建好, 正常不会走到

  Item.Msg := AMsg;
  Item.Dur := ADuration;
  Item.Pos := APos;
  Item.OffY := AOffsetY;
  GEngine.Push(Item);              // 后台线程调用也安全(只往带锁的队列里塞)
end;

class procedure TFMXToast.Hide;
begin
  if GEngine <> nil then
    GEngine.Clear;
end;

class function TFMXToast.Showing: Boolean;
begin
  Result := (GEngine <> nil) and GEngine.Busy;
end;

procedure ToastMsg(const AMsg: string; ADuration: Integer = 1800);
begin
  TFMXToast.Show(AMsg, ADuration);
end;

initialization
  GEngine := TToastEngine.Create;

finalization
  FreeAndNil(GEngine);

end.
