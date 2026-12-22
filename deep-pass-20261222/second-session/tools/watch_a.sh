#!/bin/bash
# exit when workflow A has all 17 extract results, or its critic has started, or after 50 minutes
J=/root/.claude/projects/-home-user-obelisk-everything/0fc4ba0e-0779-5cca-a716-d5c54c505705/subagents/workflows/wf_7b2d5199-e8d/journal.jsonl
for i in $(seq 1 150); do
  r=$(python3 -I -c "
import json,sys
st={};res=set()
for l in open('$J'):
    try: e=json.loads(l)
    except Exception: continue
    if e.get('type')=='started': st[e['key']]=e['label']
    if e.get('type')=='result': res.add(e['key'])
ex=[k for k,v in st.items() if v.startswith('extract:')]
print(sum(1 for k in ex if k in res), len(ex), int(any(v=='critic' for v in st.values())))
")
  set -- $r
  if [ "$1" -ge 17 ] || [ "$3" = "1" ]; then echo "A: extract results $1 of $2 started; critic started=$3"; exit 0; fi
  sleep 20
done
echo "A watcher timed out: $r"
