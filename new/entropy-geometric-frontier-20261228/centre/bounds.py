"""Outward integer bounds for binary entropy of a signed radius."""
from fractions import Fraction as Q
Z=10**27
ln=sum(Q(2,(2*j+1)*3**(2*j+1))for j in range(40))
lo=ln*Z//1;hi=lo+1
assert ln+Q(3,3**81)<Q(hi,Z)
def up(a,b):return (a+b-1)//b
def f(x,terms=60):
    if x==1:return 0,0
    if x==0:return Z,Z
    n,d=x.numerator,x.denominator
    u=w=Z;l=r=0
    for j in range(1,terms+1):
        u=u*n//d;w=up(w*n,d)
        t=2*j*(2*j-1);l+=u//t;r+=up(w,t)
    r+=up(w*n,(d-n)*(2*terms+2)*(2*terms+1))
    return Z-up(Z*r,lo),Z-Z*l//hi
def weighted(a,b):
    return (13*a[0]+3*b[0])//16,up(13*a[1]+3*b[1],16)
