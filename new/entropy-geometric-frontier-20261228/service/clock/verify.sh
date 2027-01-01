#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
t=$(mktemp -d)
trap 'unlink "$t/clock.json"; unlink "$t/clock.log"; rmdir "$t"' EXIT
python3 -I clock.py "$t/clock.json" >"$t/clock.log"
cmp "$t/clock.json" clock.json
cmp "$t/clock.log" clock.log
if [[ "${1:-}" == --full ]]; then
    while read -r ref digest; do
      git show "$ref" |sha256sum |grep -q "^$digest "
    done < pins.txt
fi
echo 'Terminal tariffs and temporal pulse bounds replayed'
