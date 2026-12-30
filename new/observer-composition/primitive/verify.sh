#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${B:?Set B to the absolute path of the interpreter built by ../build-native.sh}"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
python3 --version
lean --version
g++ --version | head -1
if grep -nE '\b(sorry|admit|axiom|native_decide)\b' ./*.lean; then exit 1; fi
mkdir -p evidence
lean -j2 -DwarningAsError=true Cuts.lean | tee evidence/cuts.log
lean -j2 -DwarningAsError=true Joint.lean | tee evidence/joint.log
if grep -q sorryAx evidence/{joint,cuts}.log; then exit 1; fi
python3 - <<'PY' | tee evidence/tables.csv
from tempfile import TemporaryDirectory
from subprocess import run
with TemporaryDirectory() as tmp:
    exe = tmp+'/audit'
    run(['g++','-std=c++17','-O3','-Wall','-Wextra','-Werror','audit.cpp','-o',exe],check=True)
    run([exe],check=True)
PY
python3 complete.py | tee evidence/complete.log
python3 ../boundary/native.py Local.obl Closed.obl | tee evidence/native.log
python3 render.py | tee evidence/browser.log
