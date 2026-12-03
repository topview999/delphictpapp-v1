program TopViewCtpAppLite;
{ 海通期货 CTP 安卓交易客户端
  Delphi 11.3 Alexandria / FMX / Android 64-bit
  窗体无 .fmx 资源, 界面在 MainUnit.TMainForm.Create 中用代码创建。 }
uses
  System.StartUpCopy,
  system.SysUtils,
  FMX.Forms,
  {$IFDEF MSWINDOWS}
  Winapi.Windows,
  {$ENDIF }
  Androidapi.JNI.CtpBridge in 'Androidapi.JNI.CtpBridge.pas',
  MainFmxU in 'MainFmxU.pas' {MainFmx},
  u_Toast in 'u_Toast.pas',
  MyShareProcedure in 'MyShareProcedure.pas',
  CtpWinApi in 'CtpWinApi.pas',
  CtpWinTrader in 'CtpWinTrader.pas',
  uCrashGuard in 'uCrashGuard.pas',
  uCtpBook in 'uCtpBook.pas',
  uStockMd in 'uStockMd.pas',
  uNumFmt in 'uNumFmt.pas',
  u_ToastWin in 'u_ToastWin.pas',
  ShareVarUnit in 'ShareVarUnit.pas';

{$R *.res}
{ 启动阶段诊断日志。此时主窗体还不存在、MainFmxU.AddLog 不可用, 所以输出走
  OutputDebugString: 在 IDE 的"视图 > 事件日志"或 SysInternals DebugView 里能看到,
  也可以用 DebugView 开启"捕获 Win32 + 全局"在进程外看。不弹窗、不写文件、无副作用。
  (名字沿用安卓 CtpBridge 的 LogE 惯例 = Log Error, 这里不是 logcat。) }
procedure LogE(const S: string);
begin
  {$IFDEF MSWINDOWS}
  OutputDebugString(PChar('CTPAPP: ' + S));
  {$ENDIF}
end;
begin
  { 必须在任何线程/任何 DLL 回调之前打开内存管理器的线程保护 —— CTP 的 DLL 自己
    CreateThread 出接收线程, 从那些线程回调我们的 SPI(每秒几百次字符串操作)。
    RTL 不会因为"外来的线程"自动置位这个标志, 不手动置位就是无锁堆并发访问,
    表现为运行几分钟到几十分钟后在随机位置崩(crash-hard.txt 里目标地址
    FFFFFFFFFFFFFFF8 / FFFFFFFFFFFFFFFF / 0x10 全是堆块毒化标记)。
    其它两个入口(InstallCrashGuard / TCtpWinTrader.Create)也会置, 三处都写只为保险。 }
  {$IFDEF MSWINDOWS}
  System.IsMultiThread := True;
  { 崩溃捕获提前到 Application.Initialize 之前安装。
    原因: 主窗体的 .fmx 是在 Application.CreateForm 里流式加载的, 而 FormCreate 要等
    加载完才执行 —— 如果崩在加载阶段(典型: FMX 内部 TScrollContent/TListView 构造),
    MainFmxU.FormCreate 里的 InstallCrashGuard 根本还没跑到, 什么日志都不会留下,
    只看到一个 EAccessViolation 对话框。这里提前装, 加载阶段崩也能拿到完整栈。
    InstallCrashGuard 内部有"只装一次"保护, FormCreate 里再调一次是空操作。 }
  InstallCrashGuard;
  {$ENDIF}
  Application.Initialize;
  LogE('启动: Application.Initialize 完成, 开始 CreateForm(此处将加载 .fmx)');
  try
    Application.CreateForm(TMainFmx, MainFmx);
  LogE('启动: CreateForm 完成(.fmx 加载无异常)');
  except
    on E: Exception do
    begin
      LogE('启动: CreateForm 异常 ' + E.ClassName + ': ' + E.Message);
      raise;
    end;
  end;
  // 诊断探针: 窗体显示回调 + 定时器提速(100ms), 用于定位
  // [CreateForm 完成 -> 首个 tick] 之间的静默死亡区间
  
  LogE('启动: 即将 Application.Run(等待窗口事件)');
  Application.Run;
  LogE('启动: Application.Run 已返回(正常情况不应出现, 出现即=进程要退出了)');
end.
