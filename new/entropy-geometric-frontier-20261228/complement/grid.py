"""Bounds with outward-rounded binary intervals. No tolerance tests."""
import math,json
from pathlib import Path
from collections import Counter
from fractions import Fraction as F
assert __debug__
D=2**100
def up(a,b):return -((-a)//b)
class I:
    __slots__=('l','h')
    def __init__(self,x,y=None):
        if y is not None:self.l=x;self.h=y
        elif isinstance(x,I):self.l=x.l;self.h=x.h
        else:self.l=math.floor(D*x);self.h=math.ceil(D*x)
        assert self.l<=self.h
    def __neg__(a):return I(-a.h,-a.l)
    def __add__(a,x):b=I(x);return I(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __sub__(a,x):return a+-I(x)
    def __rsub__(a,x):return I(x)+-a
    def __mul__(a,x):
        b=I(x);p=(a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h)
        return I(min(p)//D,up(max(p),D))
    __rmul__=__mul__
    def __truediv__(a,x):
        b=I(x);assert b.l>0
        return a*I(D*D//b.h,up(D*D,b.l))
    def __rtruediv__(a,x):return I(x)/a
    def s(a):
        assert a.h>=0
        return I(math.isqrt(max(a.l,0)*D),math.isqrt(a.h*D-1)+1 if a.h else 0)
    def ge(a):
        assert a.l>=0 or a.h<0,(a.l,a.h)
        return int(a.l>=0)
    def gt(a):
        assert a.l>0 or a.h<=0,(a.l,a.h)
        return int(a.l>0)
    def ticks(a):return [a.l//2**76,up(a.h,2**76)]
def least(a,b):return I(min(a.l,b.l),min(a.h,b.h))
def coeff(t,E):
    w=(1-t*t).s()
    Z=I(1) if E.l>=w.h else w*E+t*(1-E*E).s()
    if E.l<w.h:assert E.h<=w.l
    c=2*t/(E+(E*E+8*t*t).s())
    z=least(Z,(1-c*c).s())
    p=E+t*(1-z*z).s()
    P=p/z
    assert (P+t*t/P).h < 4*D
    return 2*z*p
def test(k2,r,t):
    k=I(k2).s();k3=k*k2
    tv=I(t);rv=I(r);e=rv*tv
    value=k3*rv*coeff(tv,I(1))
    yes=1 if t==1 and k2==F(16,3) and r==F(1,32) else (value-1).ge()
    if not t:leaf=int(k2*r*r<=1 and yes)
    else:
        l=(1+t*t-1/(k2*r*r))/(2*t)
        if l>=1:leaf=0
        else:
            c=2*tv/(1+(1+8*tv*tv).s())
            z=-least(c,-I(l))
            g=2*k3*rv*(1-z*z).s()*(1-tv*z)
            leaf=yes if l<=-1 else (g-1).ge()
    small=0 if not t else (k3*rv*coeff(tv,e)-1).gt()
    assert yes>=max(leaf,small)
    if yes and not leaf:assert k2*r*r*(1+t)**2>1
    return (2-yes-leaf,small)
def grid(k2):
    M=[];curves=[]
    for j in range(33):
        t=F(j,32);row=[test(k2,F(i,64),t) for i in range(1,65)]
        M.append(row)
        k=I(k2).s()
        curves.append((1/(k*k2*coeff(I(t),I(1)))).ticks())
    print('k²',k2,'levels (2 impossible) × both shallower',sorted(Counter(x for y in M for x in y).items()))
    assert M[-1][-1]==(1,1) and M[0][-1]==(1,0)
    assert test(k2,F(1,1024),F(0))==(2,0)
    for j in range(33):
        t=I(F(j,32));a=1/(2*k);h=a/(2*k);y=(1-h*h).s();v=1/(k2*a*(2*y+t*h))
        assert ((1+t*t)*v*v).h<D and ((y*y*t*t+(y+t*h)*(y+t*h))/4).h<D
    # Five strict contacts, cyclic orientation. Reject a 4-cycle by c = 0.
    c=(I(5).s()-1)/4
    assert (4*k2*c*(1-c*c)-1).gt()
    return dict(samples=M,threshold=curves)
A={'raw':grid(F(16)),'counted':grid(F(16,3))}
N=[]
for name in A:
    for i in [1,2,4,8,16,32,64,128,256,384,448,504,512]:
        for j in [0,1,4,8]:
            r=F(i,512);t=F(j,8)
            s,b=test(F(16) if name=='raw' else F(16,3),r,t)
            N.append(dict(chart=name,r=str(r),t=str(t),exists=int(s!=2),unit=int(s==0),small=b,j0=j&1,j1=j>>2&1,j2=j>>3&1))
print('Native depth cases',len(N),Counter((a['unit'],a['exists'],a['small'])for a in N))
A['native']=N
Path('grid.json').write_text(json.dumps(A,separators=(',',':'))+'\n')
