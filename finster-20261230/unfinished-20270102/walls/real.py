"""How far can K go if only REAL pairs of 4x4 matrices count?  Same free K as free.py, conditions from x and U y U^*.
usage: KAPPA=0.165 python3 real.py list.npy [seed]"""
import os; os.environ.setdefault('CX','1')
import free,itertools; from free import *
def blk(r,n,eq=None): # permutation * (2+2 blocks) * permutation
    V=np.zeros((n,4,4),complex); th=r.random((n,2))*np.pi/2*np.where(r.random((n,2))<.2,0,1); ph=np.exp(2j*np.pi*r.random((n,2)))
    for b in (0,1): c,s=np.cos(th[:,b]),np.sin(th[:,b]); a=2*b; V[:,a,a]=c;V[:,a+1,a+1]=c;V[:,a,a+1]=s*ph[:,b];V[:,a+1,a]=-s*ph[:,b].conj()
    P1,P2=[np.eye(4)[np.argsort(r.random((n,4)),1)] for _ in (0,1)]; return P1@V@P2,P1,P2
def brot(r,U,P1,P2,st): # stay in the block family: multiply by a small block rotation
    n=len(U); V=np.zeros((n,4,4),complex); th=st[:,None]*r.normal(size=(n,2)); 
    for b in (0,1): c,s=np.cos(th[:,b]),np.sin(th[:,b]); a=2*b; V[:,a,a]=c;V[:,a+1,a+1]=c;V[:,a,a+1]=s;V[:,a+1,a]=-s
    return P1@V@P1.transpose(0,2,1)@U
RW=int(os.environ.get('RW','0'))
def mats(D):
    w,xi,dl=D['w'],D['xi'],D['dl']  # s-k = dl, 2 s0 (s+k) = xi, 4 s0^2 = 1-2s^2-2k^2 = 1-(s+k)^2-(s-k)^2
    a=1-dl*dl; p2=(a-np.sqrt(np.maximum(a*a-4*xi*xi,0)))/2; p=np.sqrt(np.maximum(p2,0)); s0=np.sqrt(np.maximum(a-p2,0))/2; s,k=(p+dl)/2,(p-dl)/2   # smaller root: s+k <= 2 s0
    return np.stack([w/2+s0+s,w/2+s0-s,w/2-s0+k,w/2-s0-k],1)
def rnd(r,n): z=r.normal(size=(n,4,4))+1j*r.normal(size=(n,4,4)); q,_=np.linalg.qr(z); return q
def rot(r,U,st):
    n=len(U); h=r.normal(size=(n,4,4))+1j*r.normal(size=(n,4,4)); h=(h+h.conj().transpose(0,2,1))*st[:,None,None]/2; I=np.eye(4); return np.linalg.solve(I+.5j*h,(I-.5j*h)@U)
def roots(e1,e2,e3,e4,ev0=None): # all roots of l^4-e1 l^3+e2 l^2-e3 l+e4, vectorised (Durand-Kerner)
    n=len(e1); sc=np.maximum(np.maximum(np.abs(e1)/2,np.abs(e2)**.5),np.maximum(np.abs(e3)**(1/3),np.abs(e4)**.25))+1e-9; c1,c2,c3,c4=e1/sc,e2/sc**2,e3/sc**3,e4/sc**4
    z=(1.1*np.exp(1j*(np.arange(4)*np.pi/2+.4)))[:,None]*np.ones(n)+c1/4
    for it in range(40):
        p=(((z-c1)*z+c2)*z-c3)*z+c4; q=np.stack([(z[a]-z[(a+1)%4])*(z[a]-z[(a+2)%4])*(z[a]-z[(a+3)%4]) for a in range(4)]); q=np.where(np.abs(q)<1e-30,1e-30,q); dz=p/q; z=z-dz
        if it>8 and np.abs(dz).max()<1e-9: break
    return z*sc
