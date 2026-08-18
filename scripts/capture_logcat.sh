#!/usr/bin/env bash
set -euo pipefail

if ! command -v adb >/dev/null 2>&1; then
  echo "adb not found on PATH" >&2
  exit 1
fi

mkdir -p logs
outfile="logs/$(date +%Y%m%d-%H%M%S).log"

adb logcat -c
echo "Streaming logcat to $outfile (Ctrl-C to stop)"
adb logcat | tee "$outfile"
