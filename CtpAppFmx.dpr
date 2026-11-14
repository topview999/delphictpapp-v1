program CtpAppFmx;

{ 参考: 以 MainFmxU(可视化界面) 为主窗体的工程文件。
  用法二选一:
  1) 在你自己的工程里 Project > View Source, 对照本文件的 uses 与 CreateForm 修改;
  2) 或直接把本文件改名为 CtpApp.dpr 覆盖(需同时在工程管理器里移除 MainUnit, 加入 MainFmxU/MyShareUnit)。
  注意: MainUnit(代码建界面版) 与 MainFmxU(设计器版) 不要同时作为自动创建窗体。
  诊断: CreateForm(.fmx 流式加载)包了 try/except, 加载阶段抛的异常会打到
  logcat 标签 CTPAPP(用 adb logcat -s CTPAPP 查看), 不再静默退出。 }

uses
  System.StartUpCopy,
  FMX.Forms,
  MainFmxU in 'MainFmxU.pas' {MainFmx},
  MyShareUnit in 'MyShareUnit.pas';

{$R *.res}

begin
  { 必须在任何线程/任何 DLL 回调之前打开内存管理器的线程保护 —— CTP 的 DLL 自己
    CreateThread 出接收线程, 从那些线程回调我们的 SPI(每秒几百次字符串操作)。
    RTL 不会因为"外来的线程"自动置位这个标志, 不手动置位就是无锁堆并发访问,
    表现为运行几分钟到几十分钟后在随机位置崩(crash-hard.txt 里目标地址
    FFFFFFFFFFFFFFF8 / FFFFFFFFFFFFFFFF / 0x10 全是堆块毒化标记)。
    其它两个入口(InstallCrashGuard / TCtpWinTrader.Create)也会置, 三处都写只为保险。 }
  System.IsMultiThread := True;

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
  MainFmx.OnShow := MainFmx.ProbeShow;
  MainFmx.tmr1.Interval := 100;
  LogE('启动: 即将 Application.Run(等待窗口事件)');
  Application.Run;
  LogE('启动: Application.Run 已返回(正常情况不应出现, 出现即=进程要退出了)');
end.
