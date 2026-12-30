#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
test -x "$B"
lean --version
python3 --version
python3 -B pins.py
if grep -nE '\b(sorry|admit|axiom|native_decide)\b' proof/*.lean; then exit 1; fi
python3 -B - <<'PY'
import tempfile,subprocess,os
from pathlib import Path
p=Path('../realize/peers')
files=[Path('../realize/spine/Selector.lean')]+[p/'origin'/f'{k}.lean' for k in ['Origin','Motion','Occurrence','Guard']]
files+=[p/'policy/Operational.lean']+sorted(Path('refs/origin').glob('*.lean'))+sorted(Path('proof').glob('*.lean'))
files+=[Path('update')/f'{k}.lean' for k in ['Links','Strict','Trace']]
with tempfile.TemporaryDirectory() as d:
    for f in files:
        print(f,flush=True)
        run=subprocess.run(['lean','-j2','-DwarningAsError=true','-o',str(Path(d)/f.with_suffix('.olean').name),f.name],
            cwd=f.parent,env={**os.environ,'LEAN_PATH':d},text=True,stdout=-1)
        print(run.stdout,end='',flush=True)
        run.check_returncode()
        assert 'sorryAx' not in run.stdout
PY
(cd refs/origin && python3 -B ../../../boundary/native.py Respell.obl Transport.obl)
(cd ../realize/peers/policy && python3 -B ../../../boundary/native.py Operational.obl)
python3 -B route.py
(cd proof && python3 -B ../../boundary/native.py Exterior.obl Route.obl)
bash fibre/verify.sh
bash acquire/verify.sh
(cd liftcounts && python3 -B audit.py)
(cd update && python3 -B ../../boundary/native.py Links.obl LiveLinks.obl Trace.obl)
python3 -B trees.py
python3 -B split.py
python3 -B render.py
echo 'Exterior verification passed.'
