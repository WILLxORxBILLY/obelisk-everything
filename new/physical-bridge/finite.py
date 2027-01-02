"""Exact floor grid. Exhaustive integer separation via a sorted window and secondary cells."""
from echo import *
from collections import defaultdict
from scipy.spatial import cKDTree
scale=2**18
def samples(n):
 N=np.eye(16,dtype=object)
 idx=np.nonzero(W)[1].reshape(len(W),15)
 signs=W[np.arange(len(W))[:,None],idx]
 last=None
 for k in range(1,n+2):
  N=N@A
  Y=(N.T@J[G]@N).reshape(5,256)@flat[Z].T
  y=(Y[:,idx]*signs).sum(2).T
  z=np.asarray((scale*y)//(16*d**(2*k)),dtype=np.int64)
  if last is not None:yield np.column_stack([last,z])
  last=z
def exact_check(X,gap):
 # A strict violation lies in one of 27 nearby cells of the first three axes.
 bins=defaultdict(list)
 for i,k in enumerate(map(tuple,X[:,:3]//gap)):bins[k].append(i)
 delta=[u for u in it.product(range(-1,2),repeat=3) if u>=(0,0,0)]
 Y={k:X[v] for k,v in bins.items()}
 for k,x in Y.items():
  for t in delta:
   q=(k[0]+t[0],k[1]+t[1],k[2]+t[2])
   if q not in Y:continue
   y=Y[q]
   if k==q and len(x)==1:continue
   bad=(abs(x[:,None,:]-y[None,:,:])<gap).all(2)
   if k==q:np.fill_diagonal(bad,False)
   assert not bad.any()
if __name__=='__main__':
 X=np.vstack(list(samples(32)))
 from adc import repair
 repair(X)
 r,ix=cKDTree(X).query(X,k=2,p=np.inf)
 i=int(r[:,1].argmin());j=int(ix[i,1]);g=int(r[i,1])
 assert g>1 and max(abs(X[i]-X[j]))==g
 print(len(X),g,i,j,flush=True)
 exact_check(X,g)
 report=dict(scale=scale,records=len(X),floor_gap=g,witness=[dict(lap=k//4320+1,state=k%4320,grid=X[k].tolist()) for k in [i,j]])
 (data/'finite.json').write_text(json.dumps(report,indent=1)+'\n')
