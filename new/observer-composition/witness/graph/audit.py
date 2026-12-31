"""Independent exact comparison with graph observability and five-axis geometry."""
from itertools import permutations, product, combinations
from fractions import Fraction as F
from math import isqrt

def pattern(w):
    d={}
    return tuple(d.setdefault(v,len(d)) for v in w)

def typed_cost():
    C=range(3)
    maps=list(permutations(C))
    # A transmitted word has a proper colour name only relative to anchors.
    available={}
    for m in range(4):
        base=tuple(range(m))
        for k in range(7):
            reps={}
            for suffix in product(C,repeat=k):
                w=base+suffix
                key=pattern(w)
                reps.setdefault(key,w)
                assert any(tuple(p[i] for i in reps[key])==w for p in maps)
            n=len(reps)
            assert n==(1 if k==0 else [(3**k+3)//6,(3**k+1)//2,3**k,3**k][m])
            available[m,k]=n
    for classes,expected in [(3,[3,2,1]),(10,[4,3,3]),(64,[6,5,4])]:
        need=[min(k for k in range(7) if available[m,k]>=classes) for m in range(3)]
        assert need==expected
        print("classes",classes,"minimum added ternary places with 0/1/2 references",need)
    # Every full schedule using all three names has precisely six colourings.
    w=(0,1,2,0,1,0,1,2,0,1)
    orbit={tuple(p[i] for i in w) for p in maps}
    for m,n in enumerate([6,2,1]):
        lawful=[u for u in orbit if pattern(tuple(range(m))+u)==pattern(tuple(range(m))+w)]
        assert len(lawful)==n
    # Smallest simple unprecoloured equality tester, with two ordered terminals.
    vertices=range(4)
    pairs=list(combinations(vertices,2))
    for mask in range(64):
        edges=[e for i,e in enumerate(pairs) if mask>>i&1]
        support={(z[0],z[1]) for z in product(C,repeat=4) if all(z[i]!=z[j] for i,j in edges)}
        if support=={(i,i) for i in C}:assert len(edges)>=5 and set(edges)==set(pairs)-{(0,1)}
    edges=[(0,2),(1,2),(0,3),(1,3),(2,3)]
    assert {(z[0],z[1]) for z in product(C,repeat=4) if all(z[i]!=z[j] for i,j in edges)}=={(i,i) for i in C}
    print("Six sensor permutations reduced to two or one. Four vertices and five edges test equality.")

# Sign and source of each local output in Claude's exact order of the axes.
def image(axis,x):
    if axis==0:return 1,x^4
    if axis==1:return (-1 if x&4 else 1),x
    s=1 if x&4 else -1
    if axis==2:return s*(1 if x&1 else -1),x^5
    s*=1 if x&2 else -1
    if axis==3:return s,x^7
    return s*(-1 if x&1 else 1),x^6
def act(j,u):
    return tuple(s*u[p] for s,p in (image(j,x) for x in range(8)))
def dot(u,v):return sum(a*b for a,b in zip(u,v))
def mixture(h,T):
    # Decompose rational residual exactly by a greedy sum of integer squares.
    gap=T*T-dot(h,h)
    assert gap>=0
    num=gap.numerator*gap.denominator
    gs=[]
    while num:
        w=isqrt(num)
        gs.append(F(w,gap.denominator))
        num-=w*w
    assert dot(gs,gs)==gap
    basis=[tuple(int(i==j) for i in range(8)) for j in range(8)]
    rows=[]
    for e in basis:
        cols=[act(j,e) for j in range(5)]
        rows.append(tuple(T*e[i]+dot(h,[c[i] for c in cols]) for i in range(8)))
        rows.extend(tuple(g*v for v in e) for g in gs)
    whole=sum(dot(u,u) for u in rows)
    leans=[sum(dot(u,act(j,u)) for u in rows) for j in range(5)]
    assert whole==16*T*T and leans==[16*T*v for v in h]
    return tuple(v/whole for v in leans)
def geometry():
    T=F(3)
    hs=[(F(0),)*10]+[tuple(F(int(i==j),5) for j in range(10)) for i in range(10)]
    hs.extend(tuple(F((i+2*j)%7-3,8) for j in range(10)) for i in range(7))
    ads=[mixture(h[:5],T)+mixture(h[5:],T) for h in hs]
    for i,j in combinations(range(len(hs)),2):
        eu=sum((u-v)**2 for u,v in zip(ads[i],ads[j]))
        fro=2*sum((u-v)**2 for u,v in zip(hs[i],hs[j]))
        assert 2*T*T*eu==fro
    print("All 153 distances from 18 symmetric zero-diagonal coefficient arrays pass in two five-axis blocks.")
if __name__=='__main__':
    if not __debug__:raise RuntimeError("Assertions are required")
    typed_cost()
    geometry()
