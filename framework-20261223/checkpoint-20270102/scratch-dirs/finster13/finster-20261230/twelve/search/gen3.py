"""all points as Hermitian matrices (16 numbers each) + weight; penalty if a point has 3 positive or 3 negative eigenvalues; average trace 4. minimise causal + k size.
usage: gen3.py seed k1,k2 seconds [grad]"""
import sys,time,itertools; from lib import *; from scipy.optimize import minimize
r=np.random.default_rng(int(sys.argv[1])); ks=list(map(float,sys.argv[2].split(','))); PEN=30.
Bs=[]; 
for i in range(4):
    e=np.zeros((4,4),complex); e[i,i]=1; Bs.append(e)
    for j in range(i): e=np.zeros((4,4),complex); e[i,j]=e[j,i]=2**-.5; Bs.append(e); e=np.zeros((4,4),complex); e[i,j]=1j*2**-.5; e[j,i]=-1j*2**-.5; Bs.append(e)
Bs=np.array(Bs); BT=Bs.reshape(16,16)
def fg(p,m,k,ep):
    q=p.reshape(m,17); x=(q[:,:16]@BT).reshape(m,4,4); u=q[:,16]; w=u*u; W=w.sum(); c=w/W; t=np.einsum('nii->n',x).real; tb=(c@t)/4
    if tb<.02: return 1e3,np.zeros_like(p)
    i,j=np.triu_indices(m); P=x[i]@x[j]; l,V=np.linalg.eig(P); al=np.sqrt(np.abs(l)**2+ep*ep); S=al.sum(1); f=(al*al).sum(1)-(.25-k)*S*S; mu=np.where(i==j,1.,2.)*c[i]*c[j]; tot=mu@f; d=(2-2*(.25-k)*S[:,None]/al)*l.conj()
    try: Vi=np.linalg.inv(V)
    except np.linalg.LinAlgError: return 1e3,np.zeros_like(p)
    H=((V*d[:,None,:])@Vi)*mu[:,None,None]; g=np.zeros((m,4,4),complex); np.add.at(g,i,x[j]@H); np.add.at(g,j,H@x[i]); g=(g+g.conj().transpose(0,2,1))/2; F=tot/tb**4; g=g/tb**4-4*F/tb*(c/4)[:,None,None]*np.eye(4)
    h=np.where(i==j,.5,1.); gc=2*(np.bincount(i,h*c[j]*f,m)+np.bincount(j,h*c[i]*f,m)); gc=gc/tb**4-4*F/tb*t/4; gu=(gc-gc@c)/W*2*u
    e,Q=np.linalg.eigh(x); lo=np.minimum(e[:,2],0); hi=np.maximum(e[:,1],0); F+=PEN*(lo@lo+hi@hi)/m; g=g+2*PEN/m*((lo[:,None]*Q[:,:,2])[:,:,None]*Q[:,None,:,2].conj()+(hi[:,None]*Q[:,:,1])[:,:,None]*Q[:,None,:,1].conj())
    return F,np.c_[(g.reshape(m,16)@BT.conj().T).real,gu].ravel()
def ST(p,m):
    q=p.reshape(m,17); x=(q[:,:16]@BT).reshape(m,4,4); e,Q=np.linalg.eigh(x); e=np.c_[np.minimum(e[:,:2],0),np.maximum(e[:,2:],0)]; x=(Q*e[:,None,:])@Q.conj().transpose(0,2,1); c=q[:,16]**2; c/=c.sum(); t=np.einsum('nii->n',x).real; x=x*4/(c@t); a,s=LQ(x[:,None],x[None]); C=np.outer(c,c); return (C*a).sum(),(C*s).sum(),x,c
def vec(x): return (x.reshape(-1,16)@BT.conj().T).real
def rnd(m,kind):
    P=[]
    for _ in range(m):
        U=np.linalg.qr(r.normal(size=(4,4))+1j*r.normal(size=(4,4)))[0]
        if kind==0: a,b=r.uniform(1.,2.2,2); e=np.array([1+a,1+b,1-a,1-b])
        else: a=np.sort(r.exponential(2,2)); b=r.exponential(.7,2); e=np.r_[a,-b]; e=e*4/e.sum() if e.sum()>1 else np.array([3,2,-.5,-.5])
        P.append((U*e)@U.conj().T)
    return np.c_[vec(np.array(P)),np.ones(m)].ravel()
if __name__=='__main__':
    if len(sys.argv)>4: p=rnd(5,1); f,g=fg(p,5,.05,.1); n=np.array([(fg(p+h,5,.05,.1)[0]-fg(p-h,5,.05,.1)[0])/2e-6 for h in np.eye(85)*1e-6]); print('gradient error %.1e of %.1e'%(abs(n-g).max(),abs(g).max())); sys.exit()
    t0=time.time(); TL=float(sys.argv[3]); best={}; hit={}
    while time.time()-t0<TL:
        k=ks[int(r.integers(len(ks)))]; kind=int(r.integers(2)); m=int(r.integers(10,20)); p=rnd(m,kind)
        for ep,it in ((1.,80),(.4,80),(.15,120),(.05,150),(.015,200)): p=minimize(fg,p,args=(m,k,ep),jac=True,method='L-BFGS-B',options=dict(maxiter=it)).x
        S,T,x,c=ST(p,m); v=S+k*T-3.2-28.8*k; hit.setdefault(k,[]).append(v)
        if k not in best or v<best[k][0]: best[k]=(v,S,T,(c>1e-3).sum(),np.linalg.eigvalsh(x[np.argsort(-c)[:3]]).round(2).tolist()); np.savez('b3_%g_%s.npz'%(k,sys.argv[1]),x=x,c=c)
    for a in sorted(best): h=np.sort(hit[a]); print('k %.4f (%d runs) best-words %+.5f causal %.4f size %.3f points %d'%(a,len(h),*best[a][:4]),'next',h[1:7].round(3),best[a][4],flush=True)
