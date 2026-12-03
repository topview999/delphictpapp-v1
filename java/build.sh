#!/bin/bash  注意注意注意：目录中不能有中文！！！
# 编译 Delphi 桥接用的 CtpBridge.jar(含 CtpBridge + StockMdBridge + TORA javaxmdapi 的 Java 类)
# 依赖: JDK 17 (javac/jar) + CTP SDK 的 classes.jar + kotlin-stdlib + TORA javaxmdapi.jar
set -e
cd "$(dirname "$0")"
JDK="${JDK:-/c/Users/Administrator/WorkBuddy/2026-10-21-15-09-22/tools/jdk/jdk-17.0.20.1+1}"
SDK_JAR="${SDK_JAR:-../../simnow/aar/classes_full.jar}"
# 股票/指数行情(华泰奇点 TORA TSTP)的 SWIG Java 类: 只提供编译期符号, 本 jar 里会一并合并进去,
# 这样 dproj 仍然只需 libs\classes.jar 一条 JavaReference。原生库 libjavaxmdapi.so 单独部署。
TORA_JAR="${TORA_JAR:-../../StockApi/Java_API/javaxmdapi.jar}"
# CTP 的看穿式"信息采集模块"(com/sfit/ctp/info/*) 是 Kotlin 写的, 需要 kotlin-stdlib。
# 直接合并进本 jar, 这样 Delphi 侧只需部署一个 CtpBridge.jar, 不必再加第三个 jar。
# 1.6.21 仍保留 SDK 用到的那两个老 API(checkParameterIsNotNull / checkExpressionValueIsNotNull),
# 且字节码是 major 50(Java 6), d8 无需脱糖。
KLIB="${KLIB:-../../tools/klib/kotlin-stdlib-1.6.21.jar}"

rm -rf out stubout CtpBridge.jar
mkdir -p out stubout

# 1) 编译期占位类(不打进 jar)
"$JDK/bin/javac" -encoding UTF-8 -source 8 -target 8 -nowarn \
  -d stubout stub/android/content/Context.java

# 2) 编译桥接层(CtpBridge 交易/期货行情 + StockMdBridge 股票行情)
"$JDK/bin/javac" -encoding UTF-8 -source 8 -target 8 -nowarn \
  -d out -cp "$SDK_JAR;$TORA_JAR;stubout" -sourcepath src \
  src/com/dctp/bridge/CtpBridge.java src/com/dctp/bridge/StockMdBridge.java

# 2b) 把 TORA 的 SWIG 类(com/tora/xmdapi/*) 合并进来: 运行期不再需要单独的 javaxmdapi.jar。
#     原生库仍必须是 APK 里的 lib/arm64-v8a/libjavaxmdapi.so, 两者缺一不可。
unzip -o -q "$TORA_JAR" -d out
rm -rf out/META-INF

# 3) 合并 kotlin-stdlib(排除 META-INF, 避免与 MANIFEST 冲突)
#    kotlin-stdlib 是 multi-release jar, 自带 META-INF/versions/9/module-info.class,
#    d8 对 module-info 不友好, 必须清掉。
unzip -o -q "$KLIB" -d out
rm -rf out/META-INF

# 4) 打包(com/dctp + com/tora + kotlin)
"$JDK/bin/jar" cf CtpBridge.jar -C out .
echo "OK: $(pwd)/CtpBridge.jar"
"$JDK/bin/jar" tf CtpBridge.jar | grep -c "\.class$" > /tmp/ctpcls.txt || true
echo "classes: $(cat /tmp/ctpcls.txt)"
"$JDK/bin/jar" tf CtpBridge.jar | grep -E "^com/dctp|^com/tora|^kotlin/jvm/internal/Intrinsics" | head -10

# 5) 合并进部署 jar libs/classes.jar(CTP SDK + 桥 + kotlin 的单一 jar)。
#    dproj 里只有 libs\classes.jar 这一条 JavaReference, IDE 打包 APK 用它。
#    忘了这步 = APK 里还是旧桥 = 启动日志还是老版本号, 千万别省。
DEPLOY_JAR="${DEPLOY_JAR:-../libs/classes.jar}"
if [ -f "$DEPLOY_JAR" ]; then
  # 先算出目标 jar 的绝对路径: 下面要在 mergeout 子目录里调 jar uf, 相对路径会失效
  DEPLOY_ABS="$(cd "$(dirname "$DEPLOY_JAR")" && pwd)/$(basename "$DEPLOY_JAR")"
  rm -rf mergeout
  mkdir -p mergeout
  unzip -o -q CtpBridge.jar -d mergeout -x "META-INF/*"
  (cd mergeout && "$JDK/bin/jar" uf "$DEPLOY_ABS" com kotlin)
  rm -rf mergeout
  echo "OK: 已合并进 $DEPLOY_ABS"
  unzip -l "$DEPLOY_JAR" | grep -E "dctp/bridge/(CtpBridge|StockMdBridge)\.class|tora/xmdapi/CTORATstpXMdApi\.class"
else
  echo "警告: $DEPLOY_JAR 不存在, 跳过合并 —— 记得手动更新部署 jar!"
fi
