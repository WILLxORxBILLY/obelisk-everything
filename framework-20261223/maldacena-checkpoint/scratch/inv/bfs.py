"""Labels on m pairs = 2m bits. n-tuples of labels under shared turns. Orbits vs (comparison table, sum relations); worst number of turns needed."""
import numpy as np,itertools,sys,time
m,n=int(sys.argv[1]),int(sys.argv[2]); D=1<<(2*m); mask=(1<<m)-1
par=np.array([bin(i).count("1")&1 for i in range(D)]); lab=np.arange(D)
Bt=np.array([[par[((a&mask)&(b>>m))^((a>>m)&(b&mask))] for b in range(D)] for a in range(D)])
Tn=np.array([lab^(Bt[:,a]*a) for a in range(1,D)])           # Tn[a-1][x]
N=D**n; idx=np.arange(N); dig=[(idx//D**i)%D for i in range(n)]
key=np.zeros(N,np.int64)
for i in range(n):
    for j in range(i): key=key*2+Bt[dig[i],dig[j]]
for c in range(1,1<<n):
    s=np.zeros(N,np.int64)
    for i in range(n):
        if c>>i&1: s^=dig[i]
    key=key*2+(s==0)
_,cls=np.unique(key,return_inverse=True); k=cls.max()+1
orb=-np.ones(N,int); worst=0; no=0; t=time.time(); mism=0; wc=None
for c in range(k):
    mem=np.nonzero(cls==c)[0]; s=mem[0]; dist=-np.ones(N,np.int16); dist[s]=0; fr=np.array([s]); d=0
    while len(fr):
        d+=1; new=np.zeros(N,bool)
        for a in range(D-1):
            y=np.zeros(len(fr),np.int64)
            for i in range(n): y+=Tn[a][dig[i][fr]]*D**i
            new[y]=True
        fr=np.nonzero(new&(dist<0))[0]; dist[fr]=d
    r=np.nonzero(dist>=0)[0]; mism+= not np.array_equal(r,mem); w=dist[r].max()
    if w>worst: worst=w
print(f"pairs {m}, items {n}: tuples {N}, classes by table+sums {k}, classes that are not one orbit: {mism}, most turns ever needed: {worst}, {time.time()-t:.0f}s",flush=True)
