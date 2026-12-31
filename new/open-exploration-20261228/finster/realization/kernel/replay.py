"""Independent scalar and flag checks, plus the mass-flow identity for a Schur form."""
from fractions import Fraction as F
from itertools import product
from sympy import symbols, Matrix, eye, simplify, integer_nthroot
import csv
if not __debug__:raise SystemExit(1)
for j,row in enumerate(list(csv.reader(open('rates.csv')))[1:]):
    h,n,u,v,w,y=map(F,row)
    a=integer_nthroot(int(n/64),15)[0]
    assert y*h==1 and n==2*(6*101*(192*h)**12+6*h**12)
    assert n*u==F(68,25) and v*(n-32*a**15)*a*a==F(516,5)
    assert w*h*h*n==59400
assert j==17
t=symbols('t',real=True)
x=Matrix.diag(1,-1,2,-3)
a=(1-t*t)/(1+t*t)
b=2*t/(1+t*t)
z=Matrix([[a,b,0,0],[b,-a,0,0],[0,0,2,0],[0,0,0,-3]])
assert simplify(x*x-z*z)==eye(4)*0
p=x*z
assert simplify(p*p.H-p.H*p)==eye(4)*0
assert simplify(p[:2,:2].det())==1
for i,j in product(range(4),repeat=2):
    mass=sum(int(i<=k<j)-int(j<=k<i) for k in range(3))
    assert mass==j-i
print('Rate ledger, symbolic normal block and 16 cut weights passed.')
