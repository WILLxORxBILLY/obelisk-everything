"""Exact small covering search, with an orbit reduction at the first edge only."""
from itertools import combinations
from math import comb
import json
def search(n):
    pts=range(n)
    obs=[(s,u) for s in combinations(pts,6) for t in combinations(s[1:],2) for u in [(s[0],*t)]]
    edges=list(combinations(pts,2))
    def hits(i,j):
        return sum(1<<k for k,(s,t) in enumerate(obs) if i in s and j in s and (i in t)!=(j in t))
    masks=[hits(i,j) for i,j in edges]
    act=(1<<len(obs))-1
    assert all(m.bit_count()==6*comb(n-2,4) for m in masks)
    def go(rem,start,limit):
        if not rem:return 1,()
        if not limit:return 0,None
        count=0;example=None
        for j in range(start,len(edges)-limit+1):
            q=rem&~masks[j]
            if q==rem or q.bit_count()>(limit-1)*masks[0].bit_count():continue
            c,e=go(q,j+1,limit-1)
            count+=c
            if c:example=(edges[j],)+e
        return count,example
    for b in range(1,len(edges)+1):
        c,e=go(act&~masks[0],1,b-1)
        if c:
            assert c*len(edges)%b==0
            return dict(n=n,obstructions=len(obs),minimum=b,number=c*len(edges)//b,firstEdgeWitness=[edges[0],*e])
print(json.dumps([search(n) for n in range(6,9)],indent=1))
