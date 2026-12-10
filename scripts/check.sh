#!/usr/bin/env bash
set -euo pipefail
lake build

if grep -RIn --include='*.lean' --exclude-dir=.lake --exclude-dir=lake-packages '\bsorry\b' Diamond; then
  echo "FAIL: sorry found" >&2
  exit 1
fi

AXIOMS_LOG="$(mktemp)"
trap 'rm -f "$AXIOMS_LOG"' EXIT
lake env lean scripts/Axioms.lean > "$AXIOMS_LOG"

if grep -q 'sorryAx' "$AXIOMS_LOG"; then
  echo "FAIL: sorryAx in theorem dependencies" >&2
  cat "$AXIOMS_LOG" >&2
  exit 1
fi

if grep -E 'depends on axioms:' "$AXIOMS_LOG" | grep -vE '\[propext, Classical\.choice, Quot\.sound\]'; then
  echo "FAIL: unexpected axiom outside propext/Classical.choice/Quot.sound" >&2
  cat "$AXIOMS_LOG" >&2
  exit 1
fi

echo "OK: lake build clean; no sorry; axioms restricted to propext/Classical.choice/Quot.sound"
