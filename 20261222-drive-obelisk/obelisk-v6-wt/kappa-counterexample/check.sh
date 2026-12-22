#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for src in audit device certify consistency copies full; do
  python3 -B -W error "$src.py" > "$tmp/$src.log"
  diff -u "$src.log" "$tmp/$src.log"
  cat "$tmp/$src.log"
done
if [[ "${1:-}" == --prior ]]; then
  bash previous/check.sh
  bash previous/earlier/check.sh --portable
fi
echo "PASS"
