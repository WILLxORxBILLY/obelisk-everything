import random, sys, itertools, math
from multiprocessing import Pool
sys.setrecursionlimit(10000)
om=lambda a,b:((a&1)*(b>>1&1)^(a>>1&1)*(b&1)^(a>>2&1)*(b>>3&1)^(a>>3&1)*(b>>2&1))
P=[[(u,u^m) for u in range(1,16) if u!=m and om(u,u^m)] for m in range(16)]
def counts(D):
    C=[[1 if m in (1,2,4,8) else 0 for m in range(16)]]; new=[C[0][:]]
    for d in range(1,D+1):
        a=C[-1]; b=C[-2] if d>1 else [0]*16; n=[sum(a[u]*a[v]-b[u]*b[v] for u,v in P[m]) for m in range(16)]; new.append(n); C.append([x+y for x,y in zip(a,n)])
    return C,new
def run(a):
    D,seed,draws=a; C,new=counts(D); r=random.Random(seed); pick=lambda w:(lambda t:next(i for i,x in enumerate(itertools.accumulate(w)) if t<x))(r.randrange(sum(w)))
    rows={}
    for _ in range(draws):
        store={}; nxt={}; dep={}
        def make(d,m):
            if d==0: k=store.setdefault((m,),len(store)); dep[k]=0; return k
            # (u of depth d-1, v of depth <= d-1) or (u less, v of depth d-1)
            L=P[m]; w=[]; A=C[d-1]; N=new[d-1]; B=C[d-2] if d>1 else [0]*16
            for u,v in L: w+= [N[u]*A[v],B[u]*N[v]]
            i=pick(w); u,v=L[i//2]
            def less(top,m):   # uniform among depth <= top
                e=pick([new[j][m] for j in range(top+1)]); return make(e,m)
            if i%2==0: x=make(d-1,u); y=less(d-1,v)
            else: x=less(d-2,u); y=make(d-1,v)
            k=store.setdefault((x,y),len(store)); dep[k]=d; nxt.setdefault(x,set()).add(k); nxt.setdefault(y,set()); return k
        make(D,pick(new[D]))
        for k,d in dep.items():
            if d<D: t=rows.setdefault(d,[0,0,0]); n=len(nxt.get(k,())); t[0]+=1; t[1]+=n>=1; t[2]+=n>=2
    return D,rows
if __name__=='__main__':
    with Pool(4) as p:
        for D,rows in p.imap(run,[(8,1,200),(11,2,60),(14,3,12),(16,4,4)]): print('depth',D,{d:(t[0],t[1],t[2]) for d,t in sorted(rows.items())})
