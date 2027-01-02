#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONPATH=.:../force-discovery PYTHONDONTWRITEBYTECODE=1
: "${OUT:?use output directory printed by verify.sh}"
python3 -B next.py
for f in Next.obl Next.receipt.json menus.json;do cmp evidence/"$f" "$OUT/$f";done
python3 -B plot.py
cmp plate.png "$OUT/plate.png"
cmp plate.svg "$OUT/plate.svg"
echo "PASS next actions, native force controls and figures"
