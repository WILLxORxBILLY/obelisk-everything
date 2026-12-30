import numpy as np,sys
from scipy.special import roots_jacobi
from scipy.optimize import minimize
from scipy.linalg import null_space
from time import time
n=int(sys.argv[1])
u,w=roots_jacobi(n,1,0); u=(1+u)/2;w=w/4
k=np.kron; I=np.eye(4)
b=np.array([[5.,1],[1,5]])/10; d=np.diag([.4,-.4])
B=k(b,b); sigma=np.array([B+k(d,b),B+k(b,d)])
m=np.array([B+(a*k(d,b)+c*k(b,d))/2 for a in (1,-1) for c in (1,-1)])
# moment constraints, order +++0, +++1, +-, -+, --
rho=np.concatenate([sigma/2,m[1:]])
trho=np.array([k(I,r) for r in rho])
P=np.eye(4)[:, :,None,None]*I
P=P.reshape(4,64)
Z=np.stack([null_space(np.column_stack([I,-s*P])) for s in [1,-1]])
Y=np.array([[np.linalg.solve((1-t)*k(B,I)+t*k(I,r),(r-B).flatten()).reshape(4,4) for t in u] for r in m])
base=np.einsum('n,znij,zij->',w,Y,m-B)/(4*np.log(2))
print('base',base,flush=True)
def adj(A):return A.swapaxes(-1,-2)
def sym(A):return (A+adj(A))/2
def flip(A):return A.reshape(-1,4,4,4,4).transpose(0,4,3,2,1).reshape(-1,4,64)
def star(A):return A.reshape(4,n,4,4,4,4).transpose(0,1,5,4,3,2).reshape(4,n,4,64)
def sub(A):return A-A.mean(axis=0)
sw=np.sqrt(w)
yu=Y*np.sqrt(w)[None,:,None,None]
wc=(1-u)[:,None,None]; wu=u[:,None,None]
def cross(x):
 y=star(x)
 return sub(np.einsum('n,znij->zij',sw,x))-np.sum(wu*(adj(yu)@x),axis=1)-np.sum(wc*(yu@y),axis=(0,1))/4
def trans(r):
 return (sub(r)[:,None]*sw[:,None,None]-wu*(yu@r[:,None])-star(wc*(adj(yu)@r.mean(axis=0))))
def quad(x):
 y=star(x)
 return (adj(x.reshape(4,4*n,64))@(wu*x).reshape(4,4*n,64)+adj(y.reshape(-1,64))@(wc*y).reshape(-1,64)/4)
def gradq(x,c):
 return 2*(wu*(x@c[:,None])+star(wc*(star(x)@c.mean(axis=0))))
def mix(a):return np.concatenate([a[:1],a],axis=0)
def back(a):return np.concatenate([a[:2].sum(axis=0,keepdims=True),a[2:]])
def bb(a):return np.einsum("ab,zcd->zacbd",I,a).reshape(5,64,64)
def bt(a):return np.einsum("zabad->zbd",a.reshape(5,4,16,4,16))
# whiten cross term with a change of variables to reduce stiffness
def unpack(v):return v[:80].reshape(5,4,4),v[80:1360].reshape(5,16,16),v[1360:2640].reshape(5,4,64),v[2640:].reshape(4,n,4,64)
def pack(*a):return np.concatenate([x.flatten() for x in a])
def invlog(a):
 L=np.linalg.cholesky(a)
 return np.linalg.inv(a),2*np.log(np.diagonal(L,axis1=1,axis2=2)).sum()
def quad0(b):
 return np.sum(wu*(adj(b)@b),axis=1)+np.sum(wc*(b@adj(b)),axis=(0,1))/4
