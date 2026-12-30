"""Rebuild the tangency rules by interpolation and harmonic moments by expansion."""
from fractions import Fraction as F
from math import comb
if not __debug__:raise SystemExit('assertions required')

def moment(j):
    assert j%2==0
    q=F(1)
    for i in range(2,j+1,2):q*=F(i-1,i+2)
    return q

def poly(x,j):
    return sum(comb(j,i)*x**(j-i)*(x*x-1)**(i//2)*moment(i) for i in range(0,j+1,2))

def envelope(x):
    return sum(comb(5,i)*(x*x)**i*(1-x*x)**(5-i)*moment(10-2*i) for i in range(6))

assert [j for j in range(10) if 1+10*poly(F(1,5),j)+5*poly(F(-3,5),j)==0]==[1,2,3,7]
assert 10*envelope(F(1,5))+5*envelope(F(3,5))<1

def slope(f,x):
    # Polynomial of degree at most 5, six-point forward derivative.
    return sum(F((-1)**(j-1)*comb(5,j),j)*(f(x+j)-f(x)) for j in range(1,6))

for b in [F(0),F(1,5)]:
    for j in range(5):
        U,k,Z,r,p=[F(l==j) for l in range(5)]
        if b==0:
            H=k
            C=k-U/10-4*Z/7-r
            m0=F(-1)
        else:
            r=p=F(0)
            C=3*k/7-3*U/50
            H=25*k/32+U/32
            Z=25*k/32-7*U/32
            m0=F(-3,5)
        def at(i,x,mode):
            P=(F(1,10)-27*i/100+i*i/10)
            h=i+P*F(3,2)
            a=F(1,5)-P*F(3,2)
            d=a*a-i*h*h-(1-i)*P*P/4
            penalty=2*(a*x+h*i)*(i-x) if mode<0 else 0
            price=0
            if mode>0:
                penalty=(1-i)*(a+i*h+(1-i)*P/2)
                price=2*(1-i)
            return (-U*(penalty+d)+k*(price-2*P)-C*x-H*(x*x-F(1,5))
                    -Z*(x**3-3*x/7)-(r*mode if mode else p*i))
        def total(i):
            return at(i,F(1),1)+(5 if b else 1)*at(i,m0,-1)+(10 if b else 8)*at(i,i,0)
        assert at(b,F(1),1)==at(b,m0,-1)==at(b,b,0)==0
        if b:
            assert slope(lambda x:at(b,x,-1),m0)==0
            assert slope(total,b)==9*k/25-U
        else:assert slope(total,b)==8*(Z+r-p)+(4*U-23*k)/5

a,b=F(27,500),F(19,575)
l,h=F('0.10050'),F('0.10051')
assert (1-2*l*l)**2>F(24,25)>(1-2*h*h)**2
v=F('0.76')
assert v*h/20-3*l*l/20<F('0.00231')
assert v*h/8-11*l*l/40<F('0.00678')
A=F(1,5)-l*v
B=h*v*v-l*l*v
assert F(317,576)*A*A/a+F(281,576)*B*B/b<F(73,360)-F('0.00950')
assert b/10>F('0.00330') and 23*b/40+a==F('0.073')
# Cubic positivity via a different basis on [0,1] and [1,infinity).
def f(r):return 950*r**3-678*r**2-231*r+330
for x in [F(0),F(1,2)]:
    y=x+F(1,2)
    assert min(f(x),f(x)+slope(f,x)/6,f(y)-slope(f,y)/6,f(y))>0
assert min(3*950-2*678-231,3*950-678,950)>0
print('PASS independent harmonic moments, contact derivatives and mixed cubic')
