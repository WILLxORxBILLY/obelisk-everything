"""Rational interval proof of independence of the two pair constraints."""
from fractions import Fraction as F
from memory import root,enclose
H=256
class I:
 def __init__(self,x,y=None):
  self.a=F(x);self.b=F(x if y is None else y)
  assert self.a<=self.b
 def __add__(x,y):
  y=iv(y);return I(x.a+y.a,x.b+y.b)
 __radd__=__add__
 def __neg__(x):return I(-x.b,-x.a)
 def __sub__(x,y):return x+-iv(y)
 def __rsub__(x,y):return -x+y
 def __mul__(x,y):
  y=iv(y)
  z=[a*b for a in [x.a,x.b] for b in [y.a,y.b]]
  return I(min(z),max(z))
 __rmul__=__mul__
 def __truediv__(x,y):
  y=iv(y);assert y.a>0
  return x*I(1/y.b,1/y.a)
 def __rtruediv__(x,y):return iv(y)/x
def iv(x):return x if isinstance(x,I) else I(x)
def sq(x):return x*x
sign=[]
for d in range(2,255):
 k0=root(F(H-d,H));k=I(k0,k0+F(1,10**40))
 l=(1-k)/d;u=1-l
 e=I(*enclose(H,d))
 b=d*e/(1-(254*d+1)*e)
 t=b*u/l
 w0=1-(d-1)/t;w1=1+1/t
 K0=w0*u/k;K1=w1*u
 G=sq(u)/d**2*(w0/sq(k)-w1)
 P=(sq((K0-K1)/d-K0/H)-sq(K0/H))/d
 det=G+d*P
 assert det.a>F(2,10**8) or det.b<-F(2,10**8)
 sign.append(1 if det.a>0 else -1)
print('Absolute scaled determinant > 2e-8 at all 253 interior dimensions.')
print('Positive',sign.count(1),'negative',sign.count(-1))
