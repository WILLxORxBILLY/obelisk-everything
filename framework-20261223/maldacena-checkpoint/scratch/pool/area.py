import os
os.environ.setdefault("OPENBLAS_NUM_THREADS","1")
"""Area operator of a code on a cut, from scratch (numpy). Conventions: cell 0 is the first tensor factor."""
import numpy as np, itertools, math
P={"I":np.eye(2,dtype=complex),"X":np.array([[0,1],[1,0]],complex),"Z":np.diag([1,-1]).astype(complex)}
P["Y"]=1j*P["X"]@P["Z"]
def W(s):
    m=np.eye(1,dtype=complex)
    for c in s: m=np.kron(m,P[c])
    return m
def other(a,b): return sum(1 for x,y in zip(a,b) if x!="I" and y!="I" and x!=y)&1
def J(s): return 1j*W(s)                    # J^2=-1 for every word s
def pool(p,q,s): return p*np.eye(2**len(s))+q*J(s)
def H(ev):
    ev=ev[ev>1e-12]; return float(-(ev*np.log2(ev)).sum())
def split(v,A,n):
    B=[i for i in range(n) if i not in A]
    return v.reshape([2]*n+[-1]).transpose(list(A)+B+[n]).reshape(2**len(A),2**len(B),-1)
def SA(rho_vecs,A,n):
    """entropy of A for a mixture: columns are sub-normalised vectors"""
    t=split(rho_vecs,A,n); r=np.einsum('abk,cbk->ac',t,t.conj()); return H(np.linalg.eigvalsh(r))
def word_code(n,checks,signs=None):
    d=2**n; Pi=np.eye(d,dtype=complex)
    for i,c in enumerate(checks): Pi=Pi@(np.eye(d)+(1 if signs is None else signs[i])*W(c))/2
    w,v=np.linalg.eigh(Pi); return v[:,w>0.5]
def nullspace(M,tol=1e-9):
    u,s,vh=np.linalg.svd(M); r=(s>tol).sum(); return vh[r:].conj().T
def reduce_ops(ops,tol=1e-9):
    M=np.array([o.ravel() for o in ops]); G=M.conj().T@M if M.shape[0]>M.shape[1] else None
    u,sv,vh=np.linalg.svd(M if G is None else G,full_matrices=False)
    k=ops[0].shape[0]; return [vh[i].reshape(k,k) for i in range(len(sv)) if sv[i]>1e-10]
def commutant(ops,k):
    I=np.eye(k); G=np.zeros((k*k,k*k),complex)
    for o in reduce_ops(ops):
        for x in (o,o.conj().T):
            R=np.kron(I,x)-np.kron(x.T,I); G+=R.conj().T@R
    w,v=np.linalg.eigh(G); N=v[:,w<1e-9]
    return [N[:,i].reshape(k,k,order='F') for i in range(N.shape[1])]
def span_rank(ops): return 0 if not ops else np.linalg.matrix_rank(np.array([o.ravel() for o in ops]),tol=1e-8)
def seen(V,A,n):
    """V^dag (O_A x I) V for a basis O_A: what region A can do to the code"""
    t=split(V,A,n); da=t.shape[0]
    G=np.einsum('abk,cbl->ackl',t.conj(),t); return [G[i,j] for i in range(da) for j in range(da)]
def algebra(V,A,n):
    """questions A recovers = commutant of what the lost side can do"""
    B=[i for i in range(n) if i not in A]; return commutant(seen(V,B,n),V.shape[1])
def analyse(V,A,n,rng=None,check=True):
    k=V.shape[1]; B=[i for i in range(n) if i not in A]
    MA=algebra(V,A,n); MB=algebra(V,B,n)
    CA=commutant(MA,k)                       # M_A'
    comp=span_rank(CA)==span_rank(MB)==span_rank(CA+MB)
    if not comp: return dict(comp=False)
    both=commutant(MA+CA,k)                  # centre
    rng=rng or np.random.default_rng(0)
    h=sum((rng.normal()*(z+z.conj().T)+rng.normal()*1j*(z-z.conj().T)) for z in both)
    ev,U=np.linalg.eigh(h); blocks=[]
    i=0
    while i<k:
        j=i
        while j<k and abs(ev[j]-ev[i])<1e-7: j+=1
        blocks.append(U[:,i:j]); i=j
    out=[]
    for Q in blocks:
        D=Q.shape[1]; da=int(round(math.sqrt(span_rank([Q.conj().T@m@Q for m in MA]))))
        S=SA(V@Q/math.sqrt(D),A,n); out.append((da,D//da,S-math.log2(da)))
    res=dict(comp=True,dimM=span_rank(MA),blocks=out,Q=blocks,MA=MA)
    if check:                                # Harlow: S(rho_A)=tr(rho L)+S(rho,M) on random mixed logical states
        err=0
        for _ in range(5):
            g=rng.normal(size=(k,rng.integers(1,k+1)))+0j; g=g+1j*rng.normal(size=g.shape); g/=np.linalg.norm(g)
            lhs=SA(V@g,A,n); rhs=0
            for Q,(da,db,ar) in zip(blocks,out):
                x=Q.conj().T@g; p=np.linalg.norm(x)**2
                if p<1e-12: continue
                # state on the M-factor of this block: use expectation values of a basis of M
                basis=[Q.conj().T@m@Q for m in MA]; 
                # orthonormalise under trace
                q,_=np.linalg.qr(np.array([b.ravel() for b in basis]).T); rk=np.linalg.matrix_rank(np.array([b.ravel() for b in basis]),tol=1e-8)
                u,s,vh=np.linalg.svd(np.array([b.ravel() for b in basis]),full_matrices=False); on=[vh[i].reshape(Q.shape[1],Q.shape[1]) for i in range((s>1e-8).sum())]
                r=sum(np.trace(x@x.conj().T@o.conj().T)*o for o in on)/p   # projection of rho onto M: rho_a x 1/db
                e=np.linalg.eigvalsh((r+r.conj().T)/2); Salg=H(e)-math.log2(db)
                rhs+=p*ar+p*Salg-p*math.log2(p)
            err=max(err,abs(lhs-rhs))
        res["harlow_err"]=err
    return res
def nonconstant(r): 
    if not r["comp"]: return None
    a=[b[2] for b in r["blocks"]]; return max(a)-min(a)>1e-7
