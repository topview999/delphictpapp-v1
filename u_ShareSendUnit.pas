unit u_ShareSendUnit;

interface
{$IFDEF MSWINDOWS}
uses
  Winapi.Windows, Winapi.Messages, Vcl.Graphics,Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,Vcl.ExtCtrls,
  System.SysUtils, System.Variants, System.Classes,
  system.Math,StrUtils,fmx.Memo,
  FireDAC.Comp.Client, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteWrapper,FireDAC.Stan.Def,FireDAC.Stan.Async,
  FireDAC.DApt, FireDAC.Phys.SQLiteWrapper.Stat, ShareVarUnit,
  FireDAC.UI.Intf, FireDAC.VCLUI.Wait, FireDAC.Stan.Intf, FireDAC.Comp.UI,
  FireDAC.Stan.ExprFuncs, FireDAC.Phys.SQLiteDef, FireDAC.Phys;

procedure mn_click(chlidh:hwnd);
procedure mnpost_click(chlidh:hwnd);
procedure mouseclick(mleft,mtop:Integer);
procedure setfocushwnd(fhwnd:hwnd);
procedure mn_sendtext(chlidh:hwnd;sendtext:string);
procedure SendTextToEdit(EditHandle: HWND; const Text: string);
function TraverseByFindWindowEx(ParentHandle: HWND; Memo: FMX.Memo.TMemo; Level: Integer;vfclassname,vftitlename:string;
       var vgethwndarray: TIntegerArray;mastcaseof:Boolean): Integer;

{$ENDIF}
implementation
{$IFDEF MSWINDOWS}

// 方式1：使用FindWindowEx遍历所有子控件
function TraverseByFindWindowEx(ParentHandle: HWND; Memo: FMX.Memo.TMemo; Level: Integer;vfclassname,vftitlename:string;
   var vgethwndarray: TIntegerArray;mastcaseof:Boolean): Integer;  //mastcaseof=true 完全匹配 false 模糊匹配
var
  hChild: HWND;
  ClassName: array[0..254] of Char;
  WindowText: array[0..254] of Char;
  Indent: string;
begin
  Indent := StringOfChar(' ', Level * 2);

  hChild := winapi.Windows.FindWindowEx(ParentHandle, 0, nil, nil);
  //Result := 0;   //加入这一行代码 可查找到第一个后退出 ；
  while hChild <> 0 do
  begin
    winapi.Windows.GetClassName(hChild, ClassName, 254);
    winapi.Windows.GetWindowText(hChild, WindowText, 254);
    //Memo.Lines.Add(Format('条件单设置 ParentHandle:%d hChild:%d ClassName:%s WindowText:%s',[ParentHandle,hChild,ClassName,WindowText]));
    if (UpperCase(string(ClassName))=UpperCase(vfclassname)) then
      begin
        if
           ((mastcaseof and (vftitlename=string(WindowText) )) or
           (not mastcaseof and ((Pos(vftitlename,string(WindowText))>=1) or (vftitlename='')))) then
          begin
            //mn_click(hChild); //加入这个程序假死机
            Result := hChild;
            var vlen := Length(vgethwndarray);
            SetLength(vgethwndarray,vlen+1);
            vgethwndarray[vlen]:= hChild;
            //Exit; //加入这一行代码 可查找到第一个后退出 ；
          end;
      end
    else
      begin
        //Memo.Lines.Add(Format('条件单设置[%s] not ParentHandle:%d hChild:%d ClassName:%s WindowText:%s',
        //    [vfclassname,ParentHandle,hChild,ClassName,WindowText]));
      end;

    Result := TraverseByFindWindowEx(hChild, Memo, Level + 1,vfclassname,vftitlename,vgethwndarray,mastcaseof);
    //if Result>0 then exit;   //加入这一行代码 可查找到第一个后退出 ；
    hChild := winapi.Windows.FindWindowEx(ParentHandle, hChild, nil, nil);
  end;

end;
// 枚举子窗口的回调函数
function EnumChildWndProc(hWnd: HWND; lParam: LPARAM): BOOL; stdcall;
var
  ClassName: array[0..254] of Char;
  WindowText: array[0..254] of Char;
begin
  Result := True; // 返回True继续枚举

  // 获取控件的类名
  winapi.Windows.GetClassName(hWnd, ClassName, 254);
  // 获取控件的标题/文本
  winapi.Windows.GetWindowText(hWnd, WindowText, 254);

  // 将控件信息显示在Memo上，这里用全局对象Form1，实际使用中建议通过lParam传参
  //Form1.Memo1.Lines.Add(Format('句柄: %d, 类名: %s, 标题: %s', [hWnd, ClassName, WindowText]));

  // 如果你只关心特定控件，可以在这里加判断，例如：
  // if string(ClassName) = 'TButton' then ...;
end;
procedure mn_click(chlidh:hwnd);
begin
  winapi.Windows.SendMessage(chlidh,WM_LBUTTONDOWN ,0,0);
  winapi.Windows.SendMessage(chlidh,WM_LBUTTONup,0,0);
end;
procedure mnpost_click(chlidh:hwnd);
begin
  postMessage(chlidh,WM_LBUTTONDOWN ,0,0);
  postMessage(chlidh,WM_LBUTTONup,0,0);
end;
procedure mouseclick(mleft,mtop:Integer);
begin
  SetCursorPos(mleft,mtop);
  mouse_event(MOUSEEVENTF_LEFTDOWN ,0,0,0,0);
  mouse_event(MOUSEEVENTF_LEFTUP ,0,0,0,0);
end;
procedure setfocushwnd(fhwnd:hwnd);
begin
  BringWindowToTop(fhwnd);
  SetForegroundWindow(fhwnd);
  SetActiveWindow(fhwnd);
end;
procedure SendTextToEdit(EditHandle: HWND; const Text: string);
var
  I: Integer;
  Ch: Char;
begin
  // 先清空并聚焦
  winapi.Windows.SendMessage(EditHandle, WM_SETTEXT, 0, 0);
  winapi.Windows.SendMessage(EditHandle, WM_SETFOCUS, 0, 0);

  // 逐字符发送
  for I := 1 to Length(Text) do
  begin
    Ch := Text[I];
    //SendMessage(EditHandle, WM_CHAR, Ord(Ch), 0);
    //SendMessage 在模拟键盘输入时是同步阻塞的，如果目标窗口处理消息较慢或出现死锁，会导致程序假死。改用 PostMessage 可以异步发送消息，避免阻塞。
    PostMessage(EditHandle, WM_CHAR, Ord(Ch), 0);
  end;
end;
procedure mn_sendtext(chlidh:hwnd;sendtext:string);
begin
  setfocushwnd(chlidh);
  //SendMessage(chlidh,WM_SETTEXT,255,Integer(PChar(sendtext)));
  winapi.Windows.SendMessage(chlidh, WM_SETTEXT, 0, LPARAM(PChar(sendtext)));
end;
{$ENDIF}
end.
