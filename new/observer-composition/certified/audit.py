from receive import *
from itertools import permutations, product
from collections import Counter
import json
def frame(e):
    return lambda x,y:add(v for v in e if dot(x,v)*dot(y,v))
def read(m,n):
    return Wire(n,lambda x,y,z:dot(m(x,y),z))
def encode(m,n):
    return sum(dot(m(a,b),c)<<i for i,(a,b,c) in enumerate(combinations(axes(n-1),3)))
def table(n,d):
    e=axes(n)
    out=[[a&b for a in e] for b in e]
    for k,t in enumerate(combinations(range(n-1),3)):
        if d>>k&1:
            for i,j,l in permutations(t+(n-1,),3):
                out[i][j]^=1<<l
    rows=[[lin(row,x) for row in out] for x in range(1<<n)]
    return lambda x,y:lin(rows[x],y)
def change(n):
    """Generate the two-spare population without using candidate counts."""
    v=axes(n)
    # A=B=3,C=1. Absorb the B plane by the last A axis.
    e=[1|8|16|32|64,2|8|16|32|64,4|8|16|32|64]
    u=[e[0],e[1],e[2]^24,e[2]^48,e[2]^40]+[1<<i for i in range(7,n+2)]
    p=[sum(dot(a,b)<<i for i,b in enumerate(u)) for a in axes(n+2)]
    assert all(dot(a,b)==(i==j) for i,a in enumerate(u) for j,b in enumerate(u))
    def orbit(e):
        seen={tuple(sorted(e))};todo=list(seen)
        while todo:
            t=todo.pop()
            for a in range(1,1<<n):
                if dot(a,a):continue
                x=tuple(sorted(v^(dot(a,v)*a) for v in t))
                if x not in seen:seen.add(x);todo.append(x)
        return {encode(frame(t),n):t for t in seen}
    return orbit(v),orbit(p)
