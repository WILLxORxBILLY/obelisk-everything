import sys; sys.argv=['x']
src=open('twos.py').read(); exec(src[:src.index("for nm,n,e in")])
import time
G,V=start(3,[(0,1),(1,2)]); on,s,out,*_=mutual2(G,V)
for k in (.03,.01): print('k',k,waves(G,V,out,on,.5,[(1,0,0),(0,1,0),(0,0,1),(1,1,1),(1,2,3),(3,-1,2)],k)[0])
C=np.linalg.cholesky(G/2.); W=V@C
def unit(a): a=np.array(a,float); return a/np.linalg.norm(a,axis=-1,keepdims=True)
link=unit(W)
# the other two kinds of axis of the twelve ways: where four of them meet square, and where three meet in a triangle
four=[]; tri=[]
for a,b in itertools.combinations(range(12),2):
    c=link[a]@link[b]
    if abs(c)<1e-9: four.append(tuple(np.round(unit(W[a]+W[b]),6)))
for a,b,c in itertools.combinations(range(12),3):
    if all(abs(link[i]@link[j]-.5)<1e-9 for i,j in ((a,b),(b,c),(a,c))): tri.append(tuple(np.round(unit(W[a]+W[b]+W[c]),6)))
four=np.array(sorted(set(four))); tri=np.array(sorted(set(tri))); print(len(link),len(four),len(tri))
def crowd(act,times,L,rounds,R,seed=234):
    rng=np.random.default_rng(seed); T=max(times); c=np.arange(L)-L//2; I=np.stack(np.meshgrid(c,c,c,indexing='ij'),-1); X=I@C; r=np.sqrt((X**2).sum(-1)); u=X/np.maximum(r,1e-9)[...,None]; acc={t:np.zeros((L,)*3) for t in times}
    pop=np.array([bin(x).count('1') for x in range(4096)],np.int16); tab=(out if act else s).astype(np.int16)
    for _ in range(rounds):
        x=rng.integers(0,4096,(L,)*3,dtype=np.int16); x[r<=R]=4095
        for t in range(1,T+1):
            x=tab[x]; y=np.zeros_like(x)
            for i in range(12): y|=np.roll(x&(1<<i),tuple(V[i]),(0,1,2))
            x=y
            if t in acc: acc[t]+=(pop[x]-6.)/rounds
    for t,a in acc.items():
        o=[]
        for nm,ax in (('along a way',link),('square',four),('triangle',tri)):
            sel=(u@ax.T).max(-1)>np.cos(np.radians(12)); pr=np.array([a[sel&(r>=d)&(r<d+3)].mean() for d in np.arange(8,t*1.0,1)]); i=int(pr.argmax()); o.append('%s: %.3f at %.1f'%(nm,pr[i],9.5+i))
        print('act' if act else 'no act','beat',t,'; '.join(o),'| middle %.3f | t/root 3 = %.1f'%(a[r<=R].mean(),t/3**.5),flush=True)
t0=time.time(); crowd(True,(25,45),100,16,5); print(time.time()-t0); crowd(False,(25,45),100,4,5); print(time.time()-t0)
