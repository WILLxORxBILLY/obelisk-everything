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
              *[Path('peer/join')/f'{k}.lean' for k in ['Links','Echo','Join']], Path('peer/cut/Cut.lean'), Path('peer/degree/Degree.lean'), Path('peer/scan/Scan.lean'), Path('peer/integration/Toggle.lean'), Path('peer/blueprint/Exterior.lean')]:
        print(f,flush=True)
        run=subprocess.run(['lean','-j2','-DwarningAsError=true','-o',str(Path(d)/f.with_suffix('.olean').name),f.name],
            cwd=f.parent,env={**os.environ,'LEAN_PATH':d},text=True,stdout=-1)
        print(run.stdout,end='',flush=True)
        run.check_returncode()
        assert 'sorryAx' not in run.stdout
PY
for dir in origin integration entropy blueprint cut joint join echo; do
    (cd "peer/$dir" && python3 -B ../../../boundary/native.py *.obl)
done
python3 -B closure.py
python3 -B archive.py
python3 -B pointed.py
(cd peer/join && python3 -B join.py)
python3 -B cube.py
python3 -B echo.py
(cd proof && python3 -B ../../boundary/native.py Cube.obl)
bash bank/verify.sh
bash force/verify.sh
bash packet/verify.sh
(cd network && python3 -B affine.py && python3 -B ../../boundary/native.py Store.obl)
python3 -B render.py
echo 'Operational closure verification passed.'
