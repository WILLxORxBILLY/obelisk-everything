"""Single-owner serial poll. Optimize depth, then internal path evaluations.
The first result is an information cost. Neither result assumes a probability."""
from functools import lru_cache
from pathlib import Path
import json
from coverage7 import save

@lru_cache(None)
def solve(rows,left):
    if not rows or len(rows)>(1<<left):return None
    if len(rows)==1:return 0,0,rows[0]
    best=None
    for j in range(7):
        a,b=[tuple(x for x in rows if (x>>j&1)==u) for u in [0,1]]
        if not a or not b:continue
        u=solve(a,left-1);v=solve(b,left-1)
        if u and v:
            trial=(u[0]+v[0]+len(rows),1+max(u[1],v[1]),[j,u[2],v[2]])
            if best is None or trial[:2]<best[:2]:best=trial
    return best

def choose(rows):
    for d in range(8):
        q=solve(tuple(sorted(rows)),d)
        if q:return q
    raise AssertionError

def read(tree,x):
    depth=0
    while isinstance(tree,list):
        depth+=1
        tree=tree[1+((x>>tree[0])&1)]
    return depth,tree

def simulate(d,v):
    e=next(y for y in d['tests'] if y['good'])
    rows=e['rows'];w=e['word'];H=d['H'];table=dict(zip(rows,w))
    fwd={x:i for x,i in zip(rows,w)}
    rev={x:w[n-1] for n,x in enumerate(rows)}
    total,m,t=choose(rows);wide,height,u=choose(v['rows'])
    assert sum(read(t,x)[0] for x in rows)==total
    assert sum(read(u,x)[0] for x in v['rows'])==wide
    assert all(read(u,x)[1]==x for x in v['rows'])
    for n,x in enumerate(rows):
        r=read(t,x)[1];assert x==r
        i=fwd[r];y=x^H[i]
        assert x>>i&1 and rows[(n+1)%7]==y
        assert rev[read(t,y)[1]]==i
        # Rollback after interleaving another owner. Same actor still hits.
        assert y>>i&1 and fwd[y]!=i and y^H[i]==x
    # Automatic local recovery to a recognized row after any one lost
    # issued write is simply a fresh poll. A stale post-write retry is unsafe.
    for start in rows:
        x=start
        for _ in range(7):
            x^=H[table[read(t,x)[1]]]
        assert x==start
        for _ in range(7):
            x^=H[rev[read(t,x)[1]]]
        assert x==start
    print('lap',m,total,'all rows',height,wide,'stale replay',rows[0],rows[1],rows[0])
    return dict(lap=t,orbit=u,forward=fwd,inverse=rev,lapBound=m,total=total,orbitBound=height)
if __name__=='__main__':
    banks=json.load(open('banks.json'));V=json.load(open('reuse.json'))
    result={}
    for k,d in banks.items():
        print(k,end=' ');result[k]=simulate(d,V[k])
    save('owner.json',json.dumps(result,separators=(',',':'))+'\n')
