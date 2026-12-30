"""Independent check of the explicit kernels in kernel90.json / kernel97.json (see FIVE.md). Needs only numpy.
Claim tested, for two cells at kappa = 1/8 and all four eigenvalues free:
   L(x,y) >= K(x,y)   and   K - V = positive kernel + nonnegative kernel.
Together they give: action >= V for EVERY set of points.  This script samples; it is not a proof.
usage: python3 kernelcheck.py kernel90.json [seconds]"""
import numpy as np, json, sys, time
D=json.load(open(sys.argv[1])); T=float(sys.argv[2]) if len(sys.argv)>2 else 60; kap,V=D['kappa'],D['V']; r=np.random.default_rng(int(sys.argv[3]) if len(sys.argv)>3 else 1)
def spectra(n):
    out=np.zeros((0,4))
    while len(out)<n:
        m=4*n; kind=r.integers(0,4,m); a=r.exponential(1.5,(m,2))+.02; b=r.exponential(1.,(m,2))*r.choice([.1,1],size=(m,1))+1e-4
        s=r.choice([.03,.2,.6],size=(m,1)); near=kind<2; a[near]=np.abs(1+2**.5+s[near]*r.normal(size=(near.sum(),2))); b[near]=np.abs(2**.5-1+.6*s[near]*r.normal(size=(near.sum(),2)))
        far=kind==3; f=(b.sum(1)+r.choice([.05,.5,2.],size=m))/a.sum(1); a[far]*=f[far][:,None]; a=-np.sort(-a,1); b=-np.sort(-b,1); d=a.sum(1)-b.sum(1); c=4/np.where(d>.01,d,1); x=np.c_[a,-b]*c[:,None]; x[near]=np.c_[a,-b][near]; sh=(x[near].sum(1)-4)/2; x[near,0]-=sh; x[near,1]-=sh; ok=(d>.01)&(x[:,1]>1e-3)&(np.abs(x.sum(1)-4)<1e-9); out=np.concatenate([out,x[ok]])
    out=out[:n]; m=n//3; v=np.abs(r.normal(size=(8*m+8,4)))*r.choice([1e-3,.1,1.,1.],size=(8*m+8,4)); a=-np.sort(-v[:,:2],1); b=-np.sort(-v[:,2:],1); w=r.random(len(a))<.5; f=b.sum(1)*(1+r.choice([.01,.1,.5],size=len(a)))/np.maximum(a.sum(1),1e-9); a[w]*=f[w][:,None]; d=a.sum(1)-b.sum(1); ok=(d>.004*(a.sum(1)+b.sum(1)))&(a[:,1]>1e-3*a[:,0]); x=np.c_[a,-np.maximum(b,1e-4*b[:,:1])][ok][:m]; x=x*(4/x.sum(1))[:,None]; out[:len(x)]=x; k=n//6; q=np.abs(r.normal(size=(k,3)))*10.**r.uniform(-3,0,size=(k,3)); b=-np.sort(-q[:,1:],1); a1=4+b.sum(1)-q[:,0]; ok=np.minimum(a1,q[:,0])>1e-3; y=np.c_[np.maximum(a1,q[:,0]),np.minimum(a1,q[:,0]),-np.maximum(b,1e-4)][ok]; y[:,0]-=y.sum(1)-4; out[-len(y):]=y; return out[r.permutation(n)]
def haar(n): q,R=np.linalg.qr(r.normal(size=(n,4,4))+1j*r.normal(size=(n,4,4))); return q
def point(e): # normalised eigenvalues |x|^2=12 and the variables of the formula
    t=np.sqrt(12/(e*e).sum(1)); z=e*t[:,None]; X=z-t[:,None]; E=X*X-(X*X).mean(1,keepdims=True)
    return z,E,dict(t=t,u=(np.abs(z).sum(1)-4.9)/1.4,v=(z[:,0]*z[:,1]-z[:,2]*z[:,3])/3,S=(z[:,0]-z[:,1])**2/4,E=np.linalg.norm(E,axis=1))
def feat(name,p):
    return np.stack([np.prod([p[k]**q for k,q in m.items()],0)*np.ones(len(p['t'])) if m else np.ones(len(p['t'])) for m in D['kernels'][name]['monomials']],1)
