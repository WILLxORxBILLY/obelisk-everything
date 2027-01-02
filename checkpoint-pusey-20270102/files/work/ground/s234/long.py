src=open('/tmp/claude-0/s/503938981348/scratchpad/work/ground/s234/ripple.py').read(); exec(src[:src.index("if __name__=='__main__':")])
def frame(h):
    """whole-number change of the three counts, its own way back in whole numbers, whose first row is h"""
    n=len(h)
    for a in itertools.product((0,1,-1),repeat=n*(n-1)):
        M=np.array([h]+[a[n*i:n*i+n] for i in range(n-1)])
        if abs(round(np.linalg.det(M)))==1: return M
def ripple1(G,V,tab,h,box,T,eps,rng):
    n=len(G); N=len(V); M=frame(h); Q=V@M.T; ph=2*np.pi*np.arange(box[0])/box[0]; cs=np.cos(ph).reshape((-1,)+(1,)*(n-1)); pr=.5+eps*cs; x=np.zeros(box,np.int16)
    for i in range(N): x|=(rng.random(box)<pr).astype(np.int16)<<i
    pop=np.array([bin(q).count('1') for q in range(1<<N)],np.int16); y=[(pop[x]*cs).mean()]
    for t in range(T):
        x=tab[x]; z=np.zeros_like(x)
        for i in range(N): z|=np.roll(x&(1<<i),tuple(Q[i]),tuple(range(n)))
        x=z; y.append((pop[x]*cs).mean())
    return np.array(y)/y[0],np.linalg.norm(2*np.pi/box[0]*np.linalg.solve(np.linalg.cholesky(G/2.),np.array(h,float)))
if __name__=='__main__':
    t0=time.time(); rng=np.random.default_rng(234); G,V=start(3,[(0,1),(1,2)]); on=mutual2(G,V)[0]
    for nm,f in (('no sign read',mutual2),('signs read',mutual)):
        out=f(G,V)[2]; o=[]; l=[]
        for h in ((1,0,0),(0,1,0),(1,0,1),(1,0,-1),(1,1,1),(1,-1,1)):
            y,k=ripple1(G,V,out.astype(np.int16),h,(256,28,28),420,.2,rng); w,g,e=fit(y,k*3**-.5,.5*k*k); o.append('%.4f'%(w/k)); d=np.linalg.solve(np.linalg.cholesky(G/2.),np.array(h,float)); l.append(waves(G,V,out,on,.5,[d],k)[0][0][:6])
        print(nm,'crowd',o,'in the mean',l,'%.0fs'%(time.time()-t0),flush=True)