def inv(lam,Ev,i,j,U,exact=False):  # all invariants of the pair
    x=lam[i]; Uh=U.conj().transpose(0,2,1); M=x[:,:,None]*((U*lam[j][:,None,:])@Uh); M2=M@M; d=lambda A:np.einsum('nii->n',A).real; p1,p2=d(M),d(M2); p3=np.einsum('nij,nji->n',M2,M).real; p4=np.einsum('nij,nji->n',M2,M2).real
    e1=p1; e2=(p1*p1-p2)/2; e3=(p1**3-3*p1*p2+2*p3)/6; h2=(p1*p1+p2)/2; h3=(p1**3+3*p1*p2+2*p3)/6; s21=(p1**3-p3)/3; e4=np.prod(lam[i],1)*np.prod(lam[j],1)
    ev=np.linalg.eigvals(M).T if exact else roots(e1,e2,e3,e4); a=np.abs(ev); S=a.sum(0); e2a=(S*S-(a*a).sum(0))/2
    PP=(U.real**2+U.imag**2); EE=np.einsum('ni,nij,nj->n',Ev[i],PP,Ev[j])
    return dict(A=h3,B=s21,C=e3,D=h2,E=e2,t=p1,S=S,e2a=e2a,R=EE,p4=p4,e4=e4)
DEG=int(os.environ.get('DEG','3'))
PARTS=[p for d in range(4,DEG+1) for p in itertools.product(range(d,-1,-1),repeat=4) if sum(p)==d and p[0]>=p[1]>=p[2]>=p[3]==0]   # a factor e4 only multiplies by det x det y, which is a product: not new
def schur(e1,e2,e3,e4): # s_lambda of xy from e's
    h=[np.ones_like(e1)]
    for k in range(1,max(4,DEG)+4): h.append(e1*h[k-1]-(e2*h[k-2] if k>1 else 0)+(e3*h[k-3] if k>2 else 0)-(e4*h[k-4] if k>3 else 0))
    H=lambda k: h[k] if k>=0 else np.zeros_like(e1); o={}
    for p in PARTS:
        m=sum(x>0 for x in p); M=np.stack([np.stack([H(p[a]-a+b) for b in range(m)],-1) for a in range(m)],-2); o[p]=np.linalg.det(M)
    return o
def extend(S,D): # extra terms P_lambda(x,y) s_lambda(xy), P_lambda positive semidefinite, zero at the ten words
    n=S.n; kp=np.arange(n)!=S.iw; q=n-1; o=S.nv; I=np.eye(n)[:,kp]
    for p in PARTS: S.sz[p]=(o,q); S.I[p]=np.triu_indices(q); o+=q*(q+1)//2; D['v'][p]=I; S.lev.append((q,np.zeros((q,q)),[(1.,p,np.eye(q))]))
    ex=o-S.nv; S.nv=o; S.E=np.c_[S.E,np.zeros((len(S.E),ex))]; S.z0=np.r_[S.z0,np.zeros(ex)]
def setup(T):
    D=pt(*[np.asarray(x,float) for x in T.T]); lam=mats(D); w=D['w']; X=lam-w[:,None]/2; assert np.abs((X**2).sum(1)-1).max()<1e-9 and np.abs(X.sum(1)).max()<1e-9; t3=(X**3).sum(1); Ev=X*X-.25-t3[:,None]*X; ne=np.sqrt((Ev**2).sum(1)); return D,lam,Ev,ne
