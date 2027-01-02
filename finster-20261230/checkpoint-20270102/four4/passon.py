"""Each cell holds one fact.  Event: cell d reads cell c.  With chance s in the way of c's fact: d joins the group of c.  Else a new fact: c and d are a new group.
(a) d was in a group and leaves it.  Formula: group size seen by a cell = 1 + 1/(2(1-s)).
(b) the reader is a fresh cell that held nothing, one fact followed alone: it dies out for s < 1/2, can grow without end for s > 1/2 (from 2 copies: chance ((1-s)/s)^2 to die)."""
import random
r=random.Random(4); N=3000
def a(s):
    g=list(range(N)); size={i:1 for i in range(N)}; new=N; tot=0; k=0
    for e in range(1,80*N+1):
        c=r.randrange(N); d=r.randrange(N)
        if c==d: continue
        def leave(x):
            size[g[x]]-=1
            if not size[g[x]]: del size[g[x]]
        if r.random()<s:
            if g[c]!=g[d]: leave(d); g[d]=g[c]; size[g[c]]+=1
        else:
            leave(c); leave(d); new+=1; g[c]=g[d]=new; size[new]=2
        if e>30*N and e%N==0: tot+=sum(v*v for v in size.values())/N; k+=1
    return tot/k
def b(s):
    die=0
    for _ in range(4000):
        k=2
        while 0<k<60: k+=1 if r.random()<s else -1
        die+=k==0
    return die/4000
for s in (0,1/3,.5,.8,.9,.95): print('s = %.3f  (a) counted %.2f  formula %.2f   (b) dies: counted %.3f  formula %.3f'%(s,a(s),1+1/(2*(1-s)),b(s) if s else 1,1 if s<=.5 else ((1-s)/s)**2))
