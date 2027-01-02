"""Rational, genuinely non-Clifford two-slot countercontrol and the old-sector exclusion."""
from math import comb
from bridge import write
from itertools import product
import numpy as np
# Quaternionic isometry, with retained index first. Omit common sqrt(2) denominator.
J=np.zeros((8,8),dtype=np.int64)
for j in range(8):J[j^1,j]=(-1)**(j%2)
I=np.eye(8,dtype=np.int64)
# Pullbacks of retained X,Y,Z divided by i. Coefficients are real skew matrices.
H=[np.block([[J,I*0],[I*0,-J]]),np.block([[I*0,J],[J,I*0]]),np.block([[I*0,I],[-I,I*0]])]
C=np.block([[I,1j*I],[J,-1j*J]])
# Gaussian integers here bounded by 32. Exactly representable in binary64.
X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1])
A=[C.conj().T@np.kron(S,I)@C for S in (X,1j*X@Z,Z)]
assert all(any(np.array_equal(a,sgn*2j*h)for h in H for sgn in (1,-1))for a in A)
E=np.eye(16,dtype=np.int64);u=np.arange(1,17);n=int(u@u)
R=n*E-2*np.outer(u,u)
assert np.array_equal(R@R,n*n*E)
words=[]
for a,b in product(range(16),repeat=2):
 P=np.zeros_like(E)
 for i in range(16):P[i^a,i]=(-1)**(i&b).bit_count()
 words.append(P)
def tally(m,d):
 z=np.array(words).reshape(256,256)@np.array([m@p@m.T for p in H]).reshape(3,256).T
 norm=(16*d*d)**2
 assert np.array_equal(z.T@z,norm*np.eye(3,dtype=np.int64))
 w=(z*z).sum(axis=1);assert max(w)<=norm
 return dict(norm=norm,indices=np.where(w==norm)[0].tolist(),peak=int(max(w)),values=w.tolist())
a=tally(E,1);b=tally(R,n)
assert len(a['indices'])==3 and not b['indices']
print('Quaternionic / reflected front',a['indices'],b['indices'],'peak',b['peak'],'/',b['norm'])
K={}
for k in range(32,37):
 p=[comb(k,j)*2**(k-j)%256 for j in range(32)]
 # Direct exterior-power series. Check an entire length-32 tail segment.
 c=[sum(comb(k,j)*comb(31+i-j,i-j)for j in range(i+1))%256 for i in range(k-31,k+1)]
 assert any(p)==any(c)==(k<36)
 K[k]=dict(taylor=p,exterior=c)
print('Old-only binary question excludes Q below 36', [K[k]['taylor'][-4:]for k in K])
write('contrast',dict(standard=a,reflected=b,K=K))
