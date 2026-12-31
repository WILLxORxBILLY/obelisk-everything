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
(cd peer
for f in Cut.lean Bank.lean Seam.lean Network.lean;do lean -j2 -DwarningAsError=true "$f";done
python3 -B ../../boundary/native.py Path.obl Corner.obl Cut.obl)
bash parity/verify.sh
bash positive/verify.sh
bash law/verify.sh
python3 -B law/count.py
bash priced/verify.sh
echo 'All certificate, acquisition, fixed-list and return checks passed.'
(
 cd rails
 lean -j2 -DwarningAsError=true Cell.lean
 python3 -B sense.py
 python3 -B ports.py
 python3 -B ../../boundary/native.py Sense4.obl Sense6.obl
 python3 -B reuse.py
 python3 -B reuse.py native
 python3 -B joint.py
)
python3 -B render.py
