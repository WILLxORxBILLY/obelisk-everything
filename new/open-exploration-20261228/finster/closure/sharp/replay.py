"""Rational intervals on every ordered pair using the native signs.
No angular classes, series or clipping decisions are built in."""
from math import isqrt
from fractions import Fraction as Q
import json
if not __debug__:raise RuntimeError('assertions required')
scale=10**52
class I:
 def __init__(self,l,h=None):
    self.a=Q(l)
    self.b=Q(h) if h is not None else self.a
    assert self.a<=self.b
 def __add__(self,q):
    q=iv(q);return I(self.a+q.a,self.b+q.b)
 __radd__=__add__
 def __neg__(self):return I(-self.b,-self.a)
 def __sub__(self,q):return self+(-q)
 def __rsub__(self,q):return -self+q
 def __mul__(self,q):
    q=iv(q)
    x=[a*b for a in [self.a,self.b] for b in [q.a,q.b]]
    return I(min(x),max(x))
 __rmul__=__mul__
 def __truediv__(self,q):
    q=iv(q)
    assert q.a>0
    return self*I(1/q.b,1/q.a)
 def __rtruediv__(self,q):return iv(q)/self
 def sqrt(self):
    assert self.a>=0
    f=lambda v:isqrt(v.numerator*scale**2//v.denominator)
    return I(Q(f(self.a),scale),Q(f(self.b)+1,scale))
 def clip(self):return I(max(0,self.a),max(0,self.b))
def iv(x):return x if isinstance(x,I) else I(x)
def dot(x,y):return sum(a*b for a,b in zip(x,y))
rows=json.load(open('../../cross/wide/modes.json'))['signs']
def actual(r,j):
    pts=[]
    for a in rows:
        s=a[0]
        if j==2:
            v=[x/I(2).sqrt() for x in a]
            v[0]=v[0]*(1+r*r).sqrt()+r*I('1.5').sqrt()
            size=1+((1+r*r).sqrt()*I('1.5').sqrt()+s*r/I(2).sqrt())*((1+r*r).sqrt()*I('1.5').sqrt()+s*r/I(2).sqrt())
        else:
            size=2/(I('.8')-s*r)
            v=[x/I(5).sqrt() for x in a]
            v[0]+=I(5).sqrt()*5*r/8
            v=[x*(size/dot(v,v)).sqrt() for x in v]
        pts.append((size,v))
    avg=sum(a for a,v in pts)/16
    p=[(1-I('.736')*(a-avg))/16 if j else I('2.5')/(16*a) for a,v in pts]
    assert sum(p).a<=1<=sum(p).b and min(a.a for a in p)>0
    L=0
    for (a,v),u in zip(pts,p):
        for (b,w),t in zip(pts,p):
            c=1+dot(v,w)
            g=(a-1)*(b-1)
            L+=u*t*(Q(7,50)*g+(c*c-g).clip())
    A=sum(u*a for (a,v),u in zip(pts,p))
    V=sum(u*a*(I('.8')-2/a)*(I('.8')-2/a) for (a,v),u in zip(pts,p))/A
    return (L-Q(47,50))/V
for j,k in enumerate([Q(125,32),Q(2059,640),Q(2027,1920)]):
    for n in (4,7,10):
        val=actual(I(Q(1,10**n)),j)
        assert k-Q(10,10**n)<val.a<=val.b<k+Q(10,10**n)
        print(j,n,'normalized coefficient times 10^12 enclosed by',val.a*10**12//1,val.b*10**12//1+1)
print("All 2304 ordered pair intervals verified at three amplitudes.")
