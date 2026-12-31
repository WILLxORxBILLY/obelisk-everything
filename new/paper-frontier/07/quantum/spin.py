"""Exact tests use dyadics with bounded binary64 integer numerators.
Entropy tests, eigensolvers and random controls are floating point."""
import numpy as np
from itertools import product
from math import log2, sqrt
from functools import reduce

X=np.array([[0,1],[1,0]],dtype=complex)
Z=np.diag([1.,-1.])
J=X@Z
I=np.eye(2)
def kron(*A): return reduce(np.kron,A)
Q=[kron(X,I,I),kron(Z,I,I),kron(J,I,J),kron(J,J,X),kron(J,J,Z)]
U=np.eye(8)
def equal(A,B): assert np.array_equal(A,B)
def adj(A): return A.conj().T
def q(a): return sum(z*M for z,M in zip(a,Q,strict=True))
def means(R): return np.array([np.trace(R@M).real for M in Q])
def tau(a): return (U+q(a))/8

for j,A in enumerate(Q):
    equal(A,adj(A))
    equal(A@A,U)
    assert np.trace(A)==0
    for B in Q[:j]: equal(A@B,-B@A)
equal(reduce(np.matmul,Q),U)
n=0
for a0 in product(range(-3,4),repeat=5):
    g2=16-sum(i*i for i in a0)
    if g2<0: continue
    W=4*U+q(a0)
    a=np.asarray(a0)/4
    # append g2 copies of the identity for the gap
    equal(W@adj(W)+g2*U,2*16*8*tau(a))
    R=tau(a)
    equal(means(R),a)
    K=np.array([[np.trace(R@A@B) for B in Q] for A in Q]).real-np.outer(a,a)
    equal(K,np.eye(5)-np.outer(a,a))
    n+=1
print('exact 5-axis Gram fillings, leans and defects',n)
P=(U+1j*Q[0]@Q[1]@Q[2])/2
N=U-P
equal(P@P,P)
equal(P,adj(P))
assert np.trace(P)==4
equal(P@Q[3],Q[3]@N)
# With input S=P/4 the optimal transfer keeps half of P, sends half
# averaged over three reflections, and passes N unchanged.
Bs=[Q[i]@Q[3]@P for i in range(3)]
for i,B in enumerate(Bs):
    equal(B@adj(B),N)
    equal(adj(B)@B,P)
    for j in range(3):
        equal(B@Q[j],(-1 if i==j else 1)*Q[j]@B)
def six(R):
    return 3*P@R@P+sum(B@R@adj(B) for B in Bs)+6*N@R@N
equal(3*P+sum(adj(B)@B for B in Bs)+6*N,6*U)
# Commuting sign operators on the full 64-dimensional rectangular
# operator space. Product restricted N <- P is minus identity.
ops=[np.kron(A.T,A) for A in Q[:3]]
proj=np.kron(P.T,N)
equal(reduce(np.matmul,ops)@proj,-proj)
joint=[]
for s in product([1,-1],repeat=3):
    block=proj@reduce(np.matmul,[(np.eye(64)+sign*O)/2 for sign,O in zip(s,ops)])
    equal(block@block,block)
    if np.trace(block)>0: joint.append((sum(s),int(np.trace(block).real)))
assert max(joint)[0]==1 and sum(t for _,t in joint)==16
print('exact opposite-chirality restricted spectrum (sum, multiplicity)',sorted(joint))
cnt=0
for a0 in product(range(-4,5),repeat=3):
    a=np.array([*a0,0,0])/4
    if a@a>1: continue
    R=(U+q(a))@P/4
    equal(means(R),a)
    # 6*(target-output)=4 Q(a)N/8, hence distance r/6
    H=6*tau(a)-six(R)
    equal(H,q(a)@N/2)
    equal(H@H,(a@a)*N/4)
    cnt+=1
print('exact optimal channel identities',cnt)

def ent(e):
    assert min(e)>-1e-11
    return -sum(t*log2(t) for t in e if t>1e-13)
def S(M):return ent(np.linalg.eigvalsh(M))
def g(r):return ent([(1-r)/2,(1+r)/2])
def f(z):return 1-g(sqrt(z))
def test(ms,p):
    T=sum(r*z for r,z in zip(ms,p))
    b=means(T)
    A=np.array([means(M)@means(M) for M in ms])
    B=b@b
    v=max(0,p@A-B)
    chi=S(T)-sum(z*S(r) for r,z in zip(ms,p))
    can=sum(z*f(u) for u,z in zip(A,p))-f(B)
    fix=f(B+v)-f(B)
    assert chi+1e-10>=can and can+1e-10>=fix and fix+1e-10>=f(v)
    assert can+1e-10>=f(v)+(p@((A-p@A)**2)+2*B*v)/(12*np.log(2))
    return chi,can,fix,f(v)

rng=np.random.default_rng(8722)
for j in range(600):
    ms=[]
    for _ in range(3):
        X=rng.normal(size=(8,1+j%8))+1j*rng.normal(size=(8,1+j%8))
        R=X@adj(X)
        ms.append(R/np.trace(R))
    assert test(ms,rng.dirichlet(np.ones(3)))[0]>0
print('floating complex ensembles tested',600)
for t in range(1,17):
    r=t/16
    ms=[(U+s*r*Q[j])@P/4 for j,s in product(range(3),[-1,1])]
    chi,can,fix,glob=test(ms,np.ones(6)/6)
    assert abs(chi-glob)<1e-10
    for _ in range(40):
        d=rng.normal(size=3)
        d=d/np.linalg.norm(d)
        assert sum(f((r*x)**2) for x in d)<=chi+1e-10
# same physical radius, sector distinguishes label, strictly greater price
a=(U+Q[0])@P/4
b=(U+Q[0])@N/4
chi,can,fix,glob=test([a,b],np.ones(2)/2)
assert abs(chi-1)<1e-10 and abs(can)<1e-10
print('sector control chi=1, canonical gain=0')
for j in range(500):
    p=rng.dirichlet(np.ones(5))
    B=rng.random(5)
    M=np.maximum(B,.53)
    # Move between M and a second admissible mean profile
    y=p@(M-B)/(p@(1-B))
    A=(M+B+y*(1-B))/2
    assert np.all(A>=B-1e-12) and abs(p@A-p@M)<1e-10
    assert p@np.array([f(a)-f(m) for a,m in zip(A,M)])+1e-10>=p@((A-M)**2)/(12*np.log(2))
print('floating profile tests',500)
print('NumPy',np.__version__)
