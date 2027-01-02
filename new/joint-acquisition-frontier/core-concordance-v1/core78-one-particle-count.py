import sympy as S
from fractions import Fraction
import math
a,b,c=S.symbols('a b c',nonnegative=True,real=True)
R=S.Matrix([[c,0,0,b],[0,0,S.sqrt(a*b),0],[0,S.sqrt(a*b),0,0],[a,0,0,0]])
z=S.expand(S.trace((R*R.T)**2))
s2=a*a+b*b+c*c;r=a*b*c
E=(s2+2*b*c)*(s2+2*a*c)*(s2+2*a*b)
assert S.simplify(z-s2*s2)==0
assert S.simplify((E-(s2*s2+4*s2*r+8*r*r)).subs(c,1-a-b))==0
x=S.symbols('x',real=True)
q=1-2*x+S.Rational(3,2)*x*x
tau=(1-x)*x*x/(4*q)
assert S.simplify(S.Rational(1,9)-tau-(x-S.Rational(2,3))**2*(1+x)/(4*q))==0
print("R Gram:",R*R.T)
print("Z",z)
print("equal populations ratio",S.simplify((E/(s2*s2)).subs({a:S.Rational(1,3),b:S.Rational(1,3),c:S.Rational(1,3)})))
aa,bb=1,1
for _ in range(12):
 N=aa*aa+bb*bb; xx=Fraction(bb*bb,N); d=xx-Fraction(2,3)
 assert abs(bb*bb-2*aa*aa)==1 and abs(d)==Fraction(1,3*N)
 print("Pell",aa,bb,"budget",aa+bb,"mixing error",str(d))
 aa,bb=aa+bb,2*aa+bb
