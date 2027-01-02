"""rings in pasts: the graph whose points are things and whose links are the pairs joined by an act. Number of independent rings = links - points + pieces."""
import sys, math; sys.dont_write_bytecode=True
import numpy as np, LineScan as Q, BehindScan as H
nm,J,st,B,X,K,ix,A,T,I,start=H.setup(Q.STARTS[1])
def look(mk):
    """mk: thing -> its two makers (made things of one past). twins held both, links, independent rings, rings left if only links with one twin count"""
    d={}
    for t,(a,b) in mk.items(): d.setdefault(frozenset((a,b)),[]).append(t)
    def rings(L):
        par={}
        def f(x):
            while par.setdefault(x,x)!=x: par[x]=par[par[x]]; x=par[x]
            return x
        r=0
        for e in L:
            a,b=map(f,tuple(e))
            if a==b: r+=1
            else: par[a]=b
        return r
    one=[e for e,v in d.items() if len(v)==1]; return len(mk),2*(len(d)-len(one)),rings(d),rings(one)
# exact, rounds 1 to 3
mean=list(st); mk=[None]*5; ends=[0,5]
for r in range(1,4):
    n=len(mean); o=ends[-2]
    for i in range(n):
        for j in range(n):
            if (i>=o or j>=o) and B[mean[i]][mean[j]]: mean.append(mean[i]^mean[j]); mk.append((i,j))
    ends.append(len(mean))
def parts(t):
    s={}; q=[t]
    while q:
        u=q.pop()
        if mk[u] is None or u in s: continue
        s[u]=mk[u]; q+=mk[u]
    return s
for r in range(1,4):
    L=[look(parts(t)) for t in range(ends[r],ends[r+1])]; print('round',r,'things',len(L),'; with both twins of something',sum(x[1]>0 for x in L),'; with a ring',sum(x[2]>0 for x in L),'; with a ring of single twins',sum(x[3]>0 for x in L),'; most rings',max(x[2] for x in L))
# by lot: depth n, both makers from the round before; things of depth up to 3 are the listed ones, deeper ones are numbered
P,ln=H.depths(start,T,40); W={k:H.split(P[k],A,I,K) for k in range(41)}; rng=np.random.default_rng(323); lists={(d,m):[t for t in range(ends[d],ends[d+1]) if ix[mean[t]]==m] for d in range(4) for m in range(K)}
pairs=[(a,b) for a in range(K) for b in range(K) if A[a][b]]
def lot(n):
    made={}; memo={}
    def thing(d,m):
        if d<=3:
            t=lists[(d,m)][rng.integers(len(lists[(d,m)]))]; made.update(parts(t)); return t
        N=math.exp(min(ln[d],600))*P[d][m]; t=(d,m,int(rng.random()*min(N,1e15)))
        if t in made: return t
        made[t]=None; w=np.array([P[d-1][a]*P[d-1][I[m][a]] if A[m][a] else 0. for a in range(K)]); a=rng.choice(K,p=w/w.sum()); u=thing(d-1,a); v=thing(d-1,I[m][a]); made[t]=(u,v); return t
    thing(n,rng.choice(K,p=P[n])); dp={}
    return look(made),made
for n in (4,5,6,8,10,12,14):
    L=[lot(n)[0] for _ in range(40 if n<12 else 8)]; a=np.array(L,float); print('depth',n,'; made things behind',round(a[:,0].mean(),1),'; part with both twins there',round(float((a[:,1]/a[:,0]).mean()),3),'; rings for each made thing',round(float((a[:,2]/a[:,0]).mean()),3),'; rings of single twins for each',round(float((a[:,3]/a[:,0]).mean()),3))
