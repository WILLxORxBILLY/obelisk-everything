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
# two directions read as the two ways of light (the Maldacena session's point): thing in thing against diamond in diamond, t = a + b, x = a - b
import random
from math import sqrt
random.seed(206); same=0
before=lambda p,q:abs((q[0]-q[1])-(p[0]-p[1]))<=(q[0]+q[1])-(p[0]+p[1])      # q is in the future of p
for _ in range(100000):
    a,b,c,d=[tuple(random.randint(0,6) for _ in (0,1)) for _ in range(4)]
    if a[0]<=b[0] and a[1]<=b[1] and c[0]<=d[0] and c[1]<=d[1]: assert (all(c[l]<=a[l] and b[l]<=d[l] for l in (0,1)))==(before(c,a) and before(b,d)); same+=1
print('two directions, drawn pairs of straight things:',same,'; "lies in" by the net and by the light of one space and one time never differ')
print('three directions: of all directions the corner of the net takes %.4f; the round cone through its edges %.4f, the round one inside it %.4f'%(1/8,(1-1/sqrt(3))/2,(1-sqrt(2/3))/2))
# a reader who only counts (the Ellis session): of all pairs of meanings that can stand between two, how many are in order, one in the other? Two directions give four gaps. Nature's space-time has four numbers too.
def share(draw,order,n=200000): c=0; return sum(order(*q) or order(q[1],q[0]) for q in ((draw(),draw()) for _ in range(n)))/n
def diamond():      # evenly in the causal diamond of two moments, one time and three directions of space
    while True:
        t,x,y,z=[random.uniform(-1,1) for _ in range(4)]
        if (x*x+y*y+z*z)**.5<=1-abs(t): return t,x,y,z
print('share of pairs in order: four gaps %.3f (1/8 = 0.125); one time and three directions of space %.3f (1/10)'%(share(lambda:[random.random() for _ in range(4)],lambda a,b:all(u<=v for u,v in zip(a,b))),share(diamond,lambda a,b:b[0]-a[0]>=sum((u-v)**2 for u,v in zip(a[1:],b[1:]))**.5)))
