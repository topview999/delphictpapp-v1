unit uNumFmt;

{ 不依赖区域设置的浮点/时间格式化。

  为什么不用 SysUtils.FormatFloat:
  1) 它内部走 ScanSection 解析格式串, 每次都在堆上反复建/释放临时 string
     (行情每秒几百笔, 这部分开销纯属白烧);
  2) 它要读 TFormatSettings 里的托管字符串字段。CTP 的回调线程和主线程如果共享
     同一份格式设置, 引用计数的加减不是原子操作 —— 两边同时读同一份字符串就可能
     少加一次, 堆块被提前释放, 之后整个进程任何一次 Format/FormatFloat 都会在
     随机位置崩(典型现场: SysGetMem/SysFreeMem 读 FFFFFFFFFFFFFFFF)。
  3) 输出去掉区域差异: 小数点永远 '.', 不会因为系统区域变成 ','。

  这里只用整数运算 + 一次 SetLength(不经过任何格式化函数), 每次调用只分配一个字符串。
  输出与 FormatFloat('0.00') / ('0.####') / ('+0.00;-0.00;0.00') 一致。 }

interface

{ 固定 ADecimals 位小数, 例: NFmt(3500.5, 2) = '3500.50' }
function NFmt(V: Double; ADecimals: Integer): string;

{ 同上, 但正数带 '+', 0 不带符号 (对应 '+0.00;-0.00;0.00') }
function NFmtSigned(V: Double; ADecimals: Integer): string;

{ 最多 AMaxDecimals 位小数, 去掉尾部 0, 例: NFmtTrim(3500.50, 4) = '3500.5' }
function NFmtTrim(V: Double; AMaxDecimals: Integer): string;

{ 'hh:nn:ss' 时间戳, 不走 FormatDateTime }
function NFmtTime(const ANow: TDateTime): string;

{ 区域无关的字符串转浮点: 只认 '.' 作小数点, 支持 1.79E308 这种指数写法。
  不用 StrToFloatDef —— 它读 FormatSettings, 而且遇到非数字串要走异常/转换路径。
  AOk = False 表示这个字段根本不是数字(空串、'--'、带杂字符), 调用方应显示 '--'。 }
function NFloat(const S: string; ADefault: Double; out AOk: Boolean): Double;

{ ---- 零分配写入(行情热路径专用) ----
  行情回调每秒几百笔, 每笔要拼 17 段。走 NFmt/NFmtTrim 时每段都要分配一个
  临时字符串, 一笔下来十几次堆分配/释放。下面三个过程把数字/整数/ASCII 字段
  直接写进调用方的字符缓冲(通常是栈上的数组), 整行最后只分配一次字符串。 }

{ 整数写进 B 的第 P 个字符起, 写完推进 P。支持负数, 含 Int64 边界值。 }
procedure NIntTo(var B: array of Char; var P: Integer; V: Int64);

{ 浮点写进 B 的第 P 个字符起, 写完推进 P。规则与 NFmt/NFmtTrim/NFmtSigned 一致:
  无值(DBL_MAX/NaN/超范围)输出 '--'; ATrim 去尾零; AForceSign 正数加 '+'。 }
procedure NFmtTo(var B: array of Char; var P: Integer; V: Double;
  ADecimals: Integer; ATrim, AForceSign: Boolean);

{ CTP 的定长 char 数组(ASCII)写进 B 的第 P 个字符起, 自动跳过首尾空格、遇 NUL 停。
  成功返回 True; 遇到非 ASCII 字节(GBK 中文名等)返回 False 且不写任何内容,
  调用方应回退到 CStr(走系统区域转换), 正确性优先。 }
function NAsciiTo(var B: array of Char; var P: Integer; const Buf;
  MaxLen: Integer): Boolean;

implementation

uses
  System.SysUtils;   // 只用 DecodeTime/TDateTime, 不碰它的 FormatSettings

const
  NF_BUF    = 48;   // 15 位整数 + '.' + 9 位小数 + 符号, 够用
  NF_MAXDEC = 9;

  // 数字字符查表: 直接 Char(Ord('0') + n) 在 n 是 Int64 时不一定能过编译
  NF_DIG: array[0..9] of Char = ('0', '1', '2', '3', '4', '5', '6', '7', '8', '9');

{ ---- 零分配写入的实现 ---- }

{ 整数 -> 缓冲。用无符号累减生成数字, 避开 Int64.MinValue 取绝对值溢出。 }
procedure NIntTo(var B: array of Char; var P: Integer; V: Int64);
var
  Tmp: array[0..19] of Char;
  M, I: Integer;
  U: UInt64;
