"""Parametric proof by exact rational contraction inequalities. See PERSISTENCE.md."""
from search import build, s, Path, json
from certify import norm,inverse,at
from sympy import Matrix, Rational as Q
from arena import E, H, exact
from fractions import Fraction
import sys
path=Path(__file__).resolve().parent
def refine(z,F,seed):
    import mpmath as mp
    mp.mp.dps=120
    f=s.lambdify(z,F,'mpmath',cse=True)
    j=s.lambdify(z,F.jacobian(z),'mpmath',cse=True)
    a=mp.matrix(seed)
    for _ in range(6):
        a-=mp.lu_solve(j(*a),f(*a))
    return [mp.nstr(t,90) for t in a]

def bound(f,z,C):
    return sum(abs(a)*C**sum(m) for m,a in s.Poly(f,*z).terms())
def test(n,g,center):
    z,F,L,R=build(n,g)
    N=L.rows
    c=Matrix([Q(v) for v in center])
    rho=Q(1,10**52)
    J=F.jacobian(z)
    J0=at(J,z,c)
    P=inverse(J0)
    C=max(map(abs,c))+1
    H=sum(bound(j.diff(x),z,C) for j in J for x in j.free_symbols)
    assert norm(P*at(F,z,c))<rho/2
    assert norm(s.eye(len(z))-P*J0)+rho*norm(P)*H<Q(1,2)
    assert min(c[N:N+n-1])>1+rho and c[N+n-1]<-rho and abs(c[0])>rho
    # Verify all derivatives through n+1 attain maximal cumulative rank
    # at the root and verify order n+2 full recovery at g=0 on the same rings.
    for b in (g,Q(0)):
        _,_,K,_=build(n,b)
        T=at(K,z,c)/256
        err=rho*sum(bound(v.diff(x),z,C) for v in K for x in v.free_symbols)/256
        assert norm(T)+err<1
        Y=R;W=R
        for _ in range(n+1):
            W=W*T
            Y=Y.col_join(W[:-1,:])
        if b==g:
            Y=Y[:,1:]
        else:
            Trow=W*T
            Y=Y.col_join(Trow[:1,:])
        G=inverse(Y)
        assert norm(s.eye(Y.rows)-G*Y)+norm(G)*norm(R)*(n+2)*err<Q(1,2)
    # Direct tangent test for the local exchange response at the lost direction.
    # Nonvanishing derivative of the terminal obstruction, at fixed ratios:
    # differentiate the converged defining system in g. If dx/dg != 0
    # the exceptional graph leaves the fixed-ring line transversely.
    _,F0,_,_=build(n,Q(0))
    S=(F-F0)/g
    centerVel=-P*at(S,z,c)
    q=norm(s.eye(len(z))-P*J0)+rho*norm(P)*H
    err=rho*sum(bound(v.diff(x),z,C) for v in S for x in v.free_symbols)
    assert abs(centerVel[N])>(q*norm(centerVel)+norm(P)*err)/(1-q)
    print('certified g',g,'n',n,'ratios',*[float(v) for v in c[N:N+n-1]],
          'lambda',float(c[N+n-1]),'rank',N-1,'dx0/dg',float(centerVel[N]),flush=True)

def cross(n,g):
    z,F,L,R=build(n,g)
    M=n*(n+1)
    r=[Fraction(2*i+1,2*n) for i in range(n)]
    h=H.Cone3D(n)
    K=Matrix(E.generator(h,Fraction(g)))
    x=[b/a for a,b in zip(r,r[1:])]
    cells=[h.sites.index(('E',i,j) if side==0 else ('I',j,i))
           for side in range(2) for i in range(n) for j in range(i+1)]
    assert K.extract(cells,cells)==L.subs(dict(zip(z[M:],x+[0]+[1/v for v in x])))
    assert exact(h)[1][:,cells]==R

if __name__=='__main__':
    file=path/'positive.json'
    if '--find' in sys.argv:
        out={}
        for key,seed in json.loads((path/'starts.json').read_text()).items():
            n,g=key.split()
            z,F,_,_=build(int(n),Q(g))
            out[key]=refine(z,F,seed)
        file.write_text(json.dumps(out,indent=1)+'\n')
    for key,center in json.loads(file.read_text()).items():
        n,g=key.split()
        cross(int(n),Q(g))
        test(int(n),Q(g),center)
