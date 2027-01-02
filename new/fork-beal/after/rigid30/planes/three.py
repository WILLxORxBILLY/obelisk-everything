"""Binary tests for Three.md. The mixed-term cancellation itself is symbolic."""
from itertools import product,combinations,combinations_with_replacement
from collections import Counter
from math import prod
from functools import reduce
from operator import xor

def add(xs):return reduce(xor,xs,0)
def dot(x,y):return (x&y).bit_count()%2
n=range(1,8)
P={a:tuple(x for x in n if not dot(a,x)) for a in n}
def det(a,b,c):return int(a!=b and c not in (a,b,a^b))
def presentation(A):
    C=Counter({0:1})
    for a in A:
        C=Counter(x^y for x in C.elements() for y in P[a])
    return C
counts=Counter()
for m in range(6):
    for A in combinations_with_replacement(n,m):
        C=presentation(A)
        assert sum(C.values())==3**m
        for h in range(8):
            assert C[h]%2==(int(h==0)+sum(1-dot(a,h) for a in A))%2
            counts[m, h in C]+=1
            if C[h]:continue
            if len(A)>=2 and len(set(A))>=2:
                assert len(A)==2 and h and all(dot(a,h)==0 for a in A)
            if len(A)>=2 and len(set(A))==1:
                assert dot(A[0],h)
            for a in A:
                for b in n:
                    assert (1-dot(a,h))*dot(b,h)==sum(det(a,b,c)for c in A)%2
print('active multisets and h by (size, attained)',sorted(counts.items()))
def terms(A):
    # Three h bits are 0..2. Three trigger pairs occupy 3..8.
    return [7]+[(1<<j)|(3<<(3+2*i))for i,a in enumerate(A) for j in range(3)if a>>j&1]
def multiply(T,v,contract):
    return add(1<<(t^b) for t in T for i in range(9)
               if (b:=1<<i)&v and bool(t&b)==contract)
checked=0
for A in combinations_with_replacement(n,3):
    if len(set(A))==1:continue
    T=terms(A)
    for d in range(1,512):
        assert multiply(T,d,True)
        assert multiply(T,d,False)
        checked+=1
print('normal multisets with span of planes three',checked//511,'nonzero directions and hyperplane normals',checked)
G=(0,1,2,4,8,15)
for a in range(1,16):
    assert len({(x^y,dot(a,x)) for x,y in product(G,repeat=2)})==25
print('coupled extra bits',15,'support each',25)
# Formal three-normal cross terms after grouping. Let
# p_AB=E(w_C w_B eta_A), q=E(w_C w_A eta_B), r=E(w_B w_A eta_C).
for p,q,r in product(range(2),repeat=3):
    ab=p^r; ba=q^r
    ac=p^q; ca=r^q
    bc=q^p; cb=r^p
    if ab==ba and ac==ca and bc==cb:
        assert not any((ab,ac,bc))
print('three-normal colour identities',8)
