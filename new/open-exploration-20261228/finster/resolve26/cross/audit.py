"""Curves, exact endpoint costs, coverage controls and an adversarial sign test."""
from fractions import Fraction as F
import csv,sys
def d(x):
    v=x%1
    return v*(1-v)
def records():
    for j in range(1001):
        x=F(j,5000)
        b=(1+x)/(1-x)
        w=(1+x)/(1+5*x)
        p=(F(1,5)-x*w)/((1-x)*(1+w))
        h=(F(1,5)+x)/((w+x)*(1+w))
        y=1-p-h
        assert all(p+(-w)**i*h+x**i*y==v for i,v in enumerate([0,F(1,5),0],1))
        cost=F(7,50)*b*b+4*(b+1)*p
        t=1/p;k=h/p;gap=F(47,50)-cost
        assert d(t)+d(k)>=F(3243931,10**6)*x*(F(1,5)-x)>=F(27,10)*gap
        yield x,t,k,d(t),d(k),d(t)+d(k),gap
cols='l,n,k,Dn,Dk,required,shortfall'.split(',')
rows=[cols]+[[str(v) for v in r] for r in records()]
if '--write' in sys.argv:
    with open('curves.csv','w') as out:csv.writer(out,lineterminator='\n').writerows(rows)
with open('curves.csv') as inp:assert list(csv.reader(inp))==rows
# Two balanced trace-four shapes with squared radius two, in one star.
# Equal weights solve the mass minimization. A nonconstant legal floor
# has an indefinite residual despite positive definiteness of the price.
a=F(7,50); b=8+a; d0=a+(1+2*F(999,1000))**2-1
c=(b+d0)/2
assert b*b>d0**2>8*b
u,v=c-a/2,c
t=4/u+b/(2*v)
H=(64/u**2+b**2/v**2+2*d0**2/(u*v))/4
theta=a/(4*u)
assert H>t and d(t)<=t-H+2*theta
print('variable floor control',t,H,theta)
for n in [10,16]:
    g=F(1) if n==10 else F(3,2)
    diag=4*(1+g)
    assert diag/n+a*g*g==F(47,50)
print('1001 exact false pair rows, cubic moments, gap, W and D')
