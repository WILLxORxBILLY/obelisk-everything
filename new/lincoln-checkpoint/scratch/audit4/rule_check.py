"""Are the premises of Reach.lean met by real signed words?  Exact half commutators, 1 to 5 pairs, both sign rules (audit 4)."""
import random
from ind import comm,add,base,prod,other,norm
rnd=random.Random(5); bad=0; N=0
def rt(r): return {(rnd.randrange(2**r),rnd.randrange(2**r)):rnd.randint(-4,4) or 1 for _ in range(rnd.randint(1,5))}
sub=lambda A,B:add(A,{m:-v for m,v in B.items()})
for t in range(6000):
    rule=rnd.choice(('real','minus')); r=rnd.randint(1,5); s,u,w=rt(r),rt(r),rt(r); N+=1
    bad+= comm(s,comm(u,w,rule),rule)!=add(comm(comm(s,u,rule),w,rule),comm(u,comm(s,w,rule),rule)) or bool(comm(s,s,rule))
    p,q=[base(rnd.randrange(2**r),rnd.randrange(2**r),rnd.randrange(2),rule) for _ in 'ab']; T=lambda p:{p[:2]:norm(p,rule)}
    bad+= comm(T(p),T(q),rule)!=(T(prod(p,q,rule)) if other(p,q) else {})
print('triples',N,'failures of the product rule, of [a,a]=0, or of the two reading rules:',bad)
# how much of the author's random test had something to cut?
src=open('copy/reach.py').read().split("st=chain(9)")[0]; g={}; exec(src,g)
rnd=random.Random(12); cuts=some=reach=0
for _ in range(150):
    r=rnd.choice((2,3,4)); s=[(rnd.randrange(2**r),rnd.randrange(2**r),rnd.randrange(2)) for _ in range(rnd.randint(4,7))]; s=[w for w in s if w[:2]!=(0,0)]
    if len(s)<3: continue
    dd=g['links'](s,{0})
    for n in (1,2,3): cuts+=1; some+=any(v>n for v in dd.values()); reach+=any(n<v<99 for v in dd.values())
print('author\'s random test: cuts',cuts,'| that remove anything',some,'| that remove an item that can be reached at all',reach)
