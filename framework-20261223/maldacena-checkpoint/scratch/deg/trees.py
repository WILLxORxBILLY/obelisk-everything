# random TREE programs (every thing used once): is the reading read-once in the answers?
import random, sys
from abstract import W, randgram, deg
from ro import ro, support
rng=random.Random(int(sys.argv[1])); K=int(sys.argv[2]); TR=int(sys.argv[3]); stats={}; bad=None
def build(w,leaves):
    # random binary tree over the given leaf list (each a thing), combining by turns in random orientation
    items=leaves[:]
    while len(items)>1:
        i,j=rng.sample(range(len(items)),2); a,b=items[i],items[j]
        new=w.turn(a,b)
        items=[it for k,it in enumerate(items) if k not in (i,j)]+[new]
    return items[0]
for trial in range(TR):
    turns=rng.randint(1,K-1)          # turns in the two trees together; acts = turns+1
    nleaves=turns+2                   # leaves of the two trees together
    nx=rng.randint(1,min(3,nleaves)); m=nleaves-nx
    w=W(m,randgram(m,rng)); leaves=[w.x() for _ in range(nx)]+[w.f(i) for i in range(m)]; rng.shuffle(leaves)
    cut=rng.randint(1,nleaves-1); A=build(w,leaves[:cut]); B=build(w,leaves[cut:])
    tt=w.G(A,B); ok=ro(tuple(tt)); n=len(support(tt,m))
    key=(turns+1,ok); stats[key]=stats.get(key,0)+1
    if not ok and bad is None: bad=(m,w.c,tt)
print("(acts, read-once) -> programs:",dict(sorted(stats.items())))
print("first non-read-once:",bad)
