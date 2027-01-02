# how fast can the degree grow, when every act counts? x in F2^N (all vectors), usual form; a thing is a function x -> F2^N.
import numpy as np, itertools, sys, random
N=int(sys.argv[1]); K=int(sys.argv[2]); BEAM=int(sys.argv[3]); NF=int(sys.argv[4]); seed=int(sys.argv[5])
rng=np.random.default_rng(seed)
X=np.array([[(v>>j)&1 for j in range(N)] for v in range(1<<N)],np.uint8)   # inputs
J=np.zeros((N,N),np.uint8)
for i in range(N//2): J[2*i,2*i+1]=J[2*i+1,2*i]=1
def B(s,t): return ((s@J)*t).sum(1)%2            # per input
def turn(s,t): b=B(s,t); return (t+b[:,None]*s)%2
def anf_deg(f):
    a=f.astype(np.uint8).copy(); n=N
    for i in range(n):
        step=1<<i; a=a.reshape(-1,2*step); a[:,step:]^=a[:,:step]; a=a.reshape(-1)
    idx=np.nonzero(a)[0]
    return max((bin(i).count('1') for i in idx),default=-1)
def vdeg(s): return max(anf_deg(s[:,j]) for j in range(N))
fixed=[np.tile(np.array([(v>>j)&1 for j in range(N)],np.uint8),(1<<N,1)) for v in rng.choice(np.arange(1,1<<N),NF,replace=False)]
xs=X.copy()
def best_read(things):
    pool=things+fixed; best=0
    for a,b in itertools.combinations(range(len(pool)),2):
        if a>=len(things) and b>=len(things): continue
        best=max(best,anf_deg(B(pool[a],pool[b])))
    return best
beam=[[xs]]; hist=[]
for k in range(1,K+1):
    cand=[]
    for st in beam:
        pool=st+fixed
        for a in range(len(pool)):
            for b in range(len(pool)):
                if a==b or (a>=len(st) and b>=len(st)): continue
                t=turn(pool[a],pool[b])
                if any((t==q).all() for q in pool): continue
                ns=st+[t]; cand.append((vdeg(t)+0.01*sum(vdeg(q) for q in st),ns))
    cand.sort(key=lambda c:-c[0]); beam=[c[1] for c in cand[:BEAM]]
    r=max(best_read(st) for st in beam[:max(1,BEAM//2)])
    print(f"N={N}: {k} turns: highest thing degree {max(vdeg(q) for q in beam[0])}; best single comparing degree {r} (acts {k+1})",flush=True)
