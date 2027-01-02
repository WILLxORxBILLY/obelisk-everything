#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${OUT:?pass the output directory from verify.sh}"
export PYTHONDONTWRITEBYTECODE=1
for name in necessity rigidity exits; do
    bash go.sh "$name"
    cmp "evidence/$name.log" "$OUT/$name.log"
    cmp "evidence/$name.out" "$OUT/$name.out"
done
python3 -B invariant.py >"$OUT/invariant.log"
cmp evidence/invariant.log "$OUT/invariant.log"
head -5 "$OUT/invariant.log"
