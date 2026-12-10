#!/usr/bin/env bash
set -euo pipefail
lake build

if grep -RIn --include='*.lean' --exclude-dir=.lake --exclude-dir=lake-packages '\bsorry\b' Diamond; then
  echo "FAIL: sorry found" >&2
  exit 1
fi

THEOREMS="$(grep -rhoE '^(public )?theorem [A-Za-z0-9_.]+' Diamond/*.lean | sed -E 's/^(public )?theorem //' | sort -u)"
COUNT="$(printf '%s\n' "$THEOREMS" | sed '/^$/d' | wc -l)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
{
  echo 'import Diamond'
  for t in $THEOREMS; do echo "#print axioms Diamond.$t"; done
} > "$TMP/Axioms.lean"
lake env lean "$TMP/Axioms.lean" > "$TMP/axioms.out"

for t in $THEOREMS; do
  if ! grep -q "'Diamond.$t'" "$TMP/axioms.out"; then
    echo "FAIL: no #print axioms output for Diamond.$t" >&2
    cat "$TMP/axioms.out" >&2
    exit 1
  fi
done

if grep -q 'sorryAx\|Lean.ofReduceBool\|implemented_by' "$TMP/axioms.out"; then
  echo "FAIL: forbidden axiom in theorem dependencies" >&2
  cat "$TMP/axioms.out" >&2
  exit 1
fi

if grep -E 'depends on axioms:' "$TMP/axioms.out" | grep -vE '\[((propext|Classical\.choice|Quot\.sound)(, )?)+\]'; then
  echo "FAIL: unexpected axiom outside propext/Classical.choice/Quot.sound" >&2
  cat "$TMP/axioms.out" >&2
  exit 1
fi

echo "OK: lake build clean; no sorry; $COUNT theorems checked; allowed axioms only"
