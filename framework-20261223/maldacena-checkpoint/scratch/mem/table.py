import numpy as np, itertools
exec(open('<scratch>/prod/star.py').read().split("rng=np.random")[0].replace("from scipy.optimize import minimize",""))
g=np.random.default_rng(0); seen={}
for p in (1,2,3,4):
    N,B=frame(p)[:2]
    for _ in range({1:5,2:150,3:300,4:60}[p]):
        c=closure(g.choice(np.arange(1,N),g.integers(2,min(2*p+3,N)),replace=False),B)
        if len(c)<3 or not joined(c,B): continue
        A=B[np.ix_(c,c)]; d=int(A[0].sum()); e=np.round(np.linalg.eigvalsh(A.astype(float)),6); th=e[e<d-1e-6].max()
        seen[(len(c),d,round(float(th),3))]=round(2*th/d,4)
for k in sorted(seen): print("kinds",k[0],"others of each",k[1],"next root",k[2],"memory exponent 2θ/d =",seen[k])
def row(k,runs,marks,seed=1):
    """start: k items in a row, each other to the next = pairs of k+1 points; follow f = (things that touch point 0) - mean"""
    n=k+1; P=list(itertools.combinations(range(n),2)); ix={e:i for i,e in enumerate(P)}; T=[(ix[(a,b)],ix[(b,c)],ix[(a,c)]) for a,b,c in itertools.combinations(range(n),3)]
    L=np.array(T); M=np.concatenate([L[:,[1,2,0]],L[:,[2,0,1]],L]); I=np.zeros((len(M),len(P))); I[np.arange(len(M)),M[:,2]]=1
    s=np.zeros(len(P)); s[[ix[(i,i+1)] for i in range(k)]]=1; s[:]=1; X=np.tile(s,(runs,1)); g=np.random.default_rng(seed); t=0; out=[]
    F=np.array([[1. if i in e else 0. for e in P] for i in range(n)]); F=F-F.mean(1,keepdims=True)
    while marks:
        r=2*(X[:,M[:,0]]*X[:,M[:,1]])@I-(X-s); lot=1 if t<1500 else int(.004*(t+s.sum()))+1
        X=X+(np.eye(len(P))[(g.random(runs)[:,None]*r.sum(1,keepdims=True)>=r.cumsum(1)).sum(1).clip(max=len(P)-1)] if lot==1 else np.array([g.multinomial(lot,q/q.sum()) for q in r])); t+=lot
        if t>=marks[0]: out.append((marks.pop(0),((X@F.T)**2).mean()))
    return out
for k in (3,4,5,6,8,10):
    o=row(k,400,[10**3,10**5,10**7,10**9]); N=k+1; e=max((N-4)/(N-2),0)
    print("row of",k,"exponent",round(e,3),"mean square / acts:",[f"{v/t:.3g}" for t,v in o],"/ acts^(2e):",[f"{v/t**(2*e):.3g}" for t,v in o],"/(acts log acts):",[f"{v/t/np.log(t):.3g}" for t,v in o],flush=True)
