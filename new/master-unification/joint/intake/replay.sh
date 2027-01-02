#!/usr/bin/env bash
set -euo pipefail
if [[ $# -gt 0 ]]; then reader=$(realpath "$1"); fi
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 GIT_NO_LAZY_FETCH=1 GIT_NO_REPLACE_OBJECTS=1
python3 -B check.py | diff check.log -
echo 'PASS 99 opening references, 19 new commits, 18 pinned passages'
if [[ $# -gt 0 ]]; then
  python3 -B native.py "$reader" | diff native.log -
  echo 'PASS 66 native judgments twice per polarity including C76, 990 couplings and 72 mixed recoder prices'
  lean -DwarningAsError=true Four.lean | diff lean.log -
  echo 'PASS four Lean components of the joint record estimate'
fi
