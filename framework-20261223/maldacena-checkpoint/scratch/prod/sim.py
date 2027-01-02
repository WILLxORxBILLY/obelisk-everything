import numpy as np, time
exec(open('<scratch>/prod/star.py').read().split("rng=np.random")[0].replace("from scipy.optimize import minimize",""))
def runs(st,p,many,acts,seed):
    N,B,X=frame(p); c=closure([m for m,_ in st],B); assert joined(c,B); ix={m:i for i,m in enumerate(c)}; n=len(c)
    L=np.array([(ix[a],ix[b],ix[a^b]) for a in c for b in c if a<b and B[a,b] and b<(a^b)]); s=np.zeros(n)
    for m,k in st: s[ix[m]]+=k
    k=np.tile(s,(many,1)); g=np.random.default_rng(seed); out=[]
    I=np.zeros((3*len(L),n)); P=np.concatenate([L[:,[1,2,0]],L[:,[2,0,1]],L[:,[0,1,2]]])   # makers, made
    I[np.arange(len(P)),P[:,2]]=1
    for t in range(1,acts+1):
        r=2*(k[:,P[:,0]]*k[:,P[:,1]])@I-(k-s); q=r.cumsum(1); w=(g.random(many)[:,None]*q[:,-1:]>=q).sum(1); k[np.arange(many),w]+=1
        if t in (100,1000,acts): v=k/k.sum(1,keepdims=True); out.append((t,round(float(np.median(v.min(1)*n)),3),round(float(v.min()*n),3),round(float(v.max()*n),3)))
    return n,out
for st,p in (([(1,1),(2,1),(5,1),(8,1)],2),([(1,200),(2,200),(3,200),(5,1),(8,1)],2),([(1,300),(5,1),(2,1)],2),([(1,1),(2,1),(5,1),(10,1),(8,1)],2),([(1,100),(2,100),(5,100),(4*5+1,1),(4*2+8+1,1)],3)):
    t=time.time(); n,o=runs(st,p,60,20000,1); print("start",st,"kinds",n,"(acts, middle run's least share, least of all, most of all; 1 = even)",o,round(time.time()-t,1),"s",flush=True)
