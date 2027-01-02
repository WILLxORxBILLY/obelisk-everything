import sys, math, time; sys.dont_write_bytecode=True; sys.path.insert(0,'/tmp/claude-0/s/503938981348/scratchpad/work/ground/p358')
import numpy as np; from net import net, cubes5; from collections import defaultdict
t0=time.time(); s=4; T=cubes5(s); V,R,ell,gap,M,D=net(T,s); E=len(R); w=lambda p:tuple(int(x)%s for x in p); key={}
for e,(a,b,v) in enumerate(R): d=tuple(int(round(x)) for x in v); key[a,b,d]=e; key[b,a,tuple(-x for x in d)]=e
ring=[set() for _ in range(E)]
for t in T:
    L=lambda i,j:key[V[w(t[i])],V[w(t[j])],tuple(int(x) for x in np.subtract(t[j],t[i]))]
    for i in range(4):
        for j in range(i+1,4): k,l=[x for x in range(4) if x not in (i,j)]; ring[L(i,j)]^={L(k,l)}
kinds=sorted({frozenset(r) for r in ring},key=sorted); no={r:i for i,r in enumerate(kinds)}; of=np.array([no[frozenset(r)] for r in ring]); print('links',E,'rings',len(kinds),'lengths',sorted({(round(ell[e],2),len(ring[e])) for e in range(E)}))
Q=np.zeros((E,len(kinds))); Q[np.arange(E),of]=1                       # gap at a link = count of its ring
mult=Q.sum(0); u,sv,_=np.linalg.svd(M); L=u[:,sv>1e-6*sv[0]]; away=lambda g:float(np.linalg.norm(g-L@(L.T@g))/np.linalg.norm(g))
rng=np.random.default_rng(358); N=200; idx=np.array([sorted(r)+[E]*(6-len(r)) for r in kinds])
h=np.zeros(E); near=[e for e,(a,b,_) in enumerate(R) if a==0 or b==0]; h[near]=rng.normal(size=len(near)); c=M@h          # balanced: the gaps that some change of lengths near one place would make
assert np.allclose(Q@((Q.T@c)/mult),c); cr=(Q.T@c)/mult; one=np.zeros(len(kinds)); one[of[near[0]]]=1.
acc={'balanced':[0.,np.zeros(len(kinds)),cr],'one link':[0.,np.zeros(len(kinds)),one]}; draws=0
for _ in range(60):
    y=np.zeros((500,len(kinds)),np.int32)
    for k in range(N): x=np.ones((500,E+1),np.int8); x[:,:E]=rng.integers(0,2,(500,E),dtype=np.int8)*2-1; y+=np.prod(x[:,idx],2)
    draws+=500
    for a in acc.values(): t=y@a[2]; a[0]+=float((t*t).sum()); a[1]+=(y*t[:,None]).sum(0)
for name,(tt,yt,p) in acc.items():
    m=Q@(yt/tt*np.dot(p,p)); q=Q@p; print(name,'news: mean gaps for one unit of news, against the pattern of the news: error',round(float(np.linalg.norm(m-q)/np.linalg.norm(q)),3),'; chance alone gives',round(math.sqrt(len(kinds)/draws),3),'; part of the mean that comes from no lengths',round(away(m),3),'; of the pattern itself',round(away(q),3),'; largest mean gap where no news speaks, over the largest',round(float(abs(m[abs(q)<1e-9]).max()/abs(m).max()),3))
print(draws,'draws',N,'pieces',round(time.time()-t0,1))
