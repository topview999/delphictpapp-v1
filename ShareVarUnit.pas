unit ShareVarUnit;

interface
uses
  {$IFDEF MSWINDOWS}
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,system.Math,StrUtils, FireDAC.VCLUI.Wait,
  {$ENDIF}
  FireDAC.Comp.Client, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteWrapper,FireDAC.Stan.Def,FireDAC.Stan.Async,
  FireDAC.DApt, FireDAC.Phys.SQLiteWrapper.Stat,
  FireDAC.UI.Intf, FireDAC.Stan.Intf, FireDAC.Comp.UI,
  FireDAC.Stan.ExprFuncs, FireDAC.Phys.SQLiteDef, FireDAC.Phys ;
const
  DBKeyConStr = 'CTP_Xin_Le_!^*_168';
  OrderPassConStr = 'CtpApi_168';
  clrrten= Char(13); // Char(10)+
  constcfginfo = '[config]'+ clrrten +
                  'FrontAddr=tcp://&&&&&&:@@@@@'+ clrrten +
                  'FrontAddrBak=tcp://&&&&&&:@@@@@'+ clrrten +
                  'FrontMdAddr=tcp://&&&&&&:@@@@@'+ clrrten +
                  'FrontMdAddrBak=tcp://&&&&&&:@@@@@'+ clrrten +
                  'BrokerID=&&&&&&'+ clrrten +
                  'UserID=&&&&&&'+ clrrten +
                  'Password=&&&&&&'+ clrrten +
                  'InvestorID=&&&&&&'+  clrrten +
                  'UserProductInfo=&&&&&& '+ clrrten +
                  'AuthCode=&&&&&& '+ clrrten +
                  'AppID=&&&&&&'+ clrrten +
                  'InstrumentID=IF2110';
  ConFigFileName = 'config.ini';
  新建条件单按钮索引 = 0 ;

  科创50期权合约代码文本框索引 = 0 ;

  期权标的下拉框索引 = 1 ;
  期权最新价下拉框索引 = 2 ;
  大于小于下拉框索引 = 3 ;

  条件标的价格文本框索引 = 2 ;
  N个价位下单文本框索引 = 6 ;
  时间间隔文本框索引 = 7 ;
  重复次数文本框索引 = 8 ;

  买入按钮索引= 0 ;
  卖出按钮索引= 1 ;
  开仓按钮索引= 2 ;
  平仓按钮索引= 3 ;

  自动追价按钮索引 = 5 ;
  未完成追价按钮索引 = 6 ;


  确定按钮索引 = 60 ;
  平仓索引 = 3 ; //在下拉框中的索引位置

  CellDbClickMaxTick = 750 ;//双击最大时间间隔毫秒数
  ScreenWidthW = 720 ;//宽屏宽度
  MaxLengthWordWrap = 10 ;//超长合约名称处理
  MaxLengthParts = 17 ;//合约行情字段最大数量


  type TQQSetIni = record
    sname:string;
    isbuy,isopen:Integer ;
    BaseJgint :double ; //= 0.1 ;
    OpenJgint :double ; //= 0.1 ;
    priceunit : Double; //= 1000 ;  //合约乘数
    priceunit2 : Integer; //= 50 ;   //价格梯度
    zyzxdou3 : Double; // = 0.015 ; //上档加差值
    zyzxdou : Double; // = 0.005 ;  //  止赢加差值
    zyzxdou2 : Double; // = 0.006 ;  //  止损减差值
  end;

  type 控件索引 = record
    vi:Integer;
  end;
  type TMarkDataGrd = record
    MyBidPrice1: Double;
    MyBidVolume1: Integer;
    myLastPrice: Double;
    myVolume: Integer ;
    MyAskPrice1: Double;
    MyAskVolume1: Integer;
    MyBidPrice5: Double;
    MyBidVolume5: Integer;
    MyAskPrice5: Double;
    MyAskVolume5: Integer;
    MyYDClosePrice: Double ;
    MyInstrumentID ,
    MyInstrumentName, MyUpdateTime,MyActionDay:String ;
    InstrumentID:string
end;
  type THYPrice = record
    vi:Integer;
    BaseJgint:Double;
    BasePrice:Double ;//基准价格
    UpdateTime: WideString;
    LastPrice,BidPrice1,AskPrice1: Double;
    upprice,downprice:Double ;//上限价格 下限价格
  end;
type TloginInfo =record
  DEF_FRONT      : string ;//   'tcp://<交易前置地址>:41305';
  DEF_MD         : string ;//   'tcp://<行情前置地址>:41313';
  DEF_BROKER     : string ;//   '<经纪商代码>';
  DEF_USER       : string ;//   '<资金账号>';
  DEF_PASSWORD   : string ;//   '<交易密码>';
  DEF_INVESTOR   : string ;//   '<投资者账号>';
  DEF_PRODUCT    : string ;//   '<客户端产品信息>';
  DEF_APPID      : string ;//   '<AppID>';
  DEF_AUTHCODE   : string ;//   '<授权码>';
end;
TIntegerArray = array of Integer;
TMyMarkDataGrd = array of TMarkDataGrd ;

var
  newcreatbuttonarrayint:TIntegerArray ;
  editarrayint:TIntegerArray ;
  Comboboxarrayint:TIntegerArray ;
  Buttonarrayint:TIntegerArray ;
  Radioarrayint:TIntegerArray ;
  MyMarkDataGrd : TMyMarkDataGrd ;
  MyHYPrice : THYPrice;
  科创50ETF代码 :string = '588000';
  TjSetWinHwnd :Integer = 0; //条件单设置窗口句柄

  MyQQSetIni : TQQSetIni ;
  backi:Integer =0 ;
  dbFileName :string ;
  HYLstFileName :string ;
  Refedtins,nowedtinst:string;
  LvItemBeDeleteIndex:Integer = -1 ;

implementation

end.
