#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
repo="${1:-/Users/will/Developer/obelisk-v6}"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$repo"
echo "Reference checkout $(git rev-parse HEAD)"
test "$(git rev-parse HEAD)" = b52ee00427ee9f7ac1e694f1b616ac3aac4450c8
export LEAN_PATH="$work:$PWD/.lake/build/lib/lean:$(echo "$PWD"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
lean --version
for name in BlockDeletion Carrier Link Profiles Probe; do
  echo "Checking $name"
  lean -j2 -DwarningAsError=true --root="$here" -o "$work/$name.olean" "$here/$name.lean" | tee "$work/$name.log"
  if grep -q 'sorryAx' "$work/$name.log"; then exit 1; fi
  python3 - "$here/$name.lean" "$work/$name.log" <<'PY'
from pathlib import Path
import sys,re
src=Path(sys.argv[1]).read_text()
log=Path(sys.argv[2]).read_text().replace('\n',' ')
wanted=re.findall(r"^#print axioms ([\w.]+)",src,re.M)
assert len(wanted)==len(re.findall(r"^theorem ",src,re.M))
for x in wanted:
    match=re.search(r"'"+re.escape(x)+r"' (?:does not depend on any axioms|depends on axioms: \[([^\]]*)\])",log)
    if not match: raise SystemExit('Missing audit for '+x)
    if match[1] and set(re.split(r',\s*',match[1]))-{'propext','Classical.choice','Quot.sound'}:
        raise SystemExit('Unexpected dependencies for '+x)
print('Checked axiom reports for',len(wanted),'theorems')
PY
done
echo "Passed: BlockDeletion, Carrier, Link, Profiles, Probe"
