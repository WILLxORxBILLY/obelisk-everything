"""Step 206, second road. Every straight thing on a square net from (0, 0) to (2, 2), and on a cubic net from (0, 0, 0) to (1, 1, 1) and to (2, 1, 1): every shortest walk, every way to put it together. For each part:
the pairs of ends that stand between it and the whole in one or other of them, against the product over the directions. Then the same view with the whole width only. Python standard library only. Agent-written, Dec 31, 2026."""
from functools import lru_cache
from itertools import product
def walks(c,d):
    if c==d: yield (c,)
    for l in range(len(c)):
        if c[l]<d[l]:
            n=c[:l]+(c[l]+1,)+c[l+1:]
            for w in walks(n,d): yield (c,)+w
@lru_cache(None)
def make(w): return [((w[0],w[-1]),)] if len(w)==2 else [((w[0],w[-1]),x,y) for r in range(1,len(w)-1) for x in make(w[:r+1]) for y in make(w[r:])]
for d in ((2,2),(1,1,1),(2,1,1)):
    c=(0,)*len(d); B={}; n=0
    def look(t,up):
        s=t[0]; B.setdefault(s,set()).update(up|{s})
        for x in t[1:]: look(x,up|{s})
    for w in walks(c,d):
        for t in make(w): n+=1; look(t,frozenset())
    for (a,b),S in B.items():
        p=1
        for l in range(len(d)): p*=(a[l]-c[l]+1)*(d[l]-b[l]+1)
        assert len(S)==p
    print('from',c,'to',d,':',n,'straight things (either maker first counts as one), parts with',len(B),'pairs of ends; what can stand between is always the product over the directions')
def fits(x,R): return any(sum(r)==R and all(abs(a)<=b for a,b in zip(x,r)) for r in product(range(R+1),repeat=len(x)))
for k in (2,3): assert all(fits(x,R)==(sum(map(abs,x))<=R) for R in range(5) for x in product(range(-4,5),repeat=k))
print('the whole width only: a move x of the middle fits a change R just when |x1| + |x2| + .. <= R. Places reached in two directions with R = 3:'); print('\n'.join('   '+''.join('#' if fits((x,y),3) else '.' for x in range(-4,5)) for y in range(-4,5)))
