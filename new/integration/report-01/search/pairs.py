from neg36 import *
sol=np.load('mix6.npz')
def sector(v,y):
 h=v@y@v.T
 E,V=np.linalg.eigh(h)
 O=np.column_stack([V[:,8:],T@V[:,8:]])
 M=h+T@h@T.T;A=sum(t@M@t for t in U)/4
 Z=log(M)-log(A);q=O[:,:8]
 a=np.array([(q.T@k(I4,r)@q).ravel() for r in np.eye(16).reshape(16,4,4)])
 z=np.linalg.lstsq(a.T,(q.T@Z@q).ravel(),rcond=None)[0].reshape(4,4)
 return O,np.r_[E[8:],E[8:]],A,Z,(z+z.T)/2
sectors=[sector(v,y) for v,y in zip(sol['V'],sol['Y'])]
z=sum(t[-1] for t in sectors)/2
print('dual',np.linalg.norm(sectors[0][-1]-sectors[1][-1]),z)
def make(sec):
 o,e,w,Z,_=sec
 res=np.array([o.T@(Z-k(I4,s))@o for s in [z,S@z@S]])
 return o,e,w,res
def curv2(s0,s1,r,sign):
 o,e,w,res=make(s0);o2,e2,w2,res2=make(s1)
 J=np.eye(256).reshape(-1,16,16)
 K=J*(~mask)
 d=J*mask+K*(r*e2[None,:]-e[:,None])
 jac=d.reshape(-1,256)
 C=(jac*dd(e[:,None],r*e2[None,:]).ravel())@jac.T
 p,u=np.linalg.eigh(w);p2,u2=np.linalg.eigh(w2)
 u=o.T@u;u2=o2.T@u2
 tw=sum(a*((o.T@t@o)@d@(o2.T@t@o2).T) for a,t in zip(sign,U))/4
 A=(u.T@tw@u2).reshape(-1,256)
 C-=(A*dd(p[:,None],r*p2[None,:]).ravel())@A.T
 def dot(X,Y):return X.reshape(-1,256)@Y.reshape(-1,256).T
 for i,(R,R2) in enumerate(zip(res,res2)):
  e1=e*(ms==i);eb=e2*(ms==i)*r
  F=J*(ms[:,None]==i)*(ms[None,:]==i)
  C+=2*dot(R@K-K@R2,F)+dot(R@K*eb+e1[:,None]*(K@R2)-(R*e1+e1[:,None]*R)@K/2-K@(R2*eb+eb[:,None]*R2)/2,K)
 C=(C+C.T)/2
 ev,W=np.linalg.eigh(C)
 return ev,W
if __name__=='__main__':
 for i,j in [(0,0),(0,1),(1,1)]:
  for s in [[1,1,1,1],[1,-1,1,-1],[1,-1,-1,1]]:
   trials=[(curv2(sectors[i],sectors[j],r,s)[0][0],r) for r in np.geomspace(.02,50,41)]
   print(i,j,s,min(trials),trials[20][0])
