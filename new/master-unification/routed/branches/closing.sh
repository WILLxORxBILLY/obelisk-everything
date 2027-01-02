#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
d=$(mktemp -d)
python3 - <<'PY'
from pathlib import Path
import subprocess
def refs(name):
    return {key:val for val,key in map(str.split,Path('../refs-'+name+'.tsv').read_text().splitlines())}
def git(*args):
    return subprocess.check_output(['git',*args],text=True).strip()
a,b=refs("out"),refs("final")
assert a.keys()==b.keys() and len(b)==52
diff=[n for n in b if a[n]!=b[n]]
assert len(diff)==3
for n in diff:
    assert git('rev-parse',b[n]+'^')==a[n]
    print(n,b[n])
data=git('rev-parse','58ec3fec77839147751b63d8c65bc6160453a78d:new/discovery-free/standalone/raw.bin')
assert data==git('rev-parse','702ab9a4b6679660895520fb8dc9e8699cb82d89:new/discovery-marker/machine/raw.bin')
print("Identical raw relation",data)
PY
git show 995acf2ecde16a1b4736eec97bc05300a0aa2911:new/fork-beal/after/fives26/corners/Corner.lean > "$d/Corner.lean"
lean -DwarningAsError=true "$d/Corner.lean"
