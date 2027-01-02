"""Expand lifted incidences independently by directed endpoint sorting."""
import json
from pathlib import Path
rows=json.loads(Path('w47.json').read_text())
cols={}
for i,(w,j,*f)in enumerate(rows):
 v=[(t,j^(k%2))for k,t in enumerate(f)]
 for a,b in zip(v,v[1:]+v[:1]):
    e=tuple(sorted((a,b)))
    cols.setdefault(e,[0]*len(rows))[i]=w if a<b else -w
cols=dict(sorted(cols.items()))
assert len(cols)==77 and all(sum(c)==0 for c in cols.values())
for i in range(len(rows)):
 assert sum(bool(c[i]) for c in cols.values())==4
 assert sum(sum(c)-c[i]!=0 for c in cols.values())==4
 assert sum(sum(c)-2*c[i]!=0 for c in cols.values())==4
