unit TGetMDMsgThread;
{ ============================================================================
  已停用 —— 行情刷新不再走这里。
  原因: 原实现在 HandleEvent 里"每收到一条 MDQ| 就 Create 一个线程", 而线程体是
        while not Terminated do ... 的死循环 + TThread.Queue + Application.ProcessMessages,
  结果:
    1) Terminated 永远不会为 True → FreeOnTerminate 永远不生效 → 线程对象无上限泄漏;
    2) 每条行情都往主线程 Queue 一次刷新 → UI 消息队列只进不出, 越积越多,
       看起来就是"刷新频率飞快、行情数据没清掉", 内存涨到几百万条后死机;
    3) 工作线程里调 Application.ProcessMessages 会在**非主线程**执行主线程的
       CheckSynchronize, 于是 lv11 被工作线程直接改 → 几分钟后随机 AV。
  正确做法见 MainFmxU.HandleEvent(只登记) + MainFmxU.FlushQuotes(定时批量刷)。
  本单元保留一个"安全的单次任务线程"实现, 以后真要放到后台做重活时可以直接用,
  也可以整个文件从工程里移除。
  ============================================================================ }
interface

uses
  System.SysUtils, System.Classes;

type
  { 单次任务线程: 创建 → 执行一次回调 → 自行结束。
    要点(原实现全部违反):
      · 字段必须在 inherited Create 之前赋值, 否则线程可能先跑起来读到 nil;
      · 不写 while not Terminated 死循环, 也不要 FreeOnTerminate 与死循环同时用;
      · 绝不在工作线程里调 Application.ProcessMessages / 直接碰 FMX 控件。 }
  TTGetMDMsgThread = class(TThread)
  private
    FLogMemo: string;
    FOnReciverMsg: TProc<TArray<string>>;
    FOnLogMemo: TProc<string>;
    FParts: TArray<string>;
    procedure DoReciverMsg;
    procedure DoLogMemo;
  protected
    procedure Execute; override;
  public
    constructor Create(const Parts: TArray<string>;
      AOnReciverMsg: TProc<TArray<string>>;
      AOnLogMemo: TProc<string>); overload;
  end;

implementation

constructor TTGetMDMsgThread.Create(const Parts: TArray<string>;
  AOnReciverMsg: TProc<TArray<string>>; AOnLogMemo: TProc<string>);
begin
  // 先备好数据, 再放线程跑
  FParts := Copy(Parts);
  FOnReciverMsg := AOnReciverMsg;
  FOnLogMemo := AOnLogMemo;
  FreeOnTerminate := True;
  inherited Create(False);
end;

procedure TTGetMDMsgThread.DoReciverMsg;
begin
  if Assigned(FOnReciverMsg) then
    FOnReciverMsg(FParts);
end;

procedure TTGetMDMsgThread.DoLogMemo;
begin
  if Assigned(FOnLogMemo) then
    FOnLogMemo(FLogMemo);
end;

procedure TTGetMDMsgThread.Execute;
begin
  try
    // 一次性任务, 执行完就退出; Synchronize 在非主线程上才真正切回主线程
    if not Terminated then
      Synchronize(DoReciverMsg);
  except
    on E: Exception do
    begin
      FLogMemo := 'TTGetMDMsgThread error: ' + E.Message;
      if not Terminated then
      try
        Synchronize(DoLogMemo);
      except
        // 日志失败不能再抛, 否则线程里留下未处理异常
      end;
    end;
  end;
end;

end.
