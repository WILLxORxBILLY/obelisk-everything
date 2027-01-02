from itertools import combinations, permutations,product
from functools import lru_cache
B=(22,41,73,134,97,146,148,104)
E=tuple(1<<i for i in range(8));U=(14,13,11,7,16,32,64,128)
def span(g):
    s={0}
    for a in g:s|={x^a for x in s}
    return s
@lru_cache(None)
def pair(x,y):return sum((row&y).bit_count() for i,row in enumerate(B) if x>>i&1)%2
@lru_cache(None)
def eta(x,y):return sum(((1<<i|(row&((1<<i)-1)))&y).bit_count() for i,row in enumerate(B) if x>>i&1)%2
def q(x):return eta(x,x)
@lru_cache(None)
def turn(a,x):return x^a if pair(a,x) else x
A=span([1,2,6,33]);C=span([9,18,97,134])
decomp={a^c:(a,c) for a in A for c in C}
Q=[i for i in range(256) if q(i)]
L={x for x,(a,c) in decomp.items() if not q(a) and not q(c)}
H={x for x,(a,c) in decomp.items() if q(a) and q(c)}
def tri(s):return sorted({tuple(sorted((a,b,a^b))) for a,b in combinations(s,2) if a^b in s})
Z=tri(H)
def square(a=(1,2,3),b=(27,97,122)):
    S=[[a[(i+j)%3]^b[(i+2*j)%3] for j in range(3)] for i in range(3)]
    return S+[list(c) for c in zip(*S)]
