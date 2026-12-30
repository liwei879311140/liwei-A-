#!/usr/bin/env bash
# 本机已装 JDK17 + Android SDK(平台37/构建工具36) + Gradle 9.6.0 时，一键产出 APK
set -euo pipefail
cd "$(dirname "$0")"

if command -v gradle >/dev/null 2>&1; then
  gradle assembleDebug --no-daemon
elif [ -f gradle/wrapper/gradle-wrapper.jar ]; then
  ./gradlew assembleDebug --no-daemon
else
  echo "未检测到 Gradle：请用 Android Studio 打开本目录，或按 README 用 GitHub Actions 云编译。"
  exit 1
fi

APK="app/build/outputs/apk/debug/app-debug.apk"
cp "$APK" "漫剧提示词.apk"
echo "已生成可直接安装的：漫剧提示词.apk"
