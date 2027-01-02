"""Deterministic proposals only, using Newton solves from small observed modes."""
import sys,json
from pathlib import Path
import numpy as np
from scipy.optimize import root
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from certify import system, s
def build(n,g):
    z,F,L,R=system(n)
    m=L.rows//2
    for i,(p,q) in enumerate([(p,q) for p in range(n) for q in range(p+1)]):
        for a,b,x in [(i,i+m,z[2*m+n:]),(i+m,i,z[2*m:2*m+n-1])]:
            c=g*(1+s.prod(x[q:p]))/2
            F[a]-=c*z[a];F[b]+=c*z[a]
            L[a,a]-=c;L[b,a]+=c
    return z,F,L,R

def propose(n,t,tries):
    rng=np.random.default_rng(782)
    z,F,L,R=build(n,s.Rational(t))
    f=s.lambdify([z],F,'numpy')
    j=s.lambdify([z],F.jacobian(z),'numpy')
    M=s.lambdify([z],L,'numpy')
    N=L.rows
    for h in range(tries):
        xx=np.exp(rng.uniform(.1,2.7,n-1))
        b=np.r_[np.zeros(N),xx,0,1/xx]
        D,V=np.linalg.eig(M(b))
        for i in np.argsort(np.linalg.norm(np.array(R,float)@V,axis=0))[:min(N-1,12)]:
            k=root(lambda v:f(v).flatten(),np.r_[V[:,i],xx,D[i],1/xx],jac=j,tol=1e-12,options={'maxfev':150})
            if np.linalg.norm(k.fun)<1e-10 and min(k.x[N:N+n-1])>1.00001 and np.linalg.cond(j(k.x))<1e10:
                return k.x.tolist()
    return None
if __name__=='__main__':
    print(json.dumps(propose(int(sys.argv[1]),sys.argv[2],int(sys.argv[3]))))
