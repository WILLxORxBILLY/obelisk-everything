from lift import *
from math import isqrt
def allrows():
    r=P.reshape(120,-1)
    rows=[];ids=[];meta=[];dens=[]
    for x in X:
        w,k=orbit(x,20);u,l=orbit(x,21,par=1)
        assert [(f,q)for a,f,q in w]==[(f,q)for a,f,q in u]
        m=np.array([a.ravel() for a,z,p in w])
        b=np.array([a.ravel() for a,z,p in u])
        a=b@r.T
        b=168*768*b-((168*a-a.sum(axis=1,keepdims=True))@r)
        assert not (b@r.T).any() and not (b@d.T).any()
        b=b//np.gcd.reduce(b.ravel())
        m=m//np.gcd.reduce(m.ravel())
        assert max(abs(b).max(),abs(m).max()) < 1000000
        assert (b.reshape(-1,35,35)==b.reshape(-1,35,35).transpose(0,2,1)).all()
        for mat,par in [(m,-1),(b,1)]:
            a0=mat.reshape(-1,35,35)
            assert (a0==par*a0.transpose(0,2,1)).all()
            index={(v.tobytes(),y)for v,(a,y,p) in zip(a0,w)}
            for v,(a,y,p)in zip(a0,w):
                if h[x]+len(p)>=6:continue
                for j,g in gates.items():
                    target=exact(g@v@g,64)
                    assert (target.tobytes(),turn(j,y))in index
        # verify paired closure too
        a0=b.reshape(-1,35,35)+m.reshape(-1,35,35)
        index={(v.tobytes(),y)for v,(a,y,p) in zip(a0,w)}
        for v,(a,y,p)in zip(a0,w):
            if h[x]+len(p)>=6:continue
            for j,g in gates.items():
                assert (exact(g@v@g,64).tobytes(),turn(j,y))in index
        init=[1+isqrt(2*sum(int(t)**2 for t in mat[0]))for mat in [b,m]]
        mat=np.hstack([b,m])
        assert init[0] < 1100000 and init[1]<1100000
        dens.extend([init]*len(w))
        for mm,q in zip([b,m],init):
            assert ((mm*mm).sum(1)*2<q*q).all()
        rows.extend(mat);ids.extend([E.index(z)for a,z,p in w])
        meta.append(dict(seed=x,d=h[x],count=len(w),norm=init))
    return np.array(rows),np.array(ids),meta,np.array(dens)
def unstack(z):
    return (z[:,:1225]+1j*z[:,1225:]).reshape(-1,35,35)
def certificate(m,ids,den):
    Q=2**28; W=2**21
    F=den.repeat(1225,axis=1)
    M=m/F
    T=4*R[ids] # /27
    G=M@M.T
    # Approximation is used to FIND witnesses. Acceptance uses integers.
    inv=np.linalg.inv(G)
    b=np.rint(W*inv).astype(np.int64)
    assert (abs(b).sum(axis=1)<120*W).all()
    Y=np.rint(W*inv@(T/27)).astype(np.int64)
    assert ((Y*Y).sum(axis=0)<160**2*W**2).all()
    assert ((Y*T).sum(axis=0)<1850*27*W).all()
    grid=(Q*m+F//2)//F
    assert ((grid*grid).sum(1)<2*Q**2).all()
    G0=(grid@grid.T+Q//2)//Q
    assert abs(G0).max()<=2*Q
    residual=b@G0-W*Q*np.eye(len(b),dtype=np.int64)
    assert abs(residual).sum(axis=1).max()<W*Q//1000
    err=27*(G0@Y)-(Q*W)*T
    assert abs(err).max()<27*W*Q//40000
    j0=int((m[0,:1225]@m[0,:1225]))
    j1=int((m[0,1225:]@m[0,1225:]))
    assert all(100*j>49*int(t)**2 for j,t in zip([j0,j1],den[0]))
    return grid,Y
def probes(grid,Y,make=False):
    Q=2**28;W=2**21
    store=[]
    if not make:source=json.loads(Path('data/rays.json').read_text())
    for k,(e,s) in enumerate([(90,1),(54,-1)]):
        i=E.index(e)
        p=128*I-D[i];a=(Y[:,i]@grid)
        if make:
            v=np.linalg.eigh(s*(p@unstack(a[None,:])[0]@p))[1][:,0]
            ray=np.rint(np.stack([v.real,v.imag])*100).astype(np.int64)
        else:ray=np.array(source[k]['ray'],dtype=np.int64)
        u,v=ray@p
        assert max(abs(u).max(),abs(v).max())<20000
        assert not (D[i]@u).any() and not (D[i]@v).any()
        probe=np.hstack([(np.outer(u,u)+np.outer(v,v)).ravel(),(np.outer(v,u)-np.outer(u,v)).ravel()])
        nom=sum(int(x)*int(y)for x,y in zip(probe,a))*s
        dem=int(u@u+v@v)*Q*W
        assert dem>0 and nom < -12*dem
        store.append(dict(position=e,sign=s,ray=ray.tolist(),numerator=str(nom),denominator=str(dem)))
    if make:Path('data/rays.json').write_text(json.dumps(store,indent=1)+'\n')
    else:assert store==source
if __name__=='__main__':
    import sys
    m,ids,meta,den=allrows()
    assert len(m)==396 and len(set(ids))==107
    grid,Y=certificate(m,ids,den)
    probes(grid,Y,'--find' in sys.argv)
    print('396 paired operators on 107 singular labels, Gram certificate and two positivity rays.')
    out=dict(seeds=meta,counts=[len(set(ids))],suffix={a:[x,list(w)]for a,(x,w)in parents.items()},
             labels=[E[i] for i in ids],norm=[int(x)for x in (4*R[ids]*Y).sum(0)])
    Path('data/lift.json').write_text(json.dumps(out,separators=(',',':'))+'\n')
