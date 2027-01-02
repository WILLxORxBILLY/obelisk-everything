import numpy as np
from itertools import product
I2=np.eye(2,dtype=int);X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);J2=np.array([[0,-1],[1,0]])
zero=np.zeros((2,2),dtype=int)
block=lambda a,b:np.block([[a,zero],[zero,b]])
J4=block(J2,J2);C4=block(I2,-I2);R4=block(I2,J2)
I8=np.eye(8,dtype=int)
J=np.kron(I2,J4);C=np.kron(I2,C4);R=np.kron(I2,R4)
A=np.kron(X,R4);B=np.kron(Z,np.eye(4,dtype=int))
def powr(A,k):
 return np.linalg.matrix_power(A,k)
assert np.array_equal(J@J,-I8) and np.array_equal(C@C,I8) and not np.array_equal(C,I8) and not np.array_equal(C,-I8)
assert np.array_equal(R@R,C) and np.array_equal(A@A,C) and np.array_equal(B@B,I8) and np.array_equal(B@A,-A@B)
for u,v in [(J,C),(J,A),(J,B),(C,A),(C,B),(R,A),(R,B)]:assert np.array_equal(u@v,v@u)
# Actual S coordinates i*h+j*x+k*z: t=2x.
h=(1,3,1,3);x=(0,0,1,1);z=(0,2,0,2)
def q(a):return (a[0]*a[2]+a[1]*a[3])%4
def lab(i,j,k):return tuple((i*h[r]+j*x[r]+k*z[r])%4 for r in range(4))
S={}
for i,j,k in product(range(4),range(4),range(2)):
 W=powr(J,i)@powr(A,j)@powr(B,k);p=lab(i,j,k)
 assert p not in S;S[p]=(i,j,k,W)
 assert np.array_equal(W@W,(-1)**(q(p)//2)*powr(C,j%2))
 assert np.array_equal(W.T@W,I8)
assert len({W.tobytes() for i,j,k,W in S.values()})==32
for p,u in product(S,repeat=2):
 i,j,k,W=S[p];a,b,c,V=S[u]
 w=tuple((x+y)%4 for x,y in zip(p,u));Q=S[w][3]
 assert np.array_equal(W@V,(-1)**(k*b)*Q)
 assert np.array_equal(W@V,(-1)**(((q(w)-q(p)-q(u))%4)//2)*V@W)
print("full spin quotient: 32 distinct signed matrices; 1024 multiplication and polarized commutator identities")
print("common K size 8; q-square correction native, projective collapse h²=-I")
# Recover the relative D4 pair and quaternionic higher carrier from the same full label algebra.
XR=A@R.T;ZR=B
G=J@XR;H=J@ZR
assert np.array_equal(XR@XR,I8) and np.array_equal(ZR@ZR,I8) and np.array_equal(G@G,-I8) and np.array_equal(H@H,-I8) and np.array_equal(G@H,-H@G)
grp={}
for a,b,s,t in product(range(2),repeat=4):
 W=powr(C,t)@powr(-I8,s)@powr(G,a)@powr(H,b)
 grp[W.tobytes()]=8*t+4*s+2*b+a
assert len(grp)==16
# Match entire multiplication to the independently compiled native E-chart group.
T=(23,61,91,238,103,250,252,104);N=(2,3,118,217,94,229,188,232);I=tuple(1<<i for i in range(8));rows=(22,41,73,134,97,146,148,104)
def app(M,x):
 y=0
 for i in range(8):
  if x>>i&1:y^=M[i]
 return y
def mul(M,L):return tuple(app(M,x) for x in L)
g=mul(T,N);hh=mul(mul(T,g),mul(T,T));zz=mul(g,g)
def pol(x,y):return sum((rows[i]&y).bit_count() for i in range(8) if x>>i&1)&1
cc=tuple(v^(64 if pol(64,v) else 0) for v in I)
def native(j):
 a,b,s,t=j&1,j>>1&1,j>>2&1,j>>3&1
 return mul(mul(mul(cc if t else I,zz if s else I),g if a else I),hh if b else I)
mat={label:np.frombuffer(raw,dtype=int).reshape(8,8) for raw,label in grp.items()}
ind={native(j):j for j in range(16)}
for i,j in product(range(16),repeat=2):
 assert np.array_equal(mat[i]@mat[j],mat[ind[mul(native(i),native(j))]])
print("same 8-level annulus carries exact faithful Q8×C2 representation; all 256 native group table matches")
