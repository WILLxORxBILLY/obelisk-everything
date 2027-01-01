#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
test -x "${B:?Set B to the obelisk-lang executable}"
sha256sum --check --quiet pins.sha256
if [[ ${CHECK_REFS:-0} == 1 ]];then
  for f in data.json 6/Return6.obl 8/Return8.obl; do
    git show "4ffec601215d79d32e91393a13a71b52cb56604c:new/paper-frontier/15/$f" | cmp - "pins/${f##*/}"
  done
fi
unset PYTHONOPTIMIZE
python3 -B experiment.py
