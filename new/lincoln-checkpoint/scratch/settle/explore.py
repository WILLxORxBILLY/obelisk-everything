# One act at a time: pick two present items at random; if they are other, their sum is added. Mean motion of the counts x: dx_w = sum over ordered positive pairs u+v=w of x_u x_v.
import numpy as np, itertools, sys
rng=np.random.default_rng(1)
def sympl(k):
    N=4**k; J=np.zeros((2*k,2*k),int)
    for i in range(k): J[2*i,2*i+1]=J[2*i+1,2*i]=1
    b=np.array([[v>>i&1 for i in range(2*k)] for v in range(N)]); return N,(b@J@b.T)%2
def fam(name):
    if name[0]=='full': N,B=sympl(name[1]); S=list(range(1,N))
    if name[0]=='edges':
        d=name[1]; S=[(1<<i)|(1<<j) for i,j in itertools.combinations(range(d),2)]; N=1<<d; B=None
    idx={s:i for i,s in enumerate(S)}; n=len(S); pairs=[]
    for i,u in enumerate(S):
        for j,v in enumerate(S):
            pos=(B[u,v] if B is not None else bin(u&v).count('1')&1)
            if pos and (u^v) in idx: pairs.append((i,j,idx[u^v]))
    return n,np.array(pairs)
def T(x,P,n): return np.bincount(P[:,2],weights=x[P[:,0]]*x[P[:,1]],minlength=n)
for name in (('full',1),('full',2),('full',3),('edges',5),('edges',7),('edges',9)):
    n,P=fam(name); m=len(P)//n; worst=0; steps=[]; up=True; res=[]
    for t in range(40 if n<40 else 15):
        x=np.exp(rng.normal(size=n)*rng.choice([.5,3,8])); x/=np.linalg.norm(x); f=x@T(x,P,n)
        for s in range(60000):                              # shares under act-by-act: x -> x + h T(x,x), rescaled
            g=T(x,P,n); y=x+.2*g/np.linalg.norm(g); y/=np.linalg.norm(y); f2=y@T(y,P,n); up&=f2>=f-1e-12; f=f2; x=y
            if x.max()/x.min()<1+1e-6: break
        res.append(x.max()/x.min()); steps.append(s)
    print(name,'members',n,'pairs per meaning',m,'| all starts settle at equal shares:',max(res)<1+1e-5,'worst ratio',round(max(res),6),'| quantity never fell:',up,'| most steps',max(steps))
