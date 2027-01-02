"""Independent small checks of the categorical path construction."""
from itertools import permutations, product, combinations
from collections import Counter
from math import comb, prod
from sympy import Matrix, diag, sqrt, eye, I, expand
n=6
u=tuple(range(n))
def mul(a,b): return tuple(a[i] for i in b)
def inv(a): return tuple(a.index(i) for i in u)
G={a for a in permutations(u) if sum(a[i]>a[j] for i,j in combinations(u,2))%2==0}
triples={a for a in G if sum(x!=y for x,y in zip(a,u))==3}
assert len(G)==360 and len(triples)==40
assert {a for a in G if all(mul(a,b)==mul(b,a) for b in triples)}=={u}
derived={mul(mul(a,b),inv(mul(b,a))) for a,b in product(triples,repeat=2)}
assert triples<=derived
reach={u}
while True:
    more={mul(a,b) for a in reach for b in triples}-reach
    if not more: break
    reach.update(more)
assert reach==G
def dual(x): return tuple(4-i for i in x)
def orbit(x): return min(x,dual(x))
even=[x for x in product(range(5),repeat=n) if sum(x)%2==0]
D=Counter()
bits=set()
def dim2(x): return prod((1,3,4,3,1)[i] for i in x)
for x in even:
    if dual(x)==x:
        assert x==(2,)*n
        D[dim2(x)//4]+=2
    elif x<dual(x):
        D[dim2(x)]+=1
        if dim2(x)==1: bits.add(x)
assert sum(d*m for d,m in D.items())==12**6//4 and D[1]==32
assert {x for x in bits if all(orbit(mul(x,a))==x for a in triples)}=={(0,)*6}
sq=list(product((0,2),repeat=n))
assert len(set(map(orbit,sq)))==len(sq)
assert sum(2**x.count(2) for x in sq)==729
print('A6 order, 3-cycles, local tuples, B simples, B invertibles, B dimension:',len(G),len(triples),len(even),sum(D.values()),D[1],sum(d*m for d,m in D.items()))
# Unscaled exchange by a primitive cube root in the two-dimensional three-spin sector.
P=diag(1,0)
F=Matrix([[1,sqrt(2)],[sqrt(2),-1]])/sqrt(3)
U=diag((-1+I*sqrt(3))/2,1)
V=(F*U*F).applyfunc(expand)
Q=F*P*F
def zero(A): return not any(A.applyfunc(expand))
assert zero(U*V*U-V*U*V) and zero(U**3-eye(2)) and zero(V**3-eye(2))
assert not zero(P*Q-Q*P)
gates=(U,V,U**2,V**2)
counts=[]
for l in range(5):
    hits=0
    for w in product(range(4),repeat=l):
        perm=list(range(3))
        for i in w:
            j=i%2
            perm[j],perm[j+1]=perm[j+1],perm[j]
        if perm!=[0,1,2]: continue
        b=eye(2)
        for i in w: b=(b*gates[i]).applyfunc(expand)
        hits+=int(zero(b*P-Q*b))
    counts.append(hits)
assert counts[:4]==[0]*4 and counts[4]>0 and zero(U**2*V**2*P-Q*U**2*V**2)
print('SU(2)_4 exact pure projector transports, length 0..4:',counts)
# Independent combinatorial test of the run construction. Projective routing
# of each square uses a transposition, actual square permutation is identity.
for k in range(1,8):
    best={}
    for support in product(range(2),repeat=2*k):
        route=list(range(2*k+1))
        r=j=0
        while j<len(support):
            if not support[j]:
                j+=1
                continue
            h=j
            while j<len(support) and support[j]: j+=1
            r+=(j-h)//2
            seq=range(h,j)
            if h%2: seq=reversed(seq)
            for t in seq: route[t],route[t+1]=route[t+1],route[t]
        matches={i//2 for i in range(0,2*k,2)
                 if min(route[i:i+2])%2 and abs(route[i]-route[i+1])==1}
        # An odd terminal cut can leave extra matches only if the cut bound fails.
        assert len(matches)==r
        if support[::2]==support[1::2]:
            assert matches=={i for i,v in enumerate(support[::2]) if v}
        l=2*sum(support)
        best[l]=max(best.get(l,0),r)
    assert all(v==l//4 for l,v in best.items())
print('All bond sets through 15 strands, square routing and Boolean masks agree.')
