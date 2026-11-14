unit uCrashGuard;

{ 硬崩溃捕获(Windows)。

  与 MainFmxU.AppException(Application.OnException) 的分工:
    - OnException 只处理「主线程、且是 Delphi 异常」的情况;
    - 本单元用 SetUnhandledExceptionFilter 挂在进程级, 捕获「任意线程的未处理 SEH 异常」,
      也就是那种只弹系统对话框、不产生任何日志的崩溃, 例如:
        "0x01167c1e 指令引用的 0xffffffff 内存。该内存不能为 read。"
      这类崩溃通常发生在 CTP DLL 自建的接收线程上 —— 那个线程没有 Delphi 异常帧,
      异常无法被应用层接住, 于是进程直接被系统结束。

  设计约束(重要): 崩溃时堆很可能已经损坏, 因此这里
    - 不分配堆内存(全部用全局静态缓冲, 不在栈上开大数组);
    - 不调用会分配内存的 RTL 函数(不用 string 拼接 / Format);
    - 用 CreateFileW + WriteFile 直接落盘, 写完 FlushFileBuffers;
    - 任何内部异常都吞掉, 绝不二次抛出。
  输出文件: exe 同目录 crash-hard.txt (UTF-8)。

  两条通道(都要):
    1) 第一现场 = AddVectoredExceptionHandler。每一次访问违例都会先经过这里,
       连"被 Delphi/FMX 接住、程序继续跑"的也算 —— 崩溃日志里那些只有 4 帧、
       看不出调用者的记录就是这一类。这里直接用 CONTEXT 的 RIP/RSP 还原栈。
    2) 硬崩溃 = SetUnhandledExceptionFilter。只在"没人接"时触发(CTP 线程里的异常)。 }

interface

procedure InstallCrashGuard;
{ 主线程心跳: 定时器每个 tick 进来报一次"我还在跑, 现在走到第几步"。
  看门狗靠它判断主线程是不是卡死了(卡死时没有任何异常, 只能这么发现)。 }
procedure CgBeat(AStep: Integer);

{ 面包屑: 崩溃前最后一次"进入哪个动作"。

  栈扫描能给出大概位置, 但同一段代码里往往有十几个连续动作(例如行情表一行有 17 个
  字段要依次写), 光靠返回地址分不出是哪一个。所以在每个动作前写一个整数, 崩溃/卡死
  时一并打印出来 —— 只是一次 mov 到全局变量, 不碰堆、不加锁、不影响性能。 }
procedure CgMark(AValue: Integer);

implementation

{$IFDEF MSWINDOWS}

uses Winapi.Windows;

{ 第一现场探针要用它。Winapi.Windows 里没有声明, 自己 import。
  First=1 表示"在 SEH 之前先叫我们", 这样连被 Delphi 接住的 AV 也能抓到。 }
function AddVectoredExceptionHandler(First: LongWord; Handler: Pointer): Pointer;
  stdcall; external 'kernel32.dll';

{ 挂起主线程取上下文要用 OpenThread。
  注意: SuspendThread/ResumeThread/GetThreadContext 在 Winapi.Windows 里都有,
  但 OpenThread 和 THREAD_* 这几个权限常量在部分 RTL 版本里没有导出
  (本机就是这种情况, 会报 E2003 Undeclared identifier), 所以这里一律自己声明,
  不依赖 RTL 版本。数值取自 winnt.h, 与 32/64 位无关。 }
function OpenThread(dwDesiredAccess: DWORD; bInheritHandle: BOOL;
  dwThreadId: DWORD): THandle; stdcall; external 'kernel32.dll';

{ 读 ini 的整数开关。也自己声明, 避免 RTL 里 GetPrivateProfileInt 的参数类型
  在 Ansi/Unicode 之间的差异(有的版本要 PChar, 有的要 PWideChar)。 }
function GetPrivateProfileIntW(lpAppName, lpKeyName: PWideChar;
  nDefault: Integer; lpFileName: PWideChar): Integer; stdcall;
  external 'kernel32.dll' name 'GetPrivateProfileIntW';

const
  CG_THREAD_SUSPEND_RESUME = $0002;   // THREAD_SUSPEND_RESUME
  CG_THREAD_GET_CONTEXT    = $0008;   // THREAD_GET_CONTEXT
  CG_THREAD_QUERY_INFO     = $0040;   // THREAD_QUERY_INFORMATION

const
  CG_MAX_FRAMES = 48;
  CG_TEXT_SIZE  = 32768;
  CG_BYTE_SIZE  = 131072;
  CG_LOG_NAME   = 'crash-hard.txt';
  CG_INI_NAME   = 'ctpdbg.ini';   // exe 同目录, [CTP] Watchdog=0 可关掉看门狗
  CG_MAX_VEH    = 20;      // 最多记 20 次"第一现场", 防止异常风暴刷满磁盘
  CG_VEH_SCAN   = 400;     // 从 RSP 向上扫描的 qword 个数(3.2KB), 用来还原调用链
  CG_HANG_SECS  = 15;      // 主线程多少秒没有 tick 才怀疑卡死(留足余量: 读库/建界面可能几秒)
  CG_HANG_MAX   = 3;       // 卡死现场最多记几次

  // x64 CONTEXT 里几个关键寄存器偏移(winnt.h 的固定布局, 不依赖 RTL 字段名)
  CG_CTX_RAX = $78;
  CG_CTX_RCX = $80;   // Win64 第一个参数: 访问违例时通常就是"被释放/被读的那个指针"
  CG_CTX_RDX = $88;
  CG_CTX_RBX = $90;
  CG_CTX_RSP = $98;
  CG_CTX_RBP = $A0;
  CG_CTX_RSI = $A8;
  CG_CTX_RDI = $B0;
  CG_CTX_R8  = $B8;
  CG_CTX_R9  = $C0;
  CG_CTX_RIP = $F8;
  // GetThreadContext 的 ContextFlags: CONTEXT_AMD64($00100000) or CONTEXT_CONTROL($1)。
  // 自己写常量, 免得不同版本 RTL 里这个标识符名字/可用性不一样。
  CG_CTX_FLAGS = $00100001;

