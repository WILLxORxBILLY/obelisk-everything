#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
test -x "$B"
python3 --version
lean --version
node --version
python3 -B - <<'PY'
import hashlib,os,subprocess
from pathlib import Path
p=Path('pins.tsv').read_text().splitlines()
for line in p:
    name,sha,rev,src=line.split('\t')
    body=Path(name).read_bytes()
    assert hashlib.sha256(body).hexdigest()==sha
    if os.getenv("CHECK_REFS")=="1":assert body==subprocess.check_output(["git","show",rev+":"+src])
print(len(p),"pinned sources checked",'including original refs' if os.getenv("CHECK_REFS")=="1" else "offline")
PY
d=$(mktemp -d)
( python3 -B lower.py;bash exhaust.sh ) >"$d/lower" 2>&1 & lp=$!
bash peer/lean/verify.sh >"$d/blue" 2>&1 & bp=$!
bash peer/moments/replay.sh
lean -j2 -DwarningAsError=true CausalCut.lean|tee "$d/lean"
if grep -qE 'sorryAx|_native' "$d/lean";then exit 1;fi
bash geometry/verify.sh
bash progress/verify.sh
bash capture/verify.sh
python3 -B instrument.py
python3 -B confront.py
python3 -B link.py
wait "$bp" || { cat "$d/blue";exit 1; }
cat "$d/blue"
wait "$lp" || { cat "$d/lower";exit 1; }
cat "$d/lower"
python3 -B render.py
