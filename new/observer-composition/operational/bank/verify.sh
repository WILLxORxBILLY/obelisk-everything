#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
test -x "$B"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
if grep -En '\b(sorry|admit|axiom|native_decide)\b' Bank.lean; then exit 1; fi
python3 -B - <<'PY'
import os,subprocess,tempfile
from pathlib import Path
with tempfile.TemporaryDirectory() as work:
    subprocess.run(['lean','-j2','-DwarningAsError=true','-o',str(Path(work)/'Origin.olean'),'Origin.lean'],
       cwd='../../realize/peers/origin',stdout=-1,check=True)
    run=subprocess.run(['lean','-j2','-DwarningAsError=true','Bank.lean'],
       env=dict(os.environ,LEAN_PATH=work),stdout=-1,text=True)
    print(run.stdout,end='')
    run.check_returncode()
    assert 'sorryAx' not in run.stdout and run.stdout.count("'Bank.")==6
PY
python3 -B audit.py
python3 -B wires.py
python3 -B compiler.py
python3 -B ../../boundary/native.py Guard.obl Chain.obl Dynamic.obl Selector.obl Transport.obl
