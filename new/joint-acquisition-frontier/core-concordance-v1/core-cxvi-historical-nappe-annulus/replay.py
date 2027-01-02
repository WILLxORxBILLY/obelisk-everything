import numpy as np
from itertools import product
I2=np.eye(2,dtype=int);X2=np.array([[0,1],[1,0]]);Z2=np.diag([1,-1]);J2=np.array([[0,-1],[1,0]])
Z0=np.zeros((2,2),dtype=int);block=lambda a,b:np.block([[a,Z0],[Z0,b]])
I8=np.eye(8,dtype=int);X=np.kron(X2,np.eye(4,dtype=int));Z=np.kron(Z2,np.eye(4,dtype=int))
H=np.kron(I2,block(J2,J2));C=np.kron(I2,block(I2,-I2));W=np.kron(I2,np.block([[Z0,I2],[I2,Z0]]))
G=H@X;V=H@Z;K=G@V
e4=K@W;e3=-G@e4;e2=-V@e4;e1=C@W
es=[e1,e2,e3,e4]
for i,j in product(range(4),repeat=2):
 assert np.array_equal(es[i]@es[j]+es[j]@es[i],-2*I8 if i==j else np.zeros((8,8),int))
assert np.array_equal(e3@e4,G) and np.array_equal(e2@e4,V)
assert np.array_equal(e1@e2@e3@e4,C)
assert np.array_equal(e2@e3@e4,W)
blades=[]
for w in range(16):
 A=I8
 for i in range(4):
  if w>>i&1:A=A@es[i]
 blades.append(A)
for i,j in product(range(16),repeat=2):
 sign=(-1)**((i&j).bit_count()+sum(1 for a in range(4) for b in range(a) if i>>a&1 and j>>b&1))
 assert np.array_equal(blades[i]@blades[j],sign*blades[i^j])
 assert np.trace(blades[i].T@blades[j])==(8 if i==j else 0)
assert all(np.array_equal(C@e@C,-e) for e in es)
print("same annulus gives all 16 faithful Cl(0,4) blades; 256 product and orthogonality checks, nappe volume exact")
# Old nappe tangent action: Fhat flips e3,e4, chat flips e2,e4; C negates all.
for A,flips in [(G,[2,3]),(V,[1,3]),(C,[0,1,2,3])]:
 for j,e in enumerate(es):assert np.array_equal(A@e@A.T,(-1 if j in flips else 1)*e)
# Exact odd tangent quarter, compose old archived T_b from CXV.
Pp=(I8+C)//2;Pm=(I8-C)//2
Q=I8+e1;Qi=I8-e1
assert np.array_equal(Qi@Q,2*I8)
R0=np.zeros(8,int);R0[0]=R0[4]=1 # plus C sector, X +1
S0=W@R0
for t in (0,1):
 T=Pp@X+(-1)**t*Pm
 v=Qi@T@Q@R0
 assert np.array_equal(v,2*(R0 if t==0 else S0))
 assert np.array_equal(C@v,(-1)**t*v)
 print("twist",t,"exact two-odd-quarter witness final nappe",(-1)**t)
