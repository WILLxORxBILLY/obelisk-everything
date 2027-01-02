"""Integer enclosure replay, no interval package. Extract the form on unit and equal splits."""
from math import isqrt
import csv
if not __debug__:raise RuntimeError('assertions required')
D=10**20
class Box:
    def __init__(self,l,h=None):
        self.l=l;self.h=l if h is None else h
        assert l<=self.h
    def __neg__(a):return Box(-a.h,-a.l)
    def __add__(a,b):
        b=lift(b);return Box(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __sub__(a,b):return a+(-b)
    def __rsub__(a,b):return -a+b
    def __mul__(a,b):
        b=lift(b);s=[x*y for x in (a.l,a.h) for y in (b.l,b.h)]
        return Box(min(s)//D,-(-max(s)//D))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=lift(b);assert b.l>0
        return a*Box(D*D//b.h,-(-D*D//b.l))
    def root(a):return Box(isqrt(a.l*D),1+isqrt(a.h*D))
    def norm(a):return max(abs(a.l),abs(a.h))
def lift(b):
    if isinstance(b,Box):return b
    assert type(b)==int
    return Box(D*b)
def t(m):return Box(D*m//1000)
def prove(i,j,n):
    def radius(i):return (2+Box(i*D//(2*n),-(-(i+1)*D//(2*n)))).root()
    r=radius(i);s=radius(j);a=r*r-1;b=s*s-1
    u=a*b;v=a.root()*b.root();l=(v-1)/r/s
    stable=t(240)*(t(940)-t(140)*u)
    floor=stable-t(140)*b*(t(230)+a/(2*(1+r)*(1+r)))
    def shift(m):
        h=1+r*s*m
        return t(240)*(h*h-t(860)*u-t(940))+t(230)*(s*m/r+s*s*m*m-t(860)*b)
    def amp(x):return (2+2*x*x+t(6880)*x).root()
    fee=2+2*r*s+t(3440)*(r+s)-amp(r)*amp(s)
    selfpay=t(430)*(1+s)*(1+s)-shift(1)
    def opening(r,s):return (1+s*l-v/(1+r))/(2*r*s)
    dx=opening(r,s);dy=opening(s,r)
    def drift(r,s):return s*(t(1000)+t(1720)*r+t(2720)*r*s*l)
    A=t(1120)*r*r*s*s
    xx=t(430)*(1+s*l)*(1+s*l)-shift(l)+dx*(A*dx-drift(r,s))
    xy=((1+l)/4)*(t(3440)*((1+r)*(1+s)-2*r*s*(1-l))-t(1440)*v)
    xy+=dx*(A*dy-drift(s,r))+dy*(A*dx-drift(r,s))
    mix=t(310)
    coef=(mix*t(1720)-t(456))*r*r*s*s
    x0=floor*(1-mix)+mix*(xx-A*dx*dx)+coef*dx*dx
    m0=mix*(xy-2*A*dx*dy)+2*coef*dx*dy
    return (x0.l-m0.norm()//2-1,floor.l,selfpay.l-fee.norm()//4-1,xx.l-xy.norm()//2-1)
cells=set()
for row in csv.reader(open('radii.csv')):
    i,j,n=k=tuple(map(int,row))
    assert n>0 and n&(n-1)==0 and min(i,j)>=0 and max(i,j)<n and k not in cells
    cells.add(k)
def visit(i,j,n):
    if (i,j,n) in cells:
        cells.remove((i,j,n));return
    assert n<256
    for x in (0,1):
        for y in (0,1):visit(2*i+x,2*j+y,n*2)
work=sorted(cells)
visit(0,0,1)
assert not cells
lower=[D]*4
def test(i,j,n):
    bounds=prove(i,j,n)
    if all(v>c*D//1000 for v,c in zip(bounds,(12,17,30,25))):
        for k in range(4):lower[k]=min(lower[k],bounds[k])
        return 1
    assert n<1024,(i,j,n,bounds)
    return sum(test(2*i+x,2*j+y,n*2) for x in (0,1) for y in (0,1))
print('Independent dyadic recursion, leaves',sum(test(*c) for c in work))
print('Outward fixed-point lower bounds per 10^6',*[v*10**6//D for v in lower])
