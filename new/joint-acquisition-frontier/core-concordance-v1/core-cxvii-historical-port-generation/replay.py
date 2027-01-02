from fractions import Fraction as F
from math import gcd
from collections import deque
from itertools import combinations
def T(p,k=1):return (p[0]+k*p[1],p[1])
def J(p):return (-p[1],p[0])
def canonical(p):
 u,v=p; g=gcd(u,v);assert g
 u,v=u//g,v//g
 return (-u,-v) if v<0 or (v==0 and u<0) else (u,v)
def inverse_word(p):
 # Reduce to infinity; applies T^(-q) then J. Invert to generate.
 u,v=canonical(p); steps=[]
 while v:
  q=u//v
  u,v=T((u,v),-q);steps.append(('T',-q))
  u,v=J((u,v));steps.append(('J',1))
 assert abs(u)==1
 return steps
def generate(p):
 x=(1,0)
 for op,k in reversed(inverse_word(p)):
  x=T(x,-k) if op=='T' else J(J(J(x)))
 return canonical(x)
def modline(p,n):
 u,v=p[0]%n,p[1]%n
 if v%2:return (u*pow(v,-1,n)%n,1)
 assert u%2;return (1,v*pow(u,-1,n)%n)
def det(p,q):return p[0]*q[1]-p[1]*q[0]
def rankone(p):
 u,v=p;return (v*v,-u*v,u*u)
def detform(D):a,b,c=D;return a*c-b*b
def add(P,Q):return tuple(a+b for a,b in zip(P,Q))
ps={canonical((u,v)) for u in range(-36,37) for v in range(-36,37) if u or v}
for p in ps:
 assert generate(p)==p
 u,v=p;D=rankone(p);a,b,c=D;assert detform(D)==0 and a*u+b*v==b*u+c*v==0
 # normalized traceless coordinates at depth one
 x=F(-2*u*v,u*u+v*v);z=F(v*v-u*u,u*u+v*v)
 assert x*x+z*z==1
print('rational port generation, boundary charts',len(ps))
for k in range(1,10):
 n=2**k; start=(1,0); seen={start};q=deque(seen)
 while q:
  p=q.popleft()
  for r in [T(p),T(p,-1),J(p)]:
   r=modline(r,n)
   if r not in seen:seen.add(r);q.append(r)
 assert len(seen)==3*n//2
 # direct constructive reduction for every line
 for p in seen:
  u,v=p
  if v%2==0:u,v=J(p)
  r=T((u,v),(-u*pow(v,-1,n))%n)
  assert modline(r,n)==(0,1)
 print('modulus',n,'all generated projective lines',len(seen))
ps2=sorted({canonical((u,v)) for u in range(-9,10) for v in range(-9,10) if u or v})
count=0
for p,q in combinations(ps2,2):
 b=det(p,q);assert b!=0
 assert detform(add(rankone(p),rankone(q)))==b*b
 for k in range(1,8):
  n=2**k;g=gcd(n,b)
  # projective port subgroups, actual intersections of flux and annihilator
  U={((a*p[0])%n,(a*p[1])%n) for a in range(n)}
  V={((a*q[0])%n,(a*q[1])%n) for a in range(n)}
  assert len(U&V)==g
  count+=1
print('exact geometric determinant / dyadic intersections',count)
