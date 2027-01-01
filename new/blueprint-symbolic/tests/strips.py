"""Independent negative controls for the complexity reductions."""
from pathlib import Path
import sys,itertools as I,random
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'compiler'))
from domain import Language
from twins import Twins

K=[[0,1],[1,0]];O=[[0]*2]*2
assert sum(Twins([1,1],[2,2],K).count((2,2)))==2
assert sum(Twins([1,1],[2,2],O).count((2,2)))==6
print('One missing pair. Two completions become six.')
sel=Twins([1,1],[2,2],O,1,(0,[1,0]))
ref=Twins([1,1],[2,2],O,1)
assert sum(sel.count([2,2],1))==3 and sum(ref.count([2,2],1))==6
assert sel.witness(sel.summary([0,-1])) is None
print('Selective cut 3 vs 6. Actor 0 then marker invalid.')
L=Language([1],[2],None);a,b=L.scan([-1,0]),L.scan([0,-1])
assert L.normalized(a)==L.normalized(b) and L.distinguish(a,b) is None
L=Language([1],[2],[1]);assert L.distinguish(a,b) is not None
print('Moving a transparent marker is observable at fixed cut and unobservable when free.')
rng=random.Random(241);runs=0
for n in range(1,7):
    for _ in range(8):
        W=[rng.randrange(1,7) for i in range(n)]
        Q=[v for i in W for v in (2,2*i)]
        blocks=[(2*i,2*i+1) for i in range(n)]
        vals={sum(2*w+1 for i,w in enumerate(W) if (bits>>i)&1) for bits in range(1<<n)}
        for k in range(sum(Q)+1):
            L=Language([1,0]*n,Q,[k],blocks)
            word=L.scan([-1]+list(range(0,2*n,2)))
            hit=L.witness(word)
            assert bool(hit)==(k in vals)
            if hit:assert all(hit[0][2*i:2*i+2] in ((0,0),(1,2*w)) for i,w in enumerate(W))
            runs+=1
print('Matching components, exact shared cuts vs all subset sums',runs)
def sparse(sets,m,k):
    n=len(sets);M=n+m
    def adj(i,j):
        i,j=sorted([i,j])
        return int(i<n<=j and j-n in sets[i])
    graph=[[adj(i,j) for i in range(M)] for j in range(M)]
    return Twins([1]*n+[0]*m,[2]*M,graph,k)
def exercise(sets):
    n=len(sets);t=sparse(sets,6,2)
    expected=[(i,j) for i,j in I.combinations(range(n),2) if set(sets[i]+sets[j])==set(range(6))]
    feasible=[]
    for i,j in I.combinations_with_replacement(range(n),2):
        c=[int(i==a)+int(j==a) for a in range(n+6)]
        for a in [i for i in range(n,n+6) for _ in range(2)]:
            if not t.guard(c,a):break
            c[a]+=1
        else:feasible.append((i,j))
    assert feasible==expected
    return len(expected)
masks=[(0,1,2),(3,4,5),(0,1,4),(2,3,5)]
for u in range(16):
    exercise([s for i,s in enumerate(masks) if u>>i&1]+[(i,) for i in range(6)])
print('Exact cover construction 16 images with singletons, including failures')
count=[0,0]
for sets in I.combinations(I.combinations(range(6),3),6):
    if not all(sum(i in v for v in sets)==3 for i in range(6)):continue
    count[int(exercise(sets)>0)]+=1
print('All six-element cubic systems of distinct triples, NO/YES',count)
assert all(count)
