#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

APP_NAME="docaffeinate"
APP_DIR="${APP_NAME}.app"
CONTENTS="${APP_DIR}/Contents"
MACOS_DIR="${CONTENTS}/MacOS"
RES_DIR="${CONTENTS}/Resources"
ICONSET_DIR=".build/AppIcon.iconset"
ICNS_PATH=".build/AppIcon.icns"

echo ">> building release binary"
swift build -c release

echo ">> assembling ${APP_DIR}"
rm -rf "${APP_DIR}"
mkdir -p "${MACOS_DIR}" "${RES_DIR}"
cp ".build/release/${APP_NAME}" "${MACOS_DIR}/${APP_NAME}"
cp "bundle/Info.plist" "${CONTENTS}/Info.plist"

echo ">> generating icon"
rm -rf "${ICONSET_DIR}" "${ICNS_PATH}"
swift bundle/make-icon.swift "${ICONSET_DIR}"
iconutil -c icns "${ICONSET_DIR}" -o "${ICNS_PATH}"
cp "${ICNS_PATH}" "${RES_DIR}/AppIcon.icns"

echo ">> touch bundle to refresh Launch Services cache"
touch "${APP_DIR}"

echo ""
echo "done. built: $(pwd)/${APP_DIR}"
echo "next: move to /Applications and drag to the Dock."
