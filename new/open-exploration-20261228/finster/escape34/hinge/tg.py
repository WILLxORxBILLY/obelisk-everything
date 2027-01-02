from turn import *
import json,sys
nz=0
def visit(x,y,z,X,Y,Z,path):
 global nz
 V=np.array([x,X,y,Y,z,Z])/16
 if V[1]**2/3+V[3]-1<V[4]:return []
 j=int(np.ceil(1e5*.3*(np.sqrt(V[1]**2/3+V[3]-V[4]/2)-1)/V[0]))
 # Try affine view

 N=16
 sol=solve(*V,N)
 nz+=1
 if sol[15]>.9406:
  w=np.rint(sol[18:].reshape(-1,5)*1.e8).astype(int)
  w[np.arange(N+1),w.argmax(1)]+=100000000-w.sum(1)
  return [j,np.rint(sol[:18]*1.e8).astype(int).tolist(),w.tolist()]
 if len(path)>=16:
  print('fail',V,sol[15],flush=True)
  N=30;sol=solve(*V,N)
  if sol[15]>.9406:
   w=np.rint(sol[18:].reshape(-1,5)*1.e8).astype(int)
   w[np.arange(N+1),w.argmax(1)]+=100000000-w.sum(1)
   return [j,np.rint(sol[:18]*1.e8).astype(int).tolist(),w.tolist()]
  print(sol[15],flush=True)
  raise RuntimeError()
 if nz%20==1:print(nz,V,sol[15],flush=True)
 k=max(range(3),key=lambda k:(V[2*k+1]-V[2*k])*[4,2,1][k])
 a=[x,y,z,X,Y,Z];b=a.copy();a[k+3]=b[k]=(a[k]+a[k+3])//2
 return [k,visit(*a,path+'0'),visit(*b,path+'1')]
out=visit(32,0,0,88,128,288,'')
print(nz)
json.dump(out,open('turn.json','w'),separators=(',',':'))
