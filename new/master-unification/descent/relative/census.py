"""Propagation of the two cyclic thresholds through all 417199 subspaces."""
from pathlib import Path
import json
from collections import Counter
assert __debug__
M=json.loads(Path('../../quaternion/data/machine.json').read_text())
G=set(M['G'])
def b(x,y):return int((x in G)^(y in G)^((x^y) in G))
def category(U):
    # First hot pair is sufficient by the proved orthogonal criterion.
    for x in U:
        if x in G:
            for y in U:
                if y in G and b(x,y):
                    perp=[d for d in U if d and d not in G and not b(d,x) and not b(d,y)]
                    return 4 if any(b(d,e) for d in perp for e in perp) else 8
    return 0
def allsubsets(mask):
    cols=[i for i in range(8) if mask>>i&1]
    base=[1<<i for i in cols]
    free=[(j,1<<k) for j,i in enumerate(cols) for k in range(i+1,8) if k not in cols]
    for n in range(1<<len(free)):
        if n:
            j,k=free[(n&-n).bit_length()-1]
            base[j]^=k
        L=[0]
        for i in base:L+=[x^i for x in L]
        yield sum(1<<v for v in L)
tables=[[1<<(x^(a*b(x,a))) for x in range(256)] for a in [1<<i for i in range(8)]]
def values(W):
    while W:
        k=W&-W
        yield k.bit_length()-1
        W^=k
visits=0
for d in range(9):
    spaces={W for m in range(256) if m.bit_count()==d for W in allsubsets(m)}
    total=len(spaces)
    counts=Counter()
    component=[]
    while spaces:
        first=spaces.pop()
        orbit=[first]
        cell=category(list(values(first)))
        for W in orbit:
            v=list(values(W))
            for f in tables:
                R=sum(f[x] for x in v)
                if R in spaces:
                    spaces.remove(R)
                    orbit.append(R)
        counts[cell]+=len(orbit)
        if cell!=4:
            assert d<=6
            component.append((len(orbit)<<(8-d),cell))
    visits+=total
    guard=min(component,default=(0,0))[0]
    print(d,total,counts[0],counts[8],counts[4],guard,flush=True)
    assert not d or not component or guard>256
assert visits==417199
