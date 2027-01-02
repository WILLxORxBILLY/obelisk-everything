#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -IB pack.py |diff -u pack.log -
python3 -IB test.py |diff -u sieve.log -
python3 -IB all.py |diff -u pairs.log -
echo 'PASS local 65535-subset counting proof, exact small decision, both diagonal axes and 24003 decoder-mask cases'
