#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
repo="${V6:-$HOME/Developer/obelisk-v6}"
old=b52ee00427ee9f7ac1e694f1b616ac3aac4450c8
new=bccd86d3b7fe6d399ba24b95b8c645ccd1f27be7
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export LEAN_PATH="$work:$repo/.lake/build/lib/lean:$(echo "$repo"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
python3 - "$work" "$repo/.lake/build/lib/lean" <<'LINK'
from pathlib import Path
import sys
to,src=map(Path,sys.argv[1:])
for root in ('ObeliskV6','ObeliskV6/Analysis','ObeliskV6/Analysis/Information'):
 target=to/root
 target.mkdir(exist_ok=True,parents=True)
 for item in (src/root).iterdir():
  if (root,item.name) in [('ObeliskV6','Analysis'),('ObeliskV6/Analysis','Information')]:continue
  if item.name.startswith(('MemoryBisectorCone.', 'MemoryBisectorEdge.')):continue
  (target/item.name).symlink_to(item)
LINK
lean --version
git -C "$repo" merge-base --is-ancestor "$old" "$new"
test "$(git -C "$repo" rev-parse HEAD)" = "$old"
git -C "$repo" diff --name-only "$old" "$new"
git -C "$repo" show "$new:WALL.md" |grep '^Totals:' |cut -c1-179
for d in '' Guardrails/;do
 for m in MemoryBisectorCone MemoryBisectorEdge;do
   f="$d"ObeliskV6/Analysis/Information/$m
   git -C "$repo" show "$new:$f.lean" | cmp - "$f.lean"
   shasum -a 256 "$f.lean"
   mkdir -p "$(dirname "$work/$f")"
   lean -j1 -DwarningAsError=true -o "$work/$f.olean" "$f.lean"
 done
done
echo 'Both source modules and both sets of guard reports passed.'
echo 'import ObeliskV6.Analysis.Information.MemoryBisectorEdge' > "$work/Audit.lean"
grep -h '^#print axioms ' Guardrails/ObeliskV6/Analysis/Information/*.lean >> "$work/Audit.lean"
test "$(grep -c '^#print axioms ' "$work/Audit.lean")" = 14
lean -j1 -DwarningAsError=true "$work/Audit.lean" |tee "$work/report"
python3 delta.py "$work/report"
lean -j1 -DwarningAsError=true --run ../extended/ReplayRepairs.lean ObeliskV6.Analysis.Information.MemoryBisectorCone ObeliskV6.Analysis.Information.MemoryBisectorEdge
echo PASS
