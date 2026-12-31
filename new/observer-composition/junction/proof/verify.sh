#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
if grep -nE '\b(sorry|admit|axiom|native_decide)\b' ./*.lean; then exit 1; fi
python3 -B - <<'PY'
import os
import subprocess as sp
from tempfile import TemporaryDirectory
with TemporaryDirectory() as td:
    os.environ['LEAN_PATH'] = td
    lean = ['lean','-j2','-DwarningAsError=true']
    sp.run(lean + ['-o',td+'/Lower.olean','Lower.lean'],check=True)
    sp.run(lean + ['Lift.lean'],check=True)
    sp.run(lean + ["Three.lean"],check=True)
    sp.run(['python3','-B','Dump.py',td],check=True)
    sp.run(lean + ['--run','Audit.lean','../peer/native/Joint.obl',td],check=True)
PY
