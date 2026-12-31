"""A finite harmonic audit and directed real-ball ledger for the two layers."""
import sympy as S
import csv,json
from flint import arb as T,ctx
if not __debug__:raise RuntimeError
ctx.prec=256
Q=S.Rational
m=S.Symbol('m')
P=lambda k:S.gegenbauer(k,Q(3,2),m)/S.gegenbauer(k,Q(3,2),1)
def d(k):return 1+5*P(k).subs(m,-Q('.6'))+10*P(k).subs(m,Q('.2'))
assert [k for k in range(10) if d(k)==0]==[1,2,3,7] and all(d(k)>=0 for k in range(10))
def q(z):return sum(S.binomial(5,k)*z**(10-2*k)*(1-z*z)**k*S.catalan(k)/4**k for k in range(6))
assert 5*q(Q('.6'))+10*q(Q('.2'))==Q('.893318656')
y,t=S.symbols("y t")
b=(1-y-Q(2079,3125)*t)*25/21
a=Q('.5')-4*b/25-Q(1046,3125)*t
K=a*P(1)+y*P(2)+b*P(3)+t*P(7)
for u,v in [(1,Q('1.5')),(-Q('.6'),-Q('.1')),(Q('.2'),-Q('.1'))]:assert S.expand(K.subs(m,u)-v)==0
A=-K.diff(m).subs(m,-Q('.6'));B=K.diff(m).subs(m,Q('.2'))-Q('.536')
assert S.expand(B-4*(y-Q('.652'))/3-Q(858,3125)*t)==0
assert S.expand(A-2*B-Q('.072')-Q(3432,3125)*t)==0
assert ((A+2*B)/16).subs({y:Q('.768')**2/Q('.884'),t:0})==Q(2539,265200)
print('D moment spectrum, both slope identities and uniform debt passed.')
mats=[[[T(v)for v in row]for row in h]for h in json.load(open('../union/kernel.json'))]
def feat(x,j):
 z=[(2*x-T(9)/10)**i for i in range(6)]
 if j==3:z=[3*v*(x-T(2)/5)for v in z[:5]]
 if j==4:z=[8*v*(x-T(2)/5)*(x-T(1)/2)for v in z[:4]]
 c=(T(3969)/10000-x)*5/2
 return [v*(T(4999997)/5000000 if c>0 else 1) for v in z+[(c if c>0 else T(0))**i for i in [2,3,4]]]
def zone(x,y):
 return [sum(v*a*b for row,a in zip(h,feat(x,j),strict=True) for v,b in zip(row,feat(y,j),strict=True))for j,h in enumerate(mats)]
def val(Z,z):
 return sum(a*b for a,b in zip(Z,[z,(5*z*z-1)/4,(7*z**3-3*z)/4,(33*z**5-30*z**3+5*z)/8,(21*z**4-14*z*z+1)/8]))
def tight(x):
 v=int((x*10**24).mid().floor().unique_fmpz())-1
 assert x>T(v)/10**24 and x<T(v+3)/10**24
 return v
with open('path.csv','w')as f:
 w=csv.writer(f,lineterminator='\n')
 w.writerow('den gap gram negative positive credit'.split())
 for j in range(51):
  den=100*2**j;u=T(1)/den
  x=[T(2)/5+u/2,T(2)/5-u/2];p=[T(1)/2+23*u/20,T(1)/2-23*u/20]
  r=sum(v/s for v,s in zip(p,x));nu=[v/s/r for v,s in zip(p,x)]
  J=T(0);gram=T(0);neg=T(0);pos=T(0)
  for i in range(2):
   for k in range(2):
    s=x[i];t=x[k];Z=zone(s,t)
    if k==i:
     cases=[(T(1),1,4*s),(1-2*s,6,0),(1-4*s,1,0)]
    else:
     c=(T('.64')-u*u).sqrt()/2;h=(T('.04')-u*u).sqrt()
     z=c-h;M=(s*t).sqrt()
     H=(M+z)**2-(1-s)*(1-t)
     assert H>0 and (M-c-h)**2<(1-s)*(1-t)
     cases=[(z,4,H),(-c-h,4,0)]
    for z,n,hinge in cases:
     mass=nu[i]*nu[k]*n/8
     excess=T('.14')*(1-s)*(1-t)-T('.94')*s*t+hinge
     J+=mass*excess;gram+=mass*val(Z,z)
     slack=mass*(excess-val(Z,z))
     if slack<0:
      if z<0:neg-=slack
      else:pos-=slack
     else:assert slack>0
  assert J>0 and gram>=0
  w.writerow([den]+[tight(v) for v in [J*r*r/u**2,gram/u**2,neg/u,pos/u,(J+neg+pos)/u]])
print('51 positive-price iid perturbations enclosed. Units 10^-24, open width three.')
