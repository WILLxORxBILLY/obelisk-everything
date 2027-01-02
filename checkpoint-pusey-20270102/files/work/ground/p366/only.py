"""scratch: which laws for lengths are there on an endless flat net in d directions, if (1) the law at a link reads only links in a cell with it, (2) it is the same at each place, (3) a answers to b as b to a, (4) no move of points is noticed? Count them."""
import itertools, math, sys, numpy as np
def count(d,M,sym=True):
    V=[v for v in itertools.product((0,1),repeat=d) if any(v)]; E={v:i for i,v in enumerate(V)}; M=np.array(M,float); u=np.array([np.array(v)@M for v in V]); u/=np.linalg.norm(u,axis=1)[:,None]; pairs=set()
    for p in itertools.permutations(range(d)):
        v=[(0,)*d]
        for k in p: w=list(v[-1]); w[k]+=1; v.append(tuple(w))
        e=[(E[tuple(np.subtract(v[j],v[i]))],v[i]) for i,j in itertools.combinations(range(d+1),2)]
        for (a,x),(b,y) in itertools.product(e,e): pairs.add((a,b,tuple(int(z) for z in np.subtract(y,x))))
    no={}
    for a,b,o in sorted(pairs):
        t=(b,a,tuple(-x for x in o)); c=min((a,b,o),t) if sym else (a,b,o); no.setdefault(c,len(no))
    idx=lambda a,b,o:no[min((a,b,o),(b,a,tuple(-x for x in o)))] if sym else no[a,b,o]
    rows={}
    for a,b,o in pairs:
        j=idx(a,b,o)
        for p,s in ((tuple(int(x) for x in np.add(o,V[b])),1.),(o,-1.)):
            for i in range(d): r=rows.setdefault((a,p,i),{}); r[j]=r.get(j,0.)+s*u[b][i]
    R=np.zeros((len(rows),len(no)))
    for r,q in enumerate(rows.values()):
        for j,x in q.items(): R[r,j]=x
    s=np.linalg.svd(R,compute_uv=False); s=np.concatenate([s,np.zeros(max(0,len(no)-len(s)))]); return len(no),int((s<1e-9*s[0]).sum()),[float('%.1e'%x) for x in np.sort(s)[:4]],R,no,idx
if __name__=='__main__':
    rng=np.random.default_rng(366)
    for d in (2,3,4):
        for name,M in (('square',np.eye(d)),('skewed',np.eye(d)+rng.uniform(-.15,.15,(d,d))),('skewed',np.eye(d)+rng.uniform(-.15,.15,(d,d)))):
            for sym in (True,False):
                n,k,s,*_=count(d,M,sym); print(d,'directions,',name,', alike both ways' if sym else ', not asked to be alike','; numbers to choose',n,'; laws left',k,'; smallest singular values',s)
