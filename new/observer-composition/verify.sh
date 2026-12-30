#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${B:?Set B to the absolute path of the pinned obelisk-lang executable}"
python3 --version
python3 -c 'import sympy; print("SymPy",sympy.__version__)'
lean --version
lean -j2 -DwarningAsError=true Five.lean
lean -j2 -DwarningAsError=true Reuse.lean
if grep -nE '\b(sorry|admit|axiom|native_decide)\b' Five.lean Reuse.lean; then exit 1; fi
python3 native.py
python3 - <<'PY'
from pathlib import Path
import tempfile,subprocess
with tempfile.TemporaryDirectory(dir=".") as d:
    f=Path(d)/'data.json'
    subprocess.run(["python3","compute.py",str(f)],check=True)
    assert f.read_bytes()==Path("evidence/data.json").read_bytes()
print("Exact replay bytes match")
PY
