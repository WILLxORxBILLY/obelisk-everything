"""Certified Shannon and F09 ceilings on finite cancelling supports."""
from decimal import Decimal as D,getcontext
from fractions import Fraction as Q
from math import sin,pi
import json
from pathlib import Path
assert __debug__
getcontext().prec=55
R=10**15
def logbound(q):
    z=1<<128
    lo=q.numerator*z//q.denominator;hi=lo+1;d=0
    for _ in range(38):
        lo=lo*lo//z;hi=(hi*hi+z-1)//z;d*=2
        if lo>=2*z:lo//=2;hi=(hi+1)//2;d+=1
        elif hi>=2*z:raise AssertionError("uncertain logarithm digit")
    return Q(d,1<<38),Q(d+1,1<<38)
def calc(k):
    v=[0]+[round(R*sin(pi*i/(k+1)))for i in range(1,k+1)]+[0]
    ratios=[Q(v[i-1]+v[i+1],v[i])for i in range(1,k+1)]
    L=logbound(min(ratios))[0];U=logbound(max(ratios))[1]
    if k==2:return dict(K=2,C=[0,0],U=[0,0],v=v[1:-1],flow=[1])
    def shoot(t):
        a=[D(1)]
        for _ in range(k//2):
            w=2*t-(1-a[-1])**2
            if w<0:return -1,None
            a.append(w.sqrt()-1)
        if k%2:return a[-1],a[:-1]+[D(0)]+[-x for x in reversed(a[:-1])]
        return a[-1]+a[-2],a[:-1]+[-x for x in reversed(a[:-1])]
    l=D(0);r=D(1)
    for _ in range(93):
        t=(l+r)/2
        if shoot(t)[0]>=0:r=t
        else:l=t
    a=shoot(r)[1];assert len(a)==k
    x=[D(1)]
    for y in a[1:-1]:x.append(x[-1]*(1+y)/(1-y))
    w=[round(t*R/max(x))for t in x];assert min(w)>0
    p=[0]+w+[0];M=[Q(j-i,i+j)for i,j in zip(p,p[1:])]
    g=[((1-x)**2+(1+y)**2)/2 for x,y in zip(M,M[1:])]
    def bounds(x,y):
        assert 0<=x<=y<=1 and y-x<Q(1,10**9)
        return [x*10**9//1,-((-y*10**9)//1)]
    return dict(K=k,C=bounds(L,U),U=bounds(min(g),max(g)),v=v[1:-1],flow=w)
A=[calc(i)for i in [*range(2,33),60,119,434,444,462,474,497,509,512]]
for a in A:
    k=a['K']
    if k>=4:assert a['C'][0]>a['U'][1]
    if k in (2,3,4,8,16,32,60,444,512):print(k,a['C'],a['U'])
Path('bounds.json').write_text(json.dumps(A,separators=(',',':'))+'\n')
