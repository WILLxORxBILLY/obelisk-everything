#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -B -u - <<'PY'
from pathlib import Path
import os
import subprocess
from tempfile import TemporaryDirectory

with TemporaryDirectory(dir=Path.cwd()) as tmp:
    work=Path(tmp)
    os.environ['LEAN_PATH']=str(work)
    subprocess.run(['lean','--version'],check=True)
    if subprocess.check_output(['python3','-B','generate.py'])!=Path('Seeds.lean').read_bytes():
        raise RuntimeError('Seed data differ')
    print('Seeds.lean matches independently checked witness data')
    for mod in ('Definitions','Necessary','Seeds','Threshold','Supports'):
        print('==',mod,'==')
        subprocess.run(['lean','-j1','-DwarningAsError=true','-o',str(work/(mod+'.olean')),mod+'.lean'],check=True)
    subprocess.run(['python3','-B','audit.py',str(work)],check=True)
    print('PASS')
PY
