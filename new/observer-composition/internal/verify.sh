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
(
 cd peer
 td=$(mktemp -d)
 export LEAN_PATH="$td"
 sed 's/List\.mem_cons_self _ _/List.mem_cons_self/g' OnlyThoseTwo.lean >"$td/OnlyThoseTwo.lean"
 cp Mark.lean Star.lean Packing.lean Counts.lean Lift.lean Transport.lean Incidence.lean Escape.lean Traffic.lean Erasure.lean "$td/"
 sed -i "s/^  simp only at a$/  change sum l (fun x => sign (c (g x))) = sum l (fun x => sign (c x)) at a/" "$td/Counts.lean"
 (cd "$td";for f in OnlyThoseTwo Mark Star Packing Counts Lift Transport Incidence Escape Traffic Erasure;do
    lean -j2 -o "$f.olean" "$f.lean" >"$f.log" || { cat "$f.log"; exit 1; }
    if grep -q 'sorryAx' "$f.log"; then exit 1; fi
    grep -E 'depends on axioms|does not depend' "$f.log"
 done)
 python3 -B stars.py
 python3 -B twins.py
 python3 -B ../../boundary/native.py Lifted.obl Stars.obl Interleave.obl Echo.obl
)
lean -j2 -DwarningAsError=true Fire.lean
bash route/verify.sh
bash game/verify.sh
bash code/verify.sh
python3 -B lift/minus.py
python3 -B lift/patch.py
python3 -B lift/all.py
python3 -B verify_net.py
python3 -B physical.py
python3 -B activation.py
python3 -B stars.py
bash mixed/verify.sh
python3 -B render.py
