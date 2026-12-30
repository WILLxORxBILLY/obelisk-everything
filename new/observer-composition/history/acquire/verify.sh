#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
: "${B:?Supply pinned interpreter via B}"
if grep -nE '\b(sorry|admit|axiom|native_decide)\b' Acquire.lean; then exit 1; fi
python3 -B - <<'PY'
from tempfile import TemporaryDirectory
from pathlib import Path
import subprocess,os
src=Path('../../realize/peers/origin')
files=[src/(f+'.lean') for f in ('Origin','Motion','Occurrence','Guard')]+[Path('../../realize/spine/Two.lean'),Path('Acquire.lean')]
with TemporaryDirectory() as d:
    for f in files:
        p=subprocess.run(['lean','-j2','-DwarningAsError=true','-o',str(Path(d)/(f.stem+'.olean')),f.name],
                      cwd=f.parent,text=True,stdout=subprocess.PIPE,env={**os.environ,'LEAN_PATH':d})
        if p.returncode or f.stem=='Acquire':print(p.stdout,end='')
        p.check_returncode()
        assert 'sorryAx' not in p.stdout
PY
python3 -B audit.py
python3 -B ../../boundary/native.py Acquire.obl
