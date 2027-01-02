"""N cells.  Each step: a meeting of two cells drawn blindly (one of the 720 shuffles of two cells), or a reading of one cell (one of its three ways).  r readings for each meeting.
S = all that is sure.  Measured at the end: the finest split of the cells into groups that share nothing (block sizes), and what a random half shares with the other half."""
import numpy as np,sys,time
from concurrent.futures import ProcessPoolExecutor
def tables():
    om=lambda a,b:(((a&1)*(b>>1&1)+(a>>1&1)*(b&1))+((a>>2&1)*(b>>3&1)+(a>>3&1)*(b>>2&1)))&1
    gens=[tuple(x^a if om(a,x) else x for x in range(16)) for a in range(1,16)]; G={tuple(range(16))}; new=list(G)
    while new:
        g=new.pop()
        for k in gens:
            n=tuple(k[y] for y in g)
            if n not in G: G.add(n); new.append(n)
    return np.array(sorted(G),dtype=np.uint8)
TB=tables(); assert len(TB)==720; W=np.array([[((a&1)*(b>>1)+(a>>1)*(b&1))&1 for b in range(4)] for a in range(4)],dtype=bool)
def rank(M):
    rows=[int(''.join('1' if y&t else '0' for y in x for t in (1,2)),2) for x in M]; r=0; piv=[]
    for v in rows:
        for p in piv: v=min(v,v^p)
        if v: piv.append(v); r+=1
    return r
def blocks(S,N):
    B=np.concatenate([(S&1),(S>>1)],1).astype(np.uint8); r=0
    for c in range(2*N):
        h=np.nonzero(B[r:,c])[0]
        if len(h)==0: continue
        p=h[0]+r; B[[r,p]]=B[[p,r]]; o=B[:,c].astype(bool).copy(); o[r]=False; B[o]^=B[r]; r+=1
        if r==N: break
    par=list(range(N))
    def f(x):
        while par[x]!=x: par[x]=par[par[x]]; x=par[x]
        return x
    for row in B:
        c=np.unique(np.nonzero(row)[0]%N)
        for a in c[1:]: par[f(a)]=f(c[0])
    return np.bincount([f(i) for i in range(N)],minlength=N)
def run(a):
    N,r,seed=a; g=np.random.default_rng(seed); S=np.diag(np.ones(N,dtype=np.uint8)); pm=1/(1+r); n=int(12*N*(1+r)); out=[]
    for step in range(1,n+1):
        if g.random()<pm:
            i,j=g.choice(N,2,replace=False); v=TB[g.integers(720)][S[:,i]|S[:,j]<<2]; S[:,i]=v&3; S[:,j]=v>>2
        else:
            i=g.integers(N); a=g.integers(1,4); o=W[a][S[:,i]]; h=np.nonzero(o)[0]
            if len(h): p=h[0]; o[p]=False; S[o]^=S[p]; S[p]=0; S[p,i]=a
        if step>n//2 and step%(n//8)==0:
            b=blocks(S,N); H=g.permutation(N)[:N//2]; out.append((b.max()/N,(b*b).sum()/N,(rank(S[:,H])-N//2)/(N//2)))
    return N,r,np.mean(out,0)
if __name__=='__main__':
    t=time.time(); Ns=(32,64,128,256); R=[float(x) for x in sys.argv[1].split(',')]; K=int(sys.argv[2]); J=[(N,r,1000*k+N) for N in Ns for r in R for k in range(K)]; D={}
    with ProcessPoolExecutor(2) as ex:
        for N,r,o in ex.map(run,J,chunksize=2): D.setdefault((N,r),[]).append(o)
    print('readings per meeting | group of a typical cell (cells), N = 32, 64, 128, 256 | shared by two halves, per cell of a half')
    for r in R: print('%5.2f | '%r,'  '.join('%6.1f'%np.mean([x[1] for x in D[N,r]]) for N in Ns),' | ','  '.join('%.3f'%np.mean([x[2] for x in D[N,r]]) for N in Ns))
    print('%.0f s'%(time.time()-t))
