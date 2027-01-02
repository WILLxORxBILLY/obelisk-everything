"""structured primal-dual interior point.  variables y = svec of symmetric matrices P_n (orthonormal function bases) ; min c.y (c only on the last variable delta)
 s.t. A y + sc*delta <= b ;  S_lev = sum_t c_t A_t P_n(t) A_t' + K0_lev >= 0 ;  E y = e"""
import numpy as np, scipy.linalg as sl, ctypes, time, os
def _lib(name): # compile the C helper on first use
    import subprocess,tempfile; here=os.path.dirname(os.path.abspath(__file__)); so=os.path.join(tempfile.gettempdir(),'%s_%d.so'%(name,os.getpid())); subprocess.check_call(['gcc','-O3','-march=native','-ffast-math','-fopenmp','-shared','-fPIC','-w','-o',so,here+'/'+name+'.c','-lm']); l=ctypes.CDLL(so); os.unlink(so); return l
L_=_lib('hasm'); dp=ctypes.POINTER(ctypes.c_double); ptr=lambda a:a.ctypes.data_as(dp)
import scipy,numpy,glob
_so=[ctypes.CDLL(glob.glob(os.path.dirname(os.path.dirname(m.__file__))+'/'+m.__name__+'.libs/*openblas*')[0]) for m in (scipy,numpy)]
def threads(k):
    _so[0].scipy_openblas_set_num_threads(k)
