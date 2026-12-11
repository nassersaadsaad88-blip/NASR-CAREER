#!/usr/bin/env bash
set -euo pipefail
command -v node >/dev/null || { echo "Install Node.js LTS"; exit 1; }
command -v npm >/dev/null || { echo "Install npm"; exit 1; }
npm install
if [ ! -d android ]; then npx cap add android; fi
npx cap sync android
cd android
./gradlew assembleDebug
echo "APK: android/app/build/outputs/apk/debug/app-debug.apk"
