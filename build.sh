#!/bin/bash
set -e
SDK=${ANDROID_SDK:-$HOME/Android/Sdk}
BT=$SDK/build-tools/34.0.0
JAR=$SDK/platforms/android-34/android.jar
ROOT=$(cd "$(dirname "$0")" && pwd)
P=$ROOT/app
mkdir -p $P/build/classes $P/build/dex
cd $P
$BT/aapt2 compile --dir res -o build/res.zip
$BT/aapt2 link -o build/unsigned.apk -I $JAR --manifest AndroidManifest.xml -A assets build/res.zip --min-sdk-version 24 --target-sdk-version 34
javac -source 8 -target 8 -cp $JAR -d build/classes src/com/nafi/fooddelivery/MainActivity.java
$BT/d8 --lib $JAR --min-api 24 --output build/dex build/classes/com/nafi/fooddelivery/*.class
cd build && zip -q unsigned.apk -j dex/classes.dex && cd ..
$BT/zipalign -f 4 build/unsigned.apk build/aligned.apk
if [ ! -f $ROOT/debug.keystore ]; then
  keytool -genkeypair -keystore $ROOT/debug.keystore -storepass android -keypass android -alias androiddebugkey -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=Food Delivery Made by Nafi, O=Nafi, C=BD"
fi
$BT/apksigner sign --ks $ROOT/debug.keystore --ks-pass pass:android --key-pass pass:android --out $ROOT/FoodDeliveryMadeByNafi.apk build/aligned.apk
echo BUILD_OK
