unit MyShareProcedure;

interface
uses
  System.SysUtils, System.Types, System.UITypes, System.Classes,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Memo,
  FMX.Controls.Presentation, FMX.StdCtrls, FMX.Edit, FMX.Objects, fmx.ListBox ,
  FMX.Layouts ,ShareVarUnit
  {$IFDEF ANDROID},u_Toast{$ENDIF}
  {$IFDEF MSWINDOWS},u_ToastWin{$ENDIF}
  ;
type
  TInputResultProc = reference to procedure(const AResult: TModalResult;const AValue: string);// System.UITypes

procedure CloseDialog(mmo1:tmemo;EditInput:TEdit;AResult: TModalResult;FCallback: TInputResultProc;RectMask: TRectangle);
procedure ShowInputDialog(const ATitle, ADefault: string;ACallback: TInputResultProc;var FCallback: TInputResultProc;
  LabelTitle:tlabel;EditInput:TEdit;RectMask: TRectangle;DelFlag:Integer);
procedure AddLog(mmo1:tmemo;const AText: string;showited:Boolean); overload;
procedure Str2AnsiArr(const vstr:string;var vansiarr:array of AnsiChar);
function MyStkCStr(const Buf; MaxLen: Integer): string;
procedure MycmbOrdCondExit(vcbb: fmx.ListBox.TComboBox;vrb:FMX.StdCtrls.TRadioButton);
procedure MyedtBaseJgintChange(vSender: TEdit;var vardoub:Double;vdefault:Double); overload ;
procedure MyedtBaseJgintChange(vSender: TEdit;var vardoub:Integer;vdefault:Integer); overload ;

implementation

procedure MyedtBaseJgintChange(vSender: TEdit;var vardoub:Integer;vdefault:Integer);
begin
  try
    vardoub := StrToint(trim(vSender.Text));
  except
    vardoub := vdefault ;  //MyQQSetIni.BaseJgint
    vSender.Text := Format('%d',[vdefault]);
  end;
end;
procedure MyedtBaseJgintChange(vSender: TEdit;var vardoub:Double;vdefault:Double);
begin
  try
    vardoub := StrToFloat(trim(vSender.Text));
  except
    vardoub := vdefault ;  //MyQQSetIni.BaseJgint
    vSender.Text := Format('%.4f',[vdefault]);
  end;
end;

procedure MycmbOrdCondExit(vcbb: fmx.ListBox.TComboBox;vrb:FMX.StdCtrls.TRadioButton);
begin
  if not vrb.ischecked then
    begin
      if vcbb.Items[平仓索引]='平仓' then vcbb.Items[平仓索引] := '平今'
      else vcbb.Items[平仓索引] := '平仓';
    end;
    vrb.Text := vcbb.Items[平仓索引];
end;
{ 定长 AnsiChar 数组 → string(遇 #0 截断, 去空格) }
function MyStkCStr(const Buf; MaxLen: Integer): string;
var
  P: PAnsiChar;
  A: AnsiString;
begin
  SetString(A, nil, 0);
  P := PAnsiChar(@Buf);
  A := AnsiString(P);                // 以 #0 截断
  Result := string(A);
end;
procedure Str2AnsiArr(const vstr:string;var vansiarr:array of AnsiChar);
begin
  var vAS: AnsiString;
  vAS := AnsiString(vstr);
  FillChar(vansiarr, SizeOf(vansiarr), 0); // 清零，确保安全
  if Length(vAS) > 0 then Move(vAS[1], vansiarr[0], Length(vAS));
end;

procedure AddLog(mmo1:tmemo;const AText: string;showited:Boolean);
begin
  if mmo1 = nil then
    Exit;
  if mmo1.Lines.Count > 3000 then
    mmo1.Lines.Clear;
  mmo1.Lines.Add(FormatDateTime('hh:nn:ss', Now) + '  ' + AText);
  if showited then
    try
      {$IFDEF ANDROID}
      Toast(AText,TToastLength.ShortToast,TGravity.CENTER,50,50);
      {$ENDIF}
      {$IFDEF MSWINDOWS}
      ToastMsg(AText);
      {$ENDIF}
    except

    end;
end;

procedure CloseDialog(mmo1:tmemo;EditInput:TEdit;AResult: TModalResult;FCallback: TInputResultProc;RectMask: TRectangle);
var
  LValue: string;
  LCallback: TInputResultProc;
begin
  LValue := EditInput.Text;
  LCallback := FCallback;
  FCallback := nil;
  RectMask.Visible := False;
  EditInput.SetFocus; // 先移走焦点，避免软键盘残留
  if Assigned(LCallback) then
    begin
      LCallback(AResult, LValue);
    end
  else
    begin
      AddLog(mmo1,'未能保存，回调为空！',True);
    end;
end;
procedure ShowInputDialog(const ATitle, ADefault: string;ACallback: TInputResultProc;var FCallback: TInputResultProc;
  LabelTitle:tlabel;EditInput:TEdit;RectMask: TRectangle;DelFlag:Integer);
begin
  FCallback := ACallback;
  LabelTitle.Text := ATitle;
  EditInput.Text := ADefault;
  if DelFlag=1 then  EditInput.ReadOnly := true
  else  EditInput.ReadOnly := False;

  //LabelHint.Text := '';
  RectMask.Position.Y := 100 ;
  RectMask.Position.x := 30 ;
  RectMask.Visible := True;
  RectMask.BringToFront;
  // 延迟聚焦，确保控件已可见，安卓软键盘才会弹出
  TThread.ForceQueue(nil,
    procedure
    begin
      EditInput.SetFocus;
    end, 200);
end;
end.
