# from x and y: every way to pick one act at a time from the present state (which meanings are there), waiting allowed or not; and all together
import itertools, random
B2=lambda u,v:u!=v and u and v
def one(pick,start,B,steps,rng=None):
    items=[(m,k) for k,m in enumerate(start)]; have=set(items); new=[]; last=0
    for n in range(steps):
        s=frozenset(m for m,_ in items); p=pick(s)
        if p is None: break
        I=[i for i in items if i[0]==p[0]]; J=[j for j in items if j[0]==p[1]]
        i,j=(rng.choice(I),rng.choice(J)) if rng else (I[0],J[0])
        if rng:                                  # item-level choice as kind as possible: take a pair not made yet, if there is one
            f=[(a,b) for a in I for b in J if (a[0]^b[0],(a,b)) not in have]
            if f: i,j=rng.choice(f)
        t=(i[0]^j[0],(i,j))
        if t not in have: have.add(t); items.append(t); last=n+1
    return len(items)-len(start),last
A,T=frozenset({1,2}),frozenset({1,2,3}); prs=lambda s:[(u,v) for u in s for v in s if B2(u,v)]
r=random.Random(0); res={}
for a in prs(A)+[None]:
    for t in prs(T)+[None]:
        k=one(lambda s:a if s==A else t,[1,2],B2,60,r); res[k[0]]=res.get(k[0],0)+1
print('from x, y: pickers',3*7,'| new things made in 60 acts: how many pickers',res)
def form(n,ed): return lambda u,v: sum(((u>>i&1)&(v>>j&1))^((u>>j&1)&(v>>i&1)) for i,j in ed)&1
worst=0; late=0
for seed in range(400):
    q=random.Random(seed); n=q.choice((3,4)); B=form(n,[e for e in itertools.combinations(range(n),2) if q.random()<.7]); st=[q.randrange(1,1<<n) for _ in range(q.randint(2,6))]
    if not any(B(u,v) for u in st for v in st): continue
    memo={}
    def pick(s):
        if s not in memo: memo[s]=q.choice([(u,v) for u in sorted(s) for v in sorted(s) if B(u,v)])
        return memo[s]
    k=one(pick,st,B,400,random.Random(seed+1)); worst=max(worst,k[0]); late=max(late,k[1])
print('400 random starts and pickers, 400 acts each: most new things',worst,'| last new thing at act',late)
R={(1,0),(2,1)}; h=[2]
for _ in range(3): R=R|{(i[0]^j[0],(i,j)) for i in R for j in R if B2(i[0],j[0])}; h.append(len(R))
print('all together, from x, y: things after each round',h)