def fun(v,mu,show=False):
 A,L,R,x=unpack(v[:-64*n]); b=v[-64*n:].reshape(4,n,4,4)
 A=sym(A);L=sym(L)
 f=(rho*A).sum()+(trho*L).sum()
 f+=np.sum(quad0(b)*m)
 ff=f
 x=pre(x);X=x*.01
 c=mix(cross(X)*1e4-np.sum(wu*(adj(b)@x),axis=1)-np.sum(wc*(b@star(x)),axis=(0,1))/4)
 H=(R-flip(R))*.5+sy(c)
 Q=bb(L)-mix(quad(x))
 T=np.concatenate((np.concatenate((A,H),axis=2),np.concatenate((adj(H),Q),axis=2)),axis=1)
 E=adj(Z)@T[:2]@Z
 if show:
  print('mineig',np.linalg.eigvalsh(E).min(),np.linalg.eigvalsh(T[2:]).min(),'f',f,'linear cost',1e-4*f/(4*np.log(2)),flush=True)
 try:
  J,l=invlog(E);K,h=invlog(T[2:])
 except np.linalg.LinAlgError:return 200+v@v*1e-7,2e-7*v
 f-=mu*(l+h)
 W=mu*np.concatenate((Z@J@adj(Z),K))
 gA=rho-W[:,:4,:4]
 gL=trho-bt(W[:,4:,4:])
 gR=-2*W[:,:4,4:]
 gx=100*trans(back(sy(gR)))+gradq(x,back(W[:,4:,4:]))
 gg=back(sy(gR))[:,None]
 gx-=wu*(b@gg)+star(wc*(adj(b)@gg.mean(axis=0)))
 gb=2*(wu*(b@m[:,None])+wc*(B@b))-wu*(x@adj(gg))-wc*(gg.mean(axis=0)@adj(star(x)))
 gR=.5*(gR-flip(gR))
 return f,pack(gA,gL,gR,pre(gx),gb)
def sy(a):return (a+flip(a))/2
def precomp():
 maps=[]
 for sign in [1,-1]:
  cols=np.eye(64).reshape(64,4,4,4)
  cols=(cols+sign*adj(cols))/2
  h=[]
  for t in cols:
   r=np.zeros((4,4,64));r[:,:,:4]=t
   tr=trans(r)
   h.append(tr[:,:,:,:4])
  # for skew use offdiag antisymmetric env
  if sign<0:
   h=[]
   for t in cols:
    r=np.zeros((4,4,64));r[:,:,4:8]=t;r[:,:,16:20]=-t
    tr=trans(r)
    h.append(tr[:,:,:,4:8])
  h=np.array(h).reshape(64,-1)
  U,s,V=np.linalg.svd(h,full_matrices=False)
  maps.append((V,((1+1e4*s**2)**(-.5)-1)[:,None]*V))
 return maps
maps=precomp()
def pre(x):
 y=x.reshape(4,n,4,4,4,4).transpose(0,1,2,5,3,4).reshape(-1,4,4)
 d=0
 for (v,r),a in zip(maps,[sym(y),y-sym(y)]):
  d+=v.T@(r@a.reshape(-1,16))
 return x+d.reshape(4,n,4,4,4,4).transpose(0,1,2,4,5,3).reshape(4,n,4,64)
if __name__=='__main__':
 v=pack(np.stack([I]*5),np.stack([np.eye(16)]*5),np.zeros((5,4,64)),np.zeros((4,n,4,64)))
 v=np.r_[np.load("initial10.npy"),np.zeros(64*n)]
 t=time()
 z=np.random.default_rng(1).normal(size=len(v))*1e-10
 print('diff',fun(v+z,.005)[0]-fun(v-z,.005)[0],2*z@fun(v,.005)[1])
 for p in [3.6,4,4.4,4.8,5.2,5.6,6,6.4]:
  res=minimize(fun,v,args=(10**-p,),method='L-BFGS-B',jac=True,options=dict(maxiter=1900,maxcor=16,ftol=1e-15,gtol=1e-9,maxls=50))
  v=res.x
  print(round(time()-t,1),p,res.nit,res.fun,np.linalg.norm(res.jac),flush=True)
  fun(v,10**-p,True)
  np.save('better%d'%n,v)
