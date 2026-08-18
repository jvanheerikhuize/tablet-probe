#!/usr/bin/env bash
set -euo pipefail

if ! command -v adb >/dev/null 2>&1; then
  echo "adb not found on PATH" >&2
  exit 1
fi

if ! adb get-state >/dev/null 2>&1; then
  echo "No device found. Run 'adb devices' and check USB debugging is enabled." >&2
  exit 1
fi

echo "== Identity =="
adb shell getprop ro.product.manufacturer
adb shell getprop ro.product.model
adb shell getprop ro.build.version.release
adb shell getprop ro.build.version.sdk
adb shell getprop ro.build.fingerprint

echo
echo "== Battery =="
adb shell dumpsys battery

echo
echo "== Storage =="
adb shell df /data /sdcard 2>/dev/null || adb shell df
