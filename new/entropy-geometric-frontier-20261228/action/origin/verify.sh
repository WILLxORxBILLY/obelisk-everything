#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -I origin.py | diff -u origin.log -
echo 'Profile counts and return series passed'
