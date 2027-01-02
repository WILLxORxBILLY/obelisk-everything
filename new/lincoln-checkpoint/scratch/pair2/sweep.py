import itertools
from collections import Counter
# receiver tables from Wiring.lean
def rank(rows):
    rows=list(rows);r=0
    for b in range(8):
        p=next((i for i in range(r,len(rows)) if rows[i]>>b&1),None)
        if p is None: continue
        rows[r],rows[p]=rows[p],rows[r]
        for i in range(len(rows)):
            if i!=r and rows[i]>>b&1: rows[i]^=rows[r]
        r+=1
    return r
for n,M in (('wiring 0',[76,84,59,181,110,156,147,104]),('wiring 1',[206,213,35,161,98,156,147,107])):
    sym=all((M[i]>>j&1)==(M[j]>>i&1) for i in range(8) for j in range(8)); d=all(not M[i]>>i&1 for i in range(8))
    print(n,'symmetric',sym,'zero diagonal',d,'rank',rank(M),'-> pairs',rank(M)/2)
def B(r,x,y): return sum(((x>>2*k)&1)*((y>>2*k+1)&1)+((x>>2*k+1)&1)*((y>>2*k)&1) for k in range(r))%2
def full(r):
    s=[];d=0
    for k in range(r): s+=[d^(1<<2*k),d^(2<<2*k)]; d^=3<<2*k
    return s+[d]
def close(r,S):
    S=set(S);rounds=0
    while True:
        T=S|{a^b for a in S for b in S if B(r,a,b)}
        if T==S: return S,rounds
        S=T;rounds+=1
for r in (1,2,3,4):
    cl=full(r); one=set(cl)|{a^b for a,b in itertools.combinations(cl,2)}
    C,k=close(r,cl); ways=Counter(cl); ways.update(a^b for a,b in itertools.combinations(cl,2))
    print(f'{r} pairs: start {len(cl)}, ever reached {len(C)} of {4**r-1} after {k} round(s); ways per meaning reached {sorted(set(ways.values()))}')
# control: is the limit about the mutually other start, or about three pairs? try all connected starts of 6 at r=3 by sampling
import random; random.seed(3); best=Counter()
for _ in range(3000): best[len(close(3,random.sample(range(1,64),6))[0])]+=1
print('three pairs, 3000 random six-item starts, how much is reached:',sorted(best.items()))
