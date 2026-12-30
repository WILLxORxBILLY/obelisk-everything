"""Exact obstruction checks using rational arithmetic and symbolic polynomials."""
from fractions import Fraction as F
from math import comb
import sympy as s
if not __debug__: raise SystemExit('enable assertions')

def harmonics(x):
    a,b=F(1),x
    yield a
    yield b
    for j in range(1,9):
        a,b=b,((2*j+3)*x*b-j*a)/(j+3)
        yield b

scores=[1+10*x+5*y for x,y in zip(harmonics(F(1,5)),harmonics(F(-3,5)))]
assert [j for j,t in enumerate(scores) if t==0]==[1,2,3,7]
assert min(scores)==0
def envelope(x):
    return sum(comb(5,j)*(x*x)**(5-j)*(1-x*x)**j*F(comb(2*j,j),4**j*(j+1)) for j in range(6))
tail=10*envelope(F(1,5))+5*envelope(F(3,5))
assert tail<1
print('D harmonic row sums through degree 9',*scores,'tail absolute bound',tail)

i,k,C,H,Z,m,U,r,p=s.symbols('i k C H Z m U r p')
P=(10+10*i*i-27*i)/100
A=s.Rational(1,5)-3*P/2
h=i+3*P/2
D=A*A-i*h*h-(1-i)*P*P/4
K=A+i*h+(1-i)*P/2
base=-U*D-2*P*k-C*m-H*(m*m-s.Rational(1,5))-Z*(m**3-3*m/7)
for x,b,l,t in [(0,1,8,1),(s.Rational(1,5),s.Rational(3,5),10,5)]:
    # W high degrees collapse to r=sum weights, p=sum weights times derivative.
    v=base-2*U*(A*m+h*i)*(i-m)
    at_neg=v.subs(m,-b)+(r if x==0 else 0)
    at_l=base.subs(m,i)-(p*i if x==0 else 0)
    at_one=base.subs(m,1)+(1-i)*(2*k-U*K)-(r if x==0 else 0)
    rows=[u.subs(i,x) for u in [at_neg,at_l,at_one]]
    if x!=0:rows.append(v.diff(m).subs({m:-b,i:x}))
    sol=s.solve(rows,[C,H,Z],dict=True)[0]
    total=at_neg*t+at_l*l+at_one
    assert s.expand(total.subs(i,x))==0
    tangent=s.expand(total.diff(i).subs(i,x).subs(sol))
    if x==0:
        assert sol[H]==k and s.expand(tangent-(40*Z-23*k+4*U+40*(r-p))/5)==0
    else:
        assert s.expand(tangent-(9*k-25*U)/25)==0
        assert s.expand(sol[H].subs(k,25*U/9)-317*U/144)==0
        assert s.expand(sol[Z].subs(k,25*U/9)-281*U/144)==0
    print('contact',x,sol,'tangent',tangent)

v=F(19,25)
lo,hi=F(10050,100000),F(10051,100000)
assert 0<lo<hi and 0<F(1,2)-hi**2 and (F(1,2)-hi**2)**2<F(6,25)<(F(1,2)-lo**2)**2
a,b=F(54,1000),F(19,575)
assert a+F(23,40)*b==F(73,1000) and b/10>F(330,100000)
y=hi*(v/20-3*lo/20)
z=hi*(v/8-11*lo/40)
w=F(73,1000)*F(25,9)-(F(1,5)-lo*v)**2*F(317,144)/(4*a)-(hi*v*(v-lo))**2*F(281,144)/(4*b)
assert y*100000<231 and z*100000<678 and w*100000>950
assert s.expand(950*r**3-678*r**2-231*r+330-950*r*(r-s.Rational(3,5))**2)==462*r**2-573*r+330
assert 573**2<4*462*330
print('mixed bounds',y,z,w,'PASS strict obstruction')
