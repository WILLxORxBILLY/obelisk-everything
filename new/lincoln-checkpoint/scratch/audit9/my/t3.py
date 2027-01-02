# decisions 3 and 4: law "every positive comparison is performed"; law L_Y(u,v)= u in Y and B(u,v); round by round, all items treated by meaning only
import itertools, random
from base import *
def rounds(b,L,n,w0):
    # each round performs every selected ordered pair of present items not yet performed; items kept
    N=len(b); old=[0]*N; w=list(w0); out=[]
    for _ in range(n):
        new=list(w)
        for u in range(N):
            for v in range(N):
                if L(u,v): new[u^v]+= w[u]*w[v]-old[u]*old[v]
        old,w=w,new; out.append(yes(w,b))
    return out,w
for r in (1,2,3):
    N,b=tab(r); o,w=rounds(b,lambda u,v:b[u][v],4,[1]*N)
    print(r,'pairs, every positive comparison performed (no priority), start full: yes-sets sizes per round',[len(x) for x in o],'of',N-1)
rnd=random.Random(2)
for r in (1,2):
    N,b=tab(r); S=[frozenset(y for y in range(1,N) if m>>y&1) for m in range(0,2**N,2)] if r==1 else [frozenset(y for y in range(1,N) if rnd.random()<.5) for _ in range(400)]
    good=[0]*4; ex=None
    for Y in S:
        o,_=rounds(b,lambda u,v:u in Y and b[u][v],4,[1]*N)
        for i,x in enumerate(o):
            good[i]+= x==Y
            if x!=Y and ex is None: ex=(sorted(Y),i+1,sorted(x))
    print(r,'pairs, law "a thing acts iff the query says yes of it", no stop: right after round 1..4:',good,'of',len(S),'first failure (Y, round, view):',ex)
