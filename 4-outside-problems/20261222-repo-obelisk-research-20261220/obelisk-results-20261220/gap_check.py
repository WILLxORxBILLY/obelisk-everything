"""Independent local checks of the two endpoints in the v3 diameter-three comparison.
The reduction and constants are those of eta3-three-mode-certificate.md.
No project code is loaded. The upper check uses centered Taylor bounds on y squared.
"""
import sympy as s
from math import comb
from collections import Counter
from hashlib import sha256
from pathlib import Path
from zipfile import ZipFile
from decimal import Decimal
R=s.Rational
Q=R('10.001174053854021');Qlo=R('10.001174053854020')
t=R('0.005023387696625173');g=R('0.953193199091722332')
x,z=s.symbols('x z')
r=x/2; y2=9*z/4
a,b,c=1+r,2-r,1-2*r
p=r*(1-r);l=1-p;f=R(9,4)-y2
A=1+Q*t*t/4;L=Q*t/2+g
O=A*(l+b*b*y2)-Q*l*l-(3*Q*t/2+g)*p-L*r*b*b*y2
n1=a*a*(A-L*(1-r));n2=c*c*(A+L);n12sq=(g*a*b*c)**2*y2
def certify(expr):
 poly=s.Poly(expr,x,z,domain=s.QQ)
 den,integers=poly.clear_denoms(convert=True)
 assert den>0
 terms=[(i,j,int(co)) for (i,j),co in integers.terms()]
 d=max(i+j for i,j,co in terms)
 # Centered integer Taylor coefficients on [a/k,(a+1)/k] x [b/k,(b+1)/k].
 # Substitute x=(2a+1+u)/2k, z=(2b+1+v)/2k. Multiply by (2k)^d.
 # For |u|,|v|<=1 the absolute sum of nonconstant terms bounds deviation.
 stack=[(0,0,0)];counts=Counter()
 while stack:
  m,n,depth=stack.pop()
  assert depth<60
  left=2*m+1;right=2*n+1;h=1<<(depth+1)
  coeff=Counter()
  for i,j,co in terms:
   v=co*h**(d-i-j)
   for e in range(i+1):
    r0=v*comb(i,e)*left**(i-e)
    for k in range(j+1):coeff[e,k]+=r0*comb(j,k)*right**(j-k)
  val=coeff.pop((0,0));assert val>0
  if val>sum(map(abs,coeff.values())):counts[depth]+=1
  else:stack.extend((2*m+i,2*n+j,depth+1) for i in (0,1) for j in (0,1))
 assert sum(R(n,4**i) for i,n in counts.items())==1
 return sum(counts.values()),max(counts)
for name,e in [('offset',-O),('trace',-O-f*(n1+n2)),('leading minor',-O-f*n1),('determinant',(O+f*n1)*(O+f*n2)-f*f*n12sq)]:
 print(name,'positive across unit square. Taylor leaves and maximum depth',certify(e),flush=True)
# Use the archived Gaussian integer inputs, but form the second direction by clearing
# the first projection denominator before forming the outer product.
I=s.I
v=s.Matrix([10**12,29572944994+21268755181*I,-318180025693-948030311356*I])
b0=s.Matrix([10**12,31365381642-43701971148*I,320037078924+947405017991*I])
w=s.Matrix([10**12,92352612390,-10**12])
def ip(u,v):return s.expand((u.H*v)[0])
b=(ip(v,v)*b0-ip(v,b0)*v).applyfunc(s.expand)
assert ip(v,b)==0
def one(v):return (v*v.H/ip(v,v)).applyfunc(s.expand)
T=one(v)-one(b);P=(T*T).applyfunc(s.expand)
assert P==one(v)+one(b)
X=s.Matrix(3,3,lambda i,j:s.expand_complex(T[i,j]*(1-I*R(3*(i-j),2))/(1+R(9*(i-j)**2,4))))
assert X==X.H
score=4*(ip(w,X*w)/ip(w,w))**2/(s.expand(s.trace(X*X))**2+s.expand(s.trace(P*X))**2)
assert score.is_Rational and Qlo<score<Q
print('Rayleigh lower witness, rounded to 26 significant digits',s.N(score,26))
print('Three-mode lower and upper certificate arithmetic passed. Width',Q-Qlo)
p=Path.home()/'Downloads/obelisk-eta3-full-pair-F4-equals-F3.zip'
h=sha256(p.read_bytes()).hexdigest()
assert h=='bfd6baa5d25beb5cdfbc6cd4be904dc733cd522b053eec040edd2fb5d191ff8a'
with ZipFile(p) as a:
 assert a.testzip() is None
 print('Four-mode archive matches the cited report. CRCs passed for',len(a.namelist()),'members. No four-mode proof replay.')
