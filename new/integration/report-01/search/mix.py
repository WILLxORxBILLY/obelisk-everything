from neg36 import *
from scipy.optimize import minimize
import scipy.linalg as la
rng=np.random.default_rng(729)
neg,vec=curv(1,[1]*4)
C=vec[:,0].reshape(16,16)
def init():
 K=C*(~mask)
 z=np.diag(e[:8])
 return [(o[:,:8]@np.eye(8),z*.5),(o[:,:8]@np.eye(8),z*.5)]
def setup(frames):
 O=[];x=[]
 for v,y in frames:
  q,r=np.linalg.qr(v)
  q=min([q@np.linalg.qr(rng.normal(size=(8,8)))[0] for _ in range(18)],key=lambda t: np.linalg.norm(solve(t)))
  O.append(q);r=q.T@v
  x.append(np.r_[np.zeros(36),(r@y@r.T)[idx]])
 return O,np.concatenate(x)
def frame(x,O):
 L=[];R=p.copy();A=0
 for q,par in zip(O,x.reshape(-1,72)):
  a=unpack(par[:36])
  v=q+T@q@a
  y=unpack(par[36:])
  R-=part(v@y@v.T)
  L.append((v,y))
  A+=np.einsum("rasb,rcsd->acbd",v.reshape(4,4,2,4),v.reshape(4,4,2,4)).reshape(16,16)
 F=np.linalg.inv(A)
 r=k(I,(F@R.ravel()).reshape(4,4))
 return [(v,y+r) for v,y in L],F
def fun(x,O):
 frames,F=frame(x,O)
 loss=0.;gs=[];r=0
 for v,y in frames:
  h=v@y@v.T
  m=h+T@h@T.T
  w=sum(t@m@t for t in U)/4
  if np.linalg.eigvalsh(m).min()<0:return 3+1e-10*x@x,2e-10*x
  z=log(m)-log(w)
  loss+=np.trace(m@z)
  gs.append(z);r+=np.einsum("iaib->ab",(v.T@z@v).reshape(2,4,2,4))
 zu=(F.T@r.ravel()).reshape(4,4)
 def pack(a):return (a+a.T-np.diag(a.diagonal()))[idx]
 grad=[]
 for q,(v,y),z in zip(O,frames,gs):
  A=z-k(I4,zu)
  grad.append(np.r_[pack(2*(T@q).T@A@v@y),pack(v.T@A@v)])
 return 1+loss/np.log(2),2*np.concatenate(grad)/np.log(2)
if __name__=='__main__':
 z=np.diag(e[:8])
 for a in [.001,.01,.03,.05,.1,.2,.3]:
  def ready(a):
   return [(o[:,:8]+s*a*o[:,8:]@C[8:,:8],.5*(z+s*a*C[:8,:8])) for s in [1,-1]]
  O,x=setup(ready(a));print('initial',a,fun(x,O)[0])
 frames=ready(.08)
 for i in range(7):
  O,x=setup(frames)
  scale=np.tile(np.r_[np.ones(36),np.ones(36)*.018],2)
  def f(x):
   loss,gr=fun(x*scale,O)
   return loss,gr*scale
  res0=minimize(f,x/scale,jac=True,method="BFGS",tol=1e-10,options=dict(maxiter=600))
  x=res0.x*scale
  frames,_=frame(x,O)
  print(i,res0.nit,res0.fun,np.linalg.norm(res0.jac),[(np.trace(v@y@v.T),np.linalg.eigvalsh(y).min()) for v,y in frames],flush=True)
  np.savez('mix%d'%i,V=np.array([v for v,y in frames]),Y=np.array([y for v,y in frames]))
