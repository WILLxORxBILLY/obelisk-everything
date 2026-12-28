#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
temp=$(mktemp -d)
trap 'rm -rf "$temp"' EXIT
export LEAN_PATH="$temp"
lean --version
if grep -nE '(^|[^a-zA-Z0-9_])(sorry|admit|axiom|native_decide|bv_decide|unsafe|implemented_by|extern|sorryAx)([^a-zA-Z0-9_]|$)' ./*.lean input/*.lean; then exit 1; fi
if [[ "${1:-}" == "--workspace" ]]; then
  for name in Return Record Triangle Factor Local Cut Persistence; do
    cmp "input/$name.lean" "../persistence-from-otherness/input/$name.lean"
  done
  for name in Charge Relative Layer Sharp Fifth; do
    cmp "input/$name.lean" "../persistence-from-otherness/$name.lean"
  done
fi
files=(input/Return input/Record input/Triangle input/Factor input/Local input/Cut input/Persistence
  input/Charge input/Relative input/Layer input/Sharp input/Fifth
  Merge Conflict Parity OneFuture Observer Lift Horizon Three Cotransitivity Price Witness Repeat Eleven Larger Incompatible Ladder Maximal Freedom Finite Diagonal Depth)
for file in "${files[@]}"; do
  name=${file##*/}
  echo "Checking $name"
  lean -j2 -DwarningAsError=true --root="$(dirname "$file")" -o "$temp/$name.olean" "$file.lean" | tee "$temp/$name.log"
done
python3 -B - "$temp" <<'PY'
from pathlib import Path
import re,sys
if not __debug__: raise RuntimeError('Python asserts must be enabled')
folder=Path(sys.argv[1])
total=0
for f in Path('.').rglob('*.lean'):
    if any(k.startswith('.') for k in f.parts):continue
    log=(folder/(f.stem+'.log')).read_text()
    reports=re.findall(r"'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]*)\])",log)
    assert len(reports)==f.read_text().count('#print axioms')>0,f
    for name,group in reports:
        assert not group or set(re.split(r',\s*',group)) <= {'propext','Classical.choice','Quot.sound'},(name,group)
    total+=len(reports)
print('Verified',total,'axiom reports. Only standard Lean axioms appear.')
PY
python3 -B verify.py
echo "PASS. ${#files[@]} modules including local inputs."
