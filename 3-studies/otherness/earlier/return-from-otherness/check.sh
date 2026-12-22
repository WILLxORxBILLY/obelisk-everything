#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
root=${1:-"$PWD/../../obelisk-v6"}
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export LEAN_PATH="$work"
lean --version
if grep -nE '(^|[^a-zA-Z0-9_])(sorry|admit|axiom|native_decide|bv_decide|unsafe|implemented_by|extern)([^a-zA-Z0-9_]|$)' ./*.lean input/*.lean; then exit 1; fi
files=(input/Return)
if [[ "$root" == "--portable" ]]; then
  echo "Portable check using the eight definitions in input/Native.lean"
  files+=(input/Native)
  sed 's/^import ObeliskV6.Bridges.RefinementTable$/import Native/' Silent.lean > "$work/Silent.lean"
else
  echo "Native v6 replay"
  git -C "$root" rev-parse HEAD
  cmp input/Return.lean ../change-question/Return.lean
  export LEAN_PATH="$work:$root/.lake/build/lib/lean"
  grep -E '^(abbrev|def) ' input/Native.lean | while read -r statement; do
    grep -Fqx "$statement" "$root/core/ObeliskV6/Cocycles/Z2xZ2.lean" "$root/core/ObeliskV6/Bridges/RefinementTable.lean"
  done
  echo "Eight native definitions match."
fi
files+=(Order Rows Finite Terms Access Uniform Names Record Third Growth Drift Clock Horizon Silent Neutral Boundary Deletion Witness Triangle Fit Against)
for file in "${files[@]}"; do
  name=${file##*/}
  dir=$(dirname "$file")
  if [[ "$root" == "--portable" && "$name" == Silent ]]; then dir=$work; fi
  echo "Checking $name"
  lean -j2 -DwarningAsError=true --root="$dir" -o "$work/$name.olean" "$dir/$name.lean" | tee "$work/$name.log"
done
python3 -B - "$work" <<'PY'
from pathlib import Path
import re,sys
logs=Path(sys.argv[1])
checked=set()
for f in Path('.').glob('*.lean'):
    log=(logs/(f.stem+'.log')).read_text()
    reports=re.findall(r"'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]*)\])",log)
    assert len(reports) == f.read_text().count('#print axioms') > 0, f
    for name,group in reports:
        assert not group or set(re.split(r',\s*',group)) <= {'propext','Classical.choice','Quot.sound'},(name,group)
        checked.add(name)
print('Verified',len(checked),'axiom reports. Only standard axioms appear.')
PY
python3 -B verify.py
echo "PASS. ${#files[@]} modules including local inputs."
