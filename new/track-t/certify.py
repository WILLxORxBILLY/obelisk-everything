"""Exact contraction certificates. Floating seeds only help find rational centres."""
from pathlib import Path
import json
import sympy as s
from sympy import Matrix, Rational as Q
base = Path(__file__).parent

def system(n):
    # Physical coordinates. I is stored in transpose order only for indexing.
    sites=[(h,i,j) if h==0 else (h,j,i) for h in range(2)
           for i in range(n) for j in range(i+1)]
    N=len(sites)
    u=Matrix(s.symbols(f'u:{N}'))
    x,y=[s.symbols(f'{p}:{n-1}') for p in 'xy']
    lam=s.Symbol('lam')
    L=s.zeros(N); R=s.zeros(n,N)
    for k,(h,i,j) in enumerate(sites):
        R[i,k]+=Q(1,2); R[j,k]+=Q(1,2)
        for a,b,c in [(i,j+1,1),(i,j-1,1),
                      (i+1,j,(1+x[i])/2 if i<n-1 else 0),
                      (i-1,j,(1+y[i-1])/2 if i else 0)]:
            if (h,a,b) in sites:
                rate=c*(2 if i==j else 1)
                L[sites.index((h,a,b)),k]+=rate
                L[k,k]-=rate
    z=list(u)+list(x)+[lam]+list(y)
    F=Matrix(list(L*u-lam*u)+list((R*u)[:-1,:])+[u.dot(u)-1]
             +[a*b-1 for a,b in zip(x,y)])
    return z,F,L,R

def norm(A):
    return max(sum(abs(e) for e in A.row(i)) for i in range(A.rows))

def at(A,z,c):
    return A.xreplace(dict(zip(z,c)))

def inverse(A):
    # An unchecked numerical proposal rounded to a rational. All its uses
    # below have exact residual checks, so no BLAS or precision trust.
    import mpmath as mp
    mp.mp.dps=100
    D=10**80
    P=mp.inverse(mp.matrix(A.tolist()))
    return Matrix(A.rows,A.cols,lambda i,j:Q(int(P[i,j]*D),D))

def verify(n,center):
    z,F,L,R=system(n)
    N=L.rows
    c=Matrix(list(map(Q,center)))
    J=F.jacobian(z)
    J0=at(J,z,c)
    H=inverse(J0)
    # Exact uniform infinity norm Lipschitz constant for the affine Jacobian.
    B=max(sum(abs(a) for f in J.row(i) for a in f.as_coefficients_dict().values())
          for i in range(len(z)))
    rho=Q(1,10**55)
    assert norm(H*at(F,z,c))<rho/2 and norm(s.eye(len(z))-H*J0)+norm(H)*B*rho<Q(1,2)
    assert all(v>1+rho for v in c[N:N+n-1]) and c[N+n-1]<-rho
    assert all(abs(v)>rho for v in c[:N])
    assert abs((R[:,:N//2]*c[:N//2,:])[0])>N*rho
    if n==3:
        # Fix the sign of the native bin-zero signature for E only.
        assert (R[:,:N//2]*c[:N//2,:])[0]>N*rho
    # Penultimate block: prove N-1 independent rows survive in the box.
    # Each column rate uses at most two variable radial departures with
    # opposite diagonal updates. A row has <=2 incoming and <=2 outgoing.
    A=at(L,z,c)/64
    assert norm(A)+4*rho/64<1
    P=R; rows=R
    for k in range(1,n+2):
        P=P*A
        rows=rows.col_join(P[:-1,:])
    assert rows.rows==N-1
    # Choose a coordinate omitted where the true null vector is nonzero.
    M=rows[:,1:]
    G=inverse(M)
    assert norm(s.eye(N-1)-G*M)+norm(G)*norm(R)*(n+1)*4*rho/64<Q(1,2)
    print('certified',n,'ratios',*[float(v) for v in c[N:N+n-1]],
          'lambda',float(c[N+n-1]),'rank',N-1,flush=True)

def find(n,seed):
    import mpmath as mp
    mp.mp.dps=100
    z,F,_,_=system(n)
    f=s.lambdify(z,F,'mpmath',cse=True)
    j=s.lambdify(z,F.jacobian(z),'mpmath',cse=True)
    a=mp.matrix(seed+[1/t for t in seed[-n:-1]])
    for _ in range(5):
        a-=mp.lu_solve(j(*a),f(*a))
    return [mp.nstr(t,82) for t in a]

if __name__=='__main__':
    import sys
    file=base/'boxes.json'
    if '--find' in sys.argv:
        file.write_text(json.dumps({k:find(int(k),v) for k,v in
            json.loads((base/'seeds.json').read_text()).items()},indent=1)+'\n')
    for k,v in json.loads(file.read_text()).items():
        verify(int(k),v)
