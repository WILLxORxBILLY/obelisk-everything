"""Integral quaternion checks. No floating-point tolerances in the tests."""
from fractions import Fraction
from itertools import product
def mul(x,y):
    a,b,c,d=x;e,f,g,h=y
    return (a*e-b*f-c*g-d*h,a*f+b*e+c*h-d*g,a*g-b*h+c*e+d*f,a*h+b*g-c*f+d*e)
one=(1,0,0,0)
A,B=(1,2,0,0),(1,0,2,0)
def power(x,n):
    t=one
    while n:
        if n%2:t=mul(t,x)
        x=mul(x,x);n//=2
    return t
def norm(x):return sum(a*a for a in x)
def mod(x):
    a,b,c,d=x
    return ((a+2*b)%5,(c+2*d)%5,(-c+2*d)%5,(a-2*b)%5)
def check():
    assert mod(A)==(0,0,0,2) and mod(B)==(1,2,3,1)
    tot=0
    for length in range(1,15):
        seen=set()
        for w in product((A,B),repeat=length):
            x=one
            for op in w:x=mul(op,x)
            assert norm(x)==5**length
            a,b,c,d=mod(x)
            assert any((a,b,c,d))
            assert (a==b==0) if w[-1]==A else (c==3*a%5 and d==3*b%5)
            seen.add(min(x,tuple(-v for v in x)))
        assert len(seen)==2**length
        tot+=len(seen)
    print(tot,'positive words distinct up to sign at fixed length, through 14')
def trial(n,s):
    x=power(mul(B,A),n);y=power(mul(A,B),n)
    z=5**(2*n)
    assert norm(x)==norm(y)==z and x[0]==y[0]
    near=2*(5**n-abs(x[0]))*4**s <= 5**n
    for j in range(s):x,y,z=mul(y,x),mul(x,y),z*z
    assert norm(x)==norm(y)==z and x[0]==y[0]
    err=norm([a-b for a,b in zip(x,y)])
    assert err>=1
    if near:assert err*2**(s*(s+1))<=4*z
    return near,Fraction(err,4*z)
if __name__=='__main__':
    check()
    for s in range(7):
        for n in range(1,1025):
            near,p=trial(n,s)
            if near:
                assert 0<p<=Fraction(1,2**(s*(s+1)))
                print('depth',s,'n',n,'length',2**(s+1)*n,'error < 2^(-%d)'%(p.denominator.bit_length()-p.numerator.bit_length()-1))
                break
        else:raise AssertionError(s)
