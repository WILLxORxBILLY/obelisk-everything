"""Observer 48. Standard library reference model in eight-dimensional binary grade coordinates."""
from itertools import permutations, combinations, product
from functools import reduce, lru_cache
from operator import xor
ROWS=(22,41,73,134,97,146,148,104)
BANKS={'E':(1,2,4,8,16,32,64,128),'U':(14,13,11,7,16,32,64,128)}
MENU=dict(zip('ABCDXY',[(0,2),(1,2),(0,3),(1,3),(3,2),(2,3)]))
U='DXBAYAXYXBCXYXDYABXDXAXAY'
W='XBDXAYB'
def choose(mask,seq):
    return reduce(xor,(v for i,v in enumerate(seq)if (mask>>i)&1),0)
poles=[choose(i,ROWS)for i in range(256)]
def B(x,y):return (poles[x]&y).bit_count()%2
def T(x,y):return y^(x if B(x,y)else 0)
def step(g,i,j):return g[:j]+(T(g[i],g[j]),)+g[j+1:]
def gram(g):return tuple(sum(B(x,y)<<k for k,y in enumerate(g))for x in g)
def mat(g):return [[B(x,y)for y in g]for x in g]
def actions(g):return ((i,j)for i,j in permutations(range(len(g)),2)if B(g[i],g[j]))
def frame(g):
    return all(choose(r,g)==1<<i for i,r in enumerate(g))
def phase(n,g):
    q=lambda i,j:B(g[i],g[j])
    if n=='E':h,l=q(3,6),q(2,5)^q(3,5)
    else:h,l=q(1,3)^q(3,5),1^q(0,3)^q(1,2)^q(2,6)
    return h*(1-2*l)
def run(g,cmd):
    for a in cmd:g=step(g,*MENU[a])
    return g
def live(g):
    a=[g]
    for v in a:
        for k in MENU:
            r=run(v,k)
            if r not in a:a.append(r)
    return a
