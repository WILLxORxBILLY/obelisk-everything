#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

echo "[1/3] Checking SHA256SUMS..."
shasum -a 256 -c SHA256SUMS

echo "[2/3] Checking LaTeX syntax & bibliography integrity..."
PYTHONDONTWRITEBYTECODE=1 python3 -B -c '
import pathlib, re
tex = pathlib.Path("main.tex").read_text()
bib = pathlib.Path("refs.bib").read_text()
clean = "\n".join(re.sub(r"(?<!\\)%.*", "", l) for l in tex.splitlines())
assert not re.findall(r"\b(TODO|FIXME|XXX|TBD|PLACEHOLDER)\b", tex, re.I) and "???" not in tex
d = 0; i = 0
while i < len(clean):
    if clean[i] == "\\" and i + 1 < len(clean) and clean[i+1] in ("{", "}", "\\"):
        i += 2; continue
    if clean[i] == "{": d += 1
    elif clean[i] == "}": d -= 1; assert d >= 0
    i += 1
assert d == 0
st = []
for k, n in re.findall(r"\\(begin|end)\{([^}]+)\}", clean):
    if k == "begin": st.append(n)
    else: assert st and st.pop() == n
assert not st
bkeys = set(re.findall(r"@\w+\{([^,\s]+)\s*,", bib))
ckeys = {k.strip() for m in re.findall(r"\\cite(?:\[[^\]]*\])?\{([^}]+)\}", clean) for k in m.split(",")}
assert ckeys and not (ckeys - bkeys)
labels = set(re.findall(r"\\label\{([^}]+)\}", clean))
refs = set(re.findall(r"\\(?:eq)?ref\{([^}]+)\}", clean))
assert not (refs - labels)
print("LaTeX syntax & integrity: OK")
'

echo "[3/3] Running Python two-way verification..."
PY310="python3"
if command -v python3.12 >/dev/null 2>&1; then
  PY310="python3.12"
fi
PYTHONDONTWRITEBYTECODE=1 "$PY310" -B scripts/verify_p9_two_way.py

if [[ "${RUN_LEAN:-0}" == "1" ]]; then
  echo "[Optional] Compiling standalone Lean 4 formalization..."
  "${LEAN_BIN:-lean}" -j1 -M 4096 -DwarningAsError=true lean/P9_QuadraticBellRigidity.lean
fi

echo "ALL CHECKS PASSED for paper-07-quadratic-bell-rigidity"
