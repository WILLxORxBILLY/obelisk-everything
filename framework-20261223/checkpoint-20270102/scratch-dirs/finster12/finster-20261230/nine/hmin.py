import numpy as np, sys
from scipy.optimize import minimize
r=np.random.default_rng(int(sys.argv[1])); m=int(sys.argv[2])
# points x = U diag(2 s0, 2, 2-2 s0, 0) U^*, s0>=1, weights p ; action sum p p' L, kappa=1/8
def herm(v): A=np.zeros((4,4),complex); iu=np.triu_indices(4,1); A[iu]=v[:6]+1j*v[6:12]; A=A+A.conj().T; A[np.diag_indices(4)]=v[12:]; return A
def act(z):
    p=z[:m]**2; p=p/p.sum(); X=[]
    for i in range(m):
        q=z[m+17*i:m+17*(i+1)]; s=1+q[0]**2; w,U=np.linalg.eigh(herm(q[1:])); X.append((U*np.array([2*s,2,2-2*s,0]))@U.conj().T)
    X=np.array(X); l=np.abs(np.linalg.eigvals(np.einsum('aij,bjk->abik',X,X))); L=(l**2).sum(-1)-l.sum(-1)**2/8; return p@L@p
best=9e9
import time; t=time.time()
while time.time()-t<40:
    z=np.r_[np.ones(m),r.normal(size=17*m)]; o=minimize(act,z,method='L-BFGS-B',options=dict(maxiter=250,maxfun=250*(18*m+1))); 
    if o.fun<best: best=o.fun
print(m,'points: least action found',best,'share of words %.3f'%(best/6.8))
