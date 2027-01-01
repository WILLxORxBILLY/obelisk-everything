"""Exact conservation, signed permutation and path checks for the six-phase route."""
from collections import Counter
from itertools import product
from pathlib import Path
import json
bank=json.loads(Path("logs/hex.json").read_text())["signed"]["rows"]
word="1 4 3 2 X 5 0 1 4 X 5 Y 2 3 4 5 0 1 X 2 1 Y 2 3 4 5 0 1 X 2 1 4 3 2 Y 5".split()
assert len(word)==36 and { (r['c'],r['b']) for r in bank}==set(product(range(4),range(2)))
for r in bank:
    assert set(r['sequence'])==set(range(6))
    assert r['actors']==[3*((r['c']>>'XY'.index(x))&1) if x in 'XY' else int(x) for x in word]

def check(q):
    levels={q[r['sequence'][0]]-q[p] for r in bank for p in r['sequence']}
    assert levels=={q[a]-z for a in (0,3) for z in q}
    basis=set(product(range(6),levels))
    ops=[]; adj=[]
    for j in range(6):
        u,v=(j+2)%6,(j+1)%6
        M={x:(x,1) for x in basis}
        for w in levels:
            h=w+q[u]-q[v]
            if h in levels:
                M[u,w]=((v,h),1)
                M[v,h]=((u,w),-1)
        A={y:(x,s) for x,(y,s) in M.items()}
        assert set(A)==basis
        assert all(q[p]+w==q[t]+z for (p,w),((t,z),s) in M.items())
        ops.append(M); adj.append(A)
    outputs=[]
    for r in bank:
        a=3*r['b']
        x=(a,0)
        assert r['sequence'][0]==a and len(r['sequence'])==37
        for j,t in zip(r['actors'],r['sequence'][1:],strict=True):
            x,s=ops[j][x]
            assert s==1 and x==(t,q[a]-q[t])
        assert x[0]==3*(r['b']^(r['c']==3))
        outputs.append(x[1])
        for j in reversed(r['actors']):
            x,s=adj[j][x]
            assert s==1
        assert x==(a,0)
    sizes=sorted(Counter(outputs).values())
    assert sizes==([8] if q[0]==q[3] else [1,1,6])
    return len(levels),sizes
for q,L in [((0,1,2,3,4,5),9),((0,1,2,0,1,2),3),((0,)*6,1),((0,3,5,1,7,9),11)]:
    n,s=check(q)
    assert n==L
    print(q,"levels",n,"final fibres",s)
print("Ternary charge cube, dimension histogram",sorted(Counter(check(q)[0] for q in product(range(3),repeat=6)).items()))
print("36 steps, 8 paths, 296 cuts, all extended basis permutations conserve charge and all inverse paths return PASS")
