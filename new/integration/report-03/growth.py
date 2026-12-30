"""Exact integer controls for partial sharp growth. -1 denotes a missing edge."""
from itertools import product
from math import comb
from pathlib import Path
import json,sys
def fibres(letters):
    n=len(letters[0])
    return [[tuple(x for x,z in enumerate(f) if z==y) for f in letters] for y in range(n)]
def counts(letters,T):
    F=fibres(letters)
    v=[1]*len(F); rows=[v]
    for _ in range(T):
        v=[max([v[y]]+[sum(v[x] for x in s) for s in sets]) for y,sets in enumerate(F)]
        rows.append(v)
    return rows
def degree(letters):
    F=fibres(letters)
    nodes=range(len(F))
    reach=[{x}|{f[x] for f in letters if f[x]>=0} for x in nodes]
    for k in nodes:
        for x in nodes:
            if k in reach[x]:reach[x].update(reach[k])
    comp=[frozenset(y for y in reach[x] if x in reach[y]) for x in nodes]
    if any(len(comp[y].intersection(s))>1 for y in nodes for s in F[y]):return None
    deg={}
    for c in sorted(set(comp),key=lambda c:-len(reach[next(iter(c))])):
        deg[c]=max([0]+[deg[comp[x]]+int(bool(c.intersection(s))) for y in c for s in F[y] for x in s if x not in c])
    return [deg[q] for q in comp]
plans={}
for k in range(1,6):
    a=[[j if x in (j,j-1) else -1 for x in range(k+1)] for j in range(1,k+1)]
    assert degree(a)==list(range(k+1))
    v=counts(a,32)
    assert all(u==sum(comb(t,i) for i in range(j+1)) for t,row in enumerate(v) for j,u in enumerate(row))
    plans[str(k)]=dict(letters=a,values=list(map(sum,v)))
a=[[0,0],[1,1]]
assert degree(a) is None and list(map(sum,counts(a,32)))==[2**(t+1) for t in range(33)]
plans['reset']=dict(letters=a,values=list(map(sum,counts(a,32))))
a=[[(j+1)%4 if j//2!=b else j for j in range(4)] for b in [0,1]]
assert degree(a) is None and sum(counts(a,6)[6])==68
plans['0011']=dict(letters=a,values=list(map(sum,counts(a,32))))
stats={'bounded':0,'linear':0,'exponential':0}
for letters in product(list(product([-1,0,1],repeat=2)),repeat=2):
    d=degree(letters); v=counts(letters,8)
    if d is None:key='exponential'
    else:key='linear' if max(d)>0 else 'bounded'
    assert (v[-1]==v[-2])==(key=='bounded')
    stats[key]+=1
assert stats['bounded']==49
p=Path('data/growth.json')
s=json.dumps(dict(plans=plans,stats=stats),indent=1)+'\n'
if '--write' in sys.argv:p.write_text(s)
assert p.read_text()==s
print('Sharp components',stats,'Pascal families degree 1 to 5, reset and 0011 guest controls')
