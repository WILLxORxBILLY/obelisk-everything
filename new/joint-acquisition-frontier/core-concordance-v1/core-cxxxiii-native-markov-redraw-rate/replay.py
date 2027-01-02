import numpy as np
from fractions import Fraction as F
for n in range(1,6):
 M=1<<(2*n);mask=(1<<n)-1
 B=lambda a,b:((((a&mask)&(b>>n)).bit_count()+((a>>n)&(b&mask)).bit_count())%2)
 A=np.array([[B(a,b) for b in range(1,M)] for a in range(1,M)],dtype=np.int64)
 assert np.all(A.sum(axis=0)==M//2)
 assert np.array_equal(A@A,(M//4)*(np.eye(M-1,dtype=np.int64)+np.ones((M-1,M-1),dtype=np.int64)))
 # P numerator; check one general vector and uniform actor mixture exactly for n<=3.
 P=(M//2-1)*np.eye(M-1,dtype=np.int64)+A
 assert np.all(P.sum(axis=0)==M-1)
 if n<=3:
  C=np.zeros_like(P)
  for a in range(1,M):
   for x in range(1,M):
    y=x^(a if B(a,x) else 0);C[y-1,x-1]+=1
  assert np.array_equal(C,P)
 lplus=F(M//2-1+(1<<(n-1)),M-1)
 lminus=F(M//2-1-(1<<(n-1)),M-1)
 p=(M-2-(1<<n))//2; q=(M-2+(1<<n))//2
 assert p+q==M-2
 print('rank',2*n,'nonzero grades',M-1,'local derivative eigenvalues (with multiplicity)',[(v,k) for v,k in [(str(lplus),p),(str(lminus),q)] if k])
