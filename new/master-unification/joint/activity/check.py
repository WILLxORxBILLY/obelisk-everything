"""Exact integer cyclotomic and incidence checks. No numerical tolerances."""
import json,itertools
from pathlib import Path
from collections import Counter
from fractions import Fraction as Q
import sympy as s
from itertools import combinations,product
bank=json.loads(Path('data/spectrum.json').read_text())
F=bank['F']
def residue_zero(counts,K):
    # Sum counts[i] z^i vanishes at every primitive Kth root.
    x=s.Symbol('x')
    return s.rem(sum(c*x**j for j,c in enumerate(counts)),s.cyclotomic_poly(K,x),x)==0
def check(K,F):
    D=Counter((f-g)%K for f,g in product(F,repeat=2))
    r=len(F);lam=D[1]
    assert set(D[i] for i in range(1,K))=={lam} and D[0]==r
    mu=Q(K-r,r*(K-1))
    # Overlap and interpolation, reduced exactly modulo the cyclotomic polynomial.
    for j in range(1,K):
        z=Counter((j*(u-v))%K for u,v in product(F,repeat=2))
        z[0]-=r-lam
        assert residue_zero([z[i] for i in range(K)],K)
    for a in F:
        z=Counter((j*(a-f))%K for j in range(1,K) for f in F)
        z[0]-=K-r
        assert residue_zero([z[i] for i in range(K)],K)
    assert Q((K-1)**2*(r-lam),(K-r)**2)==1/mu
    print('K',K,'F',F,'mu',mu,'lambda',lam,'unrestricted coherent success',mu)
    return mu
def oracle(K,F,G):
    nodes=[{(g+f)%K for f in F} for g in G]
    union=set.union(*nodes)
    reached=nodes[0]
    for _ in nodes:
        reached=set.union(*(a for a in nodes if a&reached))
    # Independent rational incidence ranks for all detector identities.
    A=s.zeros(K+len(G),len(F)*len(G))
    D=s.zeros(K+len(G),len(G))
    for i,g in enumerate(G):
        D[K+i,i]=K
        for j in range(K):D[j,i]=1
        for z,f in enumerate(F):
            col=i*len(F)+z
            A[(g+f)%K,col]=1
            A[K+i,col]=1
    rank=A.rank()
    assert (rank==A.row_join(D).rank())==(len(reached)==K)
    return (len(union)==K,len(reached)==K)
assert F==[1,2,4]
K=7
mu=check(K,F)
valid=[G for t in [1,2,3] for G in combinations(range(K),t) if oracle(K,F,G)[1]]
assert [list(g) for g in valid]==bank['good']
assert sorted({(u+v)%K for u,v in product(F,repeat=2)})==list(range(1,K))
assert {(u+v+w)%K for u,v,w in product(F,repeat=3)}==set(range(K))
print('7-point orbit. Two-fold sum misses precisely zero. Connected tags',valid)
for cols in combinations(range(K),3):
    d=Counter()
    for a in itertools.permutations(cols):
        inv=sum(x>y for x,y in combinations(a,2))
        d[sum(v*w for v,w in zip(a,F))%K]+=(-1)**inv
    assert not residue_zero([d[i] for i in range(K)],K)
assert oracle(6,[0,1,2],[0,3])==(True,False)
print('All 35 three-column minors nonzero. Covered disconnected menu K=6 fails.')
for K,F in [(3,[0,1]),(13,[0,1,3,9]),(21,[0,1,4,14,16])]:
    check(K,F)
    assert oracle(K,F,[(-f)%K for f in F])[1]
for K in range(3,11):
    for r in range(2,K):
        t=(K-2)//(r-1)+1
        assert oracle(K,list(range(r)),[i*(r-1)%K for i in range(t)])[1]
n=0
for e,p in product([Q(i,40) for i in range(41)],[Q(i,40) for i in range(1,41)]):
    B=e+(1-e)*mu
    coherent=min(1,B/p)
    diagonal=mu+(1-mu)*min(1,e/p)
    assert mu<=diagonal<=coherent<=1
    if p<=B:assert p*coherent==B*(p/B)
    elif B<1:assert p==B+(1-B)*((p-B)/(1-B))
    n+=1
print('Consecutive spectra K=3 to 10 and',n,'rational calibration pairs PASS')

# Exact Gram projection, all minimum periodic spectra and perturbations of weights.
assert set(valid)=={tuple(sorted((h-f)%7 for f in bank['F'])) for h in range(7)}
for K,F in [(3,[0,1]),(7,[1,2,4]),(13,[0,1,3,9]),(21,[0,1,4,14,16])]:
    r=len(F)
    # Coordinates z[1..K-1], with z0 = negative sum. C maps to column sums.
    Z=s.Matrix.vstack(-s.ones(1,K-1),s.eye(K-1))
    Y=s.Matrix.vstack(*(Z[(f-g)%K,:] for g in F for f in F))
    C=s.kronecker_product(s.eye(r),s.ones(1,r))*Y
    # Positive sign below proves the projection ratio bound, rank gives equality.
    D=(r-1)*Y.T*Y-C.T*C
    assert D.is_positive_semidefinite and D.rank()==K-r
    # Nonuniform weights expose a larger projection via a rational perturbation.
    X=Q(1,100)
    w=[Q(2,r+1)]+[Q(1,r+1)]*(r-1)
    T=[Q(a)-X/(r*(r-1)) for a in [1,-1]+[0]*(r-2)]
    assert X+(r-1)*sum(T)==0
    norm=sum(a*(X**2+(r-1)*t**2) for a,t in zip(w,T))
    proj=sum(a*(X+(r-1)*t)**2 for a,t in zip(w,T))/r
    assert proj/norm>Q(r-1,r)
    print('K',K,'conjugate Gram gap PSD, nullity',r-1,'optimal rejection',Q(1,r),'nonuniform control worse')
