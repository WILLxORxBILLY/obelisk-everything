from lags import *
from scipy.linalg import block_diag
v,y,h,m,w=mat(np.load('sx.npy'),1)
e,o=np.linalg.eigh(h)
o=np.column_stack([o[:,8:],T@o[:,8:]])
g=T@h@T.T
Z=log(m)-log(w)
e=np.r_[e[8:],e[8:]]
def mult(i):
 q=o[:,8*i:8*i+8]
 a=np.array([(q.T@k(I4,r)@q).ravel() for r in np.eye(16).reshape(16,4,4)])
 z=np.linalg.lstsq(a.T,(q.T@Z@q).ravel(),rcond=None)[0].reshape(4,4)
 return o.T@(Z-k(I4,(z+z.T)/2))@o
res=np.array([mult(0),mult(1)])
ms=np.arange(16)//8
mask=ms[:,None]==ms[None,:]
print('check',np.linalg.norm(sum((R@np.diag(e*(ms==i))-np.diag(e*(ms==i))@R) for i,R in enumerate(res))))
def dd(a,b):
 s=np.log(a)-np.log(b)
 return np.divide(s,a-b,out=2/(a+b),where=abs(a-b)>1e-10)
def curv(r,sign):
 J=np.eye(256).reshape(-1,16,16)
 K=J*(~mask)
 d=J*mask+K*(r*e[None,:]-e[:,None])
 jac=d.reshape(-1,256)
 C=(jac*dd(e[:,None],r*e[None,:]).ravel())@jac.T
 p,u=np.linalg.eigh(w)
 u=o.T@u
 t0=[o.T@t@o for t in U]
 tw=sum(a*(t@d@t.T) for a,t in zip(sign,t0))/4
 A=(u.T@tw@u).reshape(-1,256)
 C-=(A*dd(p[:,None],r*p[None,:]).ravel())@A.T
 def dot(X,Y):return X.reshape(-1,256)@Y.reshape(-1,256).T
 for i,R in enumerate(res):
  e1=e*(ms==i);e2=e1*r
  F=J*(ms[:,None]==i)*(ms[None,:]==i)
  C+=2*dot(R@K-K@R,F)+dot(R@K*e2+e1[:,None]*(K@R)-(R*e1+e1[:,None]*R)@K/2-K@(R*e2+e2[:,None]*R)/2,K)
 C=(C+C.T)/2
 ev,W=np.linalg.eigh(C)
 return ev,W
if __name__=='__main__':
 for s in [[1,1,1,1],[1,-1,1,-1],[1,-1,-1,1]]:
  for r in [1,.96,.8,.5,.25,.1,.03,.005]:
   ev,W=curv(r,s)
   print(s[1:3],r,*['%.4g'%a for a in ev[:6]])
