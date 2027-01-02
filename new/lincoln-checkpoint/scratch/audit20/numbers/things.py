# thing by thing, exact fractions, no counting formula: chance that [y,x] is not made after n acts, from one x and one y; and from 2 x, 2 y one given comparison
from fractions import Fraction as Q
from functools import lru_cache
import sys
def go(start,mark,n):
    m0={('s',i,k):v for i,(v,k) in enumerate(start)}
    @lru_cache(None)
    def f(made,k):
        if mark in made: return Q(0)
        if k==0: return Q(1)
        M=dict(m0)
        def mean(t):
            return M[t] if t[0]=='s' else mean(t[1])^mean(t[2])
        T=list(m0)+list(made); ms={t:mean(t) for t in T}
        rd=[('m',u,v) for u in T for v in T if ms[u]!=ms[v] and ms[u] and ms[v] and ('m',u,v) not in made]
        return sum((f(made|{c},k-1) for c in rd),Q(0))/len(rd)
    return f(frozenset(),n)
x,y=('s',0,0),('s',1,0)
print([str(go([(1,0),(2,0)],('m',y,x),n)) for n in range(1,5)],[float(go([(1,0),(2,0)],('m',y,x),n)) for n in range(1,5)])
s=[(1,0),(1,1),(2,2),(2,3)]
print([float(go(s,('m',('s',2,2),('s',0,0)),n)) for n in range(1,4)])
