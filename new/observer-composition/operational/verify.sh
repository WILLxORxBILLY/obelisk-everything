#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
test -x "$B"
lean --version
python3 --version
python3 -B sources.py
if grep -nE '\b(sorry|admit|axiom|native_decide)\b' proof/*.lean; then exit 1; fi
python3 -B - <<'PY'
import tempfile,subprocess,os
from pathlib import Path
with tempfile.TemporaryDirectory() as d:
    for f in [Path('../realize/spine/Selector.lean'), Path('../history/proof/Exterior.lean'),
              *sorted(Path('proof').glob('*.lean')),
              Path('../realize/peers/origin/Origin.lean'),
              *[Path('peer/origin')/f'{k}.lean' for k in ['Local','Direction','Arrow','Orbit']],
              Path('peer/cut/Cut.lean'), Path('peer/integration/Toggle.lean'), Path('peer/blueprint/Exterior.lean')]:
        print(f,flush=True)
        run=subprocess.run(['lean','-j2','-DwarningAsError=true','-o',str(Path(d)/f.with_suffix('.olean').name),f.name],
            cwd=f.parent,env={**os.environ,'LEAN_PATH':d},text=True,stdout=-1)
        print(run.stdout,end='',flush=True)
        run.check_returncode()
        assert 'sorryAx' not in run.stdout
PY
for dir in origin integration entropy blueprint cut; do
    (cd "peer/$dir" && python3 -B ../../../boundary/native.py *.obl)
done
python3 -B closure.py
python3 -B archive.py
python3 -B cube.py
(cd proof && python3 -B ../../boundary/native.py Cube.obl)
bash bank/verify.sh
bash force/verify.sh
bash packet/verify.sh
(cd network && python3 -B affine.py && python3 -B ../../boundary/native.py Store.obl)
echo 'Operational closure verification passed.'
