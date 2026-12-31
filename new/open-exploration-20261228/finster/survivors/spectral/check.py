"""Rational certificates. No fitted numbers or root solver."""
import csv, sympy as S
from math import isqrt
from fractions import Fraction as Q
if not __debug__:raise RuntimeError
x,t,v=S.symbols("x t v")
f=lambda x:x*(1+(1-x)/6+Q('.09')*(1-x)**2)
A,B,C=Q(1)+Q(1,6)+Q('.09'),Q(1,6)+Q('.18'),Q('.09')
assert -A*B+2*A*C<0 and -A*B+4*A*C-B*C<0
z=S.sqrt(t+Q(5,4))
k=(t-Q('1.22')+z)/2
assert S.simplify(4*(k+Q('1.36'))*(t+Q('.14')-k)-(t+1)**2)==0
assert S.expand(Q('.14')+Q('.36')*v*v+(1-v)*(t-v)-(Q('1.36')*v*v-(t+1)*v+t+Q('.14')))==0
r=2*t*k*k.diff(t)+(t*t-1)*(k*k.diff(t,2)-2*k.diff(t)**2)
curv=S.cancel(S.expand(r).subs(z,x).subs(t,x**2-Q(5,4))*x**3)
ledger=[]
def record(tag,p,a,b):
 d=S.degree(p,x)
 coeff=S.Poly(S.cancel((1+x)**d*p.subs(x,(a+b*x)/(1+x))),x)
 values=[coeff.nth(i) for i in range(d+1)]
 assert min(values)>=0
 ledger.append([tag,a,b,d,' '.join(map(str,values))])
record("curvature",S.expand(curv.subs(x,x+Q(3,2))),Q(0),Q(1))
assert min(S.Poly(curv.subs(x,x+Q(3,2)),x).all_coeffs())>0
for upper in [0,1]:
 r=x**(2-upper)
 T=Q('.512')+Q(58,375)*(f(x) if upper else f(x)**2)+upper*Q('.009')
 a=1-Q('1.5')*T
 y=Q('1.16')*T*(1-r)-a*(Q('4.44')*r-Q('.44'))
 poly=(1-2*upper)*(a*a*(9-r)*(1-r)-y*y)
 record('y'+str(upper),y,Q(0),Q(1))
 for j in range(1+upper):record('p'+str(upper),poly,Q(j,1+upper),Q(j+1,1+upper))
with open('signs.csv','w') as h:
 w=csv.writer(h,lineterminator='\n');w.writerow(['polynomial','a','b','degree','coefficients']);w.writerows(ledger)
print('Sharp slope, concavity, radial factor, six polynomial charts verified.')
def phi(r):
 d=(9-r)*(1-r)
 n=isqrt(10**42*d.numerator//d.denominator)
 for i in [0,1]:
  a=Q(n+i,10**21)+Q('4.44')*r-Q('.44')
  assert a>0
  yield a/(Q('1.5')*a+Q('1.16')*(1-r))
def threshold(g,ab,bb):
 def value(u):return Q('.14')*g*g+(Q('1.7')-g*g/2)*((1-u)**2*Q(2,3)+2*u*(1-u)*ab+u*u*bb)
 if value(1)>Q('.94'):return [2,2]
 a,b=Q(0),Q(1)
 if value(a)==Q('.94'):return [0,0]
 for _ in range(44):
  c=(a+b)/2
  if value(c)>Q('.94'):a=c
  else:b=c
 return [a,b]
with open('bands.csv','w') as h:
 w=csv.writer(h,lineterminator='\n');w.writerow('x g blind mask exact_lo exact_hi threshold_lo threshold_hi'.split())
 for g in [Q('.5'),Q('.7'),Q('.9'),Q(1)]:
  for i in range(101):
   r=Q(i,100);A=Q('.14')*g*g;B=Q('1.7')-g*g/2
   ab=list(phi(r)); bb=list(phi(r*r))
   L,U=threshold(g,ab[0],bb[0])[0],threshold(g,ab[1],bb[1])[1]
   assert U-L<Q('1e-11')
   w.writerow([r,g,A+B*Q('.512'),A+B*(Q('.512')+Q(58,375)*f(r)**2),A+B*bb[0],A+B*bb[1],L,U])
print('404 spectral floors and mixed thresholds by rational outward bracketing.')
vals=[list(phi(Q(i))) for i in (1,Q(1,2),Q(1,4),0)]
(a,b,c,d)=[r[1] for r in vals]
upper=a*c*d+2*b*d*d-vals[0][0]*vals[3][0]**2-vals[2][0]*vals[3][0]**2-vals[1][0]**2*vals[3][0]
assert upper<-Q('0.00028')
print('Three-mark Hankel determinant < -0.00028.')
