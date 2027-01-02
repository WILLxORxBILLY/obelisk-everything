# XOR span of questions "is y other to u(y)?" (or u other to v) when made things may act, against start-only acting.
import itertools, random
def frame(n,E):
    adj=[0]*n
    for i,j in E: adj[i]|=1<<j; adj[j]|=1<<i
    N=2**n
    return [[sum(bin(adj[i]&v).count('1') for i in range(n) if u>>i&1)&1 for v in range(N)] for u in range(N)]
def dim(vs):
    b={}
    for v in vs:
        while v:
            h=v.bit_length()
            if h in b: v^=b[h]
            else: b[h]=v; break
    return b
def add(b,v):
    while v:
        h=v.bit_length()
        if h in b: v^=b[h]
        else: b[h]=v; return True
    return False
def rnk(rows): return len(dim(rows))
for n in (2,3,4):
    prs=list(itertools.combinations(range(n),2)); rep={}
    for k in range(len(prs)+1):
        for E in itertools.combinations(prs,k):
            B=frame(n,E); N=2**n
            r=rnk([sum(B[1<<i][1<<j]<<j for j in range(n)) for i in range(n)])      # independent readings
            T=lambda u,v:tuple(b^(a if B[a][b] else 0) for a,b in zip(u,v))
            q=lambda u:sum(B[y][u[y]]<<y for y in range(N))
            start=[tuple([1<<i]*N) for i in range(n)]; me=tuple(range(N))
            have=start+[me]; seen=set(have); basis={}; 
            for u in have: add(basis,q(u))
            rnd=random.Random(1); 
            for _ in range(6000):
                u=T(rnd.choice(have),rnd.choice(have))
                if u not in seen and len(have)<700: seen.add(u); have.append(u)
                add(basis,q(u))
            rep.setdefault((len(basis),2**r-1),0); rep[len(basis),2**r-1]+=1
    print(f'{n} start things: (independent questions asked, all that are 0 on nothing) -> number of tables:',rep)