def threads_np(k): _so[1].scipy_openblas_set_num_threads64_(k)
REF=int(os.environ.get('REF','1')); REGH=float(os.environ.get('REGH','1e-13')); KAP=float(os.environ.get('KAP','.3')); NT=int(os.environ.get('NTB','4')); threads(1); threads_np(1)
def smat(y,n): M=np.zeros((n,n)); I=np.triu_indices(n); M[I]=y; M=M+M.T; M/=2**.5; M[np.diag_indices(n)]*=2**.5/2*1; return M
def svec(M): n=len(M); I=np.triu_indices(n); v=(M+M.T)[I]/2**.5; d=np.cumsum(np.r_[0,np.arange(n,1,-1)]); v[d]=np.diag(M); return v
class Struct:
    def __init__(S,sizes,levels): # sizes: dict n->(offset,q) ; levels: list of (m, K0, [(c,n,A)])
        S.sz=sizes; S.lev=levels; S.nv=sum(q*(q+1)//2 for _,q in sizes.values())
    def apply(S,y): P={n:smat(y[o:o+q*(q+1)//2],q) for n,(o,q) in S.sz.items()}; return [sum(c*(A@P[n]@A.T) for c,n,A in T) for m,K,T in S.lev]
    def adj(S,Zs):
        g=np.zeros(S.nv)
        for (m,K,T),Z in zip(S.lev,Zs):
            for c,n,A in T: o,q=S.sz[n]; g[o:o+q*(q+1)//2]+=c*svec(A.T@Z@A)
        return g
    def hess(S,Zs,Ws,H):
        N=H.shape[1]
        for (m,K,T),Z,W in zip(S.lev,Zs,Ws):
            ZA=[Z@A for _,_,A in T]; WA=[W@A for _,_,A in T]
            for a,(c,n,A) in enumerate(T):
                for b,(d,k,B) in enumerate(T):
                    on,qn=S.sz[n]; om,qm=S.sz[k]
                    if on>om: continue
                    X=np.ascontiguousarray(A.T@ZA[b]); Y=np.ascontiguousarray(B.T@WA[a]); L_.add(ptr(H),ctypes.c_long(N),ctypes.c_long(on),ctypes.c_long(om),qn,qm,ptr(X),ptr(Y),ctypes.c_double(c*d))
def solve(ST,A,sc,b,E,e,y0,dl0,warm,dmax=1.,tol=1e-5,maxit=100,reg=1e-9,verbose=False,cap=None):
    nv=ST.nv; nc=len(b); t0=time.time(); AE=A@E.T; A=A-AE@E; b=b-AE@e; A=np.c_[A,sc];  # E has orthonormal rows and E y = e : remove the fixed part from every cut
    rs=np.linalg.norm(A,axis=1)/2+1e-14; A=np.asfortranarray(A/rs[:,None]); b=b/rs; N=nv+1; c=np.zeros(N); c[-1]=-1; E=np.c_[E,np.zeros(len(E))]
    H0=np.zeros((N,N)); Bw=np.empty_like(A)
    x=np.r_[y0,dl0]; dlo,m1=warm; s=np.maximum(b-A@x,dlo); lam=m1/s; Ss=[];Zs=[]; K0=[K for _,K,_ in ST.lev]
    for Q,K in zip(ST.apply(x[:-1]),K0): w,V=np.linalg.eigh(Q+K); w=np.maximum(w,dlo); Ss.append((V*w)@V.T); Zs.append((V*(m1/w))@V.T)
    tr=np.array([np.trace(Q) for Q in K0]); I=[np.eye(len(K)) for K in K0]; gt=ST.adj(I) if cap else None; sc_=None
    if cap: st=max(cap-sum(tr)-gt@x[:-1],1.); lt=m1/st
    nn=nc+sum(len(K) for K in K0)+(1 if cap else 0); hist=None
    for it in range(maxit):
        rp=b-A@x-s; rS=[Q+K-S for Q,K,S in zip(ST.apply(x[:-1]),K0,Ss)]; re=e-E@x; g=c+reg*x+A.T@lam; g[:-1]-=ST.adj(Zs)
        if cap: g[:-1]+=lt*gt; rt_=cap-sum(tr)-gt@x[:-1]-st
        mu=(lam@s+sum((Z*S).sum() for Z,S in zip(Zs,Ss))+(lt*st if cap else 0))/nn; nu=np.linalg.lstsq(E.T,-g,rcond=None)[0]; dinf=np.abs(g+E.T@nu).max(); pinf=max(np.abs(rp).max(),max(np.abs(r).max() for r in rS),np.abs(re).max())
        if verbose: print(it,'delta %.6f mu %.1e pinf %.1e dinf %.1e t %.1f'%(x[-1],mu,pinf,dinf,time.time()-t0),flush=True)
        if mu*nn<tol*(1+abs(x[-1])) and pinf<max(1e-9,1e-6*tol) and dinf<max(1e-6,.01*tol): break
        if it==0: rat=mu/max(dinf,1e-12); bx=None; bd=9e9; blam=lam
        if pinf<1e-7 and (bx is None or x[-1]>bx[-1]): bx=x.copy()
        if dinf<bd: bd=dinf; blam=lam.copy(); bgap=mu*nn; stall=0
        else: stall+=1
        if it>30 and stall>=6 and pinf<1e-8: break
        Gs=[];Pi=[];Dg=[]
        try:
            for S,Z in zip(Ss,Zs):
                L=np.linalg.cholesky(S); R=np.linalg.cholesky(Z); u_,d_,vt_=np.linalg.svd(R.T@L); p=(d_**.5)[:,None]*(vt_@sl.solve_triangular(L,np.eye(len(S)),lower=True)); Pi.append(p); Gs.append(p.T@p); Dg.append(d_)   # p = P^-1, G = P^-T P^-1
        except np.linalg.LinAlgError: break
        d=lam/s; np.multiply(A,np.sqrt(d)[:,None],out=Bw); H0[:]=0; ST.hess(Gs,Gs,H0)
        threads(NT); H=sl.blas.dsyrk(1.,Bw,trans=1,lower=1); H+=H0.T; threads(1)
        if cap: H[:-1,:-1]+=(lt/st)*np.outer(gt,gt)
        i=np.diag_indices(N); H[i]+=reg+REGH*np.trace(H)/N; threads(NT)
        try: cf=(sl.cholesky(H,lower=True,check_finite=False,overwrite_a=False),True)
        except np.linalg.LinAlgError: H[i]+=1e-9*np.trace(H)/N; cf=(sl.cholesky(H,lower=True,check_finite=False),True)
        HE=sl.cho_solve(cf,E.T,check_finite=False); threads(1); Sc=E@HE; sf=sl.cho_factor(Sc+1e-14*np.trace(Sc)/len(Sc)*np.eye(len(Sc))); Hs=lambda v:sl.blas.dsymv(1.,H,v,lower=1)
        def direction(sm,corl,corS,cort):
            rc=sm-lam*s-corl; rhs=-g-A.T@((rc-lam*rp)/s); TT=[p.T@((2*(np.diag(sm-d_*d_)-Co))/(d_[:,None]+d_[None]))@p for p,d_,Co in zip(Pi,Dg,corS)]; RZ=[T_-G@r@G for T_,G,r in zip(TT,Gs,rS)]; rhs[:-1]+=ST.adj(RZ)
            if cap: rct=sm-lt*st-cort; rhs[:-1]-=gt*((rct-lt*rt_)/st)
            def kkt(r1,r2): u=sl.cho_solve(cf,r1,check_finite=False); nu=sl.cho_solve(sf,E@u-r2); return u-HE@nu,nu
            dx,nu=kkt(rhs,re)
            for _r in range(REF): r1=rhs-Hs(dx)-E.T@nu; r2=re-E@dx; a_,b_=kkt(r1,r2); dx=dx+a_; nu=nu+b_
           
            ds=rp-A@dx; dl=(rc-lam*ds)/s; dS=[Q+r for Q,r in zip(ST.apply(dx[:-1]),rS)]; dZ=[T_-G@Q@G for T_,G,Q in zip(TT,Gs,dS)]; dZ=[(q+q.T)/2 for q in dZ]
            if cap: dst=rt_-gt@dx[:-1]; dlt=(rct-lt*dst)/st
            else: dst=dlt=0.
            return dx,ds,dl,dS,dZ,dst,dlt
        def step(v,dv,Ms,dMs,v1,dv1):
            a=1.; m=dv<0; lim=[]
            if m.any(): a=min(a,.98*(-v[m]/dv[m]).min()); lim.append(('lp',round((-v[m]/dv[m]).min(),3)))
            if cap and dv1<0: a=min(a,.98*(-v1/dv1)); lim.append(('cap',round(-v1/dv1,3)))
            for S,D in zip(Ms,dMs):
                L=np.linalg.cholesky(S+1e-300*np.eye(len(S))); Q=sl.solve_triangular(L,D,lower=True); Q=sl.solve_triangular(L,Q.T,lower=True); w=np.linalg.eigvalsh((Q+Q.T)/2)[0]
                if w<0: a=min(a,.98/(-w)); lim.append((len(S),round(-1/w,3)))
            step.lim=lim; return a
        try:
            z0=[0*S for S in Ss]; dx,ds,dl,dS,dZ,dst,dlt=direction(0.,0.,z0,0.); s1,l1=(st,lt) if cap else (0,0); ap,ad=step(s,ds,Ss,dS,s1,dst),step(lam,dl,Zs,dZ,l1,dlt)
            mua=((lam+ad*dl)@(s+ap*ds)+sum(((Z+ad*q)*(S+ap*p)).sum() for Z,q,S,p in zip(Zs,dZ,Ss,dS))+((lt+ad*dlt)*(st+ap*dst) if cap else 0))/nn; sg=min(1,max(1e-6,(mua/mu)**3)); sg=max(sg,.3) if min(ap,ad)<.1 else sg
            sm_=min(max(sg*mu,KAP*rat*dinf),2*mu); corS=[]
            for q_,p_,p,G in zip(dZ,dS,Pi,Gs): P_=np.linalg.inv(p); a_=p@p_@p.T; b_=P_.T@q_@P_; q=a_@b_; corS.append((q+q.T)/2)
            dx,ds,dl,dS,dZ,dst,dlt=direction(sm_,dl*ds,corS,dlt*dst); ap=step(s,ds,Ss,dS,s1,dst); lp_=step.lim; ad=step(lam,dl,Zs,dZ,l1,dlt)
            if verbose>1: print('   sg %.1e P %.3f'%(sg,ap),[q for q in lp_ if q[1]<1.2],'D %.3f'%ad,[q for q in step.lim if q[1]<1.2])
        except np.linalg.LinAlgError: break
        x=x+ap*dx; s=s+ap*ds; lam=lam+ad*dl; Ss=[S+ap*p for S,p in zip(Ss,dS)]; Zs=[Z+ad*q for Z,q in zip(Zs,dZ)]
        if cap: st+=ap*dst; lt+=ad*dlt
        if max(ap,ad)<1e-6: break
    if bx is not None and bx[-1]>x[-1]: x=bx
    return x[:-1],x[-1],dict(it=it,gap=mu*nn,pinf=pinf,dinf=dinf,lam=blam/rs,Z=Zs,t=time.time()-t0)
