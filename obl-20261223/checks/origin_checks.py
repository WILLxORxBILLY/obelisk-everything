# Agent-written, 2026-12-24. Checks for step 32 of DERIVATION.md. Own code, no libraries, about one second.
import random, itertools
random.seed(14); R=random.randint
par=lambda x:bin(x).count('1')&1
other=lambda c,d:par(c[0]&d[1])^par(c[1]&d[0]); own=lambda c:par(c[0]&c[1]); add=lambda c,d:(c[0]^d[0],c[1]^d[1])
def fuse(l):
    t=(0,0)
    for c in l: t=add(t,c)
    return t
# 1. ends from pairs: each new pair that is other gives two more ends; every charge is then a set of ends, in one way up to all of them
ok=True
for n in range(1,7):
    ends=[]
    for i in range(n):
        s=fuse(ends); ends=[add(s,(1<<i,0)),add(s,(0,1<<i))]+ends
    ends.append(fuse(ends)); ok&=all(other(a,b) for a,b in itertools.combinations(ends,2)) and len(ends)==2*n+1
    if n<=4:
        seen={}
        for m in range(2**(2*n+1)):
            c=fuse([e for i,e in enumerate(ends) if m>>i&1]); seen.setdefault(c,[]).append(m)
        ok&=len(seen)==4**n and all(len(v)==2 and v[0]^v[1]==2**(2*n+1)-1 for v in seen.values())
        ev={c:next(m for m in v if not par(m)) for c,v in seen.items()}; L=list(ev)
        for _ in range(3000):
            c,d=random.choice(L),random.choice(L); ok&=other(c,d)==par(ev[c]&ev[d])
print('ends from pairs, 1 to 6 pairs; every charge is an even set of ends; other = shared ends, odd:',ok)
# 2. ports between two expressions = rank of `other` between them, and it does not depend on how they are written
def span(g):
    S={(0,0)}
    for c in g: S|={add(c,s) for s in S}
    return S
def rank(A,Bs):
    rows=[sum(other(a,b)<<j for j,b in enumerate(Bs)) for a in A]; r=0
    while rows:
        p=rows.pop()
        if p: r+=1; lo=p&-p; rows=[x^p if x&lo else x for x in rows]
    return r
def split(A,Bs):                                       # take off one port at a time
    k=0
    while True:
        h=next(((a,b) for a in A for b in Bs if other(a,b)),None)
        if h is None: return k
        a,b=h; k+=1; A=[add(x,a) if other(x,b) else x for x in A if x!=a]; Bs=[add(y,b) if other(a,y) else y for y in Bs if y!=b]
ok=True
for _ in range(3000):
    n=R(1,5); g=lambda k:[(R(0,2**n-1),R(0,2**n-1)) for _ in range(k)]
    A,Bs=g(R(1,4)),g(R(1,4)); r=rank(A,Bs); ok&=split(A[:],Bs[:])==r
    A2=[random.choice(list(span(A))) for _ in range(9)]+A; ok&=rank(A2,Bs)==r
print('taking ports off one by one gives the same count, however the two are written:',ok)
# 3. sides that hold sets of ends: ports between them against ends in common
n=5; ends=[]
for i in range(n): s=fuse(ends); ends=[add(s,(1<<i,0)),add(s,(0,1<<i))]+ends
tab={}
for _ in range(3000):
    S=set(random.sample(range(10),R(2,6))); T=set(random.sample(range(10),R(2,6))); k=len(S&T)
    li=lambda X:[add(ends[a],ends[b]) for a,b in itertools.combinations(sorted(X),2)]
    if k<len(S) and k<len(T): tab.setdefault(k,set()).add(rank(li(S),li(T)))
print('ends in common -> ports, when each side also has an end of its own:',dict(sorted(tab.items())))
# 4. take X and "both" from every new pair: always one new end of each kind
ends=[]; ok=True
for i in range(8):
    s=fuse(ends); ends=[add(s,(1<<i,0)),add(s,(1<<i,1<<i))]+ends
    ok&=sum(map(own,ends))==i+1 and all(other(a,b) for a,b in itertools.combinations(ends,2))
print('X and both from every pair, 1 to 8 pairs: as many exterior ends as interior ends:',ok)
