"""Closure of actual ordered receipts in the fixed-profile experiment."""
from itertools import combinations,product
from collections import Counter
from functools import cache
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'partition'))
from model import B, Q, T, recipe, seeds, spans

def consequences(D,external=True,selfcase=True):
    C=set(D)|{(y,x) for x,y in D}
    for x,y in D:
        z=x^y
        assert B(x,y)
        for a,b in [(x,y),(y,x)]:
            for p,w in C:
                if p!=a or (w==b and not selfcase) or (w!=b and not external):
                    continue
                k=b if B(w,b) else z
                assert B(w,k)
                yield w,k

def saturation(D,**kw):
    D=set(D)
    stages=[D]
    while True:
        E=D|set(consequences(D,**kw))
        if E==D:
            return stages
        D=E
        stages.append(D)

def bank(r):
    V=list(range(1,1<<r))
    return V,[(x,y) for x,y in combinations(V,2) if B(x,y)]

def tree(r):
    S=seeds(r)
    edges=[(1,2),(2,5),(5,8),(8,4)]
    for a,b in zip(S[5::2],S[6::2]):
        edges.extend([(2,b),(b,a)])
    return edges

@cache
def complete(h):
    """Close a connected block under positive sums, by bitsets in rank four."""
    W=[a for a in range(1,16) if h>>a&1]
    for j,x in enumerate(W):
        for y in W[:j]:
            if B(x,y) and not (h>>(x^y)&1):
                W.append(x^y)
                h|=1<<(x^y)
    return h

def add(blocks,e):
    v=e
    while True:
        u=next((a for a in blocks if a&v),None)
        if u is None:
            return tuple(sorted(blocks+(v,)))
        blocks=tuple(a for a in blocks if a!=u)
        v=complete(v|u)

def enumerate4():
    V,E=bank(4)
    bits=[complete((1<<x)|(1<<y)) for x,y in E]
    for k in range(1,5):
        total=win=largest=0
        for c in combinations(range(len(E)),k):
            blocks=()
            for i in c:
                blocks=add(blocks,bits[i])
            largest=max(largest,max(t.bit_count() for t in blocks))
            win+=blocks==(65534,)
            total+=1
        print('rank 4 sets of',k,'unordered seeds',total,'maximum component',largest,'full',win)
        assert bool(win)==(k==4)
    # Direct Horn updates independent of the component optimization.
    trials=list(combinations(E,2))+[tuple(tree(4))]
    for seed in trials:
        d=saturation(seed)[-1]
        blocks=()
        for x,y in seed:
            blocks=add(blocks,complete((1<<x)|(1<<y)))
        assert d=={(x,y) for x,y in product(V,repeat=2) if B(x,y)
                   and any(b>>x&1 and b>>y&1 for b in blocks)}
    print('Direct closure agrees on all 1770 two-seed sets and the four-seed tree.')

def small():
    V,E=bank(2)
    L=sorted(E+[(b,a) for a,b in E])
    R=[]
    for mask in range(64):
        D={p for i,p in enumerate(L) if mask>>i&1}
        if set(consequences(D))<=D:
            R.append(mask)
    assert R==[0,63]
    print('Plane | fixed sets among all 64 directed relations',R)
    seed={(1,2)}
    assert saturation(seed,selfcase=False)==[seed]
    assert len(saturation(seed,external=False)[-1])==6
    print('Plane | actual directed receipts by minimum closure stage',
          [sorted(s) for s in saturation(seed)])
    for r in (4,6,8,10):
        S=seeds(r)
        edges=tree(r)
        assert len(edges)==r and all(B(a,b) for a,b in edges)
        assert set(sum((list(p) for p in edges),[]))==set(S)
        assert len(spans(x+((1-Q(x))<<r) for x in S))==2<<(r)
        assert len(recipe(S))==(1<<r)-1
        print('rank',r,'| seed tree',edges,'| generated',(1<<r)-1)
    steps=saturation(tree(4))
    assert len(steps[-1])==120
    print('Rank four | full directed closure sizes',[len(s) for s in steps])
    print('Rank four | only follow each child back to its makers',
          len(saturation(tree(4),external=False)[-1]),'of 120')
    # Two noninteracting seed triangles inside one connected comparison graph.
    D=saturation([(1,2),(5,8)])[-1]
    assert len(D)==12 and (2,5) not in D and B(2,5)
    print('Two components locally closed, missing 2 -> 5')
if __name__=='__main__':
    small()
    enumerate4()
