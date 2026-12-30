import full as f
from rot import *
import scipy.linalg as la
n=8; E=np.eye(n)
x=np.load("full10.npy")
M,A,H,G,v,w,u,l=f.fun(x,0,True)
Y=np.linalg.eigh(np.einsum("iaja->ij",A.reshape(6,4,6,4)))[1][:,2:]
Y=k(Y,E[:4,:4])
H=Y.T@v@u@v.T@Y
G=Y.T@w@l@w.T@Y
TT=[Y.T@t@Y for t in f.TT]
O=np.linalg.eigh(H-G)[1][:,::-1]
def solver(v):
 return np.linalg.inv(sum(k(x,x) for x in v.reshape(4,4,2,4).transpose(0,2,1,3).reshape(-1,4,4)))
rng=np.random.default_rng(12)
for j in [0,8]:
 h=O[:,j:j+8].copy()
 O[:,j:j+8]=min((h@np.linalg.qr(rng.normal(size=(8,8)))[0] for _ in range(128)),key=lambda u:np.linalg.norm(solver(u)))
idx=np.triu_indices(n)
def un(x):
 U=np.zeros((n,n));U[idx]=x
 return U+np.triu(U,1).T
def part(x):
 return np.einsum("ijik->jk",x.reshape(-1,4,x.shape[0]//4,4))
def ext(x):return k(np.eye(2),x)
def mats(x):
 a=x[:n*n].reshape(n,n)
 v=np.vstack((E,a)); w=np.vstack((-a.T,E))
 u,l=un(x[n*n:n*n+len(idx[0])]),un(x[n*n+len(idx[0]):])
 v=O@v; w=O@w; Z=solver(v); F=solver(w)
 u+=ext((Z@(P/2-part(v@u@v.T)).reshape(-1)).reshape(4,4))
 l+=ext((F@(Q/2-part(w@l@w.T)).reshape(-1)).reshape(4,4))
 return v,w,u,l,Z,F
def fun(x,mu=0,details=False):
 v,w,u,l,D,F=mats(x)
 H=v@u@v.T;G=w@l@w.T
 M=H+G
 A=sum(t@M@t for t in TT)/4
 if details:return M,A,part(H),part(G),v,w,u,l
 e,h=np.linalg.eigh(np.array([M,A]))
 eps=1e-8
 if e.min()<=0:return 1e4,0*x
 g=np.log(e)
 cost=np.sum(g*e,axis=1)
 L=(h*g[:,None,:])@h.transpose(0,2,1)
 Z=L[0]-L[1];a=x[:n*n].reshape(n,n)
 cu=v.T@Z@v-mu*np.linalg.inv(u)
 cl=w.T@Z@w-mu*np.linalg.inv(l)
 zu=(D.T@part(cu).reshape(-1)).reshape(4,4)
 zl=(F.T@part(cl).reshape(-1)).reshape(4,4)
 g1=(O.T@(Z@v@u-k(np.eye(4),zu)@v@u))[n:]
 g2=-(O.T@(Z@w@l-k(np.eye(4),zl)@w@l))[:n]
 def pack(y):return (y*(2-np.eye(n)))[idx]
 grad=np.r_[2*(g1+g2.T).flatten(),pack(cu-v.T@k(np.eye(4),zu)@v),pack(cl-w.T@k(np.eye(4),zl)@w)]
 penalty=-mu*(np.linalg.slogdet(u)[1]+np.linalg.slogdet(l)[1])
 return 1+(cost[0]-cost[1]+penalty)/np.log(2),grad/np.log(2)
x=np.r_[np.zeros(64),(O[:,:n].T@H@O[:,:n])[idx],(O[:,n:].T@G@O[:,n:])[idx]]
if __name__=='__main__':
 print(fun(x)[0])
 print(np.linalg.eigvalsh(fun(x,0,True)[0]))
 scale=np.r_[np.ones(64),np.full(72,.035)]
 x=x/scale
 def objective(x):
  y,g=fun(x*scale)
  return y,g*scale
 z=np.random.default_rng(1).normal(size=x.shape)*1e-6
 print(objective(x+z)[0]-objective(x-z)[0],2*z@objective(x)[1])
 res=minimize(objective,x,jac=True,method="BFGS",tol=1e-12,options={"maxiter":3500})
 print(res.message,res.nit,res.fun,np.linalg.norm(res.jac))
 np.savez("small",x=res.x*scale,O=O,Y=Y)
 print(np.linalg.eigvalsh(fun(res.x*scale,0,True)[0]))
