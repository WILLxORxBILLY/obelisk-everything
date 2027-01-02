"""Collision controls. Exact polynomial and directed rational checks only."""
import sympy as s
from fractions import Fraction as Q
from math import isqrt,factorial
assert __debug__
z,x,t=s.symbols('z x t')
X=s.diag(1,-1,2)
P=s.ones(3)/3
R=lambda a:s.eye(3)+(a-1)*P
assert P*P==P and (R(z)*R(1/z)-s.eye(3)).applyfunc(s.cancel)==s.zeros(3)
p=9*(x-4)*(x-1)**2-(14*x*x-26*x)*(z+1/z-2)
assert s.cancel(9*(X*R(z)*X*R(1/z)).charpoly(x).as_expr()-p)==0
# Implicit Taylor coefficients, imaginary time
l=s.S(4)
for k in range(1,4):
    E=sum(2*t**(2*j)/s.factorial(2*j) for j in range(1,k+1))
    err=9*(l-4)*(l-1)**2-(14*l*l-26*l)*E
    l-=s.expand(err).coeff(t,2*k)*t**(2*k)/81
    assert all(s.expand(9*(l-4)*(l-1)**2-(14*l*l-26*l)*E).coeff(t,j)==0 for j in range(2*k+1))
F=s.Rational(215,1000)*(l*l+8/l)-s.Rational(45,1000)*(l+4/s.sqrt(l))**2
f=s.series(F,t,0,7).removeO().expand()
m=[f.coeff(t,2*j)*factorial(2*j) for j in range(4)]
assert m==[Q(9,4),Q(161,45),Q(6817,405),Q(1062049,32805)]
assert m[1]*m[3]-m[2]**2==-Q(247253512,1476225)
assert m[2]>4*m[1]>0 and (m[0]-Q(47,800))*m[2]>m[1]**2
print('Imaginary moments',m,'odd determinant',m[1]*m[3]-m[2]**2)
# dyadic envelopes for dominant root and its square root
B=1<<176
def sqrtlo(q):return Q(isqrt((q.numerator*B*B)//q.denominator),B)
def cost(u):
    if u==0:return Q(9,4),Q(9,4)
    h=lambda a:9*(a-4)*(a-1)**2-(14*a*a-26*a)*u
    a,b=Q(3),Q(4)
    assert h(a)<0<h(b)
    disc=s.discriminant(h(x),x)
    assert disc<0
    for _ in range(176):
        y=(a+b)/2
        if h(y)<0:a=y
        else:b=y
    assert h(a)<0<=h(b)
    sa,sb=sqrtlo(a),sqrtlo(b)+Q(1,B)
    assert sa**2<=a<=b<=sb**2
    return (Q(43,200)*(a*a+8/b)-Q(9,200)*(b+4/sa)**2,
            Q(43,200)*(b*b+8/a)-Q(9,200)*(a+4/sb)**2)
c=Q(9999,10001)
cos=[Q(1),c]
for j in range(2): cos.append(2*c*cos[-1]-cos[-2])
I=[cost(2*(u-1)) for u in cos]
def form(a,b):
    lo=hi=Q(0)
    for i,u in enumerate(a):
        for j,v in enumerate(b):
            t=u*v
            l,r=I[abs(i-j)]
            lo+=min(t*l,t*r)
            hi+=max(t*l,t*r)
    return lo,hi
a,b=(-1,1,0,0),(-1,3,-3,1)
assert sum(a)==sum(b)==0
u,v,w=form(a,a),form(b,b),form(a,b)
assert u[0]>0 and v[0]>0 and w[1]<0
assert -Q(44,10**13)<u[0]*v[0]-w[0]**2<=u[1]*v[1]-w[1]**2<-Q(41,10**13)
print('Four actual phases. Odd determinant enclosed in (-44,-41) times 10^-13')
def minor(k):
    from itertools import permutations
    lo=Q(0)
    for p in permutations(range(k)):
        sign=(-1)**sum(j<i and p[j]>p[i] for j in range(k) for i in range(k))
        t=Q(1)
        for i,j in enumerate(p):
            L,H=I[abs(i-j)]
            assert L>Q(47,800)
            t*=(L if sign==1 else H)-Q(47,800)
        lo+=sign*t
    return lo
assert all(minor(k)>0 for k in range(1,4))
print('First three actual phases pass positive definiteness at the crossing')
# Quartic cost witness: +/- rotations linking just 1 and 2, direct real branch.
# h is sine. Product on those two lines has determinant 4, trace 5-h².
h=s.Symbol('h')
raw=s.Rational(43,200)*((5-h*h)**2-8+1)-s.Rational(9,200)*(6-h*h)**2
assert s.expand(raw).coeff(h,4)==s.Rational(17,100)
# Corroborate quartic geometric-mean residue for a collision branch.
# X=diag(1,-1,2,0), rotate 1 and 2. Isolate the product root near 1.
L=(5-h*h-s.sqrt((5-h*h)**2-16))/2
M=L+1-2*s.sqrt(L)
assert s.series(M,h,0,5).removeO()==h**4/36
assert Q(1,1)-Q(4,32)>Q(1,2)
assert Q(64)*Q(40,32)/(Q(28,32)**2)<105
assert Q(64)*Q(32,28)*(1+Q(4,28))<84
assert 2*(84+2)+16<=200
assert Q(43,200)*68+Q(9,200)*8*32<27
assert Q(43,200)*100+Q(9,200)*400+Q(47,50)*16<55
assert 110*16**4+27*200**2<10**7
print('Exact quartic cluster residue h^4/36. Compression constants PASS')
