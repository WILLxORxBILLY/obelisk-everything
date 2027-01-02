# smaller starts; start without nothing; asking as a real act
import itertools, random
from base import *
def closure(S,b):
    S=set(S)
    while True:
        n={u^v for u in S for v in S if b[u][v]}-S
        if not n: return S
        S|=n
for r in (1,2):
    N,b=tab(r)
    for k in range(1,2*r+2):
        c=[S for S in itertools.combinations(range(1,N),k) if len(closure(S,b))==N-1]
        print(r,'pair(s): starts of',k,'things (besides nothing) from which every meaning can be made:',len(c),c[:1])
        if c: break
N,b=tab(3); rnd=random.Random(1); best=None
from functools import reduce
for k in (6,7):
    hit=0
    for _ in range(3000):
        S=rnd.sample(range(1,N),k)
        if len(closure(S,b))==N-1: hit+=1; best=best or S
    print('3 pairs: random starts of',k,'things: reach everything',hit,'of 3000',best)
# real simulation from the small start: make each missing meaning once, then the note's batches; every act by present things
def play(r,S,Y):
    N,b=tab(r); R=[0]+list(S); acts=0
    def act(u,v):
        nonlocal acts
        assert u in R and v in R and b[u][v]; R.append(u^v); acts+=1
    while len(set(R))<N:
        u,v=next((u,v) for u in set(R) for v in set(R) if b[u][v] and u^v not in R); act(u,v)
    for z in Y:
        for s in range(N):
            if b[z][s]: act(z,s)
    return frozenset(y for y in range(N) if 2*sum(b[s][y] for s in R)>len(R)),acts
for r,S in ((1,(1,2)),(2,next(S for S in itertools.combinations(range(1,16),5) if len(closure(S,tab(2)[1]))==15)),(3,best)):
    N=4**r; bad=0; T=60 if r<3 else 12
    for _ in range(T):
        Y=frozenset(y for y in range(1,N) if rnd.random()<.5); bad+=play(r,S,Y)[0]!=Y
    print(r,'pair(s): start = nothing +',len(S),'things',S,':',T,'random queries,',bad,'failures')
# one pair: which yes-sets can be reached from other starts (any acts)
N,b=tab(1)
def reach(R0,n=8):
    seen=set(); fr={tuple(R0)}; got={}
    for t in range(n+1):
        nx=set()
        for w in fr:
            got.setdefault(yes(w,b),t)
            for u in range(1,4):
                for v in range(1,4):
                    if b[u][v] and w[u] and w[v]:
                        x=list(w); x[u^v]+=1; nx.add(tuple(x))
        fr=nx
    return got
nm=lambda Y:''.join('0abc'[y] for y in sorted(Y)) or '-'
for R0,t in (((1,1,1,1),'nothing,a,b,c'),((1,1,1,0),'nothing,a,b'),((0,1,1,1),'a,b,c'),((0,1,1,0),'a,b')):
    g=reach(R0); print('one pair, start',t,':',len(g),'of 8 yes-sets',{nm(k):v for k,v in g.items()})
# asking as an act: y turns everything present that it is other to, results kept
N,b=tab(1)
def ask(R,y): ans=2*sum(b[s][y] for s in R)>len(R); return ans, R+[s^y for s in R if b[s][y]]
R=[0,1,2,3]; a1,R=ask(R,1); a2,R=ask(R,1); print('empty trace, ask a, ask a again, when the ask itself is performed and kept:',a1,a2)
for r in (1,2,3):
    N,b=tab(r); c=0;tot=0
    for _ in range(100):
        Y=[y for y in range(1,N) if rnd.random()<.4]; R=list(range(N))+[s^z for z in Y for s in range(N) if b[z][s]]
        for y in range(1,N):
            if y not in Y: x,R2=ask(R,y); tot+=1; c+= (not x) and ask(R2,y)[0]
    print(r,'pair(s): a "no" that turns into "yes" at the second ask:',c,'of',tot)
