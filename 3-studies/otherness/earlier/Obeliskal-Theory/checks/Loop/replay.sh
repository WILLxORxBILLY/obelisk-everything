#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
repo="${1:-$HOME/Developer/obelisk-v6}"
export LOOP_REPO="$repo"
python3 -B -u - <<'PY'
from pathlib import Path
import os
import subprocess
from tempfile import TemporaryDirectory

root=Path(os.environ['LOOP_REPO']).resolve()
print("Mathlib path:",root/'.lake/packages/mathlib')
print("Source revision:",subprocess.check_output(['git','-C',str(root),'rev-parse','HEAD'],text=True).strip())
with TemporaryDirectory(dir=Path.cwd()) as tmp:
    work=Path(tmp)
    imports=[work,root/'.lake/build/lib/lean',*sorted((root/'.lake/packages').glob('*/.lake/build/lib/lean'))]
    os.environ['LEAN_PATH']=os.pathsep.join(map(str,imports))
    subprocess.run(['lean','--version'],check=True)
    for mod in ('Phase','Rank','Carrier'):
        print('==',mod,'==')
        log = work/(mod+'.log')
        run=subprocess.run(['lean','-j1','-DwarningAsError=true','-o',str(work/(mod+'.olean')),mod+'.lean'],text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
        print(run.stdout,end='')
        run.check_returncode()
        log.write_text(run.stdout)
        subprocess.run(['python3','-B','audit.py',mod+'.lean',str(log)],check=True)
    print('PASS')
PY
