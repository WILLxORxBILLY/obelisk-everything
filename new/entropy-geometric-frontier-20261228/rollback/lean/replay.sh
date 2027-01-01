#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
work=$(cd "${WORKDIR:-${TMPDIR:-/tmp}}" && pwd)
gate="$here/../../gate"
cd "${MATHLIB:?set MATHLIB to prepared Mathlib checkout}"
test "$(git rev-parse HEAD)" = fc4f59e577feb1a4956671bc04ac18aaaf8cd842
test "$(cat lean-toolchain)" = leanprover/lean4:v4.36.0
git rev-parse HEAD
lean --version
build=$(mktemp -d "$work/rolled41.XXXXXXXX")
trap 'rm -rf -- "$build"' EXIT
export LEAN_PATH="$build:$(lake env printenv LEAN_PATH)"
cd "$build"
cp "$gate/lean/Gate.lean" "$here"/../../service/lean/Terminal.lean "$here"/{Undo,Census,Charge,Geometry,Live}.lean .
python3 -I - "$gate/centre.json" <<'PY'
import json, sys, re, ast
from pathlib import Path
assert __debug__
t=Path('Terminal.lean').read_text()
p=json.load(open(sys.argv[1]))
def literal(loc):
    return ast.literal_eval(re.search(r'def '+loc+r' [^\n]*?:=\s*(\[.*\])',t).group(1))
w=[''.join("ABCD"[i] for i in k)for k in literal("halfPaths")]
assert w==p['paths'] and [a+b[::-1] for b in w for a in w]==p['words']
index=[r[2] for r in p['phases']]
assert len(index)==512 and [index.count(i) for i in range(16)]==literal('frequencies')==p['counts']
print('Report 39 path order and 512-phase table match the literal fixtures')
PY
for f in Gate Terminal Undo Census Charge Geometry Live;do
    sha256sum "$f.lean"
    echo "lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o $f.olean $f.lean"
    lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o "$f.olean" "$f.lean" >"$f.log" || { cat "$f.log";exit 1; }
    if grep -q 'sorryAx\|Lean.ofReduceBool\|Lean.trustCompiler' "$f.log"; then echo 'Unexpected axiom';exit 1;fi
    count=$(grep -c '^theorem ' "$f.lean")
    test "$count" = "$(grep -c '^#print axioms ' "$f.lean")"
    test "$count" = "$(grep -c "^'" "$f.log")"
    if [[ "$f" != Gate && "$f" != Terminal ]];then cat "$f.log";fi
    echo "$count theorems in $f"
done
echo 'exit 0'
