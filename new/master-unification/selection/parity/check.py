"""Integer matrix and rational checks, no floating-point fitting."""
from fractions import Fraction as Q
from itertools import product
import numpy as np

assert __debug__
d=16
D=d*d
I=np.eye(d,dtype=np.int64)
H=range(d)
A=range(D)

def sign(x):
    return 1-2*(x.bit_count()%2)
def B(a,b):
    return ((a>>4)&b)^((b>>4)&a)
J=np.zeros((D,d,d),dtype=np.int64)
for b in A:
    for x in H:
        y=x^(b%16)
        J[b,y,x]=sign(y&(b>>4))
G=J.reshape(D,D)
ID=np.eye(D,dtype=np.int64)
chi=np.array([[sign(B(a,b)) for b in A] for a in A],dtype=np.int64)
assert np.array_equal(G@G.T,d*ID)
assert np.array_equal(chi@chi.T,D*ID)
for a in A:
    assert np.array_equal(J[a]@J@J[a].T, chi[a,:,None,None]*J)
    assert np.array_equal(J[a]@J, J[np.arange(D)^a]*np.array([sign((a%16)&(b>>4)) for b in A])[:,None,None])
    assert np.array_equal(J[a]@J[a].T,I)
print('PASS all 65,536 signed products, Bell characters and individual waste-share marginals')

# sqrt(d) times the actual contact, with outputs ordered visible, memory
V=np.block([[J[i*d+j] for i in H] for j in H])
assert np.array_equal(V.T@V,d*ID)
for i in H:
    w=V[:,i*d:(i+1)*d].sum(axis=1).reshape(d,d)
    assert np.array_equal(w,np.array([[sign(i&x) for x in H]]*d))
for x,y in product(H,repeat=2):
    assert np.array_equal(J[:,:,x].T@J[:,:,y], d*I*(x==y))
print('PASS installed contact, clean rank-one pass, tracial reset on every matrix unit')

# Directly restrict the exact address permutation to each Bell bra. For each b=(j,i),
# the vectorized Bell bra has support (u2,u3)=(u^j,u). Undo the decoder:
# u1=s^j, u2=u1^r, u3=u1^t. For fixed differences (r,t), this gives
# J_b up to an overall sign shared by every logical input s.
for r,t in product(H,repeat=2):
    for i in H:
        j=r^t
        b=i*d+j
        M=np.zeros_like(I)
        for s in H:
            x=s^r^t
            M[x,s]=J[b,x^r,x^t]
        assert np.array_equal(M,sign(r&i)*J[b])
print('PASS Core XI three-address permutation contracted onto every supported Bell bra')

for name,seed in [('flat',[0,1,2,4,8,15]),('stabilizer',[0])]:
    v=I[seed].sum(axis=0)
    w=G@np.outer(v,v).reshape(D)
    k=len(seed)
    assert w[0]==k and w@w==d*k*k
    assert np.count_nonzero(w[1:])==(135 if name=='flat' else 15)
    alpha=Q(int(abs(w[1:]).max()),k)
    assert alpha==(Q(1,3) if name=='flat' else 1)
    orbit=J@v
    assert np.array_equal(orbit.T@orbit,d*k*I)
    for a in range(1,D):
        rows=orbit[chi[a]==1]
        # d times the conditional density for the half-cell, scaled by k.
        assert np.array_equal(rows.T@rows, (d//2)*(k*I+w[a]*J[a]))
    print(name,'PASS 255 half-space effects, largest half-pass distance',alpha/2,'joint',alpha/4)

for r in range(9):
    M=1<<r
    for num in range(1,1025):
        p=Q(num,1024)
        q=M*p
        k=int(q)
        e=q-k
        F=k*(1/q-Q(1,M))+max(0,e/q-Q(1,M))
        # Linear support check against every possible positive-set cardinality.
        assert F==max(min(1,a/q)-Q(a,M) for a in range(M+1))
        assert F<=1-p and F<=1-Q(1,M)
print('PASS 9,216 rank/acceptance pairs checked against all positive-set sizes')

for n in [3,5,9,13]:
    for lam in [Q(0),Q(1,3),Q(-1,3),Q(1)]:
        # Common denominators avoid roundoff in the proper marginal checks.
        w=np.array([lam.denominator+sign(j)*lam.numerator for j in range(1<<n)])
        one=np.arange(1<<n)
        for i in range(n): assert np.all(w+w[one^(1<<i)]==2*lam.denominator)
        passed=[sum(int(w[(x<<1)|s]) for x in range(1<<(n-1)) if sign(x)>0) for s in (0,1)]
        assert Q(sum(passed),int(w.sum()))==Q(1,2)
        assert Q(passed[0]-passed[1],sum(passed))==lam
print('PASS noisy parity, proper erasures, half-pass signal for 3,5,9,13 registers')
for r in range(9):
    M=1<<r
    for L in [1,2,3,8,17,64,256,257]:
        m=min(M,L)
        for p in [Q(1,256),Q(1,M),Q(1,3),Q(1,2),Q(1)]:
            # Number the syndrome cells by the first r bits of b.
            # Select one inverse address c in each chosen cell, use label 0 on extras.
            q=M*p
            weights=[min(1,q/m) if c<m else (q-m)/(M-m) if q>m else Q(0) for c in range(M)]
            assert sum(weights)==q
            correct=sum(weights[b%M] for b in A if b==(b%M if b%M<m else 0))
            assert correct/(D*p)==min(M,L/p)/D
print('PASS correction policy at 360 combinations of rank, label count and probability')
