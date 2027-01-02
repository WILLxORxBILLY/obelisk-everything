from flint import fmpq as F
from math import isqrt
from pathlib import Path
import sys
assert __debug__
unit=10**12
def lo(q):
    return F(isqrt(int(q.numerator*unit**2//q.denominator)),unit)
def hi(q):return lo(q)+F(1,unit)
k=F(49,50)
L=F(941,1000)
def test(tag,X,Y,ell):
    v,h,z,a=map(lambda t:F(t,10**6),X)
    V,H,Z,A=map(lambda t:F(t,10**6),Y)
    g=z/(A-1)
    D=V+H-1
    if tag==1:return D<g+2*k
    P=1+a+(1-3*A/5)*V+(1+a/5)*h
    gap=L-7*z/50
    if tag==2:return gap<=0 or 7*(1+a*v/5)>=50*L
    B=lo(a*v)
    x=g/(D+hi(D**2-g**2))
    w=4*(1-x)/(lo((9-x)*(1-x))+(111*x-11)/25)
    c=1/(2+F(18,25)*w)
    e=1/(1+F(43,50)*w)
    if tag==3:
        t=1+a*v/5-Z
        return max(c*(P-Z),e*t,e*(t+2*B/5)/2)>=gap
    if tag==4:
        assert z>=1
        for t in (53,60,47,42,70):
            t=F(t,100)
            if 3*lo(z)+1<t*hi(A*V):continue
            j=(B+1+lo(z))*(2*t*B/5-(F(1,5)+t*t)*(hi(Z)-1))/(1+t)**2
            if e*j>=gap:return True
        return False
    assert v>0
    M=max(k-hi(H*((D-2*k)**2-g**2))/2,-hi((D+1)*H*(H-k)))
    l=4*lo(a)*(lo(v)+M/(hi(V) if M>=0 else lo(v)))/5
    if tag==5:return c*(P-Z+l)>=2*gap
    assert tag==6 and ell*(P-Z+l)>=2*gap and ell<F(1,2)
    if ell<=c:return True
    y=2*c/ell-1
    assert y>=0
    # Cubic Bernstein endpoint controls from endpoint values and derivatives.
    T=F(9,25)*((A-1)*D-z)
    def p(x):
        return e*((1+x*B)**2-Z)*(1-ell*(1+x))-T*ell*(1+x)
    def slope(x):
        return e*2*B*(1+x*B)*(1-ell*(1+x))-ell*(e*((1+x*B)**2-Z)+T)
    return min(p(y),p(1),3*p(y)+(1-y)*slope(y),3*p(1)-(1-y)*slope(1))>=0
def walk(raw,x,y):
    tag=next(raw)
    if 7<=tag<=10:
        i=tag-7;assert x[i]+1<y[i]
        b=x.copy();c=y.copy();b[i]=c[i]=(x[i]+y[i])//2
        return walk(raw,x,c)+walk(raw,b,y)
    assert 1<=tag<=6
    ell=F((next(raw)<<16)+(next(raw)<<8)+next(raw),10**6) if tag==6 else None
    assert test(tag,x,y,ell),(tag,x,y,ell)
    return 1
a=[0,980000,0,2000000];b=[16000000,16000000,7000000,2500000]
data=Path(sys.argv[1]).read_bytes()
raw=iter(data)
count=walk(raw,a,b)
assert next(raw,None) is None
print('Independent closed-tree verification',count,'cells')
for sample in (bytes([1]),bytes([9,0]),bytes([6,0,0,0])):
    try:walk(iter(sample),a,b)
    except (AssertionError,StopIteration,ZeroDivisionError):pass
    else:raise ValueError
print('Altered trees rejected')
