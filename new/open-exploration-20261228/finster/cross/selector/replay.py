"""Dual character walk on the complete graph, using no transvection matrices."""
from fractions import Fraction as Q
from itertools import combinations,product
from pathlib import Path
import csv
if not __debug__:raise SystemExit(2)
edges=list(combinations(range(6),2))
f={(1,2):1,(2,3):-1,(3,4):1,(1,4):-1}
for e in edges:
    assert sum(f.get(u,0) for u in edges if len(set(u)&set(e))==1)==-2*f.get(e,0)
    h=lambda u:int(0 in u)
    assert sum(h(u) for u in edges if len(set(u)&set(e))==1)==2+2*h(e)
U=[u for u in product([-1,1],repeat=5) if u[0]*u[1]*u[2]*u[3]*u[4]==1]
for i,j in edges:
    def c(u):return (1 if i==0 else u[i-1])*u[j-1]
    for u in U:
        v=0
        for w in U:
            m=Q(sum(a*b for a,b in zip(u,w)),5)
            v+=(m**3-3*m/7)*c(w)
        assert v/16==c(u)*(Q(16,875) if i==0 else Q(6,125))
x,y=Q(3,8),Q(-1,8)
for t,dual,p,k in [(x*x,(-Q(17,28672),Q(1241,32768),Q(220825,229376)),(15,268,256),4),
                 (Q(5,8),(Q(28,195),Q(243,130),-Q(79,78)),(3,24,64),3)]:
    def F(z):return (p[0]+p[1]*z*z+p[2]*z**k)/sum(p)
    assert F(x)==Q(3,28) and F(y)==Q(1,28)
    a,b,c=dual
    assert F(t)==a+b*F(x)+c*F(y)
    for n in range(12):
        v=(-1)**k*(t**n-a-b*x**n-c*y**n)
        assert v>=0 and (v==0)==(n in (0,2,k))
    assert abs(a)>abs(b)*x**12+abs(c)*y**12+t**12
    if k==4:lo=F(t)
    else:hi=F(t)
def open_end(t):return ((t-y)*3+(x-t))/(28*(x-y))
def shared(v):return Q(16,875)*(1-v)/3+Q(6,125)*(2+v)/3
u=[Q(6,125)*Q(3,28)**2,Q(1,1300),Q(6,125)*lo,Q(6,125)*open_end(x*x),shared(open_end(Q(5,8))),shared(hi)]
assert u==[Q(r['value']) for r in csv.DictReader(Path('ranges.csv').open())]
assert all(x<y for x,y in zip(u,u[1:]))
print('15 character rows, 240 cubic equations, signed dual checks including both infinite tails and six rational endpoints passed.')