type
  // 结构化异常帧(自己定义, 不依赖 RTL 里的类型名)
  TCgExcPointers = record
    ExceptionRecord: PExceptionRecord;
    ContextRecord: PContext;
  end;
  PCgExcPointers = ^TCgExcPointers;

  TCgText = record
    B: array[0..CG_TEXT_SIZE - 1] of WideChar;
    L: Integer;
  end;

  { 扫栈用: 把一段裸地址当成 qword 数组来读。
    这样 A := PCgQWords(Rsp)^[I] 是数组下标, 不需要开 POINTERMATH 编译开关;
    若写成 PNativeUInt 的 Q[I], 编译器就报 E2016 Array type required。
    【注意】本注释里绝不能再出现右花括号 —— Pascal 的花括号注释不支持嵌套,
    注释里若写了别的编译指令字样(比如带 $ 的开关), 第一个右括号就会把注释
    提前结束, 后面的中文说明全部变成裸代码, 报一堆莫名其妙的语法错误。 }
  TCgQWords  = array[0..CG_VEH_SCAN - 1] of NativeUInt;
  PCgQWords  = ^TCgQWords;

  TCgFilter       = function(AInfo: Pointer): LongBool; stdcall;
  TCgSetFilter    = function(AFilter: TCgFilter): TCgFilter; stdcall;
  TCgCaptureStack = function(FramesToSkip, FramesToCapture: Cardinal;
    BackTrace: PPointer; BackTraceHash: PCardinal): Word; stdcall;

var
  GCgLogFile: array[0..MAX_PATH] of WideChar;
  GCgPrevFilter: TCgFilter;
  GCgCapture: TCgCaptureStack;
  GCgInstalled: Boolean;
  GCgText: TCgText;                       // 全局(不放栈上: 崩溃时栈可能已经很浅)
  GCgBytes: array[0..CG_BYTE_SIZE - 1] of Byte;
  GCgInVeh: Boolean;                      // VEH 重入保护
  GCgVehCount: Integer;                   // 已记录的第一现场条数
  GCgMark: Integer;                       // 面包屑: 最近一次进入的动作编号

  // ---- 卡死看门狗 ----
  // 用独立的文字/字节缓冲: 看门狗写日志时, 别的线程可能正在 VEH 里用 GCgText,
  // 共用一块全局缓冲会互相覆盖, 那样两边的现场都会变成乱码。
  GCgTextW: TCgText;
  GCgBytesW: array[0..CG_BYTE_SIZE - 1] of Byte;
  GCgMainTid: LongWord;                   // 主线程 ID(装护栏时记下)
  GCgBeatSeq: Integer;                    // 主线程心跳序号, 每个 tick +1
  GCgBeatStep: Integer;                   // 主线程最后一次 tick 走到第几步
  GCgHangDumps: Integer;                  // 已记录卡死现场次数
  GCgCtx: TContext;                       // 取主线程上下文用(静态, 挂起期间不碰堆)

procedure CgPutC(var T: TCgText; C: WideChar);
begin
  if T.L < CG_TEXT_SIZE - 1 then
  begin
    T.B[T.L] := C;
    Inc(T.L);
    T.B[T.L] := #0;
  end;
end;

procedure CgPut(var T: TCgText; const S: PWideChar);
var
  I: Integer;
