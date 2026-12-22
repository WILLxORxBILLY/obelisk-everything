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
assert all(ord(c) < 128 for c in tex), "Non-ASCII char in main.tex"
assert all(ord(c) < 128 for c in bib), "Non-ASCII char in refs.bib"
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

echo "[3/3] Running Python exact rational verification..."
PYTHONDONTWRITEBYTECODE=1 python3 -B scripts/verify_paper09_all.py

if [[ "${RUN_LEAN:-0}" == "1" ]]; then
  echo "[Optional] Cold-compiling all 9 Lean 4.36.0 modules..."
  LEAN_BIN="${LEAN_BIN:-/Users/will/.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean}"
  if [[ ! -x "$LEAN_BIN" ]]; then LEAN_BIN="lean"; fi
  if [[ -z "${LEAN_PATH:-}" && -d "/Users/will/Developer/obelisk-v7/.lake" ]]; then
    V7_LAKE="/Users/will/Developer/obelisk-v7/.lake"
    LP="$V7_LAKE/build/lib/lean"
    for pkg in "$V7_LAKE/packages"/*/.lake/build/lib/lean; do
      [ -d "$pkg" ] && LP="$LP:$pkg"
    done
    export LEAN_PATH="$LP"
  fi
  TMP_O="$(mktemp -d)"
  trap 'rm -rf "$TMP_O"' EXIT
  (cd lean && \
    for mod in ColumnInequality ColumnEquality ColumnBoundStrictness TwoCopyWitness PureTwo ClassicalAffinity SplitWitness SpectralHull MarginalNormalization; do
      LEAN_PATH="$TMP_O:$LEAN_PATH" "$LEAN_BIN" -j1 -M 8192 -DwarningAsError=true -o "$TMP_O/${mod}.olean" "${mod}.lean"
    done)
fi

echo "ALL CHECKS PASSED for paper-09-renyi-entangled-reference"
