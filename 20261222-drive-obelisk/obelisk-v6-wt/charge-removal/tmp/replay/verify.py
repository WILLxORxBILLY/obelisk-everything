"""Exact finite checks. Run with Python 3 and SymPy."""
from itertools import product, combinations
from collections import defaultdict
from math import comb
import sympy as s
def words(n): return list(product((-1,1),repeat=n))
def relative(w): return tuple(x*w[0] for x in w[1:])
def report(w): return (sum(w),relative(w))
def flip(w): return tuple(-x for x in w)
for n in range(1,11):
    seen=defaultdict(list)
    for w in words(n): seen[report(w)].append(w)
    B=[v for v in seen.values() if len(v)>1]
    assert all(len(v)==2 and v[1]==flip(v[0]) and sum(v[0])==0 for v in B)
    assert len(B)==(0 if n%2 else comb(n,n//2)//2)
    if n<=7:
        for k in range(1,n+1,2):
            for S in combinations(range(n),k):
                assert len({(relative(w),sum(w[i] for i in S)) for w in words(n)})==2**n
    print('legs',n,'labels',len(seen),'ambiguous pairs',len(B))
# Controlled charge transfer: V|w> = |complement w>|report(w)>.
# Distinct surviving words make V isometric even when outlet labels collide.
W=words(2)
labels=list(dict.fromkeys(map(report,W)))
d=len(labels)
V=s.zeros(4*d,4)
for j,w in enumerate(W): V[W.index(flip(w))*d+labels.index(report(w)),j]=1
assert V.T*V==s.eye(4)
Q=s.diag(*[sum(w) for w in W])
E=s.diag(*[r[0] for r in labels])
kron=s.kronecker_product
assert (kron(Q,s.eye(d))+kron(s.eye(4),E))*V==s.zeros(4*d,4)
F=s.eye(4)[::-1,:]
L=s.zeros(d,d)
for j,(q,r) in enumerate(labels): L[labels.index((-q,r)),j]=1
assert kron(F,L)*V==V*F
def survivor(a):
    v=V*a*V.T
    return s.Matrix(4,4,lambda j,k:sum(v[j*d+i,k*d+i] for i in range(d)))
for j in range(4):
    a=s.eye(4)[:,j]
    assert survivor(a*a.T)==F*a*a.T*F
X=s.zeros(4);X[1,2]=X[2,1]=1
assert X*Q==Q*X and F*X*F==X
for b in (1,-1):
    psi=s.Matrix([0,1,b,0])/s.sqrt(2)
    rho=psi*psi.T
    before=s.diag(0,s.Rational(1,2),s.Rational(1,2),0)
    after=survivor(rho)
    assert (X*before).trace()==0 and (X*after).trace()==b
    assert sum(abs(k)*n for k,n in (after-before).eigenvals().items())/2==s.Rational(1,2)
    print('exchange',0,'to',b,'trace distance',s.Rational(1,2))
# Single-bit sharp export with deliberately scrambled survivor.
# Check every matrix unit on three route bits.
D=8
for i in range(3):
    U=s.zeros(2*D,D)
    for j in range(D): U[2*(D-1-j)+((j>>i)&1),j]=1
    assert U.T*U==s.eye(D)
    for j,k in product(range(D),repeat=2):
        C=U[:,j]*U[:,k].T
        B=C[0::2,0::2]+C[1::2,1::2]
        assert (B==s.zeros(D))==bool(((j^k)>>i)&1)
print('Discarding a sharp leg kills all cross-bit matrix units.')
p=s.Matrix([2,1,0,0])/2
q=s.Matrix([2,0,1,0])/2
U=s.Matrix([[1,0,0,0],[0,0,1,0],[0,1,0,0],[0,0,0,-1]])
assert U*p==q and U**2==s.eye(4) and U.det()==1
P=p*p.T; Q=q*q.T
assert U*P*U.T==Q
assert s.Matrix.hstack(P.reshape(16,1),Q.reshape(16,1)).rank()==2
print('Distinct response lines and proper half-turn verified.')
print('All checks passed.')
