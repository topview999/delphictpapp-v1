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
  System.SysUtils, System.Classes,fmx.Edit,fmx.Memo,fmx.StdCtrls,CtpWinApi,uStockMd,ShareVarUnit,MyShareProcedure;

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
    MyTpData: TThostFtdcDepthMarketDataField;
    {$IFDEF MSWINDOWS}
    MyTSpData: TTORATstpMarketDataField;
    {$ENDIF}
    myflag:Integer;
    mymmo1:tmemo;
    myedtbase,myedtup1,myedtup2,myedtdown1,myedtdown2:fmx.Edit.TEdit;
    mylbledtLast,mylbledtAsk1,mylbledtBid1,mylbledttime:fmx.Edit.TEdit;
    mygrpup1,mygrpup2,mygrpdown1,mygrpdown2:TGroupBox;
    rb1,rb2,rb11,rb21:TRadioButton;
    procedure DoReciverMsg;
    procedure DoLogMemo;
    procedure UpUI;
  protected
    procedure Execute; override;
  public
    constructor Create(const Parts: TArray<string>; AOnReciverMsg: TProc<TArray<string>>; AOnLogMemo: TProc<string>;flag:Integer); overload; //0
      constructor Create(pData: PThostFtdcDepthMarketDataField;flag:Integer); overload; //1
    {$IFDEF MSWINDOWS}
    constructor Create(pData: PTORATstpMarketDataField;vmmo1:tmemo;vedtbase,vedtup1,vedtup2,vedtdown1,vedtdown2,
                        vlbledtLast,vlbledtAsk1,vlbledtBid1,vlbledttime:fmx.Edit.TEdit;
                                    vgrpup1,vgrpup2,vgrpdown1,vgrpdown2:TGroupBox;
                                    vrb1,vrb2,vrb11,vrb21:TRadioButton;flag:Integer); overload; //2
    {$ENDIF}
      
  end;

implementation
uses MainFmxU ;
{$IFDEF MSWINDOWS}

constructor TTGetMDMsgThread.Create(pData: PTORATstpMarketDataField;vmmo1:tmemo;vedtbase,vedtup1,vedtup2,vedtdown1,vedtdown2,
                                    vlbledtLast,vlbledtAsk1,vlbledtBid1,vlbledttime:fmx.Edit.TEdit;
                                    vgrpup1,vgrpup2,vgrpdown1,vgrpdown2:TGroupBox;
                                    vrb1,vrb2,vrb11,vrb21:TRadioButton;flag:Integer); //flag = 2
begin
  inherited Create(False);
  FreeOnTerminate := True;

  // 先备好数据, 再放线程跑
  Move(pData^,MyTSpData,SizeOf(TTORATstpMarketDataField));
  myflag := flag ;

  mymmo1:=vmmo1;
  myedtbase:=vedtbase;
  myedtup1:=vedtup1;
  myedtup2:=vedtup2;
  myedtdown1:=vedtdown1;
  myedtdown2:=vedtdown2;
  mylbledtLast:=vlbledtLast;
  mylbledtAsk1:=vlbledtAsk1;
  mylbledtBid1:=vlbledtBid1;
  mylbledttime:=vlbledttime;
  mygrpup1:=vgrpup1;
  mygrpup2:=vgrpup2;
  mygrpdown1:=vgrpdown1;
  mygrpdown2:=vgrpdown2;
  rb1 := vrb1 ;
  rb2 := vrb2 ;
  rb11:= vrb11 ;
  rb21:= vrb21 ;
end;
{$ENDIF}


constructor TTGetMDMsgThread.Create(pData: PThostFtdcDepthMarketDataField;flag:Integer);  //flag = 1
begin
  // 先备好数据, 再放线程跑
  inherited Create(False);
  Move(pData^,MyTpData,SizeOf(TThostFtdcDepthMarketDataField));
  myflag := flag ;
  FreeOnTerminate := True;

end;
constructor TTGetMDMsgThread.Create(const Parts: TArray<string>;
  AOnReciverMsg: TProc<TArray<string>>; AOnLogMemo: TProc<string>;flag:Integer);  //flag = 0
begin
  inherited Create(False);
  // 先备好数据, 再放线程跑
  FParts := Copy(Parts);
  FOnReciverMsg := AOnReciverMsg;
  FOnLogMemo := AOnLogMemo;
  myflag := flag ;
  FreeOnTerminate := True;

