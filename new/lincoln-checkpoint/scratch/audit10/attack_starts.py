# the real round process from real starts: random tables with twins (equal readings), silent items, dependent items, uneven copies, 1 and 2 traces per pair.
import random, math, itertools
import numpy as np
from start_kept import meanings, together
rnd=random.Random(21); stat={}; worstdev=0
def parts(S,B):
    left=set(S); out=[]
    while left:
        a=left.pop(); c={a}; fr=[a]
        while fr:
            y=fr.pop()
            for b in list(left):
                if B(y,b): left.discard(b); c.add(b); fr.append(b)
        out.append(sorted(c))
    return out
for t in range(500):
    n=rnd.randint(2,8); E=[e for e in itertools.combinations(range(n),2) if rnd.random()<rnd.choice((.2,.4,.6))]
    if not E: continue
    for i in range(n):                                       # twins on purpose
        if rnd.random()<.25:
            j=n; nb=[a+b-i for a,b in E if i in (a,b)]; E+=[(k,j) for k in nb]; n+=1
    if n>11: continue
    S,B,cnt=meanings(n,E)
    if len(S)>70: continue
    ps=parts(S,B); zero=[p for p in ps if len(p)==1]; big=[p for p in ps if len(p)>1]
    assert all(p==[0] for p in zero) and all(len(p)>=3 for p in big)       # a silent part of one member can only be the zero meaning
    c={k:v*rnd.choice((1,1,3,100,10**6)) for k,v in cnt.items()}; tr=rnd.choice((1,2))
    P={w:[(u,w^u) for u in S if B(u,w)] for w in S}; x0={w:c.get(w,0)*(3-tr) for w in S}; x=dict(x0)
    for _ in range(9): x={w:x0[w]+sum(x[u]*x[v] for u,v in P[w]) for w in S}
    for p in big:
        if len(p)==3: stat['part of 3']=stat.get('part of 3',0)+1; continue
        ix={s:i for i,s in enumerate(p)}; I=np.array([[ix[u] for u,v in P[w]] for w in p]); J=np.array([[ix[v] for u,v in P[w]] for w in p])
        l=np.array([math.log(x[w]) if x[w] else -np.inf for w in p]); assert np.isfinite(l).all()
        for _ in range(3000):
            a=l[I]+l[J]; m=a.max(1); l=m+np.log(np.exp(a-m[:,None]).sum(1)); l-=l.max()
            if l.min()>-1e-12: break
        worstdev=max(worstdev,-l.min()); k=(len(p),'settled' if l.min()>-1e-9 else 'NOT'); stat[k]=stat.get(k,0)+1
    if zero: stat['start with an item silent to all']=stat.get('start with an item silent to all',0)+1
print(stat,'largest final ln ratio',worstdev)
