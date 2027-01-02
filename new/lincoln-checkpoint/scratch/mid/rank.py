# is "rank" enough for any bank? Questions that are not parities: three cases, questions = all 6 that split them (as yes/no functions on 3 cases up to complement: 3) ... search small banks for a case where the least set T that settles all has another size than the GF(2) rank
from itertools import combinations, product
def rank(rows):
    b=[]
    for r in rows:
        for x in b: r=min(r,r^x)
        if r: b.append(r)
    return len(b)
best=None
for n in (2,3,4):
    fs=[f for f in range(1,(1<<n)-1)]                     # questions: yes/no functions on n cases, not constant
    for m in (2,3,4):
        for bank in combinations(fs,m):
            x0=0; same=[sum(1<<x for x in range(n) if (f>>x&1)==(f&1)) for f in bank]   # cases that answer as case 0 does
            full=(1<<n)-1; allm=full
            for s in same: allm&=s
            k=next(k for k in range(m+1) for T in combinations(range(m),k) if (lambda u:all((u&same[i])==u for i in range(m)))(__import__('functools').reduce(lambda a,i:a&same[i],T,full)))
            r=rank([f^(full if f&1 else 0) for f in bank])         # up to complement, as vectors
            if k!=r and best is None: best=(n,[bin(f)[2:].zfill(n) for f in bank],k,r)
print('a bank where the least number of sends is not the rank:',best)
