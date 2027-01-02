"""Exact reflecting-traverse and unit-support checks independent of a putative eigenpair."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from arena import exact,H,s
def check(n):
    host=H.Cone3D(n)
    L,_=exact(host)
    K=n-1
    C=s.zeros(n)
    for i in range(K):
        v=s.eye(n)[:,i]-s.eye(n)[:,i+1]
        C-=2*(i+1)*v*v.T
    r=[2*i+1 for i in range(n)]
    C=s.diag(*r).inv()*C
    # At each split use a symbolic unit half-difference of density, keeping the average zero.
    u=s.zeros(L.rows,n)
    weld=[s.zeros(n,L.rows) for j in range(n)]
    for l,(a,i,j) in enumerate(host.sites):
        if i==j:u[l,i]=(1 if a=='E' else -1)*s.Rational(r[i],2)
        weld[j][i,l]=s.Rational(1,r[i])
    F=[w*L*u for w in weld]
    for j in range(n):
        for i in range(n):
            sig=sum(F[j][i,:])
            assert sig.q%2==1
            expected=(int(abs(i-j)==1) if i!=j else int(i in (0,K)))
            assert sig.p%2==expected
    # A forward recurrence with arbitrary starting vector, forcing from the original links.
    I=s.eye(n)
    for lam in [s.Rational(1,3),s.Rational(-7),s.Rational(5)]:
        T=(lam+2)*I-C
        U=[s.zeros(n),I]
        for _ in range(n):U.append(T*U[-1]-U[-2])
        Q=[U[i+1]-U[i] for i in range(n)]
        a=b=I
        for j in range(n):a,b=b,T*b-a-F[j]
        assert b-a==(T-2*I)*U[n]-sum((Q[K-j]*F[j] for j in range(n)),s.zeros(n))
    # Compare actual polynomial expansion at an arbitrary 2-integral matrix perturbation.
    G=C/2
    assert (G*G).applyfunc(lambda x:x.p%2)==s.zeros(n)
    for i in range(n):
        assert [j for j,x in enumerate(G[i,:]) if x.p%2]==(sorted([i,i^1]) if i^1<n else [])
    A=I+G;Z=I+2*A
    q=(Z**(2*n)-I)/(4*n)-A-A**2
    assert all(x.q%2==1 and x.p%2==0 for x in q)
for n in range(3,14):check(n)
print('Original diagonal link forcing, reflection, pairing and scaled power identities passed')
