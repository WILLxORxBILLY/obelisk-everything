"""Rational endpoint certificates for coherent tag calibration. No floating-point decisions."""
from fractions import Fraction as F
from math import isqrt
assert __debug__
c=F(15,16)
def f(t):return (7+2*t/(1+t*t))/8
def h(t):return 1/(1+t*t)
def p(t):return (1+f(t)**2)/2
def sign(t,b,e,n,m):
    return m*f(t)*(1-t*t)*(1+b*(1+t*t))-4*n*t*(1+t*t)*(1+f(t)**2+2*e)
def likelihood(t,b,e,n,m):
    return min(1,max(c,h(t))+b)**n*min(1,p(t)+e)**m
def bracket(b,e,n,m,precision=80):
    assert 0<=b<1-c and 0<=e<=F(1,100) and n>0 and m>0
    # Clamp derivative maximizer to score-saturation and constant-branch endpoints.
    def left(t):return t*t*15<1 and (h(t)+b>1 or sign(t,b,e,n,m)>0)
    l,r=F(0),F(1)
    for _ in range(precision):
        q=(l+r)/2
        if left(q):l=q
        else:r=q
    assert left(l) and not left(r)
    upper=max((c+b)**n,min(1,h(l)+b)**n*(p(r)+e)**m)
    lower=max(likelihood(t,b,e,n,m) for t in [l,r,F(1)])
    assert lower<=upper
    return lower,upper,l,r
def decimal(x,d=15):
    z=(x.numerator*10**d)//x.denominator
    return f'{z//10**d}.{z%10**d:0{d}}'
def sharp():
    a,b=F(0),F(1,16)
    for _ in range(56):
        m=(a+b)/2
        l,u,*_=bracket(m,0,47,26)
        if 20*u<1:a=m
        else:
            assert 20*l>1
            b=m
    print('sharp margin inside',a,b,'decimal floors',decimal(a,18),decimal(b,18))
    assert F(53375158964,10**14)<a<b<F(53375158965,10**14)
    for i in (53375158964,53375158965):
        z=F(i,10**14)
        l,u,v,w=bracket(z,0,47,26)
        print('margin',z,'risk floors',decimal(l,18),decimal(u,18),'parameter',decimal(v,16),decimal(w,16))
        t=F(int(v*10**16),10**16);r=t+F(1,10**16)
        assert sign(t,z,0,47,26)>0>sign(r,z,0,47,26)
        assert h(t)+z<1 and h(r)>c
        if i%2==0:
            assert 20*(h(t)+z)**47*p(r)**26<1 and 20*(c+z)**47<1
        else:
            assert 20*likelihood(t,z,0,47,26)>1
def count(x):
    i=1
    while x**i*20>1:i+=1
    return i
def menu():
    e=F(1,1000)
    for d in (5,10,20,30,40,50,60):
        b=e+F(d,1000)
        n=count(c+b)
        j=isqrt((d+1)*10**16//(999-d));t=F(j,10**8);r=t+F(1,10**8)
        assert h(t)+b>1>h(r)+b and h(r)>c
        m=count(p(t)+e)
        assert m==count(p(r)+e)
        l,u,_,_=bracket(b,e,n,m)
        assert 20*u<1
        assert 20*(c+b)**(n-1)>1 and 20*likelihood(t,b,e,n,m-1)>1
        assert sign(t,b,e,n,m)<0
        print('delta',d,'/1000 score/pairs',n,m,'t-grid',j,'risk upper <',decimal(u+F(1,10**12),12))
    assert 20*F(15,16)**26>1
    print('unmasked odd label swap attack',decimal(F(15,16)**26))
sharp()
menu()

# The product remains a sharp risk envelope under separate binomial-tail tests.
def tail(n,x):
    a=min(1,x)
    return a**(n-1)*(n-(n-1)*a)
d=F(21,1000);e=F(1,1000)
def try_pair(n,m,t,r):
    return tail(n,d+max(c,h(t)))*tail(m,e+p(r))
upper=max(try_pair(113,56,F(j,256),F(j+1,256)) for j in range(256))
assert 20*upper<1
assert h(F(146,1000))+d>1 and 20*try_pair(114,54,F(146,1000),F(146,1000))>1
assert 20*try_pair(112,56,F(1),F(1))>1
assert 20*try_pair(114,55,F(16,100),F(16,100))>1
print('one failure per arm, 113+56 risk upper <',decimal(upper+F(1,10**12),12))
