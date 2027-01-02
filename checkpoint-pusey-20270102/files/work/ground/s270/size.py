import numpy as np, math
h=3**.5/2; C=np.array([(1,0),(.5,h),(-.5,h),(-1,0),(-.5,-h),(.5,-h)]); W=np.array([(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)])
rng=np.random.default_rng(3)
def bridges(m,K,n):     # n rows of m ways with sum K, all alike likely (by tables of counts)
    from functools import lru_cache
    @lru_cache(None)
    def num(k,a,b): 
        if k==0: return int(a==0 and b==0)
        if a*a-a*b+b*b>k*k: return 0
        return sum(num(k-1,a-int(w[0]),b-int(w[1])) for w in W)
    R=np.zeros((n,m),int)
    for r in range(n):
        a,b=K
        for k in range(m,0,-1):
            p=np.array([num(k-1,a-int(w[0]),b-int(w[1])) for w in W],float); i=rng.choice(6,p=p/p.sum()); R[r,m-k]=i; a-=int(W[i][0]); b-=int(W[i][1])
    return R
def size(m,K,n=1500):
    A=C[bridges(m,(-K[0],-K[1]),n)]; B=C[bridges(m,K,n)]; e=np.array(K,float)@np.array([(1,0),(-.5,h)]); l=np.linalg.norm(e); e=e/l if l else np.array([1.,0]); f=np.array([-e[1],e[0]])
    al=ac=0; T=2*m
    # places of the beads at beat t: right movers and left movers as walks. bead i at time t: A up to (i-t)/2, B up to (i+t)/2
    wa=np.concatenate([np.zeros((n,1,2)),np.cumsum(A,1)],1); wb=np.concatenate([np.zeros((n,1,2)),np.cumsum(B,1)],1); KA=wa[:,-1:]; KB=wb[:,-1:]
    def at(w,Kk,a): q,r=divmod(a,m); return w[:,r]+q*Kk[:,0]
    for t in range(T):
        X=np.stack([at(wa,KA,(i-t)//2)+at(wb,KB,(i+t)//2) for i in range(t%2,t%2+2*m,2)],1); X=X-X.mean(1,keepdims=True); al+=((X@e)**2).mean()/T; ac+=((X@f)**2).mean()/T
    return al**.5,ac**.5
for fam in (((8,(0,0)),(10,(6,0)),(16,(16,8))),((12,(0,0)),(15,(9,0)),(13,(5,0)),(20,(16,0)))):
    base=None
    for m,K in fam:
        P=2*(K[0]**2-K[0]*K[1]+K[1]**2)**.5; N=2*m; v=P/N; a,b=size(m,K,600)
        base=base or (a,b); print('links %d speed %.3f weight at rest %.2f: size along %.3f, across %.3f; beside the one at rest %.3f and %.3f; root(1-v^2) %.3f'%(N,v,(N*N-P*P)**.5,a,b,a/base[0],b/base[1],math.sqrt(1-v*v)))
