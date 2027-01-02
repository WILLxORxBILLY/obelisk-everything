from fractions import Fraction as F
from math import log,exp,gcd,isclose
from itertools import product
def h(p):
 return -sum(float(x)*log(float(x)) for x in (p,1-p) if x)
def g(p,q):
 s=sum(x*y for x,y in zip(p,q));b=p[0]*q[1]-p[1]*q[0];N=s*s+b*b
 return F(s*s-b*b,N)
def D(r,c):
 S=h((1+r)/2);Sd=h((1+r*c)/2)
 return exp(-S)-exp(-Sd)
P=[(1,0),(0,1),(1,1),(1,-1),(2,1),(3,2),(6,1)]
for r,p,q in product([F(0),F(1,5),F(1,2),F(9,10),F(1)],P,P):
 c=g(p,q)
 mx=exp(-h((1+r)/2))-.5
 d=D(r,c)
 assert -1e-14<=d<=mx+1e-14
 if c==0:assert isclose(d,mx,abs_tol=1e-14)
 if abs(c)==1:assert isclose(d,0,abs_tol=1e-14)
print('R046 restricted one-cell spectral/motion numerical checks',5*len(P)**2)
for k in range(2,15):
 n=2**k
 for L in (1,5,1000):
  x=1+n*L;r=F(x*x-1,x*x+1);action=r*r/2
  assert (F(x*x,1+x*x)*2-1)==r
  assert action<F(1,2)
  assert D(r,F(0))>0 and abs(D(r,F(1)))<1e-14
  assert (x+1)%n==2
print('same categorical square labels, distinct motion and action',13*3)
