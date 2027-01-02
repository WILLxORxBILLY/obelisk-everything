#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export GIT_NO_LAZY_FETCH=1
python3 -B check.py | diff -u check.log -
