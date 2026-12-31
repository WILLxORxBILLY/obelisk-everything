#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
test -x "$B"
if grep -nE '\b(sorry|admit|axiom|native_decide)\b' Section.lean; then exit 1; fi
python3 -B - <<'PY'
import tempfile,subprocess,os
from pathlib import Path
with tempfile.TemporaryDirectory() as d:
    subprocess.run(['lean','-j2','-DwarningAsError=true','-o',str(Path(d)/'Origin.olean'),'Origin.lean'],
        cwd='../../realize/peers/origin',stdout=-1,check=True)
    log=subprocess.check_output(['lean','-j2','-DwarningAsError=true','Section.lean'],
        env={**os.environ,'LEAN_PATH':d},text=True)
    assert 'sorryAx' not in log and log.count("'Physical.")==4
    print(log,end='')
PY
python3 -B synth.py
python3 -B audit.py
python3 -B controls.py
python3 -B ../../boundary/native.py Guard.obl Loop.obl Separate.obl
