#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${M:?built mathlib}"
test "$(git -C "$M" rev-parse HEAD)" = fc4f59e577feb1a4956671bc04ac18aaaf8cd842
lean --version | grep -q 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
cp ../../../Protected.lean "$d"/
(cd "$d";lean -j2 -DwarningAsError=true -o Protected.olean Protected.lean)|diff -u ../../../logs/Protected.log -
export LEAN_PATH="$d:$M/.lake/build/lib/lean"
for lib in "$M"/.lake/packages/*/.lake/build/lib/lean;do export LEAN_PATH="$LEAN_PATH:$lib";done
lean -j2 -DwarningAsError=true Five.lean |diff -u Five.log -
python3 -IB - <<'PY'
from pathlib import Path
import re
s=Path("Five.lean").read_text()
l=Path("Five.log").read_text()
assert not re.search(r'\b(sorry|admit|axiom|native_decide|unsafe|run_cmd)\b',s)
d=re.findall(r"^'ForkBeal.Fives\.(\w+)' depends on axioms: \[([^\]]*)\]$",l,re.M)
assert [a for a,_ in d]==re.findall(r"^theorem (\w+)",s,re.M)
assert len(d)==7 and all(set(b.split(', ')) <= {'propext','Classical.choice','Quot.sound'}for _,b in d)
print("PASS seven Lean declarations with dependency reports")
PY
