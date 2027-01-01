#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
before=$(sha256sum sweep.json)
python3 -I growth.py |diff -u growth.log -
echo "$before" |sha256sum -c -
if [[ "${1:-}" == --full ]];then
  while read -r ref digest;do
      git show "$ref" |sha256sum |grep -q "^$digest "
  done <pins.txt
fi
