"""How far can this kind of K go?  Completely free coefficients on a short list of kinds of points (w, xi, dl).
Best margin t with L - K >= t * distance on all pairs of the list and all sizes, traces and signs that the pair inequality and the two limits on e3 allow; K - V positive.  t < 0 : no K of this kind can prove this price.
usage: KAPPA=0.165 python3 free.py one_cell_at_radius_1.npy        about 1 minute (numerical, not a proof)"""
import os; os.environ.setdefault('CX','1')
import full9l; from full9l import *
class Free(Sys):
    def __init__(S,D):
        n=len(D['w']); S.n=n; S.sz={}; S.I={}; o=0; I=np.eye(n)
        for k in NM: S.sz[k]=(o,n); S.I[k]=np.triu_indices(n); o+=n*(n+1)//2
        S.nv=o; one=lambda k,l:[(l,{(k,(),0):1.},{(k,(),0):1.},1.)]; src={k:INV[INVN[k]] for k in INVN}; src.update(F=one('X','15'),G=one('1','0'),R=one('E','15')); lev={}; tau=3*D['xi']*D['dl']; nE=D['nE']
        for k in NM:
            by={}
            for l,f,g,c in src[k]: by.setdefault(l,[]).append((f,g,float(c)))
            for l,it in by.items():
                fs=[]
                for f,g,c in it:
                    for h in (f,g):
                        if h not in fs: fs.append(h)
                Gm=np.zeros((len(fs),)*2)
                for f,g,c in it: Gm[fs.index(f),fs.index(g)]+=c/2; Gm[fs.index(g),fs.index(f)]+=c/2
                w,U=np.linalg.eigh(Gm)
                for t in range(len(w)):
                    if abs(w[t])<1e-13: continue
                    col={}   # kind -> value for every type
                    for i,f in enumerate(fs):
                        for (kd,_,p),x in f.items(): kk='1' if kd=='tau' else kd; col[kk]=col.get(kk,0)+U[i,t]*float(x)*D['w']**p*(tau if kd=='tau' else 1.)
                    lev.setdefault(l,[]).append((w[t],k,col))
        iw=int(np.argmin((D['w']-W0)**2+D['xi']**2+D['dl']**2)); S.iw=iw; S.lev=[]; eq=[]; rh=[]
        for l,T in lev.items():
            kd=sorted({k for _,_,c in T for k in c}|({'1'} if l=='0' else set())); m=len(kd)*n; K0=np.zeros((m,m))
            if l=='0': z=kd.index('1')*n; q=D['w']**2; K0[z:z+n,z:z+n]=-V/16*np.outer(q,q)
            wt=np.concatenate([np.where(nE>1e-6,1.,0.) if k in('E','EX','E3','Y','Z') else np.ones(n) for k in kd])   # at |E|=0 these vectors vanish: no condition
            TT=[(c,k,wt[:,None]*np.concatenate([np.diag(col[x]) if x in col else np.zeros((n,n)) for x in kd])) for c,k,col in T]
            if l in('0','20'): # the ten words: K - V vanishes in this direction, so the row is zero and is taken out
                x=kd.index('1' if l=='0' else 'W')*n+iw
                for a in range(m):
                    row=np.zeros(S.nv)
                    for c,k,A in TT: o,q=S.sz[k]; row[o:o+q*(q+1)//2]+=c*svec(np.outer(A[a],A[x]))
                    eq.append(row); rh.append(-K0[a,x])
                keep=np.arange(m)!=x; K0=K0[np.ix_(keep,keep)]; TT=[(c,k,A[keep]) for c,k,A in TT]
            u,s_,_=np.linalg.svd(np.concatenate([A for _,_,A in TT],1),full_matrices=False); g_=s_>1e-9*s_[0]; U=u[:,g_]; S.lev.append((U.shape[1],U.T@K0@U,[(c,k,U.T@A) for c,k,A in TT]))
        o,_=S.sz['R']; a,b=S.I['R']; row=np.zeros(S.nv); row[o+int(np.where((a==iw)&(b==iw))[0][0])]=1.; eq.append(row); rh.append(0.); S.D=D
        D['v']={k:I for k in NM}
        T_1=D['m1'][iw]**2; T_2=D['m2'][iw]**2; ii=np.array([iw])
        for sg,s0,e2,e3 in ((1,.5,3/8*.25,.125/16),(-1,.5,3/8*.25,.125/16),(1,1.5,2.25/4+T_1+T_2,(T_1+T_2)*.75)): # K = L at the three word relations
            t=sg*s0; eq.append(S.row(D,ii,ii,dict(A=sg*(s0**3-2*s0*e2+e3),B=sg*(s0*e2-e3),C=sg*e3,D=s0*s0-e2,E=e2,F=t-.5,G=1.,R=0.))[0]); rh.append(CK*s0*s0-2*e2)
        E=np.array(eq); e=np.array(rh); q=np.linalg.norm(E,axis=1); g_=q>1e-12; assert np.abs(e[~g_]).max(initial=0)<1e-9; E,e=E[g_]/q[g_,None],e[g_]/q[g_]; u,s_,vt=np.linalg.svd(E,full_matrices=False); rk=(s_>1e-9*s_[0]).sum(); S.E=vt[:rk]; S.e=(u.T@e)[:rk]/s_[:rk]; S.z0=S.E.T@S.e; S.res=np.abs(E@S.z0-e).max()
    def P(S,z,k): o,q=S.sz[k]; return smat(z[o:o+q*(q+1)//2],q)
TOL=float(os.environ.get('TOL','1e-5'))
def cuts(S,c,D,i,j,s): # exact condition: least slack over all sizes, traces and signs allowed at this S, and the linear inequality that it gives.  valid for every K
    N,m=s.shape; a=np.repeat(np.arange(N),m); v,cut,_=trule({k:x[a] for k,x in c.items()},D,i[a],j[a],s.ravel()); return v.reshape(N,m),cut.reshape(8,N,m)
def run(T,rounds=40,cap=60.,seed=0,verbose=True):
    r=np.random.default_rng(seed); D=pt(*[np.asarray(x,float) for x in T.T]); S=Free(D); n=S.n; i,j=np.triu_indices(n); z=S.z0; t=0.; A=[];b=[];q=[]; ST=ipm3.Struct(S.sz,[(m,K-1e-10*np.eye(m),T_) for m,K,T_ in S.lev]); I=np.arange(len(i)); tl=[]
    for rd in range(rounds):
        s=sgrid(D,i,j,60 if rd else 14,r); c=S.forms(z,D,i,j); d=dist(D,i,j,s,1); v,cut=cuts(S,c,D,i,j,s); f=np.where((v<8)&(d>1e-6),v-t*d,9.); worst=f.min(); tl.append(t)
        if rd>2 and (worst>-2e-5 or max(tl[-4:])-min(tl[-4:])<3e-6): break
        for _ in range(3 if rd else 6):
            m=f.argmin(1) if rd else np.full(len(i),_); hv=f[I,m]; ii=np.where((hv<-1e-6) if rd else (hv<8.5))[0]; ii=ii if rd else ii[np.argsort(hv[ii])[:1800]]; mm=m[ii]
            if not len(ii): break
            cc={k:cut[a,ii,mm] for a,k in enumerate('ABCDEF')}; Rs=np.where(c['R'][ii]>=0,1.,-1.); EE=D['nE'][i[ii]]*D['nE'][j[ii]]
            for sg in ((1.,-1.) if rd<2 else (None,)): A.append(S.row(D,i[ii],j[ii],dict(cc,G=1.,R=(Rs if sg is None else sg)*EE))); b.append(cut[7,ii,mm]); q.append(d[ii,mm])
            f[I,m]=9.; f=np.where(np.abs(s-s[I,m][:,None])<.01*s,9.,f) if rd else f
        AA=np.concatenate(A);bb=np.concatenate(b);qq=np.concatenate(q)
        if len(bb)>14000: k=np.argsort(bb-AA@z-t*qq)[:11000]; A,b,q=[AA[k]],[bb[k]],[qq[k]]; AA,bb,qq=A[0],b[0],q[0]
        z,t,inf=ipm3.solve(ST,AA,qq,bb,S.E,S.e,S.z0,-1.,(1e-1,1e-1),cap=cap,tol=TOL,maxit=140)
        if verbose: print('  round',rd,'rows',len(bb),'worst %.1e margin %.5f solver gap %.0e residuals %.0e %.0e'%(worst,t,inf['gap'],inf['pinf'],inf['dinf']),flush=True)
    return t,worst,inf['gap']
if __name__=='__main__':
    t0=time.time(); t,w,gp=run(np.load(sys.argv[1])); print('kappa %.4f %s: no K of this kind has a margin above %.5f (last violation %.1e, solver gap %.0e) t %.0f'%(KA,sys.argv[1],t+gp,w,gp,time.time()-t0))
