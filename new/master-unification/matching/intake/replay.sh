#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export GIT_NO_LAZY_FETCH=1 GIT_NO_REPLACE_OBJECTS=1
python3 -B check.py | diff -u check.log -
python3 -B examples.py | diff -u examples.log -
