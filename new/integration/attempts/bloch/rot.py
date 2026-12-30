import numpy as np,itertools as it
from scipy.optimize import minimize
np.set_printoptions(precision=10,suppress=True)
X=np.array([[0,1],[1,0]])
I=np.eye(2)
k=np.kron
S=np.eye(4)[[0,2,1,3]]
B=np.array([[.5,.1],[.1,.5]])
d=np.diag([.4,-.4])
P=k(B+d,B)
Q=k(B,B+d)
T=[k(I,I),k(I,X),k(X,I),k(X,X)]
E=np.eye(4)
def matrices(x):
 a=x.reshape(4,4)
 V=np.vstack((E,a)); W=np.vstack((-a.T,E))
 U=np.linalg.solve(np.eye(16)+k(a,a),P.reshape(-1)).reshape(4,4)
 L=np.linalg.solve(np.eye(16)+k(a.T,a.T),Q.reshape(-1)).reshape(4,4)
 return V,W,U,L
def fun(x,r=0,details=False):
 v,w,u,l=matrices(x)
 H=v@u@v.T;G=w@l@w.T
 M=(H+G)/2
 TT=[k(np.diag([1,s]),f) for s,f in zip(r,T)]
 A=sum(t@M@t for t in TT)/4
 if details:return M,A
 e,h=np.linalg.eigh(np.array([M,A]))
 eps=1e-8
 g=np.log(np.maximum(e,eps));penalty=np.minimum(0,e-eps)/eps
 cost=np.sum(g*e+eps*(penalty+penalty**2/2),axis=1)
 L=(h*(g+penalty)[:,None,:])@h.transpose(0,2,1)
 # grad = tr (log M - log A) dM
 Z=L[0]-L[1];a=x.reshape(4,4)
 zu=np.linalg.solve(np.eye(16)+k(a.T,a.T),(v.T@Z@v).reshape(-1)).reshape(4,4)
 zl=np.linalg.solve(np.eye(16)+k(a,a),(w.T@Z@w).reshape(-1)).reshape(4,4)
 g1=(Z@v@u)[4:]-zu@a@u
 g2=-(Z@w@l)[:4]-zl@a.T@l
 grad=(g1+g2.T).flatten()
 return 1+(cost[0]-cost[1])/np.log(2),grad/np.log(2)
if __name__=='__main__':
 rng=np.random.default_rng(167)
 for i,r in enumerate(([1,1,1,1],[1,1,-1,-1],[1,-1,-1,1])):
  best=2.
  for j in range(14):
   res=minimize(fun,rng.normal(size=16)*.1,args=(r,),jac=True,method='BFGS',tol=1e-10,options={'maxiter':300})
   if res.fun<best:
    best=res.fun;xx=res.x
    np.save('rot%d'%i,res.x)
  print(i,best,xx,np.linalg.eigvalsh(fun(xx,r,True)[0]),flush=True)
