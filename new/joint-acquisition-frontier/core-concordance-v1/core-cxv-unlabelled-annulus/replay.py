import numpy as np
from itertools import product
I2=np.eye(2,dtype=int);X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);J2=np.array([[0,-1],[1,0]])
zero=np.zeros((2,2),dtype=int);block=lambda a,b:np.block([[a,zero],[zero,b]])
I8=np.eye(8,dtype=int);C=np.kron(I2,block(I2,-I2));X8=np.kron(X,np.eye(4,dtype=int))
Pp=(I8+C)//2;Pm=(I8-C)//2
# The historical free-wire relative arrow d=i^n j^e is assigned to
# the basis with relative flag = n//2 and spectator slot 2e+n%2.
def index(n,e):return 4*(n//2)+2*e+n%2
for t in (0,1):
 T=Pp@X8+(-1)**t*Pm
 assert np.array_equal(T@T,I8)
 for n,e in product(range(4),range(2)):
  dest=(n+2)%4 if e==0 else n
  v=np.zeros(8,dtype=int);v[index(n,e)]=1
  expect=np.zeros(8,dtype=int);expect[index(dest,e)]=(-1)**(t*e)
  assert np.array_equal(T@v,expect)
 P=(I8+T)/2
 assert np.array_equal(P@P,P)
 assert int(np.trace(P))==6-4*t
 print("world",t,"historical 8-arrow intertwiner rank",int(np.trace(P)))
T0=Pp@X8+Pm;T1=Pp@X8-Pm
# Exact discrimination with a cross-sector coherent relative reference.
r=np.zeros(8);r[index(0,0)]=r[index(2,0)]=1/np.sqrt(2)
s=np.zeros(8);s[index(0,1)]=1
assert np.allclose(T0@r,r) and np.allclose(T1@r,r)
a=(r+s)/np.sqrt(2);b=(r-s)/np.sqrt(2)
assert np.allclose(T0@a,a) and np.allclose(T1@a,b) and abs(a@b)<1e-12
rng=np.random.default_rng(2714)
for k in range(200):
 M=rng.normal(size=(8,8))+1j*rng.normal(size=(8,8))
 rho=M@M.conj().T;rho/=np.trace(rho)
 A=Pp@rho@Pm
 z=T0@rho@T0-T1@rho@T1
 assert abs(np.linalg.svd(z,compute_uv=False).sum()/2-2*np.linalg.svd(A,compute_uv=False).sum())<1e-12
print("exact perfect coherent witness; 200 numerical trace-distance controls")
