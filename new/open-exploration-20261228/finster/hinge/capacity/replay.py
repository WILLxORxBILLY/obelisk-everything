"""Independent formulas, exact box bounds and exhaustive active-face minima."""
from itertools import combinations
from fractions import Fraction as R
from pathlib import Path
if not __debug__:raise SystemExit('enable assertions')
b=R(7,50)
def simplex(g,d):
    out=[]
    for k in range(1,len(g)+1):
        for J in combinations(range(len(g)),k):
            a=sum(1/d[i] for i in J)
            u=sum(g[i]/d[i] for i in J)
            v=sum(g[i]**2/d[i] for i in J)
            if all(1-u*g[i]/(1/b+v)>=0 for i in J):
                out.append(1/(a-u*u/(1/b+v)))
    return min(out)
assert simplex([0,1,1000],list(map(R,[4,8,4004])))==R(1628,607)
eps=R(1,10**9)
r=R(577,408)
true=4*r*r/10+b*(r*r-1)**2
assert 2*(1-b)*((1+r*r)**2+9*(r*r-1)**2)<100
assert R(47,50)<true<true+10*eps<R(94001,100000)
jordan=8+9*b
assert 2*(1-b)*(25+9)+1<500
assert jordan<jordan+250*eps<R(926001,100000)
for v in (true+10*eps,jordan+250*eps):assert str(v) in Path('check.log').read_text()
print('Clifford normal-metric and nilpotent budgets passed. True controlled minima',true,jordan)
# Test all 3^4 mark lists against all faces, also allowing duplicate marks.
from itertools import product
for g in product([R(0),R(3,2),R(48)],repeat=4):
    d=[4*(1+a) for a in g]
    sols=[]
    for v in sorted(set(g)):
        active=[i for i in range(4) if g[i]<=v]
        t=sum(g[i]/d[i] for i in active)/(1/b+sum(g[i]**2/d[i] for i in active))
        if all((a<=v)==(a*t<1) for a in g):
            sols.append(t*t/b+sum(max(0,1-a*t)**2/f for a,f in zip(g,d)))
    assert sols==[1/simplex(g,d)]
print('81 lists, 1215 face tests and clipped quadratic agree')
for n,z in [(10,R(1)),(16,R(3,2))]:
    assert 4*(1+z)/n+b*z*z==R(47,50)
print('Both boundary capacities equal 50/47')
# Ordered-pair charges on the original sign assignment at rho=1/40.
a=[R(80,33),R(80,31)]
# .8 - (-.025) = .825, .8 - .025 = .775
rho=R(1,40)
g=[w-1 for w in a]
d=[4*a[0]+6*a[0]**2*R(6,5)*rho,4*a[1]]
u=sum(8*z/w for z,w in zip(g,d))
v=sum(8*z*z/w for z,w in zip(g,d))
t=u/(1/b+v)
assert 0<t<1/max(g)
m=1/sum(8*(1-t*z)/w for z,w in zip(g,d))
assert R(47,50)<m<=R(47,50)+R(45,32)*rho
# The low-label block is strictly diagonally dominant and row-constant.
assert d[0]<8*a[0]
print('sign law optimum across all masses at rho=1/40',m,'minimizing scalar',t)