def run(T,rounds=30,cap=60.,seed=0,nst=60,verbose=True):
    r=np.random.default_rng(seed); D,lam,Ev,ne=setup(T); print('norm of E agrees: %.1e'%np.abs(ne-D['nE']).max()); S=Free(D); extend(S,D); n=S.n; i0,j0=np.triu_indices(n); P=len(i0); z=S.z0; t=0.; A=[];b=[];q=[]; ST=ipm3.Struct(S.sz,[(m,K-1e-10*np.eye(m),T_) for m,K,T_ in S.lev]); hist=[]; pool=None; ex=[False]
    for rd in range(rounds):
        i=np.repeat(i0,nst); j=np.repeat(j0,nst); U=rnd(r,len(i)); k=r.random(len(i))<.35; U[k]=rot(r,np.broadcast_to(np.eye(4)[r.permutation(4)],(k.sum(),4,4)).astype(complex),r.choice([0,.02,.2],k.sum())) if k.any() else U[k]
        k=np.where(r.random(len(i))<.3)[0]; U[k]=np.eye(4)[np.argsort(r.random((len(k),4)),1)]
        kb=np.where(r.random(len(i))<.55)[0]; U[kb],P1,P2=blk(r,len(kb)); nb=len(kb)
        if pool is not None: m=min(len(pool[0]),len(i)//3); sel=r.choice(len(pool[0]),m,replace=False); i=np.r_[i,pool[0][sel]]; j=np.r_[j,pool[1][sel]]; U=np.concatenate([U,pool[2][sel]])
        def ev(U,i,j):
            v=inv(lam,Ev,i,j,U,ex[0]); c=S.forms(z,D,i,j); sc=schur(v['t'],v['E'],v['C'],v['e4']) if PARTS else {}; v.update(sc); X4=sum(((D['v'][p]@S.P(z,p)@D['v'][p].T)[i,j]*sc[p] for p in PARTS),0.); K=c['A']*v['A']+c['B']*v['B']+c['C']*v['C']+c['D']*v['D']+c['E']*v['E']+c['F']*(v['t']-D['w'][i]*D['w'][j])+c['G']+X4+(np.abs(c['R'])*D['nE'][i]*D['nE'][j] if RW else c['R']*v['R']); d=np.maximum(dist(D,i,j,v['S'][:,None],1)[:,0],0); return CK*v['S']**2-2*v['e2a']-K-t*d,v,d
        f,v,d=ev(U,i,j); st=np.full(len(i),.3)
        for it in range(8 if rd==0 else 45):
            W=rot(r,U,st); 
            if it<30: W[kb]=brot(r,U[kb],P1,P2,st[kb])
            g,_,_=ev(W,i,j); k=g<f; U[k]=W[k]; f[k]=g[k]; st=np.where(k,st*1.4,st*.8); st=np.clip(st,1e-4,.8)
        ex[0]=True; f,v,d=ev(U,i,j); ex[0]=False; k=d>1e-6; worst=f[k].min(); hist.append(t)
        if rd>3 and (worst>-2e-5 or max(hist[-4:])-min(hist[-4:])<3e-6): break
        key=i*n+j; o=np.argsort(f); o=o[k[o]]; cnt=np.zeros(n*n,int); keep=[]
        for a in o:
            if (rd==0 or f[a]<-1e-6) and cnt[key[a]]<(30 if rd==0 else 8): cnt[key[a]]+=1; keep.append(a)
        k=np.array(keep)
        if not len(k): break
        for sg in ((1,-1) if RW else (0,)):
            cf={x:v[x][k] for x in list('ABCDE')+PARTS}; cf.update(F=v['t'][k]-D['w'][i[k]]*D['w'][j[k]],G=1.,R=v['R'][k] if not sg else sg*D['nE'][i[k]]*D['nE'][j[k]]); A.append(S.row(D,i[k],j[k],cf)); b.append(CK*v['S'][k]**2-2*v['e2a'][k]); q.append(d[k])
        pool=(i[k],j[k],U[k])
        AA=np.concatenate(A);bb=np.concatenate(b);qq=np.concatenate(q)
        if len(bb)>7000: k=np.argsort(bb-AA@z-t*qq)[:5000]; A,b,q=[AA[k]],[bb[k]],[qq[k]]; AA,bb,qq=A[0],b[0],q[0]
        z,t,inf=ipm3.solve(ST,AA,qq,bb,S.E,S.e,S.z0,-1.,(1e-1,1e-1),cap=cap,tol=TOL,maxit=140)
        if verbose: print('  round',rd,'rows',len(bb),'worst %.1e margin %.5f gap %.0e'%(worst,t,inf['gap']),flush=True)
    return t,worst,inf['gap']
if __name__=='__main__':
    t0=time.time(); T=np.load(sys.argv[1]); t,w,gp=run(T,seed=int(sys.argv[2]) if len(sys.argv)>2 else 0); print('REAL PAIRS kappa %.4f %s: margin %.5f (last violation %.1e, gap %.0e) t %.0f'%(KA,sys.argv[1],t+gp,w,gp,time.time()-t0))
