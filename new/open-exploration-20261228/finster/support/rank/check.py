"""Exact diagonal tests. Independent of eigensolvers and floating point."""
from sympy import symbols, Rational as Q, cancel, Poly
from pathlib import Path
from fractions import Fraction as F
import csv
if not __debug__:raise SystemExit('enable assertions')
r,h,k,z=symbols('r h k z')
e=[1+r+h,1+r-h,1-r+k,1-r-k]
a=sum(u*u for u in e)/4
V=sum(u**4 for u in e)/4-a*a
g2=e[0]*e[1]*e[2]*e[3]
x,y=h*h,k*k
assert cancel(a*a-V-g2-8*r*(y-x))==0
K=V-Q(16,5)*r*(y-x)
coef=2*r*r-Q(46,5)*r+2
assert cancel(K-4*r*r-(2*r*r+Q(46,5)*r+2)*x-coef*y-(x-y)**2/4)==0
Y=(r-1)**2
Z=(1+r)**2*(Y-y)
base=4*r*r+coef*Y+Y**2/4
c=-(coef+Y/2)/(1+r)**2
assert cancel(K.subs(h,0)-base-c*Z-(Y-y)**2/4)==0
rows=[]
for key,f in [('base',base-4),('slope',c),('both',base+c-8)]:
    n,d=cancel(f.subs(r,(6+9*z)/(4+4*z))).as_numer_denom()
    for label,v in [('N',n),('D',d)]:
        coeffs=Poly(v,z).all_coeffs()[::-1]
        assert min(coeffs)>0
        rows.append([key,label,*coeffs])
with Path(__file__).with_name('diagonal.csv').open('w') as file:
    csv.writer(file,lineterminator='\n').writerows(rows)
# independent direct evaluation at nine rational points, degrees <= 6 after clearing.
for j in range(9):
    R=F(6+9*j,4+4*j)
    def price(y):
        v=(2*R-y/2)**2+2*(1-R)**2*y
        a=1+R*R+y/2
        return v-F(2,5)*(a*a-v-(R+1)**2*((R-1)**2-y))
    Y=(R-1)**2
    b=price(Y)
    m=(price(Y-1)-b-F(1,4))/(1+R)**2
    for i,w in enumerate((b-4,m,b+m-8)):
        def val(r):return sum(int(v)*j**t for t,v in enumerate(r[2:]))
        assert val(rows[2*i])==val(rows[2*i+1])*w
assert F(43,50)*F(137,8)+F(7,50)*F(97,16)**2>21*F(47,50)
assert F(1,25)-F(4,105)-F(3,5*441)>0
print('PASS trace-four expansions, three rational signs, 27 direct interpolation identities')
print('PASS large-spectrum mass cutoff and strict per-point inequality')
