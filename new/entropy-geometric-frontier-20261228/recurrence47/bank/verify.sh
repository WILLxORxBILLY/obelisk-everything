#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
hash=$(sha256sum bank.json)
python3 -I bank.py | diff -u bank.log -
sha256sum -c - <<<"$hash"
