#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
case "${1:-}" in ''|--compact|--full);;*)exit 2;;esac
hashes=$(sha256sum Comb.obl transport.json spans.json receipts.json)
python3 -I transport.py |diff -u transport.log -
python3 -I spans.py |diff -u spans.log -
python3 -I native.py "$@" |diff -u native.log -
sha256sum -c - <<<"$hashes"
echo 'Paired 527-actor lifts, 263 read delays, 52 attainable memories and 50 native judgments passed'
