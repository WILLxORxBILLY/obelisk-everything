"""Exact curvature and sharp isolation. Python 3 + SymPy, no real-root library."""
from fractions import Fraction as Q
import sympy as S
x=S.Symbol('x')
N=10*(1-x)*(1+3*x)/(1-5*x*x)
K=(1-x)*(1+5*x)**3/((1+2*x+5*x*x)*(1-5*x*x))
P=(1-5*x*x)/(10*(1-x)*(1+3*x))
h=(1+5*x)**3/(10*(1+3*x)*(1+2*x+5*x*x))
a=2/(1-x)
assert all(S.cancel(expr)==0 for expr in (P*N-1,h*N-K,
    S.Rational(7,50)*(a-1)**2+4*a*P-S.Rational(47,50)+
    3*x*(1-2*x)*(1-5*x)*a**2/(50*(1+3*x))))
def check(p):
    q=S.cancel(S.cancel(p).subs(x,x/(5*(1+x))))
    for f in S.fraction(q):
        poly=S.Poly(f,x)
        assert all(v>=0 for v in poly.all_coeffs()) and poly.LC()>0 and poly.TC()>0
    print('positive, degrees',*(S.degree(f,x) for f in S.fraction(q)))
for z in (N,K):
    check(z.diff(x))
    for s in [-1,1]:check(2*z.diff(x)**2+s*z.diff(x,2)-4)
def n(x):return 10*(1-x)*(1+3*x)/(1-5*x*x)
def k(x):return (1-x)*(1+5*x)**3/((1+2*x+5*x*x)*(1-5*x*x))
def short(x):return str(x*10**12//1)
print('Each column interval endpoint floored at scale 10^12')
for f,g in [(n,k),(k,n)]:
    for i in range(int(f(Q(0)))+1,int(f(Q(1,5)))):
        b,e=Q(0),Q(1,5)
        for _ in range(96):
            m=(b+e)/2
            if f(m)<i:b=m
            else:e=m
        assert f(b)<=i<=f(e)
        p,q=g(b),g(e);j=p//1
        assert j< p<=q<j+1
        low=(p-j)*(j+1-q)/(e*(Q(1,5)-b))
        high=(q-j)*(j+1-p)/(b*(Q(1,5)-e))
        if i==13:assert Q(3243931,10**6)<low<high<Q(3243932,10**6)
        else:assert low>4
        print(f.__name__,i,*map(short,(b,e,p,q,low,high)))