begin
  if V < 0 then
  begin
    B[P] := '-';
    Inc(P);
    U := UInt64(-(V + 1)) + 1;      // -(MinInt64) 会溢出, 先 +1 再取负再加回 1
  end
  else
    U := UInt64(V);
  M := 0;
  repeat
    Tmp[M] := NF_DIG[Integer(U mod 10)];
    Inc(M);
    U := U div 10;
  until U = 0;
  for I := M - 1 downto 0 do
  begin
    B[P] := Tmp[I];
    Inc(P);
  end;
end;

{ 浮点 -> 缓冲。逻辑与原 NFmtCore 完全一致, 只是"从后往前"改成"从前往后",
  这样既能在整行拼装时顺序追加, 也能被 NFmtCore 直接复用。 }
procedure NFmtTo(var B: array of Char; var P: Integer; V: Double;
  ADecimals: Integer; ATrim, AForceSign: Boolean);
var
  Scale, N, IPart, FPart: Int64;
  Neg: Boolean;
  I, FLen, M: Integer;
  FDig: array[0..NF_MAXDEC - 1] of Char;
  Tmp: array[0..19] of Char;
begin
  // CTP 用 DBL_MAX 表示"该字段没有值"(涨停/跌停/昨结常见), 输出 '--',
  // 否则会打出 300 多位数字, 既难看又白白分配一个巨大的字符串。
  if (V <> V) or (V > 1.0E15) or (V < -1.0E15) then
  begin
    B[P] := '-';
    B[P + 1] := '-';
    Inc(P, 2);
    Exit;
  end;

  if ADecimals < 0 then
    ADecimals := 0
  else if ADecimals > NF_MAXDEC then
    ADecimals := NF_MAXDEC;

  Scale := 1;
  for I := 1 to ADecimals do
    Scale := Scale * 10;

  // 缩放后放不进 Int64 就按"无值"处理(正常价格/量级永远走不到这里)
  if Abs(V) > 9.0E18 / Scale then
  begin
    B[P] := '-';
    B[P + 1] := '-';
    Inc(P, 2);
    Exit;
  end;

  Neg := V < 0;
  // 四舍五入(远离零)。不要用 Round: 它是银行家舍入, 会和 FormatFloat 差一分钱。
  N := Trunc(Abs(V) * Scale + 0.5);
  IPart := N div Scale;
  FPart := N mod Scale;

  // 小数位: 先按固定位数生成, ATrim 时再去掉尾部的 0
  FLen := ADecimals;
  for I := ADecimals - 1 downto 0 do
  begin
    FDig[I] := NF_DIG[FPart mod 10];
    FPart := FPart div 10;
  end;
  if ATrim then
    while (FLen > 0) and (FDig[FLen - 1] = '0') do
      Dec(FLen);

  // 符号
  if Neg then
  begin
    B[P] := '-';
    Inc(P);
  end
  else if AForceSign and (N <> 0) then
  begin
    B[P] := '+';
    Inc(P);
  end;

  // 整数部分(倒序生成再正序写入)。
  // IPart=0 时也要写 '0': 否则 0.01 会输出成 ".01"(负数更糟, 是 "-.01"),
  // 与 FormatFloat('0.00') 的行为一致 —— 整数位的 0 永远显示。
  // 纯整数 0(FLen=0)也是这里写, 所以下面"小数点与小数位"不再处理 FLen=0。
  if IPart = 0 then
  begin
    B[P] := '0';
    Inc(P);
  end
  else
  begin
    M := 0;
    while IPart > 0 do
    begin
      Tmp[M] := NF_DIG[IPart mod 10];
      Inc(M);
      IPart := IPart div 10;
    end;
    for I := M - 1 downto 0 do
    begin
      B[P] := Tmp[I];
      Inc(P);
    end;
  end;

  // 小数点与小数位
  if FLen > 0 then
  begin
    B[P] := '.';
    Inc(P);
  end;
  for I := 0 to FLen - 1 do
  begin
    B[P] := FDig[I];
    Inc(P);
  end;
end;

{ CTP 定长 ASCII 字段 -> 缓冲。跳过首部空格, 遇 NUL 或 MaxLen 停, 再去尾部空格。
  半路碰到 >= $80 的字节(GBK)立即返回 False, 一个字符都不写 —— 让调用方整体
  回退到 CStr 的 locale 转换, 保证中文串不会变成乱码。 }
function NAsciiTo(var B: array of Char; var P: Integer; const Buf;
  MaxLen: Integer): Boolean;
var
  PB: PAnsiChar;
  I, L, Start: Integer;
