from dual37 import *
from scipy.linalg import cho_factor,cho_solve
ZZ=np.eye(260)[:,4:]
ZZ[:68,:64]=Z[0]
ZZ=np.stack([ZZ,ZZ.copy()])
ZZ[1,:68,:64]=Z[1]
def sx(A):return A.reshape(2,4,4,64).transpose(0,2,1,3).reshape(2,4,256)
def xs(A):return A.reshape(2,4,4,64).transpose(0,2,1,3).reshape(2,4,4,64)
def tw(x):
 return np.concatenate([x[np.arange(4)^t][:,:,np.arange(4)^t].reshape(4,n,4,16,4)[:,:,:,:,np.arange(4)^t].reshape(4,n,4,64) for t in range(4)],axis=-1)
def untw(y):
 return sum(x[np.arange(4)^t][:,:,np.arange(4)^t].reshape(4,n,4,16,4)[:,:,:,:,np.arange(4)^t].reshape(4,n,4,64) for t,x in enumerate(np.split(y,4,axis=-1)))
def star4(x):return x.reshape(4,n,4,4,4,4,4).transpose(0,1,6,3,5,4,2).reshape(4,n,4,256)
def tquad(x):
 y=star4(x)
 return adj(x[0].reshape(-1,256))@(wu*x[0]).reshape(-1,256)+adj(y.reshape(-1,256))@(wc*y).reshape(-1,256)/4
def tgrad(x,C):
 g=star4((wc*star4(x))@C)/4
 g[0]+=wu*x[0]@C
 return 2*g
def redo(v):
 return v[:32].reshape(2,4,4),v[32:2080].reshape(2,4,16,16),v[2080:4128].reshape(8,4,64),v[4128:].reshape(4,n,4,64)
def ctw(c):return np.stack([v[np.arange(4)^t].reshape(4,16,4)[:,:,np.arange(4)^t].reshape(4,64) for t,v in enumerate(c)])
def do(v,mu,show=False):
 A,L,R,x=redo(v)
 A=sym(A);L=sym(L)
 f=(rho[:2]*A).sum()+(trho[:2,None]*L).sum()
 X=pre(x)
 H=sx((R-flip(R))*.5+np.tile(sy(ctw(cross(X)*100)),(2,1,1)))
 XX=tw(X)
 Q=-np.tile(tquad(XX),(2,1,1))
 for i in range(4):
  sl=slice(i*64,(i+1)*64)
  Q[:,sl,sl]+=np.einsum('ab,zcd->zacbd',I,L[:,i]).reshape(2,64,64)
 T=np.concatenate((np.concatenate((A,H),axis=2),np.concatenate((adj(H),Q),axis=2)),axis=1)
 E=adj(ZZ)@T@ZZ
 if show:print('f',f,'gap',-1e-4*f/np.log(2),'eig',np.linalg.eigvalsh(E).min(),flush=True)
 try:
  W=[]
  for e in E:
   c=cho_factor(e)
   f-=2*mu*np.log(c[0].diagonal()).sum()
   W.append(cho_solve(c,np.eye(256)))
 except np.linalg.LinAlgError:return 200+1e-7*v@v,2e-7*v
 W=mu*ZZ@np.stack(W)@adj(ZZ)
 gA=rho[:2]-W[:,:4,:4]
 gL=trho[:2,None]-np.einsum("ziab iad->zibd",W[:,4:,4:].reshape(2,4,4,16,4,4,16))
 gR=-2*xs(W[:,:4,4:]).reshape(8,4,64)
 gx=pre(100*trans(ctw(sy(gR).reshape(2,4,4,64).sum(axis=0)))+untw(tgrad(XX,W[:,4:,4:].sum(axis=0))))
 return f,pack(gA,gL,.5*(gR-flip(gR)),gx)
if __name__=='__main__':
 v=pack(np.stack([I]*2),np.stack([np.eye(16)]*8),np.zeros((8,4,64)),np.zeros((4,n,4,64)))
 t=time()
 z=np.random.default_rng(1).normal(size=len(v))*1e-6
 print('diff',do(v+z,.005)[0]-do(v-z,.005)[0],2*z@do(v,.005)[1])
 for p in [2.6,3.1,3.6,4.1,4.6,5.1,5.6]:
  res=minimize(do,v,args=(10**-p,),method='L-BFGS-B',jac=True,options=dict(maxiter=960,maxcor=14,ftol=1e-15,gtol=1e-9,maxls=50))
  v=res.x
  print(round(time()-t,1),p,res.nit,res.fun,np.linalg.norm(res.jac),flush=True)
  do(v,10**-p,True)
  np.save('all%d'%n,v)
