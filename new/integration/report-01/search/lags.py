from probe36 import *
from scipy.optimize import minimize
T=k(k(I,np.array([[0,1],[-1,0]])),S)
L=np.eye(16)[:,[0,1,2,3,8,9,10,11]]
V=np.linalg.eigh(H)[1][:,8:]
r= L.T@V
a=(T@L).T@V@np.linalg.inv(r)
print('cond',np.linalg.cond(r),np.linalg.norm(a-a.T),np.linalg.norm(a))
idx=np.triu_indices(8)
def unpack(x):
 v=np.zeros((8,8));v[idx]=x;return v+np.triu(v,1).T
def part(Y):return np.einsum('iaib->ab',Y.reshape(4,4,4,4))
b=np.array([[5.,1.],[1.,5.]])/10
p=k(b+np.diag([.4,-.4]),b)/2
def solve(q):
 return np.linalg.inv(np.einsum("rasb,rcsd->acbd",q.reshape(4,4,2,4),q.reshape(4,4,2,4)).reshape(16,16))
def mat(x,det=False):
 a=unpack(x[:36])
 v= L+T@L@a
 y=unpack(x[36:])
 F=solve(v)
 y+=k(I,(F@(p-part(v@y@v.T)).ravel()).reshape(4,4))
 h=v@y@v.T
 m=h+T@h@T.T
 w=sum(t@m@t for t in U)/4
 if det:return v,y,h,m,w
 if np.min(np.linalg.eigvalsh(m))<0:return 10,0*x
 z=log(m)-log(w)
 val=1+np.trace(m@z)/np.log(2)
 cu=v.T@z@v
 zu=(F.T@np.einsum("iaib->ab",cu.reshape(2,4,2,4)).ravel()).reshape(4,4)
 Z=z-k(I4,zu)
 def pack(a):return (a+a.T-np.diag(a.diagonal()))[idx]
 return val,2*np.r_[pack(2*(T@L).T@Z@v@y),pack(v.T@Z@v)]/np.log(2)
x0=np.r_[((a+a.T)/2)[idx],(L.T@H@L)[idx]]
print('initial',mat(x0)[0],np.linalg.norm(mat(x0)[1]))
if __name__=='__main__':
 scale=np.r_[np.ones(36),np.ones(36)*.04]
 def f(x):
  y,g=mat(x*scale);return y,g*scale
 r=minimize(f,x0/scale,jac=True,method='BFGS',tol=1e-12,options=dict(maxiter=1200))
 x=r.x*scale
 print('new',r.nit,mat(x)[0],np.linalg.norm(mat(x)[1]))
 print(np.linalg.eigvalsh(mat(x,1)[3]))
 np.save('sx',x)
