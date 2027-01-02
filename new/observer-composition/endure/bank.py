"""Binary charged grade algebra, independent of reader labels."""
from functools import reduce
from operator import xor
E=tuple(1<<i for i in range(8))
U=(14,13,11,7,16,32,64,128)
V=range(256)
M=(22,41,73,134,97,146,148,104)
def lin(x,base):return reduce(xor,(a for k,a in zip(E,base) if k&x),0)
dual=[lin(x,M) for x in V]
def B(x,y):return (dual[x]&y).bit_count()%2
def T(x,y):return y^(B(x,y)*x)
Q=[(x.bit_count()+sum((x&m&(k-1)).bit_count()for k,m in zip(E,M) if x&k))%2 for x in V]
R=tuple(x for x in V if Q[x])
Z=tuple(x for x in V if x and not Q[x])
def span(a):
    s={0}
    for x in a:
        if x not in s:s|={x^y for y in s}
    return s
def step(g,i,j):
    v=list(g);v[j]=T(g[i],g[j]);return tuple(v)
