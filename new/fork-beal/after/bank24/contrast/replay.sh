#!/usr/bin/env bash
# Run in contrast with pinned Lean in PATH and M pointing to built mathlib.
set -euo pipefail
: "${M:?supply a built mathlib checkout}"
test "$(git -C "$M" rev-parse HEAD)" = fc4f59e577feb1a4956671bc04ac18aaaf8cd842
lean --version | grep -q 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9
export LEAN_PATH="$M/.lake/build/lib/lean"
for lib in "$M"/.lake/packages/*/.lake/build/lib/lean; do export LEAN_PATH="$LEAN_PATH:$lib"; done
lean -j2 -DwarningAsError=true Contrast.lean | diff -u Contrast.log -
python3 -IB - <<'PY'
import re
from pathlib import Path
src=Path('Contrast.lean').read_text()
log=Path('Contrast.log').read_text()
assert not re.search(r'\b(sorry|admit|axiom|native_decide|unsafe|run_cmd)\b',src)
names=re.findall(r'^theorem (\w+)',src,re.M)
deps=re.findall(r"^'Obelisk.Contrast\.(\w+)' depends on axioms: \[([^\]]*)\]$",log,re.M)
assert len(names)==len(deps)==28 and [n for n,_ in deps]==names
assert all(set(d.split(', ')) <= {'propext','Classical.choice','Quot.sound'}for _,d in deps)
print('PASS 28 Lean contrast declarations and dependency reports')
PY
