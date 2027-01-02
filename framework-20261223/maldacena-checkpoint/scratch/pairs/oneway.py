import itertools, numpy as np
def rank(M): return int(np.linalg.matrix_rank(M,tol=1e-7))
def setup(st,r,perms):
    idx={t:i for i,t in enumerate(itertools.product(st,repeat=r))}; n=len(idx); D=[]
    for h in itertools.product(st,repeat=r-1):
        f=np.zeros(n)
        for s in st: f[idx[h+(s,)]]+=1; f[idx[(s,)+h]]-=1
        D.append(f)
    u,s,_=np.linalg.svd(np.array(D).T,full_matrices=False); U=u[:,s>1e-9]; R=np.zeros((n,n)); P=np.zeros((n,n))
    for t,i in idx.items():
        R[idx[t[::-1]],i]=1
        for m in perms: P[idx[tuple(m[z] for z in t)],i]+=1/len(perms)
    return idx,U,R,P
turn=[(0,1,2,3),(0,2,3,1),(0,3,1,2)]           # names of stone, paper, scissors: only going round keeps "beats"
beats=lambda a,b:a and b and (b-a)%3==1
rules={f"(x,y)->({n1},{n2})":(p,q) for n1,p in (("x",0),("y",1),("z",2)) for n2,q in (("x",0),("y",1),("z",2))}
def kept(st,rule,hop,r):
    idx,U,R,P=setup(st,r,turn); W=2*r; G=np.zeros((len(idx),)*2)
    for c in itertools.product(st,repeat=W):
        a,b=c[r-1],c[r]; o=[]
        if beats(a,b): v=(a,b,6-a-b); o.append((v[rule[0]],v[rule[1]]))
        if beats(b,a): v=(b,a,6-a-b); o.append((v[rule[1]],v[rule[0]]))
        if hop and (a==0)!=(b==0): o.append((b,a))
        for pq in o:
            if pq==(a,b): continue
            d=c[:r-1]+pq+c[r+1:]; row={}
            for i in range(W-r+1): row[idx[c[i:i+r]]]=row.get(idx[c[i:i+r]],0)+1; row[idx[d[i:i+r]]]=row.get(idx[d[i:i+r]],0)-1
            k=[(i,v) for i,v in row.items() if v]
            for i,v in k:
                for j,u in k: G[i,j]+=v*u
    w,v=np.linalg.eigh(G); N=v[:,w<1e-6*max(1,w.max())]; out=[]
    for s in (1,-1): X=(np.eye(len(idx))+s*R)/2@P@N; X=X-U@(U.T@X); out.append(rank(X))
    return out
for st,t in ((range(1,4),"full"),(range(4),"empties")):
    fr=[]
    for r in (2,3): idx,U,R,P=setup(st,r,turn); X=(np.eye(len(idx))-R)/2@P; fr.append(rank(X-U@(U.T@X)))
    print("one-way world,",t,"row: amounts with a direction, 2 and 3 neighbours:",fr)
    print("   kept [even, odd] nameless:",{n:[kept(st,ru,len(st)==4,r) for r in (2,3)] for n,ru in rules.items()})
# the ordered product of all turns: (x,y)->(y,x+y) and back on an open row of n, 3 kinds
third=lambda a,b:6-a-b
T={1:(1,0,2),2:(0,2,1),3:(2,1,0)}; mul=lambda p,q:tuple(p[q[i]] for i in range(3))
for n in range(3,10):
    W=list(itertools.product((1,2,3),repeat=n)); par={w:w for w in W}
    def f(w):
        while par[w]!=w: par[w]=par[par[w]]; w=par[w]
        return w
    for w in W:
        for i in range(n-1):
            a,b=w[i],w[i+1]
            if a!=b:
                v=w[:i]+(b,third(a,b))+w[i+2:]; par[f(v)]=f(w)
    orb={}; 
    for w in W:
        g=(0,1,2)
        for k in w: g=mul(g,T[k])
        orb.setdefault(f(w),set()).add(g)
    mixed=[r for r in orb if len(set(r))>1]
    print(f"n={n}: rows {len(W)}, kinds of rows that can not reach each other: {len(orb)}, of these mixed {len(mixed)}; the product is the same all through each: {all(len(s)==1 for s in orb.values())}; products of the mixed ones all different: {len({next(iter(orb[r])) for r in mixed})==len(mixed)}")
