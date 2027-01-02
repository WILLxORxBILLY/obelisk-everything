"""Solve the adversarial finite game. No scheduler distribution."""
from itertools import combinations,product
from functools import lru_cache
from collections import Counter
import runpy
P=runpy.run_path("prior30.py")
L,E,T,pair,turn=(P[k] for k in ("L","E","T","pair","turn"))
frames=[tuple(L[i]for i in e)for e in E]
U=(1<<28)-1; Y=sum(t<<i for i,t in enumerate(T))
# transition columns: positive response 0, positive response 1, miss
pol=[(54,5,(1,5,2)),(5,51,(5,3,1)),(62,5,(5,3,4)),(13,51,(5,6,3)),(8,51,(5,6,4))]
def symbol(a,b,p):
    z=turn(p,a)
    h=pair(a,z)
    g=pair(b,z)^pair(b,a)
    assert h==pair(a,p) and g==h*pair(b,p) and turn(p,z)==a
    return g if h else 2
def move(s,p):
    if s>=5:return s
    a,b,r=pol[s]
    return r[symbol(a,b,p)]
def invariant():
    seen=[set() for _ in pol]
    for j,f in enumerate(frames):
        todo=[0]
        while todo:
            s=todo.pop()
            if s>=5:
                assert s==T[j]+5;continue
            if j in seen[s]:continue
            seen[s].add(j)
            children=[move(s,p)for p in f]
            assert any(v!=s for v in children) and all(v==s or v>s for v in children)
            todo.extend(children)
    return seen
def masks(a,b):
    m=[0,0,0]
    for j,f in enumerate(frames):
        for p in f:m[pair(b,p)if pair(a,p)else 2]|=1<<j
    return tuple(m)
def child(v,m):
    r=[x&v for x in m if x&v!=v]
    if not r:return ()
    u=0
    for w in r:u|=w
    return tuple(r) if u==v else ()
def mono(v):return v&Y in (v,0)
def solve(cuts,depth):
    @lru_cache(None)
    def can(v,d):
        if mono(v):return True
        if d<=0:return False
        for m in cuts:
            c=child(v,m)
            if c and all(mono(q) if d==1 else can(q,d-1)for q in c):return True
        return False
    return next((d for d in range(1,depth+1) if can(U,d)),None)
def spaces():
    v={frozenset({0})}
    for n in range(4):
        yield v
        if n<3:v={s.union(a^b for b in s)for s in v for a in range(1,64)if a not in s}
def solveall():
    # Dependent b, including b=0, gives a binary coarsening, dominated by
    # a test with independent b at the same a. a=0 is constant.
    D={(a,b):masks(a,b)for a in range(1,64)for b in range(1,64)if b<a^b}
    # b and a+b just exchange the positive columns
    assert len(D)==1953
    assert solve(list(D.values()),2)==None
    print('all 1953 normalized tests: depth <= 2 impossible')
    mixed=[(1<<i)|(1<<j)for i in range(28)for j in range(28)if T[i] and not T[j]]
    for rank,vs in enumerate(spaces()):
        if rank<2:continue
        stat=Counter();best=[];paironly=[]
        for v in vs:
            cuts=[D[a,b] for a in v for b in v if (a,b)in D]
            if any(not any(child(u,m)for m in cuts)for u in mixed):d=None
            else:
                d=solve(cuts,27)
                if d is None:paironly.append(sorted(v))
            stat[d or 0]+=1
            if d==3:best.append(sorted(v))
        print('rank',rank,'depth histogram (0 impossible)',sorted(stat.items()))
        if rank==2:assert stat=={0:651}
        else:
            assert stat=={0:1387,3:1,4:3,6:4}
            assert best==[[0,5,8,13,51,54,59,62]]
            assert len(paironly)==2
            print('unique depth-three minimum bank',best[0])
            print('pairwise tests insufficient',sorted(paironly))
    # Find an inclusion-minimal mixed trap for the first bank.
    v=sorted(paironly)[0]
    cuts=[D[a,b]for a in v for b in v if (a,b)in D]
    for size in (3,4,5):
        for ix in combinations(range(28),size):
            u=sum(1<<i for i in ix)
            if not mono(u) and not any(child(u,m)for m in cuts):
                print('smallest mixed trap',ix,'bank',v)
                return
    raise AssertionError('no small trap')
if __name__=='__main__':
    w=invariant()
    print('live frames per state',list(map(len,w)))
    for s,live in enumerate(w):
        for j in live:
            # Every non-self outcome must shrink the exact live set on each path.
            assert {move(s,p)for p in frames[j]}!={s}
    def check(s,c,k):
        if s>=5:
            assert mono(c) and k<=3;return
        a,b,tr=pol[s]
        for q,v in zip(masks(a,b),tr):
            if v==s:assert c&q==c
            if v!=s and c&q:
                assert (c&q)!=c
                check(v,c&q,k+1)
    check(0,U,0)
    print('controller terminal polarity and every possible transition verified')
    solveall()
