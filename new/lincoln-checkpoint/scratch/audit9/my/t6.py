# (1) largest number of acts any query needs on two pairs; (2) construction using only the readings a query uses; (3) lower bound for "all of k"; (4) trace counts = Walsh transform of the answers; order of acts idle
import itertools, random, time
import numpy as np
from base import *
rnd=random.Random(7)
N,b=tab(2); ch=np.array([[1-2*b[s][y] for y in range(16)] for s in range(16)],dtype=np.int8); pw=(1<<np.arange(16)).astype(np.int64)
seen=np.zeros(1<<16,bool); t0=time.time(); lay=np.zeros((1,16),np.int8); last=np.array([1],np.int8)
for t in range(0,12):
    before=seen.sum()
    for i in range(0,len(lay),400000): seen[(( lay[i:i+400000]<0)*pw).sum(1)]=True
    print('two pairs: with at most',t,'acts',int(seen.sum()),'of 32768',round(time.time()-t0,1),'s',flush=True)
    if t==11 or time.time()-t0>25: break
    L=[];A=[]
    for s in range(1,16):
        k=last<=s; L.append(lay[k]+ch[s]); A.append(np.full(int(k.sum()),s,np.int8))
    lay=np.concatenate(L); last=np.concatenate(A)
# (2) k independent readings c1..ck; for each yes-pattern p: one act for each sum of c's that p reads as 1  -> 2^(k-1) acts per yes-pattern, whatever the number of pairs
def rank(vs):
    vs=list(vs); r=0
    while vs:
        p=vs.pop()
        if p: r+=1; l=p&-p; vs=[v^p if v&l else v for v in vs]
    return r
bad=tot=0
for r in (1,2,3):
    N,b=tab(r)
    for _ in range(150):
        k=rnd.randint(1,min(2*r,4)); cs=[rnd.randrange(1,N) for _ in range(k)]
        if rank(cs)<k: continue
        f=[0]+[rnd.randint(0,1) for _ in range(2**k-1)]; w=[1]*N; acts=0
        for p in range(1,2**k):
            if f[p]:
                for m in range(1,2**k):
                    if bin(m&p).count('1')&1:
                        s=0
                        for i in range(k):
                            if m>>i&1: s^=cs[i]
                        w[s]+=1; acts+=1
        assert acts==sum(f)*2**(k-1)
        want=frozenset(y for y in range(N) if f[sum(b[cs[i]][y]<<i for i in range(k))]); tot+=1; bad+=yes(w,b)!=want
print('built from the readings used only: acts = 2^(k-1) per yes-pattern;',tot,'random queries on 1-3 pairs,',bad,'failures')
# (4) counts are the Walsh transform of the answer table
ok=True
for r in (1,2,3):
    N,b=tab(r)
    for _ in range(50):
        Y=[y for y in range(1,N) if rnd.random()<.5]; w=[1]*N
        for z in Y:
            for s in range(N):
                if b[z][s]: w[s^z]+=1
        ok&= all(w[s]==1+sum(b[s][y] for y in Y)==1+(len(Y)-sum(1-2*b[s][y] for y in Y))//2 for s in range(N))
print('count of meaning s after the note\'s trace = 1 + (number of yes-answers that are other to s):',ok)
