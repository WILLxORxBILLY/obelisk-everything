"""Scalar separator and quadratic-field Schur test."""
import sympy as S
from fractions import Fraction as Q
if not __debug__:raise RuntimeError
r,p,q=S.symbols('r p q')
s=(p*p+q*q)/2
assert S.expand(sum((x*x-r*r-s)**2 for x in [r+p,r-p,-r+q,-r-q])/4-2*r*r*(p*p+q*q)-(p*p-q*q)**2/4)==0
assert Q(752,7)<121 and 11*800<10**4
u=S.sqrt(2)
v=[S.Rational(17,75)*(1+u*i)**2-S.Rational(47,600) for i in [1,-1]+8*[0]]
m=S.expand(sum(v)/10)
d=S.Rational(68,25)-S.Rational(47,800)
b=S.expand(sum((x-m)**2 for x in v))
gap=S.expand(d-2*m-S.Rational(9,8)*b)
assert gap>0
e=S.Rational(1,10**1028)
I=4*e*(1-2*e)*m+4*e*e*d
assert 0<I<e
assert S.Rational(193,256)*2>1
print('W + pure. Row mean',m,'centered norm squared',b,'Schur margin',gap)
print('0 < actual compact excess < 10^-1028. Uniform correction obstructed through 2*10^1028.')