begin
  if S = nil then
    Exit;
  I := 0;
  while (S[I] <> #0) and (T.L < CG_TEXT_SIZE - 2) do
  begin
    CgPutC(T, S[I]);
    Inc(I);
  end;
end;

procedure CgPutHex(var T: TCgText; V: NativeUInt; Digits: Integer);
const
  HEX: array[0..15] of WideChar = ('0','1','2','3','4','5','6','7',
                                   '8','9','A','B','C','D','E','F');
var
  I: Integer;
begin
  for I := Digits - 1 downto 0 do
    CgPutC(T, HEX[(V shr (I * 4)) and $F]);
end;

procedure CgPutDec(var T: TCgText; V: NativeUInt; MinDigits: Integer);
var
  Buf: array[0..31] of WideChar;
  N: Integer;
begin
  N := 0;
  repeat
    Buf[N] := WideChar(Ord('0') + Integer(V mod 10));
    Inc(N);
    V := V div 10;
  until V = 0;
  while N < MinDigits do
  begin
    Buf[N] := '0';
    Inc(N);
  end;
  while N > 0 do
  begin
    Dec(N);
    CgPutC(T, Buf[N]);
  end;
end;

procedure CgPutTime(var T: TCgText);
var
  ST: TSystemTime;
begin
  GetLocalTime(ST);
  CgPutDec(T, ST.wYear, 4);   CgPutC(T, '-');
  CgPutDec(T, ST.wMonth, 2);  CgPutC(T, '-');
  CgPutDec(T, ST.wDay, 2);    CgPutC(T, ' ');
  CgPutDec(T, ST.wHour, 2);   CgPutC(T, ':');
  CgPutDec(T, ST.wMinute, 2); CgPutC(T, ':');
  CgPutDec(T, ST.wSecond, 2); CgPutC(T, '.');
  CgPutDec(T, ST.wMilliseconds, 3);
end;

{ 把地址换算成 "所属模块+偏移" 或 "堆/私有内存"。模块内偏移(RVA)才能拿去对 map。 }
procedure CgPutAddrInfo(var T: TCgText; Addr: NativeUInt);
var
  MBI: TMemoryBasicInformation;
  ModName: array[0..MAX_PATH] of WideChar;
  Base: NativeUInt;
  Got: NativeUInt;
begin
  CgPutHex(T, Addr, 16);
  CgPut(T, '  ');
  if Addr = 0 then
  begin
    CgPut(T, '<空指针>');
    Exit;
  end;
  Base := 0;
  if VirtualQuery(Pointer(Addr), MBI, SizeOf(MBI)) <> 0 then
    Base := NativeUInt(MBI.AllocationBase);
  if Base <> 0 then
  begin
    Got := GetModuleFileNameW(HMODULE(Base), @ModName[0], MAX_PATH);
    if (Got > 0) and (Got < MAX_PATH) and (Addr >= Base) then
    begin
      CgPut(T, @ModName[0]);
      CgPut(T, '+0x');
      CgPutHex(T, Addr - Base, 8);
      Exit;
    end;
    CgPut(T, '<堆/栈/私有内存> 块基址=0x');
    CgPutHex(T, Base, 16);
    Exit;
  end;
  CgPut(T, '<无法查询>');
end;

{ 把 T 里的内容以 UTF-8 追加写到日志文件末尾。
  Buf/BufSize 由调用方给: VEH 和看门狗各用一块独立的字节缓冲, 互不覆盖。 }
procedure CgFlushTo(var T: TCgText; Buf: PByte; BufSize: Integer);
var
  H: THandle;
  N: Integer;
  W: Cardinal;
begin
  if (GCgLogFile[0] = #0) or (T.L <= 0) or (Buf = nil) or (BufSize <= 0) then
    Exit;
  N := WideCharToMultiByte(CP_UTF8, 0, @T.B[0], T.L, PAnsiChar(Buf), BufSize, nil, nil);
  if N <= 0 then
    Exit;
  H := CreateFileW(@GCgLogFile[0], GENERIC_WRITE, FILE_SHARE_READ, nil,
    OPEN_ALWAYS, FILE_ATTRIBUTE_NORMAL, 0);
  if H = INVALID_HANDLE_VALUE then
    Exit;
  try
    SetFilePointer(H, 0, nil, FILE_END);
    WriteFile(H, Buf^, Cardinal(N), W, nil);
    FlushFileBuffers(H);
  finally
    CloseHandle(H);
  end;
end;

procedure CgFlush(var T: TCgText);
begin
  CgFlushTo(T, @GCgBytes[0], CG_BYTE_SIZE);
end;

{ 地址是否落在"可执行"内存里。用来从栈上一堆 qword 里挑出返回地址。 }
function CgIsExecAddr(Addr: NativeUInt): Boolean;
var
  MBI: TMemoryBasicInformation;
  P: DWORD;
begin
  Result := False;
  if Addr = 0 then
    Exit;
  if VirtualQuery(Pointer(Addr), MBI, SizeOf(MBI)) = 0 then
    Exit;
  if MBI.State <> MEM_COMMIT then
    Exit;
  P := MBI.Protect and (not PAGE_GUARD) and (not PAGE_NOCACHE);
  Result := (P = PAGE_EXECUTE) or (P = PAGE_EXECUTE_READ)
         or (P = PAGE_EXECUTE_READWRITE) or (P = PAGE_EXECUTE_WRITECOPY);
end;

{ 从 Addr 开始还有多少字节可以安全读(同一已提交区域)。 }
function CgReadableBytes(Addr: NativeUInt): NativeUInt;
var
  MBI: TMemoryBasicInformation;
  P: DWORD;
begin
  Result := 0;
  if Addr = 0 then
    Exit;
  if VirtualQuery(Pointer(Addr), MBI, SizeOf(MBI)) = 0 then
    Exit;
  if MBI.State <> MEM_COMMIT then
    Exit;
  P := MBI.Protect and (not PAGE_GUARD) and (not PAGE_NOACCESS);
  if (P <> PAGE_READONLY) and (P <> PAGE_READWRITE) and (P <> PAGE_WRITECOPY)
    and (P <> PAGE_EXECUTE_READ) and (P <> PAGE_EXECUTE_READWRITE)
    and (P <> PAGE_EXECUTE_WRITECOPY) then
    Exit;
  Result := NativeUInt(MBI.BaseAddress) + MBI.RegionSize - Addr;
end;

{ 从 Rsp 开始扫一段栈, 把落在可执行内存里的 qword 当返回地址打出来。

  x64 没有可靠的帧链, 但异常/挂起那一刻栈上「未被覆盖的返回地址」还都在,
  扫出来按偏移排序, 基本就是一条调用链: 越靠前(偏移越小)越接近现场。
  VEH 和卡死看门狗都用这一份, 保证两边格式一致、能互相印证。 }
procedure CgPutStackScan(var T: TCgText; Rsp: NativeUInt; MaxItems: Integer);
var
  Avail: NativeUInt;
  Lim, I, K: Integer;
  A: NativeUInt;
begin
  if (Rsp = 0) or (MaxItems <= 0) then
    Exit;
  Avail := CgReadableBytes(Rsp);
  Lim := CG_VEH_SCAN;
  if (Avail div SizeOf(Pointer)) < NativeUInt(Lim) then
    Lim := Integer(Avail div SizeOf(Pointer));   // 别越过已提交区的末尾
  K := 0;
  if Lim > 0 then
    for I := 0 to Lim - 1 do
    begin
      // 用「数组指针」读栈, 不用 Q[I]: 指针下标必须先开 {$POINTERMATH ON},
      // 而数组指针的下标是原生支持的, 不受编译开关影响。
      A := PCgQWords(Rsp)^[I];
      if CgIsExecAddr(A) then
      begin
        CgPut(T, '  ret[+0x'); CgPutHex(T, NativeUInt(I) * 8, 3);
        CgPut(T, '] = ');
        CgPutAddrInfo(T, A);
        CgPutC(T, #13); CgPutC(T, #10);
        Inc(K);
        if K >= MaxItems then
          Exit;
      end;
    end;
  if K = 0 then
    CgPut(T, '  <栈上没有找到代码地址>');
end;

{ 从 CONTEXT 里取一个寄存器(偏移见上面的 CG_CTX_*) }
function CgCtxQ(EP: PCgExcPointers; AOff: Integer): NativeUInt;
begin
  if (EP <> nil) and (EP^.ContextRecord <> nil) then
    Result := PNativeUInt(PByte(EP^.ContextRecord) + NativeUInt(AOff))^
  else
    Result := 0;
end;

{ 把某地址前后 4 个 qword 原样打出来(读不到就跳过), 用来看内存管理器块头 }
procedure CgPutRaw(var T: TCgText; Addr: NativeUInt);
var
  I: Integer;
  A: NativeUInt;
begin
  for I := 0 to 3 do
  begin
    A := Addr + NativeUInt(I) * 8;
    CgPut(T, '  ['); CgPutHex(T, A, 16); CgPut(T, '] = ');
    if CgReadableBytes(A) >= 8 then
      CgPutHex(T, PNativeUInt(A)^, 16)
    else
      CgPut(T, '<不可读>');
    CgPutC(T, #13); CgPutC(T, #10);
  end;
end;

{ 第一现场(VEH): 进程里每一次访问违例都会先经过这里 —— 包括被 Delphi/FMX
  接住、程序继续跑的那种。这正是前面缺的东西: SetUnhandledExceptionFilter
  只在"没人接"时才触发, 而我们的崩溃是被 FMX 接住的那一种, 所以拿不到栈。
  这里直接用 CONTEXT 里的 RIP/RSP 现场还原调用链, 不依赖异常展开。 }
function CgVeh(AInfo: Pointer): Longint; stdcall;
var
  EP: PCgExcPointers;
  Code, Flags, Target, Rip, Rsp, Rbp: NativeUInt;
begin
  Result := 0;                                  // EXCEPTION_CONTINUE_SEARCH: 不改行为
  if GCgInVeh then
    Exit;
  GCgInVeh := True;
  try
   try
    if GCgVehCount >= CG_MAX_VEH then
      Exit;
    if (AInfo = nil) or (PCgExcPointers(AInfo)^.ExceptionRecord = nil) then
      Exit;
    EP := PCgExcPointers(AInfo);
    Code := NativeUInt(EP^.ExceptionRecord^.ExceptionCode);
    // 只关心内存类异常; Delphi 自己的 $0EEDFADE 之类不记
    if (Code <> $C0000005) and (Code <> $C000001D) and (Code <> $C00000FD) then
      Exit;
    Inc(GCgVehCount);

    Flags := 0;
    Target := 0;
    if EP^.ExceptionRecord^.NumberParameters >= 2 then
    begin
      Flags  := NativeUInt(EP^.ExceptionRecord^.ExceptionInformation[0]);
      Target := NativeUInt(EP^.ExceptionRecord^.ExceptionInformation[1]);
    end;
    Rip := NativeUInt(EP^.ExceptionRecord^.ExceptionAddress);
    Rsp := 0;
    Rbp := 0;
    if EP^.ContextRecord <> nil then
    begin
      Rip := PNativeUInt(PByte(EP^.ContextRecord) + CG_CTX_RIP)^;
      Rsp := PNativeUInt(PByte(EP^.ContextRecord) + CG_CTX_RSP)^;
      Rbp := PNativeUInt(PByte(EP^.ContextRecord) + CG_CTX_RBP)^;
    end;

    GCgText.L := 0;
    GCgText.B[0] := #0;
    CgPut(GCgText, '==== ');
    CgPutTime(GCgText);
    CgPut(GCgText, '  第一现场(第 ');
    CgPutDec(GCgText, GCgVehCount, 1);
    CgPut(GCgText, ' 次) ====');
    CgPutC(GCgText, #13); CgPutC(GCgText, #10);

    CgPut(GCgText, '异常代码 = 0x'); CgPutHex(GCgText, Code, 8);
    if Code = $C0000005 then CgPut(GCgText, ' (ACCESS_VIOLATION)')
    else if Code = $C00000FD then CgPut(GCgText, ' (STACK_OVERFLOW)')
    else CgPut(GCgText, ' (ILLEGAL_INSTRUCTION)');
    CgPutC(GCgText, #13); CgPutC(GCgText, #10);

    CgPut(GCgText, '出错指令 = '); CgPutAddrInfo(GCgText, Rip);
    CgPutC(GCgText, #13); CgPutC(GCgText, #10);
    if Code = $C0000005 then
    begin
      CgPut(GCgText, '访问类型 = ');
      if Flags = 0 then CgPut(GCgText, '读(read)')
      else if Flags = 1 then CgPut(GCgText, '写(write)')
      else if Flags = 8 then CgPut(GCgText, '执行(execute)')
      else CgPut(GCgText, '其它');
      CgPut(GCgText, '   目标地址 = '); CgPutAddrInfo(GCgText, Target);
      CgPutC(GCgText, #13); CgPutC(GCgText, #10);
    end;
    CgPut(GCgText, 'RSP=0x'); CgPutHex(GCgText, Rsp, 16);
    CgPut(GCgText, '  RBP=0x'); CgPutHex(GCgText, Rbp, 16);
    CgPut(GCgText, '  线程='); CgPutDec(GCgText, GetCurrentThreadId, 1);
    CgPutC(GCgText, #13); CgPutC(GCgText, #10);
    CgPut(GCgText, '面包屑(最后进入的动作) = '); CgPutDec(GCgText, NativeUInt(GCgMark), 1);
    CgPutC(GCgText, #13); CgPutC(GCgText, #10);

    // 只在第 1 次记寄存器与内存块头: 第 1 次才是原始现场, 后面都是异常处理
    // 过程中二次崩的。看 RCX(Win64 第一个参数):
    //   - 崩在 SysFreeMem/SysGetMem 里时, RCX 就是那个"要释放/要使用的指针";
    //   - RCX = FFFFFFFFFFFFFFFF → 指针本身就是 -1, 说明某个字符串字段被写成了 -1
    //     (典型: 拿到的对象类型不对, 把某个 Integer 字段(-1)当成了字符串指针);
    //   - RCX 是个像样的堆地址 → use-after-free, 再看块头(下面 4 个 qword)
    //     里的引用计数/长度是不是已经变成毒化值。
    if (GCgVehCount = 1) and (EP^.ContextRecord <> nil) then
    begin
      CgPut(GCgText, '现场寄存器:');
      CgPutC(GCgText, #13); CgPutC(GCgText, #10);
      CgPut(GCgText, '  RAX='); CgPutHex(GCgText, CgCtxQ(EP, CG_CTX_RAX), 16);
      CgPut(GCgText, '  RBX='); CgPutHex(GCgText, CgCtxQ(EP, CG_CTX_RBX), 16);
      CgPut(GCgText, '  RCX='); CgPutHex(GCgText, CgCtxQ(EP, CG_CTX_RCX), 16);
      CgPut(GCgText, '  RDX='); CgPutHex(GCgText, CgCtxQ(EP, CG_CTX_RDX), 16);
      CgPutC(GCgText, #13); CgPutC(GCgText, #10);
      CgPut(GCgText, '  RSI='); CgPutHex(GCgText, CgCtxQ(EP, CG_CTX_RSI), 16);
      CgPut(GCgText, '  RDI='); CgPutHex(GCgText, CgCtxQ(EP, CG_CTX_RDI), 16);
      CgPut(GCgText, '  R8 ='); CgPutHex(GCgText, CgCtxQ(EP, CG_CTX_R8), 16);
      CgPut(GCgText, '  R9 ='); CgPutHex(GCgText, CgCtxQ(EP, CG_CTX_R9), 16);
      CgPutC(GCgText, #13); CgPutC(GCgText, #10);
      CgPut(GCgText, 'RCX 附近的原始内存(字符串头 = RefCnt/CodePage/Length):');
      CgPutC(GCgText, #13); CgPutC(GCgText, #10);
      CgPutRaw(GCgText, CgCtxQ(EP, CG_CTX_RCX) - 16);
    end;

    CgPut(GCgText, '调用链(从栈上扫出的返回地址, 越靠前越接近崩溃点):');
    CgPutC(GCgText, #13); CgPutC(GCgText, #10);
    CgPutStackScan(GCgText, Rsp, 40);

    CgPutC(GCgText, #13); CgPutC(GCgText, #10);
    CgFlush(GCgText);
  except
    // VEH 里绝不能再抛
   end;
  finally
    // 必须放在 finally: 上面很多 Exit, 放外面会漏掉复位, 之后就再也记不到第一现场了
    GCgInVeh := False;
  end;
end;

function CgCrashFilter(AInfo: Pointer): LongBool; stdcall;
var
  EP: PCgExcPointers;
  Code, Flags, Target: NativeUInt;
  Addr: NativeUInt;
  Frames: array[0..CG_MAX_FRAMES - 1] of Pointer;
  N: Word;
  I: Integer;
begin
  Result := False;
  try
    GCgText.L := 0;
    GCgText.B[0] := #0;

    CgPut(GCgText, '==== ');
    CgPutTime(GCgText);
    CgPut(GCgText, '  硬崩溃(未处理异常, 非 Delphi 异常) ====');
    CgPutC(GCgText, #13); CgPutC(GCgText, #10);

    Code := 0; Addr := 0; Flags := 0; Target := 0;
    EP := PCgExcPointers(AInfo);
    if (EP <> nil) and (EP^.ExceptionRecord <> nil) then
    begin
      Code := NativeUInt(EP^.ExceptionRecord.ExceptionCode);
      Addr := NativeUInt(EP^.ExceptionRecord.ExceptionAddress);
      if EP^.ExceptionRecord.NumberParameters >= 2 then
      begin
        Flags  := NativeUInt(EP^.ExceptionRecord.ExceptionInformation[0]);
        Target := NativeUInt(EP^.ExceptionRecord.ExceptionInformation[1]);
      end;
    end;

    CgPut(GCgText, '异常代码 = 0x'); CgPutHex(GCgText, Code, 8);
    case Code of
      $C0000005: CgPut(GCgText, ' (ACCESS_VIOLATION 访问违例)');
      $C00000FD: CgPut(GCgText, ' (STACK_OVERFLOW 栈溢出)');
      $C000001D: CgPut(GCgText, ' (ILLEGAL_INSTRUCTION 非法指令 = 跳到了非代码区)');
      $C0000094: CgPut(GCgText, ' (INT_DIVIDE_BY_ZERO 除零)');
      $80000003: CgPut(GCgText, ' (BREAKPOINT 断点)');
      $C0000409: CgPut(GCgText, ' (STACK_BUFFER_OVERRUN 栈缓冲区溢出/GS 检测)');
      $E06D7363: CgPut(GCgText, ' (C++ 异常)');
    end;
    CgPutC(GCgText, #13); CgPutC(GCgText, #10);

    CgPut(GCgText, '出错指令 = '); CgPutAddrInfo(GCgText, Addr);
    CgPutC(GCgText, #13); CgPutC(GCgText, #10);

    if Code = $C0000005 then
    begin
      CgPut(GCgText, '访问类型 = ');
      case Flags of
        0: CgPut(GCgText, '读(read)');
        1: CgPut(GCgText, '写(write)');
        8: CgPut(GCgText, '执行(execute, 说明跳到了非代码区)');
      else
        CgPut(GCgText, '未知('); CgPutDec(GCgText, Flags, 1); CgPut(GCgText, ')');
      end;
      CgPut(GCgText, '   目标地址 = ');
      CgPutAddrInfo(GCgText, Target);
      CgPutC(GCgText, #13); CgPutC(GCgText, #10);
    end;

    CgPut(GCgText, '线程 ID  = '); CgPutDec(GCgText, GetCurrentThreadId, 1);
    CgPut(GCgText, '   进程 ID = '); CgPutDec(GCgText, GetCurrentProcessId, 1);
    CgPutC(GCgText, #13); CgPutC(GCgText, #10);
    CgPut(GCgText, '面包屑(最后进入的动作) = '); CgPutDec(GCgText, NativeUInt(GCgMark), 1);
    CgPutC(GCgText, #13); CgPutC(GCgText, #10);

    CgPut(GCgText, '调用栈(#0 = 崩溃现场):');
    CgPutC(GCgText, #13); CgPutC(GCgText, #10);
    N := 0;
    if Assigned(GCgCapture) then
    begin
      try
        N := GCgCapture(0, CG_MAX_FRAMES, @Frames[0], nil);
      except
        N := 0;
      end;
    end;
    if N = 0 then
      CgPut(GCgText, '  <无法取得调用栈>')
    else
      for I := 0 to N - 1 do
      begin
        CgPut(GCgText, '  #');
        if I < 10 then CgPutC(GCgText, '0');
        CgPutDec(GCgText, I, 1);
        CgPut(GCgText, '  ');
        CgPutAddrInfo(GCgText, NativeUInt(Frames[I]));
        CgPutC(GCgText, #13); CgPutC(GCgText, #10);
      end;

    CgPutC(GCgText, #13); CgPutC(GCgText, #10);
    CgPut(GCgText, '---- 把整个文件发我; 每行末的 模块+偏移 可以直接在 ctpapp.map 里查函数 ----');
    CgPutC(GCgText, #13); CgPutC(GCgText, #10);
    CgPutC(GCgText, #13); CgPutC(GCgText, #10);

    CgFlush(GCgText);
  except
    // 崩溃处理器内部绝不能再抛
  end;

  // 交给上一个过滤器(通常是系统默认), 保持原有行为
  if Assigned(GCgPrevFilter) then
    Result := GCgPrevFilter(AInfo);
end;

{ 主线程心跳: 每个 tick 进 tmr1Timer 就调一次, 带上当前步骤号。
  只在主线程写, 看门狗只读 —— 单写单读, 不需要锁。 }
procedure CgBeat(AStep: Integer);
begin
  GCgBeatStep := AStep;     // 先写步骤, 再抬序号: 序号一变, 步骤必然已是新的
  Inc(GCgBeatSeq);
end;

procedure CgMark(AValue: Integer);
begin
  GCgMark := AValue;
end;

{ 卡死看门狗。

  对付的是"程序不崩、不报错、日志突然没有了、窗口就那么定住"这类挂死:
  没有任何异常产生, VEH 和 SEH 都收不到东西, 光猜没用。

  办法: 从外部把主线程挂起来, 直接读它的 RIP/RSP, 再把栈扫成"调用链"落盘。
  主线程停在 kernel32!WaitForSingleObject / ntdll!ZwWaitForSingleObject 上
  = 等锁/等事件(死锁); 停在 RtlEnterCriticalSection / 堆函数上是互等;
  停在自己的业务函数里 = 死循环。三种情况看栈就能分开。

  约束: 挂起主线程期间绝不碰堆(主线程很可能正握着堆锁), 只用全局静态缓冲。
  只记 CG_HANG_MAX 次, 真卡死了日志也不会被刷爆。 }
function CgWatchdogProc(Param: Pointer): DWORD; stdcall;
var
  LastSeq, SameSecs: Integer;
  H: THandle;
  Old: DWORD;
  Rip, Rsp: NativeUInt;
  TID: DWORD;
begin
  Result := 0;
  LastSeq := GCgBeatSeq;
  SameSecs := 0;

  { 起来第一件事: 把自己的线程号写进日志。
    作用: 崩溃/卡死记录里那条"线程=xxxx"跟这里的 TID 一比, 就能确定出事的是不是
    看门狗自己 —— 这一步比看栈可靠得多(栈扫描是启发式的, 可能扫到假返回地址)。
    此刻还没有别人用 GCgTextW, 不存在争用。 }
  TID := GetCurrentThreadId;
  GCgTextW.L := 0;
  GCgTextW.B[0] := #0;
  CgPut(GCgTextW, '==== ');
  CgPutTime(GCgTextW);
  CgPut(GCgTextW, '  看门狗线程已启动 TID=');
  CgPutDec(GCgTextW, TID, 1);
  CgPut(GCgTextW, '  (若后续崩溃记录的线程号与它相同, 说明崩在看门狗自己)');
  CgPutC(GCgTextW, #13); CgPutC(GCgTextW, #10);
  CgFlushTo(GCgTextW, @GCgBytesW[0], CG_BYTE_SIZE);

  while True do
  begin
    Sleep(1000);
    if GCgBeatSeq <> LastSeq then
    begin
      LastSeq := GCgBeatSeq;
      SameSecs := 0;
      Continue;
    end;
    Inc(SameSecs);
    // 只在"刚好卡满 CG_HANG_SECS 秒"这一刻记一次: 同一次挂死只留一份现场,
    // 挂死→恢复→再挂死 才算新的一轮(SameSecs 会被心跳清零重新计)。
    // 另外: 一次 tick 都没发生过时不动手 —— 那是程序还在启动(加载 .fmx/读库),
    // 不是"卡死", 此时主线程可能还没进入消息循环, 抓它的现场没有意义。
    if (SameSecs <> CG_HANG_SECS) or (GCgHangDumps >= CG_HANG_MAX)
      or (GCgBeatSeq = 0) then
      Continue;

    Inc(GCgHangDumps);

    H := OpenThread(CG_THREAD_SUSPEND_RESUME or CG_THREAD_GET_CONTEXT
      or CG_THREAD_QUERY_INFO, False, GCgMainTid);
    if H = 0 then
      Continue;

    Old := SuspendThread(H);
    if Old = DWORD(-1) then          // 挂不起来说明线程已退出, 不用管
    begin
      CloseHandle(H);
      Continue;
    end;

    Rip := 0;
    Rsp := 0;
    try
      // CONTEXT_AMD64 or CONTEXT_CONTROL: 只要 RIP/RSP/RBP, 不求全量浮点上下文
      GCgCtx.ContextFlags := CG_CTX_FLAGS;
      if GetThreadContext(H, GCgCtx) then
      begin
        // 按偏移取, 与 CgVeh 用同一套常量: 不依赖 RTL 记录的字段名
        Rip := PNativeUInt(PByte(@GCgCtx) + CG_CTX_RIP)^;
        Rsp := PNativeUInt(PByte(@GCgCtx) + CG_CTX_RSP)^;
      end;
    finally
      ResumeThread(H);              // 取完立刻放手, 别把程序按在那儿
      CloseHandle(H);
    end;

    TID := GetCurrentThreadId;
    GCgTextW.L := 0;
    GCgTextW.B[0] := #0;
    CgPut(GCgTextW, '==== ');
    CgPutTime(GCgTextW);
    CgPut(GCgTextW, '  主线程卡死(第 ');
    CgPutDec(GCgTextW, GCgHangDumps, 1);
    CgPut(GCgTextW, ' 次) ====');
    CgPutC(GCgTextW, #13); CgPutC(GCgTextW, #10);

    CgPut(GCgTextW, '已 ');
    CgPutDec(GCgTextW, SameSecs, 1);
    CgPut(GCgTextW, ' 秒没有 tick;  最后一步 = ');
    CgPutDec(GCgTextW, GCgBeatStep, 1);
    CgPut(GCgTextW, '   累计 tick = ');
    CgPutDec(GCgTextW, GCgBeatSeq, 1);
    CgPutC(GCgTextW, #13); CgPutC(GCgTextW, #10);
    CgPut(GCgTextW, '注: 若此时程序其实还在响应(界面日志还在出 PERF), 说明只是某一步很慢, 不是死锁。');
    CgPutC(GCgTextW, #13); CgPutC(GCgTextW, #10);

    CgPut(GCgTextW, '主线程 RIP = ');
    CgPutAddrInfo(GCgTextW, Rip);
    CgPut(GCgTextW, '   RSP=0x');
    CgPutHex(GCgTextW, Rsp, 16);
    CgPutC(GCgTextW, #13); CgPutC(GCgTextW, #10);
    CgPut(GCgTextW, '看门狗线程=');
    CgPutDec(GCgTextW, TID, 1);
    CgPut(GCgTextW, '  面包屑=');
    CgPutDec(GCgTextW, NativeUInt(GCgMark), 1);
    CgPutC(GCgTextW, #13); CgPutC(GCgTextW, #10);

    CgPut(GCgTextW, '主线程调用链(从栈上扫出的返回地址, 越靠前越接近卡住的位置):');
    CgPutC(GCgTextW, #13); CgPutC(GCgTextW, #10);
    CgPutStackScan(GCgTextW, Rsp, 40);
    CgPutC(GCgTextW, #13); CgPutC(GCgTextW, #10);
    CgFlushTo(GCgTextW, @GCgBytesW[0], CG_BYTE_SIZE);
  end;
end;

procedure InstallCrashGuard;
var
  Dir: array[0..MAX_PATH] of WideChar;
  IniPath: array[0..MAX_PATH] of WideChar;
  N, I, J: Integer;
  H: HMODULE;
  P: Pointer;
  SetF: TCgSetFilter;
  WdTid: DWORD;
begin
  { 【必须放在最前面】打开内存管理器的线程保护。

    Delphi 的内存管理器(FastMM)默认按"单线程"模式工作, 只有在 IsMultiThread=True
    时才会给每一对 GetMem/FreeMem 加锁。而这个标志 RTL 不会自己置位 —— 它只在
    BeginThread / TThread.Create 时被置 True。

    本程序的情况是: CTP 的 DLL 自己 CreateThread 出一堆接收线程, 然后从那些线程
    回调我们的 SPI(OnRtnDepthMarketData 每秒几百次), 回调里全是字符串操作
    (CStr/FPx/Push)。我们自己那个看门狗也是裸 CreateThread —— 两者都不会置位。
    于是主线程和 DLL 线程并发在同一个"无锁"堆上分配/释放, 空闲链表被踩坏,
    之后在随机位置炸: GetMem 读到 -8、FreeMem 读到 -1、TMonitor/@IntfClear 读到 0x10,
    全是"已释放块"的毒化标记 —— 正是 crash-hard 里反复出现的那些目标地址。

    RTL 文档对这个场景的原话就是: 从 RTL 之外创建的线程(如 CreateThread)或从
    DLL 回调里调用 RTL 例程时, 必须自己把 IsMultiThread 置 True。
    代价只是每次分配多一次无竞争的自旋锁, 可以忽略。 }
  System.IsMultiThread := True;

  if GCgInstalled then
    Exit;                                    // 只装一次
  GCgInstalled := True;

  // 日志路径 = exe 同目录\crash-hard.txt
  N := Integer(GetModuleFileNameW(0, @Dir[0], MAX_PATH));
  I := N;
  while (I > 0) and (Dir[I - 1] <> '\') and (Dir[I - 1] <> '/') do
    Dec(I);
  if (N <= 0) or (I <= 0) or (I + Length(CG_LOG_NAME) >= MAX_PATH) then
    Exit;
  Move(Dir[0], GCgLogFile[0], I * SizeOf(WideChar));
  for J := 1 to Length(CG_LOG_NAME) do
    GCgLogFile[I + J - 1] := CG_LOG_NAME[J];
  GCgLogFile[I + Length(CG_LOG_NAME)] := #0;

  GCgCapture := nil;
  GCgPrevFilter := nil;

  H := GetModuleHandleW('kernel32.dll');
  if H = 0 then
    Exit;

  P := GetProcAddress(H, 'RtlCaptureStackBackTrace');
  if P <> nil then
    GCgCapture := TCgCaptureStack(P);

  P := GetProcAddress(H, 'SetUnhandledExceptionFilter');
  if P <> nil then
  begin
    SetF := TCgSetFilter(P);
    GCgPrevFilter := SetF(@CgCrashFilter);
  end;

  // 第一现场探针: 先于 SEH 被调用, 连"被 Delphi/FMX 接住"的访问违例也留下栈。
  // 它是我们定位"崩溃点到底在哪个函数"的主力, 返回值不影响程序行为。
  GCgInVeh := False;
  GCgVehCount := 0;
  AddVectoredExceptionHandler(1, @CgVeh);

  // 卡死看门狗: 装护栏这一刻就在主线程上, 顺手把主线程 ID 记下来。
  // 之后主线程每个 tick 调 CgBeat, 心跳停了 8 秒由这个后台线程把它的栈抓出来。
  GCgMainTid := GetCurrentThreadId;
  GCgBeatSeq := 0;
  GCgBeatStep := 0;
  GCgHangDumps := 0;

  { 看门狗开关: 默认开。ctpdbg.ini 里写 [CTP] Watchdog=0 就完全不创建这个线程。
    用途: 它是一条独立线程, 万一出问题会表现成"程序启动不成"; 关掉它一步就能定性
    (关掉后正常启动 = 问题在看门狗本身; 照样崩 = 与看门狗无关)。 }
  Move(Dir[0], IniPath[0], I * SizeOf(WideChar));
  for J := 1 to Length(CG_INI_NAME) do
    IniPath[I + J - 1] := CG_INI_NAME[J];
  IniPath[I + Length(CG_INI_NAME)] := #0;
  if GetPrivateProfileIntW('CTP', 'Watchdog', 1, @IniPath[0]) = 0 then
    Exit;
  CreateThread(nil, 256 * 1024, @CgWatchdogProc, nil, 0, WdTid);
end;

{$ELSE}

procedure InstallCrashGuard;
begin
  // 非 Windows 目标: 没有崩溃日志/看门狗, 但线程保护同样要开(见 Windows 分支的说明)
  System.IsMultiThread := True;
end;

procedure CgBeat(AStep: Integer);
begin
  // 非 Windows 目标: 没有看门狗, 心跳空转
end;

procedure CgMark(AValue: Integer);
begin
  // 非 Windows 目标: 没有崩溃日志, 面包屑空转
end;

{$ENDIF}

end.
