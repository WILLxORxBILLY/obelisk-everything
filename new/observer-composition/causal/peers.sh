#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
td=$(mktemp -d)
export LEAN_PATH="$td"
sed 's/List\.mem_cons_self _ _/List.mem_cons_self/g' ../internal/peer/OnlyThoseTwo.lean >"$td/OnlyThoseTwo.lean"
cp peer/{Tree,Permanent,Live,Shift}.lean "$td"
sed -i "60s/exact t/exact rfl/" "$td/Tree.lean"
sed -i "23c\  by_cases hk : G.B (P.f s.x) (P.f s.q) = true <;> simp [hk,transport]" "$td/Shift.lean"
(cd "$td";for f in OnlyThoseTwo Tree Permanent Live Shift;do
 lean -j2 -o "$f.olean" "$f.lean" >"$f.log" || { cat "$f.log";exit 1; }
 if grep -q sorryAx "$f.log";then exit 1;fi
 grep -E 'depends on axioms|does not depend' "$f.log"||true
done)
python3 -B - <<'PY'
import json,subprocess,os
def load(k):
 return json.loads(subprocess.check_output([os.environ['B'],'run','peer/'+k+'.obl']))['payload']['result']['values']
a,b,c=map(load,['Sample1','Bypass','NoReturn'])
assert a.keys()==b.keys()==c.keys()
assert {x for x in a if b[x]!=a[x]}=={'cbActive15','traceProbe3'}
assert [i for i,(x,y) in enumerate(zip(a['traceProbe3'],b['traceProbe3'])) if x!=y]==[145]
assert {x for x in a if c[x]!=a[x] and not x.startswith('traceProbe')}=={'cbNext','cbReply','cbReturn15','cbTag'}
print('Blueprint 13 terminal bypass accepted by all terminal values. Active site 15 and traceProbe3[145] differ. Return omission rejected.')
PY
