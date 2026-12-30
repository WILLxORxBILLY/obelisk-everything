from pairs import *
from scipy.optimize import minimize
import sys
r=5.8
sg=np.array([1,-1,-1,1])
ev,W=curv2(sectors[0],sectors[0],r,sg)
C=W[:,0].reshape(16,16)
D=block_diag(T,T,T)
Us=[block_diag(t,s*t,t) for t,s in zip(U,sg)]
O0=block_diag(sectors[0][0][:,:8],sectors[0][0][:,:8],sectors[1][0][:,:8])
Y0=np.diag(np.r_[sectors[0][1][:8]/(1+r),sectors[0][1][:8]*r/(1+r),sectors[1][1][:8]])
ii=np.triu_indices(24)
def un(v):
 a=np.zeros((24,24))
 a[ii]=v
 return a+np.triu(a,1).T
def pack(x):
 return (x+x.T-np.diag(x.diagonal()))[ii]
def pt(x):return np.einsum('iaib->ab',x.reshape(12,4,12,4))
def setup(v,y):
 global O,F,ws
 O,R=np.linalg.qr(v) if v is not O0 else (O0,np.eye(24))
 y=R@y@R.T
 F=np.stack([O.T@k(np.eye(12),e1)@O for e1 in np.eye(16).reshape(16,4,4)])
 ws=np.r_[np.ones(len(ii[0])),np.sqrt(np.outer(y.diagonal(),y.diagonal()))[ii]]
 return np.r_[np.zeros(len(ii[0])),y[ii]]
def fun(x,detail=False):
 a=un(x[:300])
 v=O+D@O@a
 y=un(x[300:])
 J=(v@F@v.T).reshape(16,12,4,12,4)
 inv=np.linalg.inv(np.einsum("niaib->abn",J).reshape(16,16))
 y+=np.einsum('i,ijk->jk',inv@(p-pt(v@y@v.T)).ravel(),F)
 h=v@y@v.T
 m=h+D@h@D.T
 w=sum(t@m@t for t in Us)/4
 if detail:return v,y,m,w
 evs,vecs=np.linalg.eigh([m,w])
 if evs.min()<=0:return 4,np.zeros_like(x)
 Z=(vecs*np.log(evs)[:,None,:])@vecs.transpose(0,2,1)
 z=Z[0]-Z[1]
 val=1+np.trace(m@z)/np.log(2)
 zu=(inv.T@np.einsum("ij,kij->k",v.T@z@v,F)).reshape(4,4)
 zz=z-k(np.eye(12),zu)
 return val,2*np.r_[pack(2*(D@O).T@zz@v@y),pack(v.T@zz@v)]/np.log(2)
def start(t):
 a=np.zeros_like(Y0);u=a.copy()
 a[:8,8:16]=(C[8:,:8]-C[:8,8:])/2*t
 u[:8,8:16]=(C[:8,:8]+C[8:,8:])/2*t/(1+r)
 x=setup(O0,Y0)
 x+=np.r_[(a+a.T)[ii],(u+u.T)[ii]]
 return x
if __name__=='__main__':
 for t in [0,.01,.05,.1,.2,.3]:
  print(t,fun(start(t))[0])
 x=start(.1)
 for j in range(8):
  def f(x):
   z,g=fun(x*ws)
   return z,g*ws
  res0=minimize(f,x/ws,jac=True,method="BFGS",tol=1e-10,options=dict(maxiter=360))
  x=res0.x*ws
  v,y,m,w=fun(x,True)
  print(j,res0.nit,res0.fun,np.linalg.norm(res0.jac),np.linalg.eigvalsh(m).min(),flush=True)
  np.savez('twb%d'%j,V=v,Y=y)
  x=setup(v,y)
  if res0.nit<2: break
