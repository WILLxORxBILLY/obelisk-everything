# Second road, and what each demand does. k answers 0..k-1, 0 is silent. n: what b is to a from what a is to b. t: what [u,v] is to w from what u and v are to w.
# Every n that goes back on itself with n(0)=0 and every t, tried on every start of two and three items, on all things up to two steps deep (each made of two others).
import itertools, sys
def starts(k,n,m):
    prs=list(itertools.combinations(range(m),2))
    for vals in itertools.product(range(k),repeat=len(prs)):
        D={(i,i):0 for i in range(m)}
        for (i,j),v in zip(prs,vals): D[i,j]=v; D[j,i]=n[v]
        yield D
def ok(k,n,t,D,m,new):
    memo={}
    def d(a,b):
        # by the table on the left, else by going back
        if isinstance(a,int) and isinstance(b,int): return D[a,b]
        key=(a,b)
        if key in memo: return memo[key]
        r=t[d(a[0],b)][d(a[1],b)] if not isinstance(a,int) else n[t[d(b[0],a)][d(b[1],a)]]
        memo[key]=r; return r
    T=list(range(m))
    for depth in range(2):
        add=[(u,v) for u in T for v in T if d(u,v)!=0 and (u,v) not in T]
        if new:
            for (u,v) in add:
                if d((u,v),u)==0 and d((u,v),v)==0: return False     # not new to its own two makers
        T=T+add
        if len(T)>60: T=T[:60]
        for a in T:
            if d(a,a)!=0: return False
            for b in T:
                if d(b,a)!=n[d(a,b)]: return False
    return True
def run(k,quiet,new,recip):
    good=[]
    ns=[(0,)+p for p in itertools.product(range(k),repeat=k-1) if all(((0,)+p)[((0,)+p)[i]]==i for i in range(k))]
    if recip: ns=[tuple(range(k))]
    free=[(i,j) for i in range(k) for j in range(k) if not(quiet and (i==0 or j==0))]
    for n in ns:
        S=[(D,m) for m in (2,3) for D in starts(k,n,m)]
        for vals in itertools.product(range(k),repeat=len(free)):
            t=[[0]*k for _ in range(k)]
            if quiet:
                for i in range(k): t[0][i]=t[i][0]=i
            for (i,j),v in zip(free,vals): t[i][j]=v
            if all(ok(k,n,t,D,m,new) for D,m in S): good.append((n,tuple(map(tuple,t))))
    return good
for k in (2,3):
    for quiet in (1,0):
        for recip in (1,0):
            g=run(k,quiet,1,recip)
            print(k,'answers;','silent maker changes nothing;' if quiet else 'only: new to its own two makers;','same both ways' if recip else 'any way back','->',len(g),'rules',g[:6] if len(g)<=8 else g[:4])
g=run(4,1,1,1); print('4 answers; silent maker changes nothing; same both ways ->',len(g),'rules',g)
