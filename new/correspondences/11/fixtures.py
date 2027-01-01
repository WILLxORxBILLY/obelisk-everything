from itertools import permutations,combinations,product
from orbit import *
B={6:[36,20,11,4,2,1],8:[22,41,73,134,97,146,148,104]}
def racks(r):
 E=[1<<i for i in range(r)]
 return E,[14,13,11,7]+E[4:]
def scan(V,T):
 b=lambda u,v:par(lin(T,u)&v)
 S={}
 for p,q,r,s in permutations(V,4):
    if not b(p,q)*b(r,s) or span([p,q,r,s])[0]!=4:continue
    m=sum(b(x,y)<<i for i,(x,y) in enumerate(product([p,q],[r,s])))
    S.setdefault(m,(p,q,r,s))
 return S

def charts():
    T=B[6]
    b=lambda x,y:par(lin(T,x)&y)
    # Fix a real positive pair on E. Complete to each admissible pattern
    # in the fused six-dimensional grade bank.
    p,q=1,4;found={}
    for r,s in permutations(range(1,64),2):
        if b(r,s) and span([p,q,r,s])[0]==4:
            m=b(p,r)+2*b(p,s)+4*b(q,r)+8*b(q,s)
            found.setdefault(m,(p,q,r,s))
    assert len(found)==16
    return found
