#!/usr/bin/env bash
set -euo pipefail
: "${M:?built mathlib checkout}"
test "$(git -C "$M" rev-parse HEAD)" = fc4f59e577feb1a4956671bc04ac18aaaf8cd842
lean --version | grep -q 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9
export LEAN_PATH="$M/.lake/build/lib/lean"
for lib in "$M"/.lake/packages/*/.lake/build/lib/lean; do export LEAN_PATH="$LEAN_PATH:$lib"; done
lean -j2 -DwarningAsError=true Closure.lean | diff -u Closure.log -
python3 -IB - <<'PY'
import re
from pathlib import Path
for file,n in [('Closure',5),('slice/Slice',12),('wedge/Wedge',11)]:
    src=Path(file+'.lean').read_text()
    log=Path(file+'.log').read_text()
    assert not re.search(r'\b(sorry|admit|axiom|native_decide|unsafe|run_cmd)\b',src)
    deps=re.findall(r"^'([^']+)' depends on axioms: \[([^\]]*)\]$",log,re.M)
    assert len(deps)+log.count('does not depend on any axioms')==n==src.count('#print axioms '),(file,n,len(deps))
    assert all(set(d.split(', ')) <= {'propext','Classical.choice','Quot.sound'}for _,d in deps)
    print('PASS',n,'Lean dependency reports',file)
PY
