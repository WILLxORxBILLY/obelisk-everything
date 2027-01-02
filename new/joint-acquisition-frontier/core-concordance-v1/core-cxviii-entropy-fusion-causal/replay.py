from fractions import Fraction as F
from math import gcd, log2
from itertools import product
def canon(p):
 u,v=p;g=gcd(u,v);u,v=u//g,v//g
 return (-u,-v) if v<0 or (v==0 and u<0) else (u,v)
def norm(p):return sum(a*a for a in p)
def sb(p,q):
 u,v=p;w,z=q;return u*w+v*z,u*z-v*w
def calc(p,q):
 s,b=sb(p,q);N=norm(p)*norm(q);assert s*s+b*b==N
 c=F(s*s-b*b,N);D=1-c*c
 return c,D,b
def mat(p):
 u,v=p;N=norm(p);return (F(u*u-v*v,N),F(2*u*v,N),F(2*u*v,N),F(v*v-u*u,N))
def mul(A,B):
 a,b,c,d=A;e,f,g,h=B;return (a*e+b*g,a*f+b*h,c*e+d*g,c*f+d*h)
def neg(A):return tuple(-v for v in A)
def add(A,B):return tuple(a+b for a,b in zip(A,B))
P=sorted({canon((u,v)) for u,v in product(range(-12,13),repeat=2) if u or v})
checks=0;orth=0
for p in P:
 for q in P:
  c,D,b=calc(p,q);a=mat(p);bmat=mat(q);ab=mul(a,bmat);ba=mul(bmat,a)
  assert add(ab,ba)==(2*c,0,0,2*c)
  C=add(ab,neg(ba));assert mul(C,C)==(-4*D,0,0,-4*D)
  if c==0:
   assert b%2;orth+=1
  checks+=1
for p in P:
 for sign in [-1,1]:
  u,v=p;q=canon((u-sign*v,v+sign*u));assert calc(p,q)[0]==0
print('signed-pair anticommutators and F09/causal squares',checks,'orthogonal in bounded set',orth)
for k in range(1,17):
 n=2**k;p=(1,0)
 for L in [1,10,1000]:
  B=n*L
  c,D,b=calc(p,(B+1,B));assert gcd(n,b)==n and c>0
  c0,D0,b0=calc(p,(B+1,1));assert gcd(n,b0)==1
  assert (B+1)%n==1 and B%n==0 and c0>0
  assert calc(p,(1,1))[0]==0
  assert c < F(2,B) and 1-c0 < F(2,B*B)
 print('mod',n,'identical label high-entropy bias',str(c),'transverse low-entropy bias',str(c0))
