"""Independent exact interpolation and signed interval test."""
from fractions import Fraction as F
from math import comb
if not __debug__:raise SystemExit('assertions required')
def p(x):
    a,b=F(1),x
    for j in range(1,7):a,b=b,((2*j+3)*x*b-j*a)/(j+3)
    return b
def deriv(f,x):
    return sum(F((-1)**(i-1)*comb(7,i),i)*(f(x+i)-f(x)) for i in range(1,8))
assert deriv(p,F(0))==-F(35,64)
K,h,z=F(1144,75),F(190333,15000),F(36047,3000)
def residual(i,x,mode):
    P=F(1,10)+i*(i/10-F(27,100))
    A=F(1,5)-3*P/2
    H=i+3*P/2
    d=A*A-i*H*H-(1-i)*P*P/4
    if mode==1:d+=(A+i*H+(1-i)*P/2)*(1-i)
    if mode<0:d+=2*(A*x+H*i)*(i-x)
    return (-U*d+k*((2*(1-i) if mode==1 else 0)-2*P)-C*x
            -J*(x*x-F(1,5))-Z*(x*x*x-3*x/7)-t*p(x))
def row(i):
    return residual(i,F(1),1),residual(i,i,0),residual(i,F(-3,5),-1)
def total(i):
    a,b,c=row(i)
    return a+10*b+5*c
for U,t in [(F(1),F(0)),(F(0),F(1))]:
    C=1187*U/1050-150124*t/21875
    J=317*U/144-h*t
    Z=281*U/144-z*t
    k=25*U/9-K*t
    assert row(F(1,5))==(0,0,0)
    assert deriv(total,F(1,5))==deriv(lambda x:residual(F(1,5),x,-1),F(-3,5))==0
# Bound p's derivative by integrating the absolute derivative of its null-power kernel.
# On [0,.11] the base has modulus at most 1 and its derivative modulus below 8/7.
v=F(19,25)
l=F('0.1005')
e=F('0.00001')
T=abs(v*p(l)-l*p(v))+(8*v+1)*e
assert T<F('0.032')*(v+l)
a=F('.054')
b=F('.019')*40/23
assert F('.073')*K+F('.032')**2*16/(99*b)-h*(F('.2')-(l+e)*v)**2/(4*a)-z*(l*v*(v-l-e))**2/(4*b)<-F('.009')
print('PASS seventh harmonic, interpolated contacts and mixed coefficient')
