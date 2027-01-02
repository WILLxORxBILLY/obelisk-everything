"""scratch: a start whose things are the points of the net of cut cubes (each cube cut in five cells), two are other if they are next to each other. Closed, side 4, 64 points."""
import math, time, numpy as np; from collections import Counter
t0=time.time(); s=4; pts=[(x,y,z) for x in range(s) for y in range(s) for z in range(s)]; ix={p:i for i,p in enumerate(pts)}; V=len(pts); ev=lambda p:sum(p)%2==0
def nb(p):
    o=[]
    for d in [(a,b,c) for a in (-1,0,1) for b in (-1,0,1) for c in (-1,0,1)]:
        k=sum(map(abs,d)); 
        if k==1 or (k==2 and ev(p)): o.append(tuple((u+v)%s for u,v in zip(p,d)))
    return sorted(set(o))
N=[[ix[q] for q in nb(p)] for p in pts]; adj=[sum(1<<q for q in n) for n in N]; assert all((adj[q]>>p)&1 for p in range(V) for q in N[p]); print('neighbours: even points',len(N[0]),', odd',len(N[ix[(0,0,1)]]))
ring=lambda p,q:[c for c in N[p] if c in N[q]]; e=ring(0,ix[(0,0,1)]); f=ring(0,ix[(1,1,0)]); print('places round a link along an edge',len(e),', across a face',len(f),'; each next to just two of the others:',all(sum(d in N[c] for d in r)==2 for r in (e,f) for c in r)); r2=ring(0,ix[(0,1,0)]); print('two edge links at one point: places shared by their rings',len(set(e)&set(r2)),'of 4')
U=lambda m:np.array([m],dtype=np.uint64)
def act(C,D,same):
    """things [u, v] and [v, u] with u from C and v from D, by meaning"""
    kc=np.array(list(C),dtype=np.uint64); wc=np.array(list(C.values()),float); kd=np.array(list(D),dtype=np.uint64); wd=np.array(list(D.values()),float); Ad=np.zeros(len(kd),dtype=np.uint64)
    for p in range(V): Ad^=np.where((kd>>np.uint64(p))&np.uint64(1),np.uint64(adj[p]),np.uint64(0))
    out=Counter(); tot=0.
    for k,w in zip(kc,wc):
        o=(np.bitwise_count(Ad&k)&1).astype(bool); tot+=w*wd[o].sum(); 
        if same is None: continue
        m=k^kd[o]; 
        for a,b in zip(m.tolist(),(w*wd[o]*same).tolist()): out[a]+=b
    return out,tot
D0=Counter({1<<p:1 for p in range(V)}); D1,_=act(D0,D0,1); a,_=act(D1,D1,1); b,_=act(D1,D0,2); D2=a+b
print('things of depth 1, 2 for each point',sum(D1.values())/V,sum(D2.values())/V,'; meanings at depth 2',len(D2),round(time.time()-t0,1))
single=[D2.get(1<<p,0) for p in (0,ix[(0,0,1)])]; print('things of depth 2 that mean one point: even point',single[0],', odd point',single[1])
_,x=act(D2,D2,None); _,y=act(D2,D1,None); _,z=act(D2,D0,None); N3=x+2*y+2*z; print('things of depth 3 for each point %.4g'%(N3/V),round(time.time()-t0,1))
T=[1+single[0],1+single[1]]
for name,r in (('edge',e),('face',f)):
    t=math.prod(T[0] if ev(pts[c]) else T[1] for c in r); print(name,'link: rings of things round it, all links of depth 3 held with one twin half the time: %.3g'%(t*.5**len(r)),'; number of rings for 64 points by depth:',[(n,float('%.2g'%(t*(2*(1-math.exp(-X))*math.exp(-X))**len(r)))) for n in range(18,34) for X in [2.**(n-3)/N3]])
