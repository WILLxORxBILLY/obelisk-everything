from sympy import Rational as Q, sqrt, symbols, expand
from itertools import product
from math import prod
assert __debug__
S=list(product((-1,1),repeat=5))
# Scale residual wedge coordinates by sqrt(5) per star.
def price(m,d):
    r,s=[max(Q(3,2),abs(1+(m+z)*Q(1,2))) for z in (d,-d)]
    return ((r*r+s*s)/2-Q(9,4)+Q(9,50)*(r-s)**2-Q(5,8)).expand()
# Control factor 1/2 using m and d multiplied by five.
assert price(5,sqrt(0))==Q(75,8)
for same in (False,True):
    for eps,eta in product((1,-1),repeat=2):
        data={}
        for p,q in product(S,repeat=2):
            if prod(p)!=eps or prod(q)!=eta:continue
            u=[x*y for x,y in zip(p,q)]
            m=sum(u)if same else -u[0]
            d=0 if same else 16-sum(u[1:])**2
            data[m,d]=data.get((m,d),0)+1
        assert sum(data.values())==256
        v=expand(sum(c*price(a,sqrt(b)) for (a,b),c in data.items())/256)
        target=(0 if eps==eta else Q(5,8)) if same else (
            Q(97,80)+Q(3,4)*sqrt(3) if eps==eta else Q(213,100)+Q(7,100)*sqrt(3))
        assert v==target,(same,eps,eta,v,target)
        print('same',same,'parity',eps,eta,'excess',v)
x=symbols('x')
assert expand(x*x-((4*x-1)/3)**2-(1-x)*(7*x-1)/9)==0
for t in (Q(1,7),Q(50,203),Q(4,13)):
    d=[(1+5*t)/6]+[(1-t)/6]*5
    values=[(abs(sum(a*b for a,b in zip(d,z))),sum(a<0 for a in z)) for z in product([-1,1],repeat=6) if z[0]==1]
    best=min(values)[0]
    assert {k for v,k in values if v==best}==({3,4}if t==Q(1,7)else{4})
    print('bias',t,'absolute discrepancy',best)
A=Q(97,80)+Q(3,4)*sqrt(3)
B=Q(213,100)+Q(7,100)*sqrt(3)
assert A>B and 16*(A-B)<15*A
m=[Q(u,91) for u in [3,0,24,64]]
for p,v in [(Q(3,8),Q(3,28)),(Q(-1,8),Q(1,28)),(Q(5,8),Q(4,13))]:
    assert sum(a*p**i for i,a in enumerate(m))==v
print('Three coupled selector moments and upper endpoint verified')
