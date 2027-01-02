"""Check a simulation invariant, independent of search order and pruning."""
from itertools import permutations
from pathlib import Path
from functools import cache
import json
assert __debug__
cert=json.loads(Path('cert.json').read_text())
aff=[]
for a,b,c in permutations(range(1,8),3):
    if c==a^b:continue
    for d in range(8):aff.append(tuple(x^d for x in (0,a,b,a^b,c,a^c,b^c,a^b^c)))
assert len(set(aff))==1344
seen=set()
# Construct adjacency by comparing all four-subsets instead of generating hits.
V=[v for v in range(256) if v.bit_count()==4]
E={3<<i:i for i in range(7)}
adj={x:[(y,E[x^y]) for y in V if x^y in E] for x in V}
pairs=[(x,y) for x in V for y in V if x<=y]
bit={256*x+y:1<<i for i,(x,y) in enumerate(pairs)}
root=bit[85*257]
checks=0
for C,sets in cert:
    assert len(set(C))==len(C)==7 and set(C)<=set(range(8))
    for p in aff:
        image=tuple(p[i] for i in C)
        assert image not in seen
        seen.add(image)
    keys={(r,p):[] for r in range(8) for p in range(2)}
    for r,p,U in sets:
        assert U and U==sorted(set(U))
        mask=sum(bit[v] for v in U)
        if (r,p)==(0,0):assert root&mask
        keys[r,p].append(mask)
    assert root in keys[0,0]
    @cache
    def transitions(v):
        x,y=divmod(v,256)
        targets=[0]*8
        for u,i in adj[x]:
            for w,j in adj[y]:
                targets[C[i]^C[j]]|=bit[256*min(u,w)+max(u,w)]
        return targets
    for r,p,U in sets:
        reachable=[0]*8
        for v in U:
            for i,t in enumerate(transitions(v)):reachable[i]|=t
        for a,S in enumerate(reachable):
            assert any(X&S==X for X in keys[r^a,1-p])
            checks+=1
assert seen==set(permutations(range(8),7))
print('independent verifier',len(seen),'labelings,',checks,'symbol containments')
