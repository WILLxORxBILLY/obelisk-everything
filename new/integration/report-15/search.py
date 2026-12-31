import numpy as np
from scipy.optimize import minimize
import sys
def obj(x,z):
 w=x[:d];v=x[d:2*d]; nv=np.linalg.norm(v);v=v/nv; H=x[2*d:].view(complex).reshape(d,-1); L=np.linalg.inv(H.conj().T@H);E=H@L@H.conj().T
 D=np.exp(1j*T*w)
 X=D*v
 Y=X@E
 p=np.sum(X.conj()*Y,axis=1).real
 r=(p-b)*sign
 a=np.exp(z*(r-r.max()));f=r.max()+np.log(a.sum())/z
 A=(sign*a/a.sum())[:,None]
 g=2*(np.eye(d)-E)@(X.conj().T@(A*X))@H@L
 u=2*(A*D.conj()*Y).real.sum(0)
 return f,np.r_[2*(A*T*X.conj()*Y).imag.sum(0),(u-u@v*v)/nv,np.ascontiguousarray(g).view(float).ravel()]
T=np.arange(37).reshape(-1,1); b=(T.ravel()<6)*1.;sign=1-2*b
for d in (8,):
 best=1.
 for h in range(30,121):
  rng=np.random.default_rng(4547+h)
  r=2+h%2
  w=rng.uniform(-1,1,d)+rng.choice([0,3.14],size=d) if h%4<2 else rng.uniform(-3,3,d);v=np.ones(d);H=rng.normal(size=(d,2*r))
  x=np.r_[w,v,H.ravel()]
  for z in [27,130,900,4000]:
   out=minimize(obj,x,args=(z,),jac=True,method='L-BFGS-B',options={'maxiter':450,'ftol':1e-12})
   x=out.x
  if out.fun<best:
   best=out.fun;print(d,h,best,flush=True);np.save('candidate'+str(d),x)
  if best<2/11-.0001:break
