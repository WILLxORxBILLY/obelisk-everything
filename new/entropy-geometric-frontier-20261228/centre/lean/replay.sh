#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
work=$(cd "${WORKDIR:-${TMPDIR:-/tmp}}" && pwd)
cd "${MATHLIB:?set MATHLIB to prepared Mathlib checkout}"
test "$(git rev-parse HEAD)" = fc4f59e577feb1a4956671bc04ac18aaaf8cd842
test "$(cat lean-toolchain)" = leanprover/lean4:v4.36.0
git rev-parse HEAD
lean --version
b=$(mktemp -d "$work/centre42.XXXXXXXX")
trap 'rm -rf -- "$b"' EXIT
export LEAN_PATH="$b:$(lake env printenv LEAN_PATH)"
cd "$b"
cp "$here"/{Congruence,Trade,Readout,Cycle,Tape,Sharp,Boundary}.lean .
python3 -I - "$here/../../marked/packet.csv" "$here/../../marked/data.json" <<'PY'
import json, re, csv, sys
from pathlib import Path
assert __debug__
rows=list(csv.DictReader(open(sys.argv[1])))
X=json.loads(Path(sys.argv[2]).read_text())['X']
tape=int(re.search(r'def tape : ℕ := (\d+)',Path("Tape.lean").read_text())[1])
assert len(X)==512 and 0<=tape<2**512
assert len(rows)==4382 and len(set(r['name'] for r in rows))==294
for name in range(286,294):
    a=[r for r in rows if int(r['name'])==name]
    assert [int(r['phase'])for r in a]==list(range(512))
    assert X==[int(r['X6']) for r in a]
    signs=[1-2*(tape>>i&1) for i in range(512)]
    assert signs==[int(r['four_slide'])for r in a]==[(-1)**(x&51).bit_count() for x in X]
print('Verified every bit in the literal Lean tape against mask 51 and eight 512-phase addresses')
PY
for f in Congruence Trade Readout Cycle Tape Sharp Boundary; do
    sha256sum "$f.lean"
    echo "lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o $f.olean $f.lean"
    lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o "$f.olean" "$f.lean" >"$f.log" || { cat "$f.log"; exit 1; }
    if grep -q 'sorryAx\|Lean.ofReduceBool\|Lean.trustCompiler' "$f.log";then echo 'Unexpected axiom';exit 1;fi
    count=$(grep -c '^theorem ' "$f.lean")
    test "$count" = "$(grep -c '^#print axioms ' "$f.lean")"
    test "$count" = "$(grep -c "^'" "$f.log")"
    cat "$f.log"
    echo "$count theorems in $f"
done
echo 'exit 0'
