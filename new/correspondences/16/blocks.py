import sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from panel import *
from functools import lru_cache
@lru_cache(None)
def nexts(V):
 yield0={None:V}
 for i,j in product(range(9),repeat=2):
    if hit(V[i],V[j]):
        U=list(V);move(U,i,j);yield0[i,j]=tuple(U)
 return yield0
def windows():
 for tag in tags:
    for w,_ in words():
        V=tuple(enter(tag,0)); ids=tuple(grades(V).index(H[i])for i in w)
        for i,a in enumerate(ids):
            yield tag,label(w),i,V,ids[i:]
            V=nexts(V)[a,7]
def outcomes(V):
 g=gram(V)
 for p,U in nexts(V).items():
    for q,R in nexts(U).items():
        yield (p,q),g^gram(R),R
@lru_cache(None)
def two(V):
 out={}
 for p,x,r in outcomes(V):out.setdefault(x,[]).append((p,r))
 return out
