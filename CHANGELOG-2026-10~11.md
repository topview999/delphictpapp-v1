# 变动总结：2026 年 10 月 21 日 — 11 月 30 日

> 依据项目工作日志（22 份，10/21–11/30）整理，按主题归并。不含 12 月的 include 拆分。

## 一、起步与架构奠基（10/21–10/22）

- **API 获取与架构决策**：从 SimNow 下载看穿式监管 Android API v6.7.13（MD5 校验通过）。确认 Android 版是 SWIG 生成的 `.aar`（Java + JNI `.so`）而非 C++ 头文件，`CThostFtdcTraderSpi` 是 director 必须 Java 侧继承 → 定下 **Java 桥接 + TTimer 文本事件轮询** 架构，不从原生线程回调 Delphi。
- **Java 桥 CtpBridge**：编写并 javac 编译通过；踩坑并修复 `UnsatisfiedLinkError`（补 `System.loadLibrary` 三件套）、`NoClassDefFoundError: kotlin/Intrinsics`（合并 kotlin-stdlib 1.6.21 进 jar）、`.so` 部署路径纠正为 `library\lib\arm64-v8a\`。
- **联调成功**：夜盘登录、查资金、查持仓全部正常；修复合约代码大小写（郑商所小写，去掉 `toUpperCase`）。
- **INI 配置 + 多前置**：Java 侧自写 INI 解析器（忽略 Section/注释、多前置 `Front1..N`、BOM/CRLF 兼容），新增 `loadIni`/`startFromIni`/`getConfig`；Delphi 登录页加配置文件/回填开关。

## 二、用户可视化界面 + 配置持久化（10/23–10/26）

- `MainFmxU.pas/.fmx`（5 个 Tab 设计器界面）接入；`listIniFiles` 扫描下拉；INI 页参数双向绑定；`InputQuery` 换异步版（Android 不弹窗）。
- **闪退排查系列**：定位到 RAD Studio 部署缓存导致（`CtpBridge_mdfront.jar` 未真正部署），确立"换 jar 必清中间目录 + 启动日志版本打点"铁律。
- **配置改存 SQLite**：`CTPConFig` 主表 + `TDMDFrontLST` 前置表；`FillIniList`/`DoSaveCfg`/`BuildLoginIni`/`DeleteLoginIni` 一套改造，密码不入库。

## 三、行情全链路 + 首次空转崩溃（10/24）

- **MdApi 接入 v2.2-md**：合并交易/行情 jar；`mdStart`/订阅退订/`MDQ|` 17 段事件；`lv11` 行情卡片布局；红涨绿跌（对比昨结）。
- **安卓静默闪崩根因**：A/B 对比锁定 `.fmx` 中 `OnClick=btn1Click` 而 `btn1Click` 在 private 区——FMX 流式加载按 published RTTI 找事件，找不到 → 安卓 `EExternalException` 静默崩。**确立规则：fmx 事件方法必须在默认(published)区，或一律代码挂接**。

## 四、Windows 版移植 + 最深的一次崩溃（11/3–11/6）

- **Windows 虚表直调（CtpWinTrader）**：伪造 SPI 对象直调 CTP DLL；修复 E2035、ErrorID=64（补 `ReqAuthenticate`）、行情 4040、`FormFactor.Width` 启动崩。
- **虚表布局自适应**：`StartTrading` 675 行 AV 根因 = 不同 DLL 版本虚表不同 → 按加载的 DLL 自动选 SMNEW/SMOLD/SENEW/SEOLD 四张布局表。
- **3~5 分钟崩溃 + 滞后**：去掉"每笔 tick 一个线程 + Synchronize"老实现。
- **IsMultiThread 根因（本项目最深的坑）**：crash 日志目标地址 -1/-8/0x10（堆被踩），栈上是 CTP 自建接收线程；全工程从未置 `System.IsMultiThread` → RTL 内存管理器跑无锁模式 → 并发堆损坏。4 处补 `IsMultiThread := True`。配套建立 uCrashGuard（VEH 第一现场 + 看门狗 + 面包屑）、map 换算 RVA 定位、调用栈回溯。

## 五、本地账本 + 双端功能对齐（11/8–11/11）

- **uCtpBook.pas 本地持仓/资金账本**；订单回报接线；行情回调去掉每 tick 线程；Delphi 12 Grid 编译错修复；`TDictionary` "Item not found" 根治（改 `AddOrSetValue`）。
- **安卓桥 v2.3-inst1 与 Windows 对齐**；补"账户资金+持仓现状"UI；桥类合并进单一 `classes.jar`。
- **CTP 查询流控**：资金+持仓连发第二笔被静默拒 → 改每秒 1 笔 + 错峰补发队列。
- **安卓行情驱动周期刷新**（11/11）：MDQ tick 驱动 5 秒一轮资金/持仓查询；修复资金格被清零（`'[ACCT] 查询结束'` 误判为数据行）、`AndroidLastPrice` 读已被清空的缓冲 → 新增持久缓存 `FLastPriceCache`。

## 六、股票行情接入（11/13、11/25）

- **Windows 端 uStockMd.pas**：直调华泰奇点 `xmdapi.dll`，伪造 SPI vtable 48 槽；修复结构体尺寸断言（MacAddress 对齐 424）、函数类型变量与 nil 比较必须 `Assigned()`、合约后缀截取 bug。
- **安卓/鸿蒙 StockMdBridge.java**（11/25）：同套行情经 Java 桥打通，`[STK]` + `MDQ|` 事件与 Windows 同格式；JNI 单元 + 双端订阅分流。

## 七、持久化与下单面板（11/17–11/20）

- **APP_PARAMS 表**（11/17）：`CFG_LAST_ID`/`MD_SUB_LIST` 两个键；upsert 先删后插；配置与订阅列表重启恢复。
- **uNumFmt 修复**（11/18）：`0.01` 丢整数位变 `.01` → IPart=0 恒写 '0'。
- **交易页下单面板**（11/19–11/20）：A/B 双组，取价/穿越判定/执行；`TOrdQuote` 统一载体，Windows/安卓三处薄封装分叉；多次踩坑（RadioButton 分组、ComboBox ItemIndex、fmx CRLF、`StyledSettings` 枚举成员、Fmx 引号逗号、手机适配）；安卓下单面板打通（11/20）；**SimNow 下单返回 1** 修复 = 补 `ExchangeID` 必填 + `ReqSettlementInfoConfirm` 结算确认。

## 八、订单表格 + 计划策略引擎（11/21–11/24）

- **订单表格**（11/21）：`TOrdRow` 模型，双端归一；`OrdUpsert`/`OrdRefreshGrid`（签名比对才重绘）/`OrdDrawCell`（买红卖绿，终态灰）；双击撤单（3 秒连点保护）；`ReqOrderAction` 虚表槽位核对。
- **计划策略引擎 OrderPlanLST**（11/21–11/24）：`TPlanRow`、计划表、启停状态列、数量列、点行回填下单面板；安卓报单号返回 + 撤单/启停手势；OnCellClick 不触发改绑 OnTap；计划操作条 + 删除计划（双端）；计划合约预存 + 行情登录后统一订阅/兜底补订；Windows 双击撤单第三版。
- **Windows Toast**（11/22）：u_ToastWin 自绘，白底黑字卡片化（投影+半透明+深描边）。

## 九、鸿蒙适配 + 流控收尾 + 知识沉淀（11/23–11/30）

- 修鸿蒙计划表点不动（11/23）。
- **Windows 持仓查询"回调不触发" = CTP 查询流控**（11/30），沿用错峰补发方案。
- **创建 delphi-ctp-dev 专家包**（11/30）：把两个多月实战坑库蒸馏为专家（CTP 协议坑/FMX 坑/排障方法论/双端架构四份 reference）。

---

**一句话主线**：10 月完成"安卓 CTP 桥 + 行情 + INI/SQLite 配置"从零到联调；11 月完成"Windows 虚表直调 + 本地账本 + 双端功能对齐 + 下单面板/订单表/计划引擎 + 股票行情"，并在这过程中亲手修掉无锁堆闪崩、安卓静默闪崩、流控静默拒绝、虚表槽位 AV、鸿蒙点击无响应等几十个真实故障。
