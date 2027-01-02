"""Read the Bernstein file by an independent basis conversion, no generator import."""
import csv,sys
import sympy as S
from itertools import product
from math import comb
assert __debug__
f=S.Rational
v=S.symbols('r t m x y')
r,t,m,x,y=v
alpha=(m+1)/2
w=(r+1)**2*x
z=(t+1)**2*y
u=(r**2-1)*(t**2-1)
D=f(23,1000)
# Enumerate all cyclic signs of the split quartic and square.
# Replace formal radical with product of overlap factors. Even edge counts make these powers integral.
def edge(s,i,j):return int(s[i]==s[j])
def coef(s):
    n=sum(edge(s,i,i-1) for i in range(4))
    assert n%2==0
    return D**sum(s)*alpha**(n//2)*(1-alpha)**(2-n//2)
p=sum(coef(s) for s in product(range(2),repeat=4))
b=sum(D**sum(s)*S.prod(alpha if s[i]==s[i+1] else 1-alpha for i in [0,2])
      for s in product(range(2),repeat=4) if any(s))
H=(1+r*t*m)**2
P=2*H-u + w*((1+t*m)**2/2-D*t**2*(1-m**2)) + z*((1+r*m)**2/2-D*r**2*(1-m**2))-p*w*z/2
J=f(43,50)*P-f(18,25)*((r*t+m)**2+b*w*z/4)
cap=u*((1+x/10)*(1+y/10)+f(121,200)*(x+y))
C=P/2-f(9,25)*cap
goal=f(47,50)+(1+f(13,25)*x)*(1+f(13,25)*y)*(H-f(43,50)*u-f(47,50))
tab={}
with open(sys.argv[1] if len(sys.argv)>1 else 'ledger.csv')as h:
    for row in list(csv.reader(h))[1:]:
        k=tuple(map(int,row[:6]))
        assert k not in tab
        tab[k]=f(row[6])
assert len(tab)==729
for i,(lo,hi) in enumerate([(-1,-f(9,20)),(-f(9,20),f(21,50)),(f(21,50),1)]):
    expr=C-goal+((x+y)/2*(J-C) if i==2 else 0)
    q=S.Poly(expr.subs({r:1+f(291,500)*r,t:1+f(291,500)*t,m:lo+(hi-lo)*m}),*v)
    assert all(d<=2 for d in q.degree_list())
    for e in product(range(3),repeat=5):
        s=sum(c*S.prod(f(comb(n,j),comb(2,j)) for n,j in zip(e,u)) for u,c in q.terms())
        assert s==tab[i,*e],(i,e,s,tab[i,*e],s-tab[i,*e])
        assert s>f(1,50) if any(e[-2:]) else s==0
print('648 strict and 81 zero coefficients verified via power basis')
# Explicit uncentered control, r=t=3/2, m=24/25, positive eigenspaces opposite internal splits
r=f(3,2)
a=1+r
m=f(24,25)
R=S.Matrix([[7,-1],[1,7]])/S.sqrt(50)
X=S.diag(2*a,1-r,0,1-r)
U=S.diag(R,R)
Y=U*S.diag(0,1-r,2*a,1-r)*U.T
roots=(X*Y).eigenvals()
assert roots=={0:2,f(39,200):2}
cost=f(1,4)*f(39,200)**2
target=f(47,50)+(1+f(13,25))**2*((1+r*r*m)**2-f(43,50)*(r*r-1)**2-f(47,50))
assert cost<target
print('Uncentered control pair exact cost',cost,'versus target',target)
