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
td=$(mktemp -d)
bash recipient/verify.sh >"$td/service" 2>&1 & rp=$!
python3 -B compose.py >"$td/compose" 2>&1 & cpjob=$!
mkdir -p "$td/new"
ln -s "$(cd ..; pwd)" "$td/new/observer-composition"
python3 -B compatible.py "$td" >"$td/census" 2>&1 & ap=$!
for f in Causal.lean peer/{Leakage,BP-Echo,BP-Rails}.lean;do
 lean -j2 -DwarningAsError=true "$f" |tee "$td/lean"
 if grep -q sorryAx "$td/lean";then exit 1;fi
done
if "$B" run peer/BP-Cast.obl.reject >"$td/cast" 2>&1;then exit 1;fi
grep -F 'cannot implicitly cast Profile to Port[Bridge]' "$td/cast" |cut -c1-180
(cd peer;python3 -B ../../boundary/native.py Entropy-Receipt.obl)
(
 cd ../internal/peer
 export LEAN_PATH="$td"
 sed 's/List\.mem_cons_self _ _/List.mem_cons_self/g' OnlyThoseTwo.lean >"$td/OnlyThoseTwo.lean"
 cp Erasure.lean "$td/"
 (cd "$td";lean -j2 -o OnlyThoseTwo.olean OnlyThoseTwo.lean;lean -j2 Erasure.lean)
 python3 -B twins.py
 python3 -B ../../boundary/native.py Echo.obl
)
bash peers.sh
lean -j2 -DwarningAsError=true ../internal/route/Switch.lean
python3 -B ../internal/mixed/verify.py
bash frontier/verify.sh
bash supplement/verify.sh
python3 -B orbits.py
python3 -B blind.py
python3 -B recheck.py
for key in ap rp cpjob;do
 case "$key" in ap) f=census;;rp) f=service;;*) f=compose;;esac
 wait "${!key}" || { tail -20 "$td/$f";exit 1; }
 cat "$td/$f"
done
python3 -B render.py
