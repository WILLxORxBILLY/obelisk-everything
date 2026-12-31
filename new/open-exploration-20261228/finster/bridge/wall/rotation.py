"""Verify that each lower slice's t and signed e3 are jointly attainable,
by an interior point in a two-rotation rectangle. All interval endpoints rational.
"""
from fractions import Fraction as Q
from itertools import combinations
from math import isqrt
import json
if not __debug__:raise SystemExit('enable assertions')
class I:
    def __init__(self,l,h=None):
        self.lo=Q(l)
        self.hi=Q(l if h is None else h)
        assert self.lo<=self.hi
    def __add__(self,x):return I(self.lo+iv(x).lo,self.hi+iv(x).hi)
    __radd__=__add__
    def __neg__(self):return I(-self.hi,-self.lo)
    def __sub__(self,x):return self+(-x)
    def __rsub__(self,x):return -self+x
    def __mul__(self,x):
        z=[p*q for p in (self.lo,self.hi) for q in (iv(x).lo,iv(x).hi)]
        return I(min(z),max(z))
    __rmul__=__mul__
    def __truediv__(self,x):
        y=iv(x);assert y.lo*y.hi>0
        return self*I(1/y.hi,1/y.lo)
def iv(x):return x if isinstance(x,I) else I(x)
def root(a):
    h=10**25;t=isqrt(a.numerator*h*h//a.denominator)
    return I(Q(t,h),Q(t+1,h))
def swap(l,i,j):
    v=list(l);v[i],v[j]=v[j],v[i]
    return v
def eig(row):
    a,f=map(Q,row)
    m,n=(a-1+2*f)/4,(a-1-2*f)/4
    return [(1+sg*root(1+4*z))/2 for sg in [1,-1] for z in [m,n]],m*n
def det(x,y):return x[0]*y[1]-x[1]*y[0]
data=json.load(open('low.json'))
controls=[('0321',2),('3210',3),('1032',1),('0231',2),('0132',2),('2310',3)]
assert len(data['cuts'])==len(controls)
for step,(cut,(perm,h)) in enumerate(zip(data['cuts'],controls)):
    i,j=cut[:2]
    _,S,r,x,t,_,_=map(Q,cut[2:])
    assert t==S
    X,d=eig(data['types'][i]);Y,b=eig(data['types'][j])
    p=r*r
    target=(t,(S/2-x)*p+(S/2+x)*d*b/p)
    def traces(indices):
        z=[a*Y[k] for a,k in zip(X,indices)]
        return sum(z),sum(a*b*c for a,b,c in combinations(z,3))
    perm=list(map(int,perm));assert sorted(perm)==list(range(4)) and 1<=h<=3
    base=traces(perm)
    sub=lambda x:(x[0]-base[0],x[1]-base[1])
    u=sub(traces(swap(perm,0,h)))
    v=sub(traces(swap(perm,*sorted(set(range(1,4))-{h}))))
    z=sub(target)
    a1,a2=det(z,v)/det(u,v),det(u,z)/det(u,v)
    row=[]
    for x in (a1,a2):
        assert 0<x.lo<x.hi<1
        row.append((x.lo*10**10//1,x.hi*10**10//1+1))
    print(step+1,"squared sines multiplied by 10^10 in",*row)
