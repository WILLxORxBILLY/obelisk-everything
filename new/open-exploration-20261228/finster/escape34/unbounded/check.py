"""Sharp critical radius ratio and all actual ordered pairs."""
from fractions import Fraction as Q
from itertools import product
import sympy as sp
assert __debug__
z,r,h,u=sp.symbols("z r h u")
V=(25*z**2+10*z+25)/24
F=V*(1/r+1/z)**2+sp.Rational(7,50)*(V/z**2-1)*((6/r**2+10)*V-16)
N=sp.cancel(sp.diff(F,z)*z**3*r**2)
P=sp.Poly(sp.cancel((1+u)**2*N.subs({z:sp.Rational(118,100)+h,r:(1+sp.Rational(103,100)*u)/(1+u)})),h,u)
assert P.degree(u)==2 and min(P.coeffs())>0 and P.coeff_monomial(1)>0 and P.coeff_monomial(u**2)>0
print('Increasing with minimum radius. Positive coefficients',len(P.coeffs()))
assert sp.cancel(sp.diff(V*(V/z**2-1),z)*288*z**3)==25*z**4+130*z**3-250*z-625
assert 25*Q('1.3')**4+130*Q('1.3')**3<625
def v(x):return (25*x*x+10*x+25)/24
assert v(Q('1.18'))<3<3*Q('1.03')**2<v(Q('1.3'))
def above(x):
 y=v(x)/x**2
 d=16*Q('.94')-3-y-Q('.14')*(y-1)*(2+10*v(x))
 assert d>0
 return 12*y>d*d
lo=Q('1.18');hi=Q('1.3')
for _ in range(72):
 m=(lo+hi)/2
 if above(m):lo=m
 else:hi=m
print('Root z brackets',lo,hi)
assert above(lo) and not above(hi)
assert 3*Q('1.021000084231')**2<v(lo)<v(hi)<3*Q('1.021000084232')**2
print('Threshold ratio strictly between 1.021000084231 and 1.021000084232')
D=[s for s in product([1,-1],repeat=5) if s.count(-1)%2==0]
def dot(s,t):return Q(sum(x*y for x,y in zip(s,t)),5)
def price(r,s,c):
 g=(3*r*r-1)*(3*s*s-1)
 return Q('.14')*g+max(0,(1+3*r*s*c)**2-g)
for r,w in ((Q('1.022'),Q('2.491')),(Q(2),Q(2))):
 t=[r if dot(D[0],x)==Q(1,5) else Q(1) for x in D]
 cross=sum(price(w/3,u,dot(D[0],x)) for u,x in zip(t,D))/16
 val=sum(price(u,v,dot(x,y)) for u,x in zip(t,D) for v,y in zip(t,D))/256
 assert cross<Q('.94')<val
 print('ratio',r,'probe',w,'cross',cross,'self',val)
 if r==2:assert cross==Q(263,300)
 else:
  assert val==Q('.14')*((2+30*r**2)/16)**2+(18+30*r**2)/64
