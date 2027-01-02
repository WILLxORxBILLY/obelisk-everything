"""Recheck of the numbers in FORCED.md. Needs numpy, scipy. Run: python3 check.py (about one minute)."""
import numpy as np, itertools
from scipy.optimize import minimize
rng=np.random.default_rng(0)
I=np.eye(2);X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);Y=np.array([[0,-1j],[1j,0]])
def lag(x,y,n,kap=0):
    a=np.abs(np.linalg.eigvals(x@y)); a=np.sort(a)[::-1][:2*n]
    return ((a[:,None]-a[None])**2).sum()/(4*n)+kap*a.sum()**2
def invol(n):
    q=np.linalg.qr(rng.normal(size=(2*n,2*n))+1j*rng.normal(size=(2*n,2*n)))[0]
    return q@np.diag([1]*n+[-1]*n)@q.conj().T
def cosines(U,V):
    e=np.sort(np.linalg.eigvals(U@V).real); return e.reshape(-1,2).mean(1)
def lagc(c,s,kap=0):
    n=len(c); u=np.maximum(1+s*c,abs(s-1))
    return 4*(u**2).sum()-2*n*(s-1)**2-2/n*u.sum()**2+kap*(2*u.sum())**2
# 1. link: eigenvalues of xy <-> principal cosines
worst=0
for n in (1,2,3,4):
    for _ in range(200):
        s=rng.uniform(1,4);U,V=invol(n),invol(n);E=np.eye(2*n)
        d=lag(E+s**.5*U,E+s**.5*V,n,.3)-lagc(cosines(U,V),s,.3); worst=max(worst,abs(d))
print("1. link, largest error over 800 pairs:",worst)
# 2. words' action from the matrices, against the bound
def words(k):
    f=[X,Y,Z]
    for _ in range(k-1): f=[np.kron(X,I if len(f)==0 else np.eye(len(f[0]))),np.kron(Z,np.eye(len(f[0])))]+[np.kron(Y,g) for g in f]
    return f
for k in (1,2,3,4):
    f=words(k);n=2**(k-1);p=len(f);pts=[np.eye(2*n)+2**.5*e*g for g in f for e in(1,-1)]
    A=np.mean([lag(a,b,n) for a in pts for b in pts])
    print(f"2. cells {k}: {p} mutually other words, action {A:.6f}, bound 8n/(2n+1) = {8*n/(2*n+1):.6f}")
# 3. above the critical radius: tilt beats words (one cell)
def act(v,w,s):
    c=np.clip(v@v.T,-1,1); L=np.maximum(0,2*s*(1+c)*(2-s*(1-c))); return w@L@w
for s in (1.8,2.0,2.1,2.5,3.0):
    best=9
    for m in (6,8,10,12):
        for t in range(12):
            def F(q):
                v=q[:3*m].reshape(m,3); v=v/np.linalg.norm(v,axis=1,keepdims=True); w=q[3*m:]**2; w=w/w.sum(); return act(v,w,s)
            r=minimize(F,rng.normal(size=4*m),method="L-BFGS-B",options=dict(maxiter=400)); best=min(best,r.fun)
    W=2*s*(2-s+s/3) if s<=2 else 4*s/3
    print(f"3. one cell, radius squared {s}: best found {best:.4f}, words {W:.4f}")
