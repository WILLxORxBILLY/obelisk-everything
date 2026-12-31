"""Independent rational checks of the product certificate and its transpose."""
from pathlib import Path
from fractions import Fraction as F
from itertools import product
from math import isqrt
if not __debug__:raise RuntimeError('enable assertions')
def mul(A,v):return [sum(x*y for x,y in zip(row,v))for row in A]
def test(A,t,D,r,s):
    T=r*r+s*s
    g=F(r*s,T)
    p=F(r*r,T);q=1-p
    h=t*(A*D+g*(A*A+D*D))/((A+D)*(A*D-t*t))
    a=p+(h*t+g*D)/A
    b=h*D/t
    c=h*A/t
    d=q+(h*t+g*A)/D
    assert a+d==b+c
    H=[[a-p,0,-h,-g],[0,b,0,-h],[-h,0,c,0],[-g,-h,0,d-q]]
    assert not any(mul(H,[A,t,t,D]))
    assert b-h*h/(d-q)>=g and c-h*h/(a-p)>=g
    score=F((A*r+s*D)**2,T*T);gain=F(2*t*(A+D),T)
    assert score==a*p+d*q-h*gain
    link=F(2*(A*D-t*t),T)
    assert gain**2+link**2==4*p*q
    free=p*p+q*q+g*link
    assert free-score==(1-2*g)*F(t*t,T)
    if (A,t,D)==(15,8,6):
        print('m=12 witness, λ',h,'transverse',score,'free',free)
        assert score+F(340*12,T*T)>free
def main():
    n=0
    for t in range(1,81):
        L=[]
        for k in range(1,140):
            l=isqrt(k*k+t*t)
            if l*l==k*k+t*t:L.append((k,l))
        for (A,r),(D,s) in product(L,repeat=2):
            if A>=D and A*D>t*t:
                test(A,t,D,r,s);n+=1
    print(n,'rational dual witnesses, kernels, prices and transpose bounds passed')
if __name__=='__main__':main()
