"""Two consecutive readings identify the lap and the source, for unbounded positive lap."""
from bridge import *
from fractions import Fraction
from math import lcm
from functools import reduce
from operator import mul
U=route(next(plans()))
d=5043
A=np.array(d*U,dtype=np.int64)
assert sp.Matrix(A)==d*U and d==3*41**2
W=signed()
m=41**2
def inv(T):
 t=sp.Matrix(T)
 assert int(t.det())%41
 return np.array((np.array(t.adjugate(),dtype=object)*pow(int(t.det()),-1,m))%m,dtype=np.int64)
F=A[:,:4]%m
H=inv(F[:4])@np.eye(16,dtype=np.int64)[:4]%m
D=H@A%m
R=H@A@F%m
assert np.array_equal(F@D%m,A%m) and np.array_equal(F@R%m,A@F%m)
Ri=inv(R)
ix=list(it.combinations_with_replacement(range(4),2))
def upper(T):return np.stack([T[...,i,j] for i,j in ix],axis=-1)
def square(z):
 X=np.zeros((4,4),np.int64)
 for (i,j),v in zip(ix,z):X[i,j]=X[j,i]=v
 return X
def forms(g):
 O=F.T@J[list(g)]@F%m
 return upper(np.concatenate([O,R.T@O@R]))*np.array([1 if i==j else 2 for i,j in ix])%m
def select():
 for g in it.combinations(L,5):
  T=forms(g)
  if int(sp.Matrix(T).det())%41:return list(g),T
G,T=select();Ti=inv(T)
assert np.array_equal(Ti@T%m,np.eye(10))
code=W@upper(D@J[Z]@D.T)%m
assert not ((D@D.T)%m).any() # the unital background cancels
lookup={tuple(z):i for i,z in enumerate(code)}
assert len(lookup)==4320 and (code%41).any(1).all()
def power(X,k):
 Y=np.eye(len(X),dtype=np.int64)
 while k:
  if k&1:Y=Y@X%m
  X=X@X%m;k//=2
 return Y
def depth(y):
 a=lcm(*(v.denominator for v in y));n=0
 while a%41==0:a//=41;n+=1
 return n
def decode(a,b):
 n=max(depth(a),depth(b)-4)
 if n%4 or not n:raise ValueError('outside positive lap promise')
 j=n//4
 def scale(x,k):
  y=x*16*d**(2*k)
  assert y.denominator==1
  return y.numerator%m
 qv=np.array([scale(x,j) for x in a]+[scale(x,j+1) for x in b])
 V=power(Ri,j-1)
 state=upper(V@square(Ti@qv%m)@V.T)%m
 return j,lookup[tuple(state)]
def signal(i,j):
 P=J[0]+(W[i]@flat[Z]).reshape(16,16)
 N=np.linalg.matrix_power(A.astype(object),j)
 return [Fraction(int(t),16*d**(2*j)) for t in (N@P@N.T).reshape(256)@flat[G].T]
if __name__=='__main__':
 cases=[]
 for i,j in [(0,1),(4319,2),(718,32),(101,257),(3791,1024)]:
  a,b=signal(i,j),signal(i,j+1)
  assert decode(a,b)==(j,i)
  cases.append([i,j,depth(a),depth(b)])
 obj=dict(d=d,grades=G,F=F,D=D,R=R,determinant_mod_41=int(sp.Matrix(T).det())%41,
          classes_mod_41=len(np.unique(code%41,axis=0)),classes_mod_1681=len(lookup),tests=cases)
 (data/'echo.json').write_text(json.dumps(obj,default=lambda x:x.tolist(),indent=1)+'\n')
 print(G,cases)
