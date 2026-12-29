"""Independent closed-rule check against exact profile membership and integer lifts."""
from itertools import combinations_with_replacement
from fractions import Fraction as F
from collections import Counter
import runpy
from pathlib import Path
if not __debug__:raise RuntimeError("Enable assertions")
p=runpy.run_path(str(Path(__file__).resolve().parent/'profile.py'))
cat=p['catalogue']()
laws=p['laws']

def rule(x):
    a=tuple(y for y in x if y)
    if len(a)<3:return (16,19,22)[len(a)]
    if len(a)==3:return 23 if a[0]==a[-1] else 24 if a[0]==a[1] else 25
    if a[0]==a[3]:return 24
    if a[0]==a[2] or a[1]==a[3]:return 26
    return 27 if a[0]==a[1] or a[1]==a[2] else 28

def lift(n,x):
    # Number of graph or flat copies. For each requested set of graph
    # profiles, search the catalogue for its stated support, ignoring order.
    costs=Counter()
    full=(3,)*4
    def unit(i,scale=1):return tuple(scale*(-3 if i==j else 3) for j in range(4))
    i,j,k,l=x
    m=rule(x)
    if m==23:costs[unit(0,-1)]=j
    elif m==24:
        if not i:
            costs[unit(0,-1)]=j
            costs[unit(3)]=l-j
        else:costs[(0,)*4]=2*i
    elif m==26:
        t=3 if i==k else 0
        costs[unit(t)]=x[t]
        costs[unit(t,-1)]=j
    elif m==27:
        r,s,t,u=(0,1,2,3) if i==j else (1,2,0,3)
        costs[unit(t,-1)]=x[r]
        costs[unit(t)]=x[t]
        costs[unit(u)]=x[u]-x[r]
    else:
        for h,y in enumerate(x):
            if y:costs[unit(h)]=y
    costs[full]=n-sum(costs.values())
    assert min(costs.values())>0
    assert all(x%2==0 for r,x in costs.items() if len(set(r))==1)
    assert all(sum(X*r[b] for r,X in costs.items())==3*(n-2*x[b]) for b in range(4))
    if m==28:return
    assert (m,tuple(sorted(costs))) in available
available={(m,tags) for m,tags,group,tests in cat}
counts=Counter()
for n in range(1,23):
    for x in combinations_with_replacement(range(n),4):
        if sum(x)>=n or (n-sum(x))%2:continue
        f=tuple(F(n-2*i,n) for i in x)
        m,_=p['solve'](f,cat)
        assert m==rule(x),(m,f,x)
        lift(n,x)
        counts[m]+=1
print("Above the cut, normalized integer profiles through 22 visits per record",sum(counts.values()))
print("Minimum support, number of profiles",sorted(counts.items()))
print("All exact simplex tests and integral constructions agree")
