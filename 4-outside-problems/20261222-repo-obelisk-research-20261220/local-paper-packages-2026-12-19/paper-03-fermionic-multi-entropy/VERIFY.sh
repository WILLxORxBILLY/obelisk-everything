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

echo "[3/3] Running Python verification..."
PYTHONDONTWRITEBYTECODE=1 python3 -B scripts/reproduce_finding.py
PYTHONDONTWRITEBYTECODE=1 python3 -B scripts/verify_all_claims.py

if [[ "${RUN_LEAN:-0}" == "1" ]]; then
  echo "[Optional] Compiling Lean 4 formalization..."
  LEAN_BIN="${LEAN_BIN:-lean}"
  if [[ -z "${LEAN_PATH:-}" && -d "/Users/will/Developer/obelisk-v7/.lake" ]]; then
    export LEAN_PATH="/Users/will/Developer/obelisk-v7/.lake/build/lib/lean:/Users/will/Developer/obelisk-v7/.lake/packages/mathlib/.lake/build/lib/lean:/Users/will/Developer/obelisk-v7/.lake/packages/batteries/.lake/build/lib/lean:/Users/will/Developer/obelisk-v7/.lake/packages/Qq/.lake/build/lib/lean:/Users/will/Developer/obelisk-v7/.lake/packages/aesop/.lake/build/lib/lean:/Users/will/Developer/obelisk-v7/.lake/packages/proofwidgets/.lake/build/lib/lean:/Users/will/Developer/obelisk-v7/.lake/packages/importGraph/.lake/build/lib/lean:/Users/will/Developer/obelisk-v7/.lake/packages/LeanSearchClient/.lake/build/lib/lean:/Users/will/Developer/obelisk-v7/.lake/packages/plausible/.lake/build/lib/lean"
  fi
  for mod in Probe NonGaussianWitness GeneralBounds MinOneReduction GeneralDimensionReduction ObeliskFibreObstructions; do
    echo "  compiling lean/$mod.lean ..."
    "$LEAN_BIN" -j1 -M 8192 -DwarningAsError=true "lean/$mod.lean"
  done
fi

echo "ALL CHECKS PASSED for paper-03-fermionic-multi-entropy"
