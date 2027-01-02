import numpy as np, itertools, sys
def frame(p):
    N=4**p; f=lambda m,n:sum((m>>2*i&1)*(n>>2*i+1&1)+(m>>2*i+1&1)*(n>>2*i&1) for i in range(p))%2
    return N,np.array([[f(m,n) for n in range(N)] for m in range(N)]),np.arange(N)[:,None]^np.arange(N)[None,:]
def Q(P,B,X): return (B*P[None,:]*P[X]).sum(1)
def closure(st,B):
    c=set(st)
    while True:
        n={u^v for u in c for v in c if B[u,v]}-c
        if not n: return sorted(c)
        c|=n
rng=np.random.default_rng(3)
def pieces(c,B):
    c=set(c); out=[]
    while c:
        t=[c.pop()]; q=list(t)
        while t:
            m=t.pop()
            for n in [n for n in c if B[m,n]]: c.discard(n); t.append(n); q.append(n)
        out.append(q)
    return out
for p,many in ((2,14),(3,6)):
    N,B,X=frame(p)
    for _ in range(many):
        k=rng.integers(3,2*p+3); st=rng.choice(np.arange(1,N),k,replace=False); c=closure(st,B)
        ps=pieces(c,B)
        if len(ps)>1: continue
        v=np.zeros(N); v[st]=rng.random(k)+.05
        # the growth law, followed far: the flow of the direction
        T=0
        for it in range(60000):
            v/=v.sum(); q=Q(v,B,X); s=q.sum(); d=q-s*v; v=v+.5*d/ (s+1e-300)*1.0
            if abs(d).max()/s<1e-9: break
        w=v[c]; print(p,"pairs, start of",k,"makes",len(c),"kinds; shares max/min in the end",round(w.max()/w.min(),4),"steps",it)
