#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
test -x "$B"
if grep -nE '\b(sorry|admit|axiom|native_decide)\b' ./*.lean; then exit 1; fi
python3 -B - <<'PY'
import os,subprocess,tempfile
from pathlib import Path
with tempfile.TemporaryDirectory(dir='.') as tmp:
    os.environ['LEAN_PATH']=str(Path(tmp).resolve())
    for src in ['Upper','Normalize','Repair']:
        subprocess.run(['lean','-j2','-DwarningAsError=true','-o',tmp+'/'+src+'.olean',src+'.lean'],check=True)
PY
node ../peer/positive/verify.mjs | cmp - ../peer/positive/counts.tsv
echo 'Pinned Node checker reproduced all rows including dimension 20.'
python3 -B audit.py
python3 -B quotient.py
python3 -B extend.py
python3 -B ../../boundary/native.py *.obl
