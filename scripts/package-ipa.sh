#!/usr/bin/env bash
# 把 xcodebuild 產出的 .app 包成未簽名 IPA（Payload/FlightPlanner.app 的 zip）。
# AltStore 安裝時會用使用者自己的 Apple ID 重新簽名，所以這裡刻意不簽名。
set -euo pipefail

APP_PATH="build/DerivedData/Build/Products/Release-iphoneos/FlightPlanner.app"
OUT_DIR="build"
IPA_PATH="${OUT_DIR}/FlightPlanner-unsigned.ipa"

if [ ! -d "$APP_PATH" ]; then
  echo "找不到 $APP_PATH，先確認 xcodebuild 是否成功" >&2
  exit 1
fi

rm -rf "${OUT_DIR}/Payload" "$IPA_PATH"
mkdir -p "${OUT_DIR}/Payload"
cp -R "$APP_PATH" "${OUT_DIR}/Payload/"
(cd "$OUT_DIR" && zip -qr "FlightPlanner-unsigned.ipa" Payload)
rm -rf "${OUT_DIR}/Payload"

echo "完成：$IPA_PATH"
ls -lh "$IPA_PATH"
