"""Directed interval certificates for the window. Python Decimal, no add-ons."""
from decimal import Decimal as D, getcontext, localcontext, ROUND_FLOOR as LO, ROUND_CEILING as HI
from math import exp
import json
assert __debug__
getcontext().prec=90
def out(x,up):
    return x.next_plus() if up else x.next_minus()
def endpoints(a,b,digits=12):
    assert a<=b
    unit=D(1).scaleb(-digits)
    return [str(a.quantize(unit,rounding=LO)),str(b.quantize(unit,rounding=HI))]
sa=D("0.60324256377810612387005238907")
sb=D("0.60324256377810612387005238908")
def root(s,up):
    # s-s^2/2+ln((2-s^2)^2/(4(1-s^2)(1+s))). Products through cubic exact.
    u=s*s
    assert s**3-s*s-4*s+2 < 0
    with localcontext() as ctx:
        ctx.rounding=HI if up else LO
        x=(2-u)**2/(4*((1-u)*(1+s)))
        return s-u/2+out(x.ln(),up)
assert root(sa,True)<0<root(sb,False)
def critical(s,rnd):
    with localcontext() as ctx:
        ctx.rounding=rnd
        return (2-s*s)/((1-s*s)*(1+s))
ca,cb=critical(sa,LO),critical(sb,HI)
def energy(n,up):
    # b_j = q_j/n^j, w_j^2=scale_j*b_j^2. Positive terms only.
    with localcontext() as ctx:
        ctx.prec=48
        ctx.rounding=HI if up else LO
        c=cb if up else ca
        a,b=D(1),D(0)
        scale=c*c*n/4
        z=[D(1),D(0)]
        for j in range(1,n):
            a,b=b,(2*j*n*b+j*(n-j+1)*a)/(n*n)
            scale=scale*(n-j)**2*c*c*n/((2*n-j)**2*(j+1))
            z.append(scale*b*b)
        return z
def bands(z,t,up):
    n=len(z)-1
    with localcontext() as ctx:
        ctx.prec=48
        ctx.rounding=HI if up else LO
        v=out((2*t/n).exp(),up)
        a=b=D(0)
        k=(3*n+9)//10
        for w in reversed(z[k:]):b=b*v+w
        for w in reversed(z[:k]):a=a*v+w
        return a,b*power(v,k),a+b*power(v,k)
def power(v,k):
    p=D(1)
    while k:
        if k&1:p*=v
        k//=2
        v*=v
    return p
def sample(L,U,t):
    a,b,c=bands(L,t,False)
    x,y,z=bands(U,t,True)
    with localcontext() as ctx:
        ctx.rounding=LO
        e=out((1/z).sqrt(),False)
        p=out((a/z).sqrt(),False)
        ctx.rounding=HI
        f=out((1/c).sqrt(),True)
        q=out((x/c).sqrt(),True)
    return dict(low=endpoints(a,x),high=endpoints(b,y),endpoint=endpoints(e,f),low_cos=endpoints(p,q))
def cross(L,U):
    # Binary search only generates candidates. Directed bounds prove both signs.
    n=len(L)-1
    v=[float(z)*(-1 if 10*i<3*n else 1) for i,z in enumerate(L)]
    a,b=-10.,10.
    for _ in range(47):
        m=(a+b)/2
        if sum(x*exp(2*i*m/n) for i,x in enumerate(v))>0:b=m
        else:a=m
    x,y=endpoints(D(str(a))-D('1e-10'),D(str(b))+D('1e-10'),10)
    assert bands(U,D(x),True)[1]<bands(L,D(x),False)[0]
    assert bands(L,D(y),False)[1]>bands(U,D(y),True)[0]
    return [x,y]
data=dict(s=[str(sa),str(sb)],u=endpoints(sa*sa,sb*sb,26),c=endpoints(ca,cb,26),cases={})
for n in [64,128,256,512,1024,2048,4096,8192,16384]:
    L,U=energy(n,False),energy(n,True)
    assert all(0<=x<=y for x,y in zip(L,U))
    data['cases'][n]=dict(equal=cross(L,U),samples={t:sample(L,U,D(t))for t in (-6,-3,0,1,3,6)})
print(json.dumps(data,indent=2))
