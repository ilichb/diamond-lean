#!/usr/bin/env bash
set -euo pipefail
lake build
if grep -RIn --include='*.lean' --exclude-dir=.lake --exclude-dir=lake-packages '\bsorry\b' Diamond; then
  echo "FAIL: sorry found" >&2
  exit 1
fi
echo "OK: lake build clean; no sorry"
