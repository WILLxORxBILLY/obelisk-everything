"""Integer-enclosure proof. Requires only Report 34 data and Python 3."""
from pathlib import Path
from math import isqrt
from fractions import Fraction as Q
import json
if not __debug__:raise RuntimeError('Enable assertions')
data=Path(__file__).resolve().parents[2]/'reuse'
source=json.loads((data/'angles.json').read_text())
F=json.loads((data/'cycle.json').read_text())['F']
assert len(F)==512 and sum(F)==256
counts=[]
for g in range(16,129,16):
    nums=[sum(F[(u+i)%512] for i in (0,256,g,256+g))for u in range(256)]
    assert set(nums)<={0,2,4}
    counts.append(nums.count(2))
assert counts==[196,194,190,194,186,198,192,200]
# Compare coefficients of b^2, ab, a^2 in every row.
for gap in range(16,256,16):
    for i in range(512):
        limits={}
        for j in (i,i^256,(i-gap)%512,((i-gap)%512)^256):
            for k in (j,j^256,(j+gap)%512,((j+gap)%512)^256):
                powers=int(i==j)+int(k==j)
                limits.setdefault(k,[0,0,0])[powers]+=1
        truth={i:[3,0,1],i^256:[2,2,0]}
        for off in (gap,-gap):
            for high in (0,256):
                row=truth.setdefault((i+off+high)%512,[0,0,0])
                row[0]+=1;row[1]+=1
        assert limits==truth
print('15 directed gaps x 512 inputs. Gram coefficients and balanced counts',counts)
M=10**32
class B:
    def __init__(self,a,b=None):
        if b is not None:self.l,self.h=a,b
        elif isinstance(a,B):self.l,self.h=a.l,a.h
        else:
            q=Q(a)*M
            self.l=q.numerator//q.denominator
            self.h=-((-q.numerator)//q.denominator)
        assert self.l<=self.h
    def __neg__(self):return B(-self.h,-self.l)
    def __add__(self,t):
        y=B(t);return B(self.l+y.l,self.h+y.h)
    __radd__=__add__
    def __sub__(self,t):return self+(-B(t))
    def __rsub__(self,t):return B(t)+(-self)
    def __mul__(self,t):
        y=B(t);v=[a*b for a in (self.l,self.h) for b in (y.l,y.h)]
        return B(min(v)//M,-((-max(v))//M))
    __rmul__=__mul__
    def reciprocal(self):
        assert self.l>0
        return B((M*M)//self.h,-((-M*M)//self.l))
    def __truediv__(self,t):return self*B(t).reciprocal()
    def __rtruediv__(self,t):return B(t)*self.reciprocal()
    def sq(self):return self*self
    def sqrt(self):
        assert self.l>=0
        return B(isqrt(self.l*M),isqrt(self.h*M)+1)
    def __lt__(self,t):return self.h<B(t).l
    def __gt__(self,t):return self.l>B(t).h
    def show(self,n=12):
        k=M//(10**n);l=self.l//k;h=-((-self.h)//k)
        assert h-l<=2
        return f'[{l},{h}] / 10^{n}'

def atanh(x):
    assert 0<x<1
    z=x*x;t=x;s=B(0)
    for k in range(300):
        s+=t/(2*k+1);t*=z
    return s+B(0,(t/601/(1-z)).h)
L=2*atanh(1/B(3))
def entropy(x):
    z=x*x
    assert 0<z<1
    t=z;s=B(0)
    for k in range(1,301):
        s+=t/(2*k*(2*k-1));t*=z
    return 1-(s+B(0,(t/(602*601)/(1-z)).h))/L
x=[];r=[]
for i in (75,76):
    l,h,a,b=map(int,source['nodes'][i]);m=int(source['scale'])
    x.append(B((l*M)//(4*m),-((-h*M)//(4*m))))
    r.append((B((a*M)//(4*m*m),-((-b*M)//(4*m*m)))-1)/3)
w=(x[1]-Q(3,10))/(x[1]-x[0])
u,v=w*r[0],(1-w)*r[1]
R=u+v
def helstrom(t):return (1-(1-t*t).sqrt())/2
def pure128(t):
    # Papers 10, m=4. t^2 + q(1-t) z = 2t sqrt(z(1-z)).
    q=Q(2,3)*(1-t)
    a=q*q+4*t*t;b=t*t*(4-2*q)
    return (b-(b*b-4*a*t.sq().sq()).sqrt())/(2*a)
E=helstrom(R);limit=R/2+E
assert u<v and v<limit and limit<R
for t in (B(Q(2,5)),R):
    assert helstrom(t)<pure128(t)<Q(1,2)
    print('Vertical overlap',t.show(),'best error',helstrom(t).show(),'pure 128 error',pure128(t).show())
print('Weighted overlaps',u.show(),v.show(),'threshold',limit.show())
c=[1-4*j/3 for j in x]
dv=[1-i*i for i in c];dc=[entropy(i) for i in c]
def geom(y,z):
    both=[4*(a*w*y+b*(1-w)*z)/(147*256) for a,b in (dv,dc)]
    return both[0],both[1],both[1]+entropy((Q(36,49)+both[0]).sqrt())
def slope(a):return atanh(a)/(2*a*L)
m0=slope(B(Q(6,7)));m1=slope(B(Q(866,1000)))
d1,d2=[dc[i]/r[i] for i in range(2)]
p1,p2=[dv[i]/r[i] for i in range(2)]
for m in (m0,m1):
    assert d1-m*p1>d2-m*p2>0
print('At both slope endpoints, entropy gain per overlap is greater for node 75 than 76.')
one=geom(200,198)[2];two=geom(198,200)[2]
assert two>one
f=(limit-u)/v
assert 0<f<1
best=geom(200,198+2*f)[2]
assert two<best<geom(200,200)[2]
print('S+C for 128/96',one.show(),'96/128',two.show())
print('Fraction of node 76 at gap 128',f.show(),'best S+C',best.show())