end;
procedure TTGetMDMsgThread.UpUI;
begin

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
  System.TMonitor.Enter(Self); // 这里可以在安卓下用。使用任意对象作为锁，这里使用线程自身
  //mymmo1.Lines.Add(Format('%s %s',[MyTSpData.UpdateTime,MyTSpData.SecurityID])) ;
  try
    case myflag of

      2:    //股票行情接收回调时
        begin
          {$IFDEF MSWINDOWS}
          //if Assigned(MyTSpData^) then Exit;   //只是股票行情回调接收
          if Pos(科创50ETF代码,MyTSpData.SecurityID)>=1 then  //是科创50ETF 588000 时
            begin
              try
                MyHYPrice.LastPrice:= MyTSpData.LastPrice ;
                MyHYPrice.BidPrice1:= MyTSpData.BidPrice1 ;
                MyHYPrice.AskPrice1:= MyTSpData.AskPrice1 ;

                var vupjg,vdownjg:double ;

                var vjgint :=  Trunc(MyTSpData.LastPrice*MyQQSetIni.priceunit) div MyQQSetIni.priceunit2;  //1.365 *1000 div 50 ===》27

                vupjg := (vjgint +1)* MyQQSetIni.priceunit2/MyQQSetIni.priceunit; //28*50=1400/1000
                vdownjg := vjgint * MyQQSetIni.priceunit2/MyQQSetIni.priceunit;  //27*50 = 1350/1000
                var vbasejg:double ;
                if abs(MyHYPrice.LastPrice-vupjg)<abs(MyHYPrice.LastPrice-vdownjg) then  // 1.365 时为 1.350 ； 1.385时 为1.400
                  vbasejg := vupjg
                else
                  vbasejg := vdownjg ;

                if vbasejg<>MyHYPrice.BasePrice then
                  begin
                    MyHYPrice.BasePrice := vbasejg;

                    MyHYPrice.upprice :=  MyHYPrice.BasePrice + MyQQSetIni.BaseJgint; //1.450   1.500
                    MyHYPrice.downprice := MyHYPrice.BasePrice - MyQQSetIni.BaseJgint; // 1.250 1.300

                    myedtBase.Text := format('%.3f',[MyHYPrice.BasePrice]);

                    //if rb1.IsChecked and rb21.IsChecked and  not rb11.IsChecked and not rb2.IsChecked then //买平
                      begin
                        myedtup1.Text := format('%.3f',[MyHYPrice.upprice - MyQQSetIni.zyzxdou]);
                        myedtup2.Text := format('%.3f',[MyHYPrice.upprice + MyQQSetIni.zyzxdou2]);

                        myedtdown1.Text := format('%.3f',[MyHYPrice.downprice - MyQQSetIni.zyzxdou2]);
                        myedtdown2.Text := format('%.3f',[MyHYPrice.downprice + MyQQSetIni.zyzxdou]);
                                                //科创50购1400       止赢
                        mygrpup1.Text := Format('科创50沽%.0f       止赢',
                                                [(MyHYPrice.BasePrice + MyQQSetIni.OpenJgint)*MyQQSetIni.priceunit]);
                        mygrpup2.Text := Format('科创50购%.0f       止损',
                                                [(MyHYPrice.BasePrice + MyQQSetIni.OpenJgint)*MyQQSetIni.priceunit]);

                        mygrpdown1.Text := Format('科创50沽%.0f       止损',
                                                [(MyHYPrice.BasePrice - MyQQSetIni.OpenJgint)*MyQQSetIni.priceunit]);
                        mygrpdown2.Text := Format('科创50购%.0f       止赢',
                                                [(MyHYPrice.BasePrice - MyQQSetIni.OpenJgint)*MyQQSetIni.priceunit]);
                      end;
                    {if rb2.IsChecked and rb21.IsChecked and not rb1.IsChecked and not rb11.IsChecked then //卖平
                      begin
                        myedtup1.Text := format('%.3f',[MyHYPrice.upprice + MyQQSetIni.zyzxdou3]);
                        myedtup2.Text := format('%.3f',[MyHYPrice.upprice + MyQQSetIni.zyzxdou3]);

                        myedtdown1.Text := format('%.3f',[MyHYPrice.downprice - MyQQSetIni.zyzxdou3]);
                        myedtdown2.Text := format('%.3f',[MyHYPrice.downprice - MyQQSetIni.zyzxdou3]);
                                                //科创50购1400       止赢
                        mygrpup1.Text := Format('科创50沽%.0f       止赢',
                                                [(MyHYPrice.BasePrice + MyQQSetIni.OpenJgint)*MyQQSetIni.priceunit]);
                        mygrpup2.Text := Format('科创50购%.0f       止损',
                                                [(MyHYPrice.BasePrice + MyQQSetIni.OpenJgint)*MyQQSetIni.priceunit]);

                        mygrpdown1.Text := Format('科创50沽%.0f       止损',
                                                [(MyHYPrice.BasePrice - MyQQSetIni.OpenJgint)*MyQQSetIni.priceunit]);
                        mygrpdown2.Text := Format('科创50购%.0f       止赢',
                                                [(MyHYPrice.BasePrice - MyQQSetIni.OpenJgint)*MyQQSetIni.priceunit]);
                      end;
                    }
                    mymmo1.Lines.Add(Format('BasePrice:%.4f upprice:%.4f downprice:%.4f',
                                        [MyHYPrice.BasePrice,MyHYPrice.upprice,MyHYPrice.downprice])) ;

                  end;



                mylbledtLast.Text := format('%.3f',[MyTSpData.LastPrice]);
                mylbledtAsk1.Text := format('%.3f',[MyTSpData.AskPrice1]);
                mylbledtBid1.Text := format('%.3f',[MyTSpData.BidPrice1]);
                mylbledttime.Text := format('%s',[MyStkCStr(MyTSpData.UpdateTime,SizeOf(MyTSpData.UpdateTime))]);


              except
                on e:Exception do mymmo1.lines.Add(Format('行情推送计算出错:%s',[e.Message]));
              end;
            end;
          //AddLog(mymmo1,format('TTGetMDMsgThread Synchronize 刷新股票科创价格完成！',[]),true);
          TThread.Queue(nil,   // 使用Queue更新UI（不会阻塞）
            procedure
            begin
              UpUI;
            end);
          {$ENDIF}
        end;
    end;


    // 一次性任务, 执行完就退出; Synchronize 在非主线程上才真正切回主线程
    //if not Terminated then Synchronize(DoReciverMsg);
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
  System.TMonitor.Exit(Self); // 这里可以在安卓下用。使用任意对象作为锁，这里使用线程自身
end;

end.
