from rot import *
import scipy.linalg as la
n=12; E=np.eye(n)
# flags 0+:01+:0const:0-:1-:1const, z=++ all assigning zero in first three
TT=[]
for i,t in enumerate(T):
 p=np.arange(6)
 if i&2:p[0],p[3]=3,0
 if i&1:p[1],p[4]=4,1
 TT.append(k(np.eye(6)[p],t))
idx=np.triu_indices(n)
def un(x):
 U=np.zeros((n,n));U[idx]=x
 return U+np.triu(U,1).T
def part(x):
 return np.einsum("ijik->jk",x.reshape(-1,4,x.shape[0]//4,4))
def ext(x):return k(np.eye(3),x)
def solver(a):
 return np.linalg.inv(3*np.eye(16)+sum(k(x,x) for x in a.reshape(3,4,3,4).transpose(0,2,1,3).reshape(-1,4,4)))
def mats(x):
 a=x[:n*n].reshape(n,n)
 v=np.vstack((E,a)); w=np.vstack((-a.T,E))
 u,l=un(x[n*n:n*n+len(idx[0])]),un(x[n*n+len(idx[0]):])
 Z=solver(a)
 u+=ext((Z@(P/2-part(v@u@v.T)).reshape(-1)).reshape(4,4))
 l+=ext((Z.T@(Q/2-part(w@l@w.T)).reshape(-1)).reshape(4,4))
 return v,w,u,l,Z
def fun(x,mu=0,details=False):
 v,w,u,l,F=mats(x)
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
 zu=(F.T@part(cu).reshape(-1)).reshape(4,4)
 zl=(F@part(cl).reshape(-1)).reshape(4,4)
 g1=(Z@v@u)[n:]-ext(zu)@a@u
 g2=-(Z@w@l)[:n]-ext(zl)@a.T@l
 def pack(y):return (y*(2-np.eye(n)))[idx]
 grad=np.r_[2*(g1+g2.T).flatten(),pack(cu-v.T@k(np.eye(6),zu)@v),pack(cl-w.T@k(np.eye(6),zl)@w)]
 penalty=-mu*(np.linalg.slogdet(u)[1]+np.linalg.slogdet(l)[1])
 return 1+(cost[0]-cost[1]+penalty)/np.log(2),grad/np.log(2)
def start():
 x=np.load('wv.npy')
 def mat(y):
  U=np.zeros((4,4));U[np.triu_indices(4)]=y
  return U+np.triu(U,1).T
 w,v=mat(x[:10]),mat(x[10:])
 c=P/2-w-S@v@S
 U=la.block_diag(w,S@v@S,c)
 L=la.block_diag(v,S@w@S,S@c@S)
 return np.r_[np.zeros(n*n),U[idx],L[idx]]
if __name__=='__main__':
 rng=np.random.default_rng(12)
 x=start()
 print(fun(x)[0],flush=True)
 scale=np.r_[np.ones(144),np.full(156,.025)]
 x=x/scale+rng.normal(size=len(x))*.005
 def f(x,mu):
  y,g=fun(x*scale,mu)
  return y,g*scale
 z=rng.normal(size=len(x))*1e-7
 print(f(x,0)[0],f(x+z,0)[0]-f(x-z,0)[0],f(x,0)[1]@(2*z),flush=True)
 for mu in [1e-6,1e-8,1e-10]:
  res=minimize(f,x,args=(mu,),jac=True,method='BFGS',tol=1e-8,options={'maxiter':1300})
  x=res.x
  print(res.message,res.nit,f(x,0)[0],np.linalg.norm(res.jac),np.linalg.eigvalsh(fun(x*scale,0,True)[0])[:4],flush=True)
  np.save('full%d'%int(-np.log10(mu)),x*scale)