MAT={n:np.array(k['matrix']) for n,k in D['kernels'].items()}
def coef(p,q): return {n:np.einsum('bi,ij,bj->b',feat(n,p),MAT[n],feat(n,q)) for n in MAT}
def LK(e,f,U):
    x,_,p=point(e); y,_,q=point(f); N=x[:,:,None]*np.einsum('bij,bj,bkj->bik',U,y,U.conj()); w=np.linalg.eigvals(N); rr=np.abs(w); L=(rr**2).sum(1)-(.25-kap)*rr.sum(1)**2
    N2=N@N; p1=np.einsum('bii->b',N).real;p2=np.einsum('bii->b',N2).real;p3=np.einsum('bij,bji->b',N2,N).real; c=coef(p,q)
    s=dict(l1=p1,l2=(p1**2+p2)/2,l11=(p1**2-p2)/2,l3=(p1**3+3*p1*p2+2*p3)/6,l21=(p1**3-p3)/3,l111=(p1**3-3*p1*p2+2*p3)/6); K=c['c0']+V*p['t']**2*q['t']**2+sum(c[n]*s[n] for n in s); return L,K
def blocks(n): # unitaries that keep a random 2+2 split
    U=np.zeros((n,4,4),complex); P=np.array([r.permutation(4) for _ in range(n)]); Q=np.array([r.permutation(4) for _ in range(n)]); B=np.zeros((n,4,4),complex)
    for s in (0,2): q,_=np.linalg.qr(r.normal(size=(n,2,2))+1j*r.normal(size=(n,2,2))); B[:,s:s+2,s:s+2]=q
    i=np.arange(n)[:,None,None]; U[i,P[:,:,None],Q[:,None,:]]=B; return U
# 1. positivity on random real point sets
worst=9;Rm=9
for _ in range(4):
    n=220; e=spectra(n); U=haar(n); z,Ed,p=point(e); X=np.einsum('bij,bj,bkj->bik',U,z,U.conj()); EM=np.einsum('bij,bj,bkj->bik',U,Ed,U.conj()); N=np.einsum('aij,bjk->abik',X,X); N2=N@N; p1=np.einsum('abii->ab',N).real;p2=np.einsum('abii->ab',N2).real;p3=np.einsum('abij,abji->ab',N2,N).real
    s=dict(l1=p1,l2=(p1**2+p2)/2,l11=(p1**2-p2)/2,l3=(p1**3+3*p1*p2+2*p3)/6,l21=(p1**3-p3)/3,l111=(p1**3-3*p1*p2+2*p3)/6); C={k:feat(k,p)@MAT[k]@feat(k,p).T for k in MAT}
    P=C['c0']+sum(C[k]*s[k] for k in s)-C['R']*(np.outer(p['E'],p['E'])-np.einsum('aij,bji->ab',EM,EM).real); w=np.linalg.eigvalsh((P+P.T)/2); worst=min(worst,w[0]/w[-1]); Rm=min(Rm,C['R'].min())
print(f'1. K-V: least eigenvalue / largest = {worst:.1e} (must be >= -1e-9); nonnegative part, least value {Rm:.1e}')
# 2. L >= K on real pairs: random, block, and directed search
t0=time.time(); low=9; n_=0; b=4000
while time.time()-t0<T/3:
    e,f=spectra(b),spectra(b); i=r.random(b)<.3; f[i]=e[i]; U=haar(b); j=r.random(b)<.5; U[j]=blocks(b)[j]; L,K=LK(e,f,U); low=min(low,((L-K)/(1+L)).min()); n_+=b
print(f'2. L-K on {n_} real pairs, least relative value {low:.2e} (must be >= 0)')
while time.time()-t0<T:
    e,f,U=spectra(b),spectra(b),np.where((r.random(b)<.5)[:,None,None],blocks(b),haar(b)); L,K=LK(e,f,U); F=(L-K)/(1+L); st=np.full(b,.2)
    for _ in range(120):
        def mv(v): w=v+st[:,None]*r.normal(size=v.shape)*np.maximum(.15,np.abs(v))*(r.random((b,1))<.5); a=-np.sort(-np.abs(w[:,:2]),1);c=-np.sort(-np.maximum(np.abs(w[:,2:]),1e-6),1); a=a-((a.sum(1)-c.sum(1)-4)/2)[:,None]; o=np.c_[a,-c]; return np.where((a[:,1]>1e-3)[:,None],o,v)
        e2,f2=mv(e),mv(f); U2=np.linalg.qr(U+(st*(r.random(b)<.8))[:,None,None]*(r.normal(size=U.shape)+1j*r.normal(size=U.shape)))[0]; L,K=LK(e2,f2,U2); G=(L-K)/(1+L); w=G<F; e[w]=e2[w];f[w]=f2[w];U[w]=U2[w];F[w]=G[w]; st=np.where(w,st*1.4,st*.88).clip(1e-7,1)
        if time.time()-t0>T: break
    low=min(low,F.min())
print(f'   directed search, least relative value {low:.2e}'); print(f'If both hold everywhere: action >= {V:.4f} for every set of points. The ten words have {3.2+28.8*kap:.4f}. Ratio {V/(3.2+28.8*kap):.3f}')
