from fractions import Fraction as F
from math import gcd
from itertools import combinations
def det(p,q):return p[0]*q[1]-p[1]*q[0]
def norm(p):return tuple(F(t) for t in p)
def trans(x,s,y,v):
 a=F(det(v,s),det(y,s));b=F(det(x,v),det(x,s))
 return (a*y[0]+b*s[0],a*y[1]+b*s[1])
def hol(a,b,c,d,v):
 for x,s,y in [(a,b,c),(b,c,d),(c,d,a),(d,a,b)]:v=trans(x,s,y,v)
 return v
def v2(n):assert n;return (abs(n)&-abs(n)).bit_length()-1
def square(x):
 a=(1,0);b=(0,1);c=(1,1);d=(x+1,1)
 # same rational-vector calibration as historical PortTransport
 h1=hol(a,b,c,d,a);h2=hol(a,b,c,d,b);tr=h1[0]+h2[1]
 assert tr==-(x+1/x);assert det(h1,h2)==1;assert h1[1]==h2[0]==0;assert sorted((h1[0],h2[1]))==sorted((-x,-1/x))
 # exact diagonal state reading and normalized variance
 p=x*x/(1+x*x);r=2*p-1;w=x+1/x;L=(x-1/x)**2/2
 assert L/(w*w)==r*r/2
 A=(F(0),F(1),F(1),F(0));B=(F(0),-1/x,-x,F(0))
 assert A[1]*B[2]==-x and A[2]*B[1]==-1/x
 return p,L/(w*w)
xs={F(a,b) for a in range(1,25) for b in range(1,25)}
for x in xs:square(x)
print('rational holonomy and thermal/spectral variance checks',len(xs))
base=[(1,0),(0,1),(1,1),(2,1)]
for k in range(2,17):
 n=2**k
 for L in [1,3,100,10000]:
  x=1+n*L;pts=[(1,0),(0,1),(1,1),(x+1,1)]
  assert all(tuple(a%n for a in p)==tuple(a%n for a in q) for p,q in zip(pts,base))
  assert [v2(det(p,q)) for p,q in combinations(pts,2)]==[v2(det(p,q)) for p,q in combinations(base,2)]
  p,a=square(F(x));assert p>F(1,2);assert a<F(1,2)
print('same finite labels and all-resolution pair fusion valuations',15*4)
