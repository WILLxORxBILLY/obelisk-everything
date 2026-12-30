#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
test -x "$B"
if grep -nE '\b(sorry|admit|axiom|native_decide)\b' *.lean; then exit 1; fi
python3 - <<'PY'
import os,subprocess,tempfile
with tempfile.TemporaryDirectory() as t:
    for name in ['../peers/origin/'+f for f in ['Origin','Motion','Occurrence','Guard']]+['Selector','Online','Lift','Compatibility','Two']:
        p=subprocess.run(['lean','-j2','-DwarningAsError=true','-o',t+'/'+os.path.basename(name)+'.olean',os.path.basename(name)+'.lean'],cwd=os.path.dirname(name) or '.',
            text=True,stdout=subprocess.PIPE,env=dict(os.environ,LEAN_PATH=t))
        print(p.stdout,end='',flush=True)
        p.check_returncode()
        assert 'sorryAx' not in p.stdout
PY
python3 audit.py
python3 two.py
python3 adaptive.py
python3 ../../boundary/native.py Compatibility.obl Two.obl
