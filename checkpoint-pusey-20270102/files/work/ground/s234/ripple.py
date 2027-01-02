src=open('/tmp/claude-0/s/503938981348/scratchpad/work/ground/s234/twos.py').read(); exec(src[:src.index("for nm,n,e in")])
def fit(y,w0,g0):
    t=np.arange(len(y)); p=np.array([g0,w0]); best=None
    def lin(p): 
        B=np.stack([np.exp(-p[0]*t)*np.cos(p[1]*t),np.exp(-p[0]*t)*np.sin(p[1]*t)],1); c=np.linalg.lstsq(B,y,rcond=None)[0]; return ((B@c-y)**2).sum()
    g=np.linspace(0,4*g0+.02,41); w=np.linspace(.4*w0,2.2*w0,181); E=np.array([[lin((a,b)) for b in w] for a in g]); i,j=np.unravel_index(E.argmin(),E.shape)
    for _ in range(3):
        g=np.linspace(max(0,g[i]-(g[1]-g[0])),g[i]+(g[1]-g[0]),9); w=np.linspace(w[j]-(w[1]-w[0]),w[j]+(w[1]-w[0]),9); E=np.array([[lin((a,b)) for b in w] for a in g]); i,j=np.unravel_index(E.argmin(),E.shape)
    return w[j],g[i],(E.min()/(y**2).sum())**.5
def ripple(G,V,tab,h,L,T,eps,rng):
    n=len(G); N=len(V); I=np.stack(np.meshgrid(*[np.arange(L)]*n,indexing='ij'),-1); ph=2*np.pi*(I@np.array(h))/L; pr=.5+eps*np.cos(ph); x=np.zeros((L,)*n,np.int16)
    for i in range(N): x|=(rng.random((L,)*n)<pr).astype(np.int16)<<i
    pop=np.array([bin(q).count('1') for q in range(1<<N)],np.int16); c=np.cos(ph); y=[(pop[x]*c).mean()]
    for t in range(T):
        x=tab[x]; z=np.zeros_like(x)
        for i in range(N): z|=np.roll(x&(1<<i),tuple(V[i]),tuple(range(n)))
        x=z; y.append((pop[x]*c).mean())
    k=2*np.pi/L*np.linalg.solve(np.linalg.cholesky(G/2.),np.array(h,float)); return np.array(y)/y[0],np.linalg.norm(k)
if __name__=='__main__':
    t0=time.time(); rng=np.random.default_rng(234); G,V=start(3,[(0,1),(1,2)]); C=np.linalg.cholesky(G/2.)
    s=np.arange(4096); A=[('no sign read',mutual2(G,V)[2]),('signs read',mutual(G,V)[2]),('no act',s)]
    H=[(1,0,0),(0,1,0),(0,0,1),(1,0,1),(1,0,-1),(1,1,1),(1,1,0),(1,-1,1)]
    L=72
    for nm,tab in A:
        o=[]
        for h in H[:8 if nm!='no act' else 3]:
            y,k=ripple(G,V,tab.astype(np.int16),h,L,110,.2,rng)
            if nm=='no act': o.append(np.round(y[::18],2).tolist()); continue
            w,g,e=fit(y,k*3**-.5,.5*k*k); o.append('%.3f'%(w/k))
        print(nm,o,'%.0fs'%(time.time()-t0),flush=True)
    print('1/root 3 = %.4f'%3**-.5)
