"""Recover the sign-carrying output with native derive, compile the three-register intertwiner."""
from probes import *
import ast
def ternary():
 # Find the output index of a diagonal sign test, literally using the signed words.
 h=['model Parity { case 8 }','word idw = word("I")','word minus = enact(word("Y"),word("X"),word("Z"))']
 # Obtain a real central minus from the hot X,Z commutator.
 h[-1]='word minus = enact(enact(word("X"),word("Z")),enact(word("X"),word("Z")))'
 c=[[(i>>j)&1 for i in range(8)] for j in range(3)]
 keys=['u','v','w']
 for k,r in zip(keys,c):h.append('read '+k+' = '+vec(r))
 prod=lambda i:'enact(enact('+','.join('minus' if r[i] else 'idw' for r in c[:2])+'),'+('minus' if c[2][i] else 'idw')+')'
 h+=['read out = '+vec(f'enact({prod(i)},"sign")' for i in range(8)),
     'read d = other(u,v)','read e = other(u,w)']
 tests=[(True,'derive([u,v,w],out)')]+[(False,'covers('+vec([z for z in keys if z!=k])+',out)')for k in keys]
 tests.extend((True,'derive([out,d,e],'+k+')') for k in keys)
 out=checks('Join',h,tests)
 def evaluate(n):
  if isinstance(n,ast.Constant):return n.value
  return {'read':lambda j:sum(a<<i for i,a in enumerate(c[j])),'bit':lambda k:255*k,'other':xor,'change':int.__and__}[n.func.id](*(evaluate(y) for y in n.args))
 f=out[0]['evidence']['formula']
 ans=evaluate(ast.parse(f,mode='eval').body)
 assert ans==150
 return f,np.array([ans>>i&1 for i in range(8)],dtype=np.int64)
def verify():
 f,bit=ternary()
 u,v,w=np.indices((16,16,16)).reshape(3,-1)
 t=sum(bit[(u>>j&1)+2*(v>>j&1)+4*(w>>j&1)]<<j for j in range(4))
 def address(i,j,k):return 256*i+16*j+k
 dst=address(t,u^v,u^w)
 assert sorted(dst)==list(range(4096))
 lane=np.abs(J).argmax(axis=1);sgn=J.sum(axis=1)
 for a in V:
  assert np.array_equal(lane[a,u]^lane[a,v]^lane[a,w],lane[a,t])
  assert np.array_equal(lane[a,u]^lane[a,v],u^v) and np.array_equal(lane[a,u]^lane[a,w],u^w)
  assert np.array_equal(sgn[a,u]*sgn[a,v]*sgn[a,w],sgn[a,t])
 # Concrete ray without calling an eigensolver. Partial trace by a 16 x 256 Gram product.
 x=np.array([1,2]+14*[0],dtype=np.int64)
 z=flat@np.outer(x,x).flatten()
 y=np.zeros(4096,dtype=np.int64);y[dst]=x[u]*x[v]*x[w]
 T=y.reshape(16,256);R=T@T.T
 assert np.array_equal(flat@R.flatten(),z**3)
 assert np.any(R@np.outer(x,x)!=np.outer(x,x)@R)
 # Direct average of both signs of each native turn on all symmetric grades.
 acts=J[[x for x in V if q[x]]]
 assert all(sum(B(a,g) for a in V if q[a])==64 for g in Z)
 for g in Z:
  acc=sum(((J[0]+s*A)@J[g]@(J[0]-s*A) for A in acts for s in [-1,1]),np.zeros((16,16),np.int64))
  assert np.array_equal(acc,224*J[g])
 # Canonical two-axis F09 example W=(3G+4H)/5. Represent the unnormalised X=5W.
 a,b=J[L[0]],J[L[1]]
 X=3*a+4*b; Y=27*a+64*b
 assert np.array_equal(Y@X-X@Y,-168*a@b)
 assert np.array_equal(X@X,25*J[0])
 assert np.trace(Y@Y)==16*4825
 save('ternary',dict(formula=f,labels=4096,actions=256,columns=4096*256,
        antipode=[int((J[g]@J[g])[0,0]) for g in [E[0]]],
        pure_example=R[:2,:2].tolist(),trace=int(R.trace()),turn_factor='7/15'))
 print(f,'All',4096*256,'signed images agree',R[:2,:2])
if __name__=='__main__':verify()
