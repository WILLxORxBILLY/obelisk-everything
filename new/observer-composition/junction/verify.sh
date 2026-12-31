#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
test -x "$B"
if [[ "${FULL:-1}" == 1 ]]; then
    log=$(mktemp)
    python3 -B machine/native.py >"$log" 2>&1 &
    streamed=$!
    log3=$(mktemp)
    python3 -B machine/three.py native >"$log3" 2>&1 &
    second=$!
    trap 'if test -n "${streamed:-}"; then wait "$streamed" || cat "$log"; fi; if test -n "${second:-}"; then wait "$second" || cat "$log3"; fi' EXIT
fi
lean --version
python3 --version
(cd ../collapse;python3 -B sources.py)
python3 -B - <<'PY'
import os,hashlib,subprocess
from pathlib import Path
pins=Path('pins.tsv').read_text().splitlines()
for line in pins:
    p,digest,h,src=line.split('\t')
    b=Path(p).read_bytes()
    assert hashlib.sha256(b).hexdigest()==digest
    if os.environ.get('CHECK_REFS')=='1':assert subprocess.check_output(['git','show',h+':'+src])==b
print('Additional sources matched',len(pins))
PY
if grep -nE '\b(sorry|admit|axiom|native_decide)\b' machine/Pointed.lean; then exit 1; fi
lean -j2 -DwarningAsError=true machine/Pointed.lean
(cd peer24/junction
for file in Shared.lean Arity.lean; do lean -j2 -DwarningAsError=true "$file"; done
python3 -B ../../../boundary/native.py *.obl
python3 -B contact.py
python3 -B graph.py
python3 -B arity.py)
(cd peer;python3 -B - <<'PY'
from verify import lean_run,Path,tempfile
with tempfile.TemporaryDirectory() as d:lean_run(Path(d))
PY
)
(cd ../collapse/peer; lean -j2 -DwarningAsError=true scan/Joint.lean
cd origin; python3 -B ../../../boundary/native.py JunctionCheck.obl)
(cd late/junction;lean -j2 -DwarningAsError=true Stars.lean;python3 -B ../../../boundary/native.py *.obl)
(cd late/native;python3 -B ../../../boundary/native.py *.obl)
bash literal/verify.sh
bash ten/verify.sh
bash geometry/verify.sh
python3 -B machine/lower.py
bash proof/verify.sh
python3 -B machine/search3.py
(cd machine;python3 -B ../../boundary/native.py Three.obl)
python3 -B machine/physical.py
python3 -B machine/peak.py
python3 -B machine/tree.py
python3 -B machine/audit.py
python3 -B machine/three.py
python3 -B machine/space.py
if [[ "${FULL:-1}" == 1 ]]; then wait "$streamed";streamed="";cat "$log";fi
python3 -B machine/receipt.py
if [[ "${FULL:-1}" == 1 ]]; then wait "$second";second="";cat "$log3";fi
python3 -B machine/three.py check
python3 -B render.py
echo 'Success. Verified the two coded request interfaces and the turn stream.'
