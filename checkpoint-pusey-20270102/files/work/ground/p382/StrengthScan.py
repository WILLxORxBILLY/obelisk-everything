import math, random
from collections import Counter
def check(T): # each side in two cells
    c=Counter(frozenset(e) for t in T for e in ((t[0],t[1]),(t[1],t[2]),(t[0],t[2]))); return set(c.values())=={2}
def flips(T,n,rng):
    T=[frozenset(t) for t in T]
    for _ in range(n):
        t=rng.choice(T); x,y=rng.sample(sorted(t),2); two=[u for u in T if x in u and y in u]
        p,q=[next(iter(u-{x,y})) for u in two]
        if p==q or any(p in u and q in u for u in T): continue
        for u in two: T.remove(u)
        T+= [frozenset((p,q,x)),frozenset((p,q,y))]
    return [tuple(t) for t in T]
def grow(T,n,rng):
    T=list(T); v=1+max(map(max,T))
    for _ in range(n): a,b,c=T.pop(rng.randrange(len(T))); T+=[(a,b,v),(b,c,v),(a,c,v)]; v+=1
    return T
ball=[(0,1,2),(0,1,3),(0,2,3),(1,2,3)]; m=5; P=lambda i,j:(i%m)*m+j%m
ring=[t for i in range(m) for j in range(m) for t in ((P(i,j),P(i+1,j),P(i+1,j+1)),(P(i,j),P(i,j+1),P(i+1,j+1)))]
for name,T0 in (('closed like a ball',ball),('closed like a ring',ring)):
    out=set()
    for s in range(40):
        rng=random.Random(s); T=flips(grow(T0,rng.randrange(5,60),rng),400,rng); assert check(T); d=Counter(x for t in T for x in t); out.add(sum(6-k for k in d.values()))
    print(name,': 40 nets by lot, what is missing in all',out)
for name,c in (('plane',1/2),('space',1/3),('four directions',1/4)):
    t=math.acos(c); print(name,': cells round a link that would be flat',round(2*math.pi/t,4),'; nearest miss up to 400 cells, in turns',min((abs(n*t/(2*math.pi)-round(n*t/(2*math.pi))),n) for n in range(1,401)))
