#!/usr/bin/env bash
set -e
[ -d android ] || npx cap add android
npx cap sync android
cp -r assets/icons/mipmap-* android/app/src/main/res/
printf '<?xml version="1.0" encoding="utf-8"?><resources><color name="ic_launcher_background">#0B3D2E</color></resources>' > android/app/src/main/res/values/ic_launcher_background.xml
sed -i 's/versionCode 1$/versionCode 1/; s/versionName "1.0"/versionName "1.0.0"/' android/app/build.gradle
S=android/app/src/main/res/values/strings.xml
sed -i 's#<string name="app_name">[^<]*</string>#<string name="app_name">كورة لايف</string>#; s#<string name="title_activity_main">[^<]*</string>#<string name="title_activity_main">كورة لايف</string>#' $S
