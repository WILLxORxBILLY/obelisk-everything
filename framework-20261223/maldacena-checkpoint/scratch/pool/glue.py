import os; os.environ.setdefault("OPENBLAS_NUM_THREADS","1")
import numpy as np, itertools, math
def H(ev):
    ev=np.asarray(ev); ev=ev[ev>1e-13]; return float(-(ev*np.log2(ev)).sum())
def comm(ops,k):
    I=np.eye(k); G=np.zeros((k*k,k*k),complex)
    for o in ops:
        for x in(o,o.conj().T):
            R=np.kron(I,x)-np.kron(x.T,I); G+=R.conj().T@R
    G/=max(1e-300,np.abs(G).max()); w,v=np.linalg.eigh(G); N=v[:,w<1e-10]
    return [N[:,i].reshape(k,k,order='F') for i in range(N.shape[1])]
def rk(ops): return np.linalg.matrix_rank(np.array([o.ravel() for o in ops]),tol=1e-7) if ops else 0
def ent(T):
    """T: DA x DB x r, sub-normalised columns; entropy of side A"""
    a,b,r=T.shape
    M=T.reshape(a,b*r) if a<=b*r else T.reshape(a,b*r)
    G=M@M.conj().T if a<=b*r else M.conj().T@M
    return H(np.linalg.eigvalsh(G))
def seen(T,rng):
    """what the B side can do to the code: random |x><y| on B"""
    a,b,k=T.shape; out=[]
    for _ in range(k*k+8):
        x=rng.normal(size=b)+1j*rng.normal(size=b); y=rng.normal(size=b)+1j*rng.normal(size=b)
        X=np.einsum('abk,b->ak',T,x); Y=np.einsum('abk,b->ak',T,y); g=X.conj().T@Y; out.append(g/np.linalg.norm(g))
    return out
def analyse(T,rng,harlow=2):
    """T = isometry V as DA x DB x k"""
    k=T.shape[2]; MA=comm(seen(T,rng),k); MB=comm(seen(T.transpose(1,0,2),rng),k)
    CA=comm(MA,k)
    if not(rk(CA)==rk(MB)==rk(CA+MB)): return None
    Zc=comm(MA+CA,k); h=sum(rng.normal()*(z+z.conj().T)+1j*rng.normal()*(z-z.conj().T) for z in Zc)
    ev,U=np.linalg.eigh(h); bl=[];i=0
    while i<k:
        j=i
        while j<k and abs(ev[j]-ev[i])<1e-7:j+=1
        bl.append(U[:,i:j]);i=j
    out=[]
    for Q in bl:
        D=Q.shape[1]; da=round(math.sqrt(rk([Q.conj().T@m@Q for m in MA])))
        out.append((Q,da,D//da,ent(np.einsum('abk,kj->abj',T,Q/math.sqrt(D)))-math.log2(da)))
    err=0
    for _ in range(harlow):
        g=rng.normal(size=(k,2))+1j*rng.normal(size=(k,2)); g/=np.linalg.norm(g); rhs=0
        for Q,da,db,ar in out:
            x=Q.conj().T@g; p=np.linalg.norm(x)**2
            u,s,vh=np.linalg.svd(np.array([(Q.conj().T@m@Q).ravel() for m in MA]),full_matrices=False)
            on=[vh[i].reshape(Q.shape[1],-1) for i in range((s>1e-8).sum())]; R=x@x.conj().T/p
            r=sum(np.trace(R@o.conj().T)*o for o in on); rhs+=p*ar+p*(H(np.linalg.eigvalsh((r+r.conj().T)/2))-math.log2(db))-p*math.log2(p)
        err=max(err,abs(ent(np.einsum('abk,kj->abj',T,g))-rhs))
    return out,err
