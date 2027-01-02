# R4 with a start S and things Y given by readings: records only (y after every item). Complete search, my own code (orbits, numpy).
import itertools, numpy as np, random, time
def rank(rows):
    b=[]
    for v in rows:
        for x in b: v=min(v,v^x)
        if v: b.append(v)
    return len(b)
def parts(n,row):
    c=list(range(n))
    for _ in range(n):
        for i in range(n):
            for j in range(n):
                if row[i]>>j&1: c[i]=c[j]=min(c[i],c[j])
    return [[i for i in range(n) if c[i]==k] for k in sorted(set(c))]
def search(n,row,Y,cap=30_000_000):
    ms=[]; ans=[]
    for r in Y:                                     # one thing y: readings r on the start; y is bit n
        g=[row[i]|((r>>i&1)<<n) for i in range(n)]+[r]
        B=lambda u,v:sum(bin(g[i]&v).count('1') for i in range(n+1) if u>>i&1)&1
        t=lambda a,x:x^(1<<a) if B(1<<a,x) else x
        prof=lambda x:tuple(B(1<<i,x) for i in range(n+1))
        s=1<<n; orb={prof(s):0}; rep=[s]; mv=[[] for _ in range(n)]; k=0
        while k<len(rep):
            for c in range(n):
                v=t(n,t(c,rep[k])); p=prof(v)
                if p not in orb: orb[p]=len(rep); rep.append(v)
                mv[c].append(orb[p])
            k+=1
        ms.append(np.array(mv)); ans.append(np.array([B(1<<n,x) for x in rep]))
    size=[m.shape[1] for m in ms]; tot=int(np.prod(size,dtype=object)); 
    if tot>cap: return None
    base=np.cumprod([1]+size[:-1]).astype(np.int64); seen=np.zeros(tot,bool); seen[0]=True; fr=np.array([0],dtype=np.int64)
    while len(fr):
        d=[(fr//b)%z for b,z in zip(base,size)]; out=[]
        for c in range(n):
            v=sum(m[c][x]*b for m,x,b in zip(ms,d,base)); v=np.unique(v); v=v[~seen[v]]; seen[v]=True; out.append(v)
        fr=np.concatenate(out)
    al=np.flatnonzero(seen); q=sum(a[(al//b)%z].astype(np.int64)<<i for i,(a,b,z) in enumerate(zip(ans,base,size)))
    return len(np.unique(q))
def rule(n,row,Y):
    t=0
    for p in parts(n,row):
        if rank([row[i] for i in p])==2:
            cl={row[i] for i in p}; cl|={x^y for x in cl for y in cl if x!=y}
            t+=cl<=set(Y)
    return 5**t*2**(len(Y)-3*t)
t0=time.time(); ok=bad=big=0
for n in (1,2,3):
    prs=list(itertools.combinations(range(n),2))
    for k in range(len(prs)+1):
        for E in itertools.combinations(prs,k):
            row=[0]*n
            for i,j in E: row[i]|=1<<j; row[j]|=1<<i
            for m in range(1,2**n):
                for Y in itertools.combinations(range(1,2**n),m):
                    g=search(n,row,Y)
                    if g is None: big+=1
                    elif g==rule(n,row,Y): ok+=1
                    else: bad+=1; print('MISMATCH',n,E,Y,g,rule(n,row,Y))
print('1 to 3 start items, all tables, all sets Y: agree',ok,'disagree',bad,'too big',big,round(time.time()-t0),'s')
random.seed(80); ok=bad=big=0; others=0
while time.time()-t0<48:
    n=random.randint(4,5); prs=list(itertools.combinations(range(n),2)); E=[e for e in prs if random.random()<random.choice((.2,.5,.8))]
    if not E: continue
    row=[0]*n
    for i,j in E: row[i]|=1<<j; row[j]|=1<<i
    Y=set(random.sample(range(1,2**n),random.randint(1,3)))
    if random.random()<.6:
        p=[p for p in parts(n,row) if rank([row[i] for i in p])==2]
        if p:
            cl={row[i] for i in p[0]}; Y=cl|{x^y for x in cl for y in cl if x!=y}|set(random.sample(range(1,2**n),1))
    Y=tuple(sorted(Y)); g=search(n,row,Y,3_000_000)
    if g is None: big+=1
    elif g==rule(n,row,Y): ok+=1; others+=rule(n,row,Y)!=2**len(Y)
    else: bad+=1; print('MISMATCH',n,E,Y,g,rule(n,row,Y))
print('4 or 5 start items, random, with pairs that are other: agree',ok,'(of them',others,'with the obstacle) disagree',bad,'too big',big)
