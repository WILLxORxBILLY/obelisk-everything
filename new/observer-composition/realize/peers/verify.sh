#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
test -x "$B"
awk -F '\t' '{print $2 "  " $1}' pins.tsv | sha256sum -c -
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
python3 - <<'PY'
import os,subprocess,tempfile
from pathlib import Path
with tempfile.TemporaryDirectory() as d:
    env=dict(os.environ,LEAN_PATH=d)
    for f in ['integration/Boundary','glue/Context','blueprint/Port','policy/Operational','origin/Origin','origin/Motion','origin/Occurrence','origin/Guard']+['hidden/'+key for key in ['Cutoff','OneWait','Flow','Drain','Simulation','Frequency','Order']]:
        print(f,flush=True)
        subprocess.run(['lean','-j2','-o',d+'/'+Path(f).name+'.olean',f+'.lean'],env=env,check=True)
PY
for lane in integration glue entropy blueprint hidden policy origin; do
  (cd "$lane" && python3 ../../../boundary/native.py ./*.obl)
done
