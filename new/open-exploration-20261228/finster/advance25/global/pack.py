"""Merge only completed trees. The three exceptions need the separate proof."""
from pathlib import Path
import sys,struct,runpy
from itertools import combinations_with_replacement
h=runpy.run_path('../../residual/proof/ledger.py')
src,out=map(Path,sys.argv[1:])
targets=list(map(int,Path('../../frontier24/lower/ledger/open.txt').read_text().split()))
assert len(set(targets))==len(targets)==5671
exc={8742,8743,9464}
good={}
for name in ['first','third','high','improve']:
    raw=[s.split() for s in (src/(name+'.log')).read_text().splitlines()]
    inp={int(v[0]) for v in raw}
    if name=='first':assert inp==set(targets)
    if name=='third':assert inp==set(failed[15:])
    if name=='high':assert inp==high
    if name=='improve':assert inp==set(targets)-exc-set(good)
    for i,row,t in h['readpass'](src,name):
        assert i not in good
        if row:good[i]=(112 if name=='improve' else 92,row,t)
    if name=='first':failed=sorted(inp-set(good))
    if name=='third':high={int(z[0]) for z in raw if z[3]=='0' and int(z[1])>=600}
    print(name,len(inp),sum(int(z[3]) for z in raw),*(sum(int(z[j]) for z in raw) for j in (4,5,6)))
assert set(good)==set(targets)-exc
v=bytearray();s=['id,mode,left,right,nodes,slabs,tables,depth,accepted,margin,excluded,local,refresh']
tot=[0]*7
for i,(a,b) in enumerate(combinations_with_replacement(range(734),2)):
    if i not in good:continue
    m,r,t=good[i];assert (a,b)==r[:2]
    e,k,x=h['verify'](t,r)
    s.append(','.join(map(str,(i,m,*r,e,k,x))))
    v+=struct.pack('<II',i,len(t))+t
    tot=[u+p for u,p in zip(tot,[r[2],r[3],r[4],r[6],e,k,x])]
print(len(good),'totals',*tot)
h['encode'](v,out/'ledger.zst')
(out/'roots.csv').write_text('\n'.join(s)+'\n')
