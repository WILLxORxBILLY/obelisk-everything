"""Split-off endpoint dual.  Arb balls and independent interval operations on Q."""
from fractions import Fraction as Q
from math import isqrt
from flint import arb,ctx
if not __debug__: raise SystemExit('enable assertions')
ctx.prec=128
# Primary proof.  Coefficients of 1, H_W, Z_D after two scalar AM-GM bounds.
def row(i,j):
    q=lambda x:((1+x)/2).sqrt()
    f=lambda x:(11*q(x)-7*q(-x))/(2*arb(2).sqrt())
    l=q(i)*q(j)-q(-i)*q(-j)
    P=(10+10*i*i-27*i)/100
    e=arb(146)/2000-P
    y=l-i+3*e/2
    O=y*y/(9*f(i)-arb(50)/9)+(1-i)*e*e/(4*f(i)**3)
    return O,(arb(1)/5-3*P/2)/(f(i)**2*f(j)),(arb(1)/5+i)/(f(i)**2*f(j)),1/f(i)**3
W=arb(0)
D=arb(1)/5
b=row(W,D)
a=row(D,W)
O,E,F,_=[(x+y)/2 for x,y in zip(a,b)]
u=a[-1]
rho=(arb(3)/10).sqrt()
m=-(arb(1)/5).sqrt()
l=rho+m
L=-l/m
G=arb(146)/1000
H=arb(1)/5-l*l+L*(arb(1)/5-m*m-rho*rho/3)
Z=l*(arb(3)/7-l*l)+L*m*(arb(3)/7-m*m-rho*rho)
k=arb(884)/1000
t=arb(5)/4
const=-(1+L)*(O+G*14*u/100)-2*L*(E*m+(F-E)*l)*rho+H*u/(8*k)-Z*t/40
hw=-(1+L)*G/2+H*k/2+Z*t/4
zd=-(1+L)*G*64/100+H/(2*k)+Z/(2*t)
assert H>0 and Z>0 and L>0
assert const < -arb(8)/10000 and hw < -arb(1)/100000 and zd < -arb(4)/100000
print('PASS mixed-angle obstruction, Arb upper units of 1e-6',*(int((v*10**6).upper().ceil().unique_fmpz()) for v in (const,hw,zd)))
# Independent proof by fractional intervals. Group coordinates and powers differently.
class I:
    def __init__(self,a,b=None):
        self.a=Q(a)
        self.b=self.a if b is None else Q(b)
    def __add__(x,y):
        if not isinstance(y,I): y=I(y)
        return I(x.a+y.a,x.b+y.b)
    __radd__=__add__
    def __neg__(x): return I(-x.b,-x.a)
    def __sub__(x,y): return x+(-y)
    def __rsub__(x,y): return -x+y
    def __mul__(x,y):
        if not isinstance(y,I): y=I(y)
        p=[x.a*y.a,x.b*y.a,x.a*y.b,x.b*y.b]
        return I(min(p),max(p))
    __rmul__=__mul__
    def inv(x):
        assert x.a>0
        return I(1/x.b,1/x.a)
def sq(n,d=1):
    s=10**22
    p=isqrt(n*s*s//d)
    return I(Q(p,s),Q(p+1,s))
v=sq(1,5)
r=sq(3,10)
l=r-v
f=(11*sq(6,5)-7*sq(4,5))*Q(1,4)
g=f.inv()
u=g*g*g
# Mixed mark offsets (G-2P)/2 = -.027,.023
ow=(l-Q(81,2000))*(l-Q(81,2000))*Q(9,31)+Q(27,2000)**2
od=(l-Q(331,2000))*(l-Q(331,2000))*(9*f-Q(50,9)).inv()+Q(23,1000)**2*u*Q(1,5)
b=-v*(g*Q(1,20)+g*g*Q(1,8))+l*(g*Q(3,20)+g*g*Q(11,40))
L=l*v.inv()
H=Q(1,5)-l*l-L*Q(1,10)
Z=l*(Q(1,2)-l*l)
assert H.a>0 and Z.a>0 and L.a>0
# Compare twice the desired linear bound, by collecting the shell masses.
K=Q(221,250)
T=Q(5,4)
G=Q(73,500)
c=-(1+L)*(ow+od+G*Q(7,25)*u)-2*L*r*b+u*H*(Q(1,4)/K)-Z*T*Q(1,20)
w=H*K+Z*T*Q(1,2)-(1+L)*G
z=H*(1/K)+Z*(1/T)-(1+L)*G*Q(32,25)
assert c.b < -Q(16,10000) and w.b < -Q(2,100000) and z.b < -Q(8,100000)
print('PASS mixed-angle obstruction, fractional interval upper units of 1e-6',*(-((-v.b*500000)//1) for v in (c,w,z)))
w=Q(280626,10**6)
z=Q(90138,10**6)
V=(w-Q(1,10))/4-3*z/8
R=(w/3-z/2)/4-V
assert V==Q(1135475,10**8) and R==Q(7635,10**7)
print('PASS explicit zero-clipped W-mark pair, R =',R)