begin
  Result := False;
  PB := PAnsiChar(@Buf);
  Start := 0;
  while (Start < MaxLen) and (PB[Start] = ' ') do
    Inc(Start);
  L := Start;
  while (L < MaxLen) and (PB[L] <> #0) do
  begin
    if Byte(PB[L]) >= $80 then
      Exit;                        // 非 ASCII: 什么都不写, 交回调用方
    Inc(L);
  end;
  while (L > Start) and (PB[L - 1] = ' ') do
    Dec(L);
  for I := Start to L - 1 do
  begin
    B[P] := Char(Byte(PB[I]));
    Inc(P);
  end;
  Result := True;
end;

{ 核心: 一律先按 ATrim 决定保不保留尾零, AForceSign 决定正数是否加 '+'。
  本体在 NFmtTo 里(供行情整行拼装复用), 这里只负责"缓冲 -> 字符串"这一步。 }
function NFmtCore(V: Double; ADecimals: Integer; ATrim, AForceSign: Boolean): string;
var
  Buf: array[0..NF_BUF - 1] of Char;
  P: Integer;
begin
  P := 0;
  NFmtTo(Buf, P, V, ADecimals, ATrim, AForceSign);
  // 这里不用 SetString: 它的入参是 PWideChar/PAnsiChar 两组重载, 而 @Buf[P] 在
  // 部分编译器版本上会被当成无类型 Pointer, 匹配不出重载 -> E2008 Incompatible types。
  // SetLength + Move 只用语言内部例程, 没有任何重载解析, 最稳。
  SetLength(Result, P);
  if P > 0 then
    Move(Buf[0], Result[1], P * SizeOf(Char));
end;

function NFmt(V: Double; ADecimals: Integer): string;
begin
  Result := NFmtCore(V, ADecimals, False, False);
end;

function NFmtSigned(V: Double; ADecimals: Integer): string;
begin
  Result := NFmtCore(V, ADecimals, False, True);
end;

function NFmtTrim(V: Double; AMaxDecimals: Integer): string;
begin
  Result := NFmtCore(V, AMaxDecimals, True, False);
end;

function NFmtTime(const ANow: TDateTime): string;
var
  H, M, S, MS: Word;
  B: array[0..7] of Char;
begin
  DecodeTime(ANow, H, M, S, MS);
  B[0] := NF_DIG[(H div 10) mod 10];
  B[1] := NF_DIG[H mod 10];
  B[2] := ':';
  B[3] := NF_DIG[(M div 10) mod 10];
  B[4] := NF_DIG[M mod 10];
  B[5] := ':';
  B[6] := NF_DIG[(S div 10) mod 10];
  B[7] := NF_DIG[S mod 10];
  SetLength(Result, 8);
  Move(B[0], Result[1], 8 * SizeOf(Char));
end;

function NFloat(const S: string; ADefault: Double; out AOk: Boolean): Double;
var
  I, L, N: Integer;
  Neg, ExpNeg: Boolean;
  V, Scale, P10: Double;
  E: Integer;
begin
  AOk := False;
  Result := ADefault;
  L := Length(S);
  I := 1;
  while (I <= L) and (S[I] = ' ') do
    Inc(I);
  if I > L then
    Exit;

  Neg := False;
  if (S[I] = '-') or (S[I] = '+') then
  begin
    Neg := S[I] = '-';
    Inc(I);
  end;

  V := 0;
  N := 0;                                   // 有效数字个数(含小数位)
  while (I <= L) and (S[I] >= '0') and (S[I] <= '9') do
  begin
    V := V * 10 + (Ord(S[I]) - Ord('0'));
    Inc(N);
    Inc(I);
  end;
  if (I <= L) and (S[I] = '.') then
  begin
    Inc(I);
    Scale := 10;
    while (I <= L) and (S[I] >= '0') and (S[I] <= '9') do
    begin
      V := V + (Ord(S[I]) - Ord('0')) / Scale;
      Scale := Scale * 10;
      Inc(N);
      Inc(I);
    end;
  end;
  if N = 0 then
    Exit;                                   // 没有数字: ''、'--'、'abc'

  // 指数部分: CTP 拿 1.7976931348623157E308 表示"该字段没值"
  if (I <= L) and ((S[I] = 'e') or (S[I] = 'E')) then
  begin
    Inc(I);
    ExpNeg := False;
    if (I <= L) and ((S[I] = '-') or (S[I] = '+')) then
    begin
      ExpNeg := S[I] = '-';
      Inc(I);
    end;
    E := 0;
    N := 0;
    while (I <= L) and (S[I] >= '0') and (S[I] <= '9') do
    begin
      if E < 400 then
        E := E * 10 + (Ord(S[I]) - Ord('0'));
      Inc(N);
      Inc(I);
    end;
    if N > 0 then
    begin
      P10 := 1;
      while E > 0 do
      begin
        P10 := P10 * 10;
        Dec(E);
      end;
      if ExpNeg then
        V := V / P10
      else
        V := V * P10;
    end;
  end;

  // 尾巴上还有非空白字符 => 这是一个我们不认识的串, 当作无效
  while (I <= L) and (S[I] = ' ') do
    Inc(I);
  if I <= L then
    Exit;

  if Neg then
    V := -V;
  Result := V;
  AOk := True;
end;

end.
