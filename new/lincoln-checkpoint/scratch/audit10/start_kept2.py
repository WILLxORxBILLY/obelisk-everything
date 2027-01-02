# growth of worst(s) with the start kept, families above one pair, starts with several copies per meaning
import random, itertools
from start_kept import *
rnd=random.Random(5); best=None; tot=0; grew=0
gens=[(4,[(0,1),(1,2),(2,3)]),(4,[(0,1),(1,2),(2,3),(0,2)]),(5,[(0,1),(1,2),(2,3),(3,4),(0,2)]),(4,[(0,1),(0,2),(0,3)]),(4,list(itertools.combinations(range(4),2)))]
for t in range(1500):
    n,E=rnd.choice(gens); S,B,cnt=meanings(n,E); S=[s for s in S if s]
    if not together(S,B) or len(S)<4 or len(S)>15: continue
    c={k:v*rnd.choice((1,2,5,30,1000,10**5)) for k,v in cnt.items()}
    if rnd.random()<.5:
        for w in S:
            if rnd.random()<.6: c[w]=rnd.choice((1,3,50,10**4))
    h=run(S,B,c,8,2); tot+=1; g=0
    for a,b in zip(h,h[1:]):
        if min(a.values())==0: continue
        for s in S:
            p,q=worst(a,s,S,B),worst(b,s,S,B)
            if q>p:
                g=1
                if best is None or (sum(c.values()),)<best[0]: best=((sum(c.values()),),n,E,c,s,p,q,a,b)
    grew+=g
print('starts',tot,'with a growth of some worst(s) after all present',grew); print(best)
