"""Run from this directory after stock.py. Integers unless marked numerical."""
from fractions import Fraction as Q
from pathlib import Path
import json
import numpy as np

assert __debug__
# Cleared scalar bounds. Equality in the high-degree comparison requires u=1.
for a in range(1, 65):
    p=Q(a,128)
    for j in range(129):
        y=p*Q(j,256)
        assert (1-2*p)**2 <= (1-p)*(1-2*p+y)
        u=Q(j+16,32)
        left=u*u*(1-p)*(1-2*p+p*u*u)-(u-p)**2
        right=p*(u-1)**2*((1-p)*(1+u)**2-1)
        assert left==right>=0 and (left==0)==(u==1)
print('Scalar witnesses, both branches and equality, 8256 rational pairs PASS')

for k in range(1,257):
    p=Q(k,256)
    # Bell projections have eigenvalues 1 or 0. Include the full sector.
    assert (k*(1-p)+(256-k)*p)/512==p*(1-p)
print('All 256 nonempty Bell subset cardinalities PASS')

I=np.eye(16,dtype=np.int64)
eq=np.array_equal
basis=json.loads(Path('../../reference/data/plan.json').read_text())['basis']
for chart,key in enumerate('EU'):
    stock=json.loads(Path('../data/stock'+key+'.json').read_text())
    c=np.array(stock['rows'],dtype=np.int64)
    bits=(np.arange(256)[:,None]>>np.arange(8))&1
    signs=1-2*((bits@c)%2)
    assert eq(signs,signs.T) and eq(signs@signs.T,256*np.eye(256,dtype=np.int64))
    axes=[96,99]+[r[chart] for r in basis[:6]]
    roots=[I]
    for r in c:
        x=sum(int(r[axes[2*j+1]])<<j for j in range(4))
        z=sum(int(r[axes[2*j]])<<j for j in range(4))
        m=0*I
        for i in range(16):
            m[i^x,i]=(-1)**((i&z).bit_count())
        roots += [a@m for a in roots]
    J=np.array(roots)
    V=J.reshape(256,256)
    assert eq(V@V.T,16*np.eye(256,dtype=np.int64))
    assert np.all(J@J.transpose(0,2,1)==I)
    for y in range(1,256):
        S=J[y]
        # vec(J_x) is an eigenvector of J_y tensor J_y.
        assert eq(S@J@S.T,signs[y,:,None,None]*J)
        assert sum(signs[y]==1)==128
        skew=y in stock['charged']
        assert eq(S.T,(-1 if skew else 1)*S)
        hits=sum(y in frame for frame in stock['frames'])
        assert hits==int(not skew)
        assert eq((np.kron(S,S)).reshape(16,16,16,16).transpose(0,3,2,1),
                  ((-1 if skew else 1)*np.kron(S,S)).reshape(16,16,16,16))
    # Read a skew grade times the extra real comparison K on a local rebit.
    K=np.array([[0,-1],[1,0]],dtype=np.int64)
    I2=np.eye(2,dtype=np.int64)
    Z=np.eye(32,dtype=np.int64)
    A=np.kron(J[6],K)
    M=np.kron(J[6],I2)
    C=stock['charged']
    lengths={2:0,3:0}
    for y in C:
        u=y
        word=[]
        if signs[y,6]==1:
            z=next(j for j in C if signs[y,j]==signs[j,6]==-1)
            word.append(np.kron(J[z],I2))
            u=y^z
        assert u in C and signs[u,6]==-1
        word.extend([A,np.kron(J[u],I2)])
        H=np.kron(J[y],K)
        for T in word:
            Y=(Z+T)@H@(Z-T)
            assert not (Y%2).any()
            H=Y//2
        assert eq(H,M) or eq(H,-M)
        lengths[len(word)]+=1
    print(key,'helper comparison lengths',lengths)
    print(key,'256 orthogonal native Bell labels, 255 two-sector tests, 120 hidden signs PASS')

# Two-dimensional signed block. Order E, R, left helper, right helper.
K=np.array([[0,-1],[1,0]],dtype=np.int64)
D=np.eye(2,dtype=np.int64)
tensor=np.kron
def four(a,b,c,d):
    return tensor(tensor(a,b),tensor(c,d))
U=four(K,D,K,D)
V=four(D,K,D,K)
J=tensor(K,K)
H=np.eye(4,dtype=np.int64)
assert eq(U@V,V@U) and eq(U@V,tensor(J,J))
for s in (-1,1):
    for j in range(-8,9):
        state=tensor(H+s*J,8*H+j*J)  # denominator 128
        assert np.trace(state)==128 and np.trace(state@U@V)==16*s*j
        for a in (-1,1):
            for b in (-1,1):
                P=(I+a*U)@(I+b*V)  # denominator 4
                R=(P@state@P).reshape(4,4,4,4).trace(axis1=0,axis2=2) # denominator 2048
                assert np.trace(R)==64*(8+a*b*s*j)
                if abs(j)==8:
                    assert eq(32*R,np.trace(R)*(8*H+j*J))
print('Rebit helper, all local outcomes, 17 bias values, extremal marginal return PASS')

# Floating stress test only. Covers mixed products, random effects, and perturbations.
rng=np.random.default_rng(370112)
cases=0
def unitary(n):
    return np.linalg.qr(rng.normal(size=(n,n))+1j*rng.normal(size=(n,n)))[0]
def trd(x):
    return abs(np.linalg.eigvalsh(x)).sum()/2
for d,r in [(2,2),(3,4),(5,2)]:
    n=d*r
    for _ in range(80):
        s=np.diag(rng.dirichlet(np.ones(d)))
        t=np.diag(rng.dirichlet(np.ones(r)))
        Omega=np.kron(s,t)
        X=unitary(n)
        P=X[:,:rng.integers(1,n)]
        for error in (0,.005,.05):
            A=(1-error)*Omega+error*X[:,[0]]@X[:,[0]].conj().T
            e,u=np.linalg.eigh(A)
            W=(u*np.sqrt(np.maximum(0,e)))@u.conj().T@P
            G=W@W.conj().T
            p=G.trace().real
            tau=A.reshape(d,r,d,r).trace(axis1=0,axis2=2)
            beta=trd(A-np.kron(s,tau))
            B=G-np.kron(s,G.reshape(d,r,d,r).trace(axis1=0,axis2=2))
            c=4*p if p<=.5 else min(2,1+4*(1-p))
            assert trd(B)<=p*(1-p)+c*beta+1e-11
            cases+=1
print(cases,'floating perturbation checks, tolerance 1e-11 PASS')
