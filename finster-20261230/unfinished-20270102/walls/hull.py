import sys; lst=sys.argv[1]; sys.argv=['x']; from real import *; import itertools; from scipy.spatial import ConvexHull
T=np.load(lst); D,lam,Ev,ne=setup(T); r=np.random.default_rng(1); PM=np.array(list(itertools.permutations(range(4)))); W6=list(itertools.combinations(range(4),2))
def evec(x,y): p=x*y; e1=p.sum(-1); e2=(e1**2-(p**2).sum(-1))/2; e3=(e1**3-3*e1*(p**2).sum(-1)+2*(p**3).sum(-1))/6; return np.stack([e1,e2,e3],-1)
n=len(T); worst={}
for a in range(n):
    for b in range(a,n):
        V=evec(lam[a][None],lam[b][PM]); sc=np.ptp(V,0)+1e-9
        try: H=ConvexHull(V/sc,qhull_options='QJ1e-9')
        except Exception as ex: print('flat',a,b); continue
        A,c=H.equations[:,:3],H.equations[:,3]; m=3000; I=np.full(m,a); J=np.full(m,b); U=rnd(r,m); k=r.random(m)<.4; U[k]=rot(r,np.eye(4)[np.argsort(r.random((k.sum(),4)),1)].astype(complex),r.choice([.02,.1,.4],k.sum()))
        f=lambda U:(lambda v:((np.stack([v['t'],v['E'],v['C']],1)/sc)@A.T+c).max(1))(inv(lam,Ev,I,J,U)); g=f(U); st=np.full(m,.3)
        for it in range(60): W=rot(r,U,st); h=f(W); k=h>g; U[k]=W[k]; g[k]=h[k]; st=np.clip(np.where(k,st*1.4,st*.82),1e-5,.8)
        worst[a,b]=g.max()
w=np.array(list(worst.values())); print(lst,'pairs',len(w),'largest distance OUTSIDE the hull of the 24 permutation points (relative): max %.2e'%w.max(),' above 1e-6:',(w>1e-6).sum()); k=sorted(worst,key=lambda q:-worst[q])[:5]; print([(T[a].round(2).tolist(),T[b].round(2).tolist(),'%.1e'%worst[a,b]) for a,b in k])
