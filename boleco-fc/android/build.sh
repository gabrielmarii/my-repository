#!/bin/bash
# Gera o APK do Boleco FC.
# Uso: ./build.sh [caminho/do/jogo.html]   (padrão: ../index.html, o jogo deste repositório)
#
# A chave de assinatura NÃO fica no repositório. Informe por variáveis de ambiente:
#   BOLECO_KEYSTORE           caminho do arquivo boleco.keystore (padrão: ./boleco.keystore)
#   BOLECO_KEYSTORE_PASSWORD  senha da keystore e da chave
# Sem a chave certa, o Android não aceita o APK como atualização (e o save se perde).
set -e
[ -n "$1" ] && HTML=$(realpath "$1")
cd "$(dirname "$0")"
SDK=/usr/lib/android-sdk
BT=$(ls -d $SDK/build-tools/* | tail -1)
JAR=$SDK/platforms/android-23/android.jar
HTML=${HTML:-$(realpath ../index.html)}
KS=${BOLECO_KEYSTORE:-boleco.keystore}
if [ ! -f "$KS" ] || [ -z "$BOLECO_KEYSTORE_PASSWORD" ]; then
  echo "ERRO: falta a chave de assinatura (BOLECO_KEYSTORE e BOLECO_KEYSTORE_PASSWORD). Veja o README." >&2
  exit 1
fi
rm -rf build && mkdir -p build/gen build/obj build/dex
python3 tools/prep_html.py "$HTML" assets/index.html
$BT/aapt package -f -m -J build/gen -M AndroidManifest.xml -S res -I $JAR
javac --release 8 -nowarn -Xlint:-options -d build/obj -classpath $JAR -sourcepath "src:build/gen" src/com/boleco/fc/*.java build/gen/com/boleco/fc/R.java
$BT/dx --dex --output=build/dex/classes.dex build/obj
$BT/aapt package -f -M AndroidManifest.xml -S res -A assets -I $JAR -F build/unsigned.apk -0 woff2
(cd build/dex && $BT/aapt add ../unsigned.apk classes.dex >/dev/null)
$BT/zipalign -f -p 4 build/unsigned.apk build/aligned.apk
$BT/apksigner sign --ks "$KS" --ks-pass env:BOLECO_KEYSTORE_PASSWORD --key-pass env:BOLECO_KEYSTORE_PASSWORD --out build/BolecoFC.apk build/aligned.apk
$BT/apksigner verify -v build/BolecoFC.apk | head -5
ls -la build/BolecoFC.apk
