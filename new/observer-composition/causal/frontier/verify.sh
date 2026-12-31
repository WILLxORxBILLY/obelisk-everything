#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
d=$(mktemp -d)
ulimit -c 0
lean -j2 -DwarningAsError=true Fibre.lean |tee "$d/lean.log"
if grep -q sorryAx "$d/lean.log";then exit 1;fi
g++ -std=c++20 -O3 -march=native -Wall -Werror frontier.cpp -o "$d/proof"
"$d/proof"
python3 -B - "$d/proof" <<'PY'
import tempfile,sys,subprocess
from pathlib import Path
raw=Path('moves.bin').read_bytes()
for bad in [bytes(6)+raw[6:],raw[:-1],raw+bytes(1)]:
    with tempfile.NamedTemporaryFile() as f:
        f.write(bad);f.flush()
        p=subprocess.run([sys.argv[1],f.name],capture_output=True)
        assert p.returncode and b'Assertion' in p.stderr
print('Rejected a singular map, a truncated proof and an extra byte.')
PY
python3 -B slices.py
