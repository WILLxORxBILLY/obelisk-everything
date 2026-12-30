import numpy as np
from scipy.optimize import minimize
import itertools as it
np.set_printoptions(precision=10,suppress=True)
X=np.array([[0,1],[1,0]])
I=np.eye(2)
k=np.kron
S=np.eye(4)[[0,2,1,3]]
B=np.array([[.5,.1],[.1,.5]])
d=np.diag([.4,-.4])
P=k(B+d,B)
Q=k(B,B+d)
L=(P+Q)/2
T=[k(I,I),k(I,X),k(X,I),k(X,X)]
a=k(d,B)+k(B,B)/3+k(d,d)/2
b=S@a@S
W=(L+a)/4
V=(L-a)/4
print(P/2-W-S@V@S)
ix=np.triu_indices(4)
def un(x):
 M=np.zeros((4,4)); M[ix]=x
 return M+np.triu(M,1).T
def objectives(W):
 V=S@(P/2-W)@S
 mean=(W+T[1]@W@T[1]+T[2]@V@T[2]+T[3]@V@T[3])/4
 return W,V,mean
def func(x,eps=1e-8):
 w,v,m=objectives(un(x))
 def f(t):
  e,u=np.linalg.eigh(t)
  g=np.log(np.maximum(e,eps))
  penalty=np.minimum(0,e-eps)/eps
  return np.dot(e,g)+eps*np.sum(penalty+penalty**2/2),(u*(g+penalty))@u.T
 fw,gw=f(w);fv,gv=f(v);fm,gm=f(m)
 J=gw-S@gv@S-.5*(gm+T[1]@gm@T[1]-S@(T[2]@gm@T[2]+T[3]@gm@T[3])@S)
 return 1+2*(fw+fv-2*fm)/np.log(2), (J*(2-np.eye(4)))[ix]*2/np.log(2)
if __name__=='__main__':
 print(func(W[ix]))
 res=minimize(func,W[ix],jac=True,method='BFGS',tol=1e-11)
 print(res)
 for u in objectives(un(res.x)):print(u,np.linalg.eigvalsh(u))
