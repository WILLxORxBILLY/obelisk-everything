"""search for a tight kernel on ALL points (two cells, kappa=1/8), coordinates (w, xi, dl): X = traceless part / N, w = 2/N,
xi = 2 s0 (s+k), dl = s-k ; tr X^3 = 3 dl xi ; |E|^2 = xi^2+dl^2-dl^4 ; m1,m2 = (P - dl^2 +- (xi - w dl))/2 , P=(1-w^2)/2.
functions (2 xi)^a dl^b w^i.   usage full.py desc secs out.pkl seed ; desc = d,am,drop,dg ; env WARM NP TI CX CD"""
import os,sys,time,pickle; import numpy as np
HERE=''; sys.path[:0]=[HERE,HERE+'ten',HERE+'full']
import ipm3; from ipm3 import smat,svec; from forcedcheck import INV
KA=float(eval(os.environ.get('KAPPA','1/8'))); CK=.75+KA; V=3.2+28.8*KA; W0=.5**.5; RIV=int(os.environ.get('RIV','0')); NM='ABCDEFGR'; INVN=dict(A='h3',B='s21',C='e3',D='h2',E='e2')
def mk(d,am,drop,bmax=9): return [(a,b,i) for a in range(am+1) for b in range(min(am-a,bmax)+1) for i in range(d-drop*(a+b)+1)]
def funcs(desc):
    d,am,dr,dg=desc; F={n:mk(d,am,dr) for n in 'ABC'}; F.update({n:mk(d+1,am,dr) for n in 'DE'}); F['F']=mk(d+2,am+dg,dr); F['G']=mk(d+2,am+dg,dr); F['R']=mk(1,1,0); 
    F['G']=sorted(set(F['G'])|{(a+1,b+1,i) for a,b,i in F['A']})  # products with tr X^3 = 3 dl xi
    return F
if os.environ.get('RD'): # richer functions for the term R
    _rd=tuple(int(x) for x in os.environ['RD'].split(',')); _of=funcs
    def funcs(d): F_=_of(d); F_['R']=mk(*_rd); return F_
if os.environ.get('FX'): # richer functions for single blocks, e.g. FX=DE:6,3,1;G:8,4,1
    _fx=[(x.split(':')[0],tuple(int(y) for y in x.split(':')[1].split(','))) for x in os.environ['FX'].split(';')]; _og=funcs
    def funcs(d):
        F_=_og(d)
        for ns,m in _fx:
            for n_ in ns: F_[n_]=sorted(set(F_[n_])|set(mk(*m)))
        F_['G']=sorted(set(F_['G'])|{(a+1,b+1,i) for a,b,i in F_['A']}); return F_
def feat(D,fs): h=2*D['xi']; return np.stack([h**a*D['dl']**b*D['w']**i for a,b,i in fs],1)
def pt(w,xi,dl):
    P=(1-w*w)/2; e=xi-w*dl; return dict(w=w,xi=xi,dl=dl,m1=np.maximum((P-dl*dl+e)/2,0),m2=np.maximum((P-dl*dl-e)/2,0),nE=np.sqrt(np.maximum(xi*xi+dl*dl-dl**4,0)))
def real(r,n,near=.4):
    """real points: s,k >= 0, k <= s0-w/2, s <= s0+w/2, 4 s0^2 = 1-2s^2-2k^2 ; edges and corners often"""
    w=np.where(r.random(n)<.6,r.uniform(.35,1,n),r.random(n)); u=r.random(n); w=np.where(u<.12,0.,np.where(u<.15,1.,w)); kind=r.integers(0,8,n); edge=r.random(n)<.3; s=r.random(n)**r.choice([.5,1,2.5],n)*.75; k=r.random(n)**r.choice([.5,1,2.5],n)*.75
    s=np.where(kind==0,k,s); s=np.where(kind==1,0,s); k=np.where(kind==2,0,k)
    nr=r.random(n)<near; e=r.choice([.01,.03,.08],n); w=np.where(nr,np.clip(W0+e*r.normal(size=n),0,1),w); sc=np.where(nr,e*.8,1.); s,k=np.where(nr,np.abs(r.normal(size=n))*sc*(s>0),s),np.where(nr,np.abs(r.normal(size=n))*sc*(k>0),k); s=np.where(nr&(kind==0),k,s); z=nr&(kind==3); s=np.where(z,0,s);k=np.where(z,0,k)
    # shrink into the region; kinds 4,5 go to the edge m2=0
    def bad(t): S2=1-2*t*t*(s*s+k*k); s0=np.sqrt(np.maximum(S2,0))/2; return (S2<0)|(t*k>s0-w/2)|(t*s>s0+w/2)
    lo=np.zeros(n);hi=np.ones(n)*8
    for _ in range(50): m=(lo+hi)/2; b=bad(m); hi=np.where(b,m,hi); lo=np.where(b,lo,m)
    kind=np.where(edge&(kind!=4),4,kind); t=np.where((kind>=4)&(kind<=5)&~nr,lo,np.minimum(1,lo*r.random(n)**.3+0*lo)); t=np.where(bad(np.ones(n))|((kind>=4)&(kind<=5)&~nr),t,1.); s,k=s*t,k*t; s0=np.sqrt(1-2*s*s-2*k*k)/2; w[0]=W0; s[0]=k[0]=0; s0[0]=.5; return pt(w,2*s0*(s+k),s-k)
class Sys:
    def __init__(S,desc,verbose=True):
        S.desc=desc; S.F=funcs(desc); r=np.random.default_rng(9); D=real(r,3000,0.); S.ref=D; S.Q={}; S.sz={}; S.I={}; o=0
        for n in NM:
            Y=feat(D,S.F[n])/np.sqrt(len(D['w'])); u,s_,vt=np.linalg.svd(Y,full_matrices=False); kp=s_>3e-5*s_[0]; S.Q[n]=vt[kp].T/s_[kp]; q=S.Q[n].shape[1]; S.sz[n]=(o,q); S.I[n]=np.triu_indices(q); o+=q*(q+1)//2
        S.nv=o; one=lambda k,l:[(l,{(k,(),0):1.},{(k,(),0):1.},1.)]; src={n:INV[INVN[n]] for n in INVN}; src.update(F=one('X','15'),G=one('1','0'),R=one('E','15')); lev={}
        def expand(f,g):
            o={}
            for (kd,_,p),x in f.items():
                k,x_=(('1',g[0]+1,g[1]+1,g[2]+p),float(x)*1.5) if kd=='tau' else ((kd,g[0],g[1],g[2]+p),float(x)); o[k]=o.get(k,0)+x_
            return o
        for n in NM:
            by={}
            for l,f,g,c in src[n]: by.setdefault(l,[]).append((f,g,float(c)))
            for l,it in by.items():
                fs=[]; 
                for f,g,c in it:
                    for h in (f,g):
                        if h not in fs: fs.append(h)
                G=np.zeros((len(fs),)*2)
                for f,g,c in it: G[fs.index(f),fs.index(g)]+=c/2; G[fs.index(g),fs.index(f)]+=c/2
                w,U=np.linalg.eigh(G)
                for t in range(len(w)):
                    if abs(w[t])<1e-13: continue
                    cols=[]
                    for g in S.F[n]:
                        col={}
                        for i,f in enumerate(fs):
                            if abs(U[i,t])>1e-15:
                                for k,x in expand(f,g).items(): col[k]=col.get(k,0)+x*U[i,t]
                        cols.append(col)
                    lev.setdefault(l,[]).append((w[t],n,cols))
        S.lev=[]; S.levrows=[]; eq=[]; rh=[]
        for l,T in lev.items():
            rows=sorted({k for _,_,cols in T for col in cols for k in col}|({('1',0,0,2)} if l=='0' else set())); ix={k:i for i,k in enumerate(rows)}; m=len(rows); C=np.zeros((m,m)); kd=[k[0] for k in rows]
            for kk in sorted(set(kd)):
                I=[i for i,z in enumerate(kd) if z==kk]; Y=feat(D,[rows[i][1:] for i in I])*(D['nE'][:,None] if kk in('E','EX') else 1)/np.sqrt(len(D['w'])); u,s_,vt=np.linalg.svd(Y,full_matrices=False); C[np.ix_(I,I)]=np.maximum(s_,1e-7*s_[0])[:,None]*vt
            K0=np.zeros((m,m)); 
            if l=='0': z=ix[('1',0,0,2)]; K0[z,z]=-V/16
            TT=[]; raw=[]
            for c,n,cols in T:
                R=np.zeros((m,len(cols)))
                for j,col in enumerate(cols):
                    for k,x in col.items(): R[ix[k],j]=x
                raw.append((c,n,R@S.Q[n])); TT.append((c,n,C@R@S.Q[n]))
            K0c=C@K0@C.T; U=np.eye(m)
            if l in('0','20'):
                UU=[]
                for w_ in ((W0,1.) if RIV else (W0,)): # the ten words, and at 1/6 also the ten points at radius 1: K - V vanishes on both
                    v=np.array([w_**k[3] if k[1]==0 and k[2]==0 else 0. for k in rows]); uu=np.linalg.solve(C.T,v); uu/=np.linalg.norm(uu); UU.append(uu)
                    for i in range(m):
                        row=np.zeros(S.nv)
                        for c,n,A in TT: o,q=S.sz[n]; row[o:o+q*(q+1)//2]+=c*svec(np.outer(A[i],uu@A))
                        eq.append(row); rh.append(-(K0c@uu)[i])
                UU=np.linalg.qr(np.array(UU).T)[0]; U=np.linalg.svd(np.eye(m)-UU@UU.T)[0][:,:m-UU.shape[1]]
            W=np.concatenate([U.T@A for _,_,A in TT],1); u,s_,_=np.linalg.svd(W,full_matrices=False); g_=s_>1e-7*s_[0]; U=U@u[:,g_]; S.lev.append((U.shape[1],U.T@K0c@U,[(c,n,U.T@A) for c,n,A in TT])); S.levrows.append((l,rows,raw,K0))
            if verbose: print('level',l,'size',m,'->',U.shape[1],'range %.0e'%(s_[g_][-1]/s_[0]),'terms',len(TT),flush=True)
        S.ST=ipm3.Struct(S.sz,S.lev)
        def phi(w,wp,S_,sg,kind,xi=0.,dl=0.):
            Dd=pt(np.array([w,wp]),np.array([xi,0.]),np.array([dl,0.])); T_=lambda q:Dd[q][0]*Dd[q][1]
            if kind=='eq': e2=3/8*S_**2; e3=S_**3/16
            else: e2=S_**2/4+T_('m1')+T_('m2'); e3=(T_('m1')+T_('m2'))*S_/2
            t=sg*S_; L=CK*S_**2-2*e2; r=S.row(Dd,np.array([0]),np.array([1]),dict(A=t**3-2*t*e2+sg*e3,B=t*e2-sg*e3,C=sg*e3,D=t*t-e2,E=e2,F=t-w*wp,G=1.,R=0.)); return r[0],L
        def sE(w,wp,xi=0.,dl=0.): Dd=pt(np.array([w,wp]),np.array([xi,0.]),np.array([dl,0.])); return 4*(Dd['m1'][0]*Dd['m1'][1]*Dd['m2'][0]*Dd['m2'][1])**.25
        sB=lambda w,wp,xi=0.,dl=0.:1+w*wp
        for kind,f,sg in (('eq',sE,1),('eq',sE,-1),('b',sB,1)):
            r0,L0=phi(W0,W0,f(W0,W0),sg,kind); eq.append(r0); rh.append(L0)
            for dv,h in ((np.array([1,0,0.]),1e-4),(np.array([0,1,0.]),2e-4),(np.array([0,0,1.]),2e-4)):
                g=lambda s_:phi(W0+s_*dv[0],W0,f(W0+s_*dv[0],W0,s_*dv[1],s_*dv[2]),sg,kind,s_*dv[1],s_*dv[2]); a,La=g(h); b,Lb=g(-h); eq.append((a-b)/(2*h)); rh.append((La-Lb)/(2*h))
        if RIV: # contact at radius 1: same (S=2), other direction (S=1, also the slope in S), opposite (S=0), and the slope along xi = dl
            for s_,sg in ((2.,1),(1.,1),(0.,1)):
                r0,L0=phi(1.,1.,s_,sg,'b'); eq.append(r0); rh.append(L0); h=1e-4; (a1,b1),(a2,b2)=phi(1.,1.,s_,sg,'b',h,h),phi(1.,1.,s_,sg,'b',2*h,2*h); eq.append((4*a1-3*r0-a2)/(2*h)); rh.append((4*b1-3*L0-b2)/(2*h))
            h=1e-4; (a1,b1),(a2,b2)=phi(1.,1.,1+h,1,'b'),phi(1.,1.,1-h,1,'b'); eq.append((a1-a2)/(2*h)); rh.append((b1-b2)/(2*h))
        E=np.array(eq); e=np.array(rh); sc=np.linalg.norm(E,axis=1)+1e-12; E/=sc[:,None]; e/=sc; u,s_,vt=np.linalg.svd(E,full_matrices=False); rk=(s_>1e-6*s_[0]).sum(); S.E=vt[:rk]; S.e=(u.T@e)[:rk]/s_[:rk]; S.z0=S.E.T@S.e
        if verbose: print('unknowns',S.nv,{n:q for n,(o,q) in S.sz.items()},'equalities',len(e),'rank',rk,'residual %.1e'%np.abs(E@S.z0-e).max(),'sv %.1e %.1e'%(s_[rk-1],s_[rk] if rk<len(s_) else 0),flush=True)
    def val(S,D):
        if 'v' not in D: D['v']={n:feat(D,S.F[n])@S.Q[n] for n in NM}
        return D['v']
    def P(S,z,n): o,q=S.sz[n]; return smat(z[o:o+q*(q+1)//2],q)
    def forms(S,z,D,i,j):
        v=S.val(D); return {n:((v[n]@S.P(z,n))[i]*v[n][j]).sum(1) for n in NM}
    def row(S,D,i,j,cf):
        v=S.val(D); M=np.zeros((len(i),S.nv)); r2=2**.5
        for n,x in cf.items(): a,b=S.I[n]; o=S.sz[n][0]; Fi,Fj=v[n][i],v[n][j]; M[:,o:o+len(a)]=np.where(a==b,Fi[:,a]*Fj[:,b],(Fi[:,a]*Fj[:,b]+Fi[:,b]*Fj[:,a])/r2)*(np.asarray(x)*np.ones(len(i)))[:,None]
        return M
NEWR=int(os.environ.get('NEWR','1')); NTH=float(os.environ.get('NTH','.004'))
EDGE=(.5,.42,.375,.345) # slices of (larger pair product)^(1/2)/S
def worst(P2,P3,top,bot,s,rc=9.): # largest P2 e2 + P3 e3 ; P2 >= |P3| s/2 ; larger pair product <= rc^2
    Z=top*bot; q4=Z**.25; rho=np.sqrt(top); r=s/3.
    for _ in range(24): rr=np.maximum(r,1e-9); r=r-np.clip((3*r+Z/rr**3-s)/np.maximum(3-3*Z/rr**4,1e-3),-.05,.05)
    r=np.minimum(np.maximum(r,np.maximum(q4,s/4)),np.minimum(rho,rc)); r=np.maximum(r,q4); al=np.maximum(2*r,np.where((r>=rho*(1-1e-12))&(s>=2*rho),s/2-P3*(top-bot)/(2*P2),0)); pp=np.where(r>0,Z/np.maximum(r*r,1e-300),0); al=np.minimum(al,np.maximum(s-2*np.sqrt(np.maximum(pp,0)),2*r)); p=r*r; be=s-al; return al*be+p+pp,p*be+pp*al
def limits3(D,i,j): # trace limits on the third invariant at the poles + and -
    e=D['w']-D['dl']; g=D['w']+D['dl']; r2=np.sqrt(e*e+4*D['m2']); r1=np.sqrt(g*g+4*D['m1']); T1=D['m1'][i]*D['m1'][j]; T2=D['m2'][i]*D['m2'][j]; a,b=r2[i]*r2[j],e[i]*e[j]; c_,d=r1[i]*r1[j],g[i]*g[j]; return T1*(a+b)/2+T2*(c_+d)/2,T1*(a-b)/2+T2*(c_-d)/2
def newrule(c,D,i,j,s):
    """1-d arrays. smallest normalised value of: a pole where e3 <= limit ; W+ (L-K+) + W- (L-K-) + 2 S m , W = q/(e3-limit) or 1/(2S)"""
    top=D['m1'][i]*D['m1'][j]; bot=D['m2'][i]*D['m2'][j]; ww=D['w'][i]*D['w'][j]; EE=D['nE'][i]*D['nE'][j]; A,B,C,D_,E,F,G,R=[c[k] for k in NM]; g=A-B+C; rc=EDGE[-1]*s; q=np.minimum(top,rc*rc); lim=limits3(D,i,j); rho=np.sqrt(top)
    def mm(q): # |p-p'|/S <= min(rho/2, q/S)
        hk=np.minimum(rho/2,q/np.maximum(s,1e-9)); ms=np.stack([D_+s*A,D_-s*A,(D_+E+s*B-np.abs(g)*hk)/2,(D_+E-s*B-np.abs(g)*hk)/2]); return ms.min(0),ms.argmin(0),hk
    m,mk,hk=mm(q); fr=np.array([0,.02,.05,.12,.25,.5,1.]); P=[]
    for sg,c3 in ((1,lim[0]),(-1,lim[1])):
        P2=2-sg*(2*A-B)*s-D_+E; P3=sg*g; cs=CK*s*s-sg*A*s**3-D_*s*s-F*(sg*s-ww)-G-np.abs(R)*EE; cap=np.maximum(np.minimum(P3+1.95*np.maximum(P2,1e-3)/np.maximum(s,1e-6),(2*s*np.maximum(m,0)+.3/np.maximum(s,1e-3))/np.maximum(q,1e-9)),0)
        mu=cap*fr[:,None]; f_=lambda mu:worst(np.maximum(P2,1e-3),P3-mu,top,bot,s,rc); e2,e3=f_(mu); ex=e3-c3; lo=np.zeros_like(s); hi=cap.copy()
        for t in range(len(fr)): lo=np.where(ex[t]>0,mu[t],lo)
        for t in range(len(fr)-1,-1,-1): hi=np.where(ex[t]<=0,mu[t],hi)
        cr=(ex[0]>0)&(ex[-1]<=0)
        for _ in range(7): md=(lo+hi)/2; x=f_(md)[1]-c3; lo=np.where(cr&(x>0),md,lo); hi=np.where(cr&(x<=0),md,hi)
        a2,a3=f_(lo); b2,b3=f_(hi); e2=np.r_[e2,a2[None],b2[None]]; e3=np.r_[e3,a3[None],b3[None]]; P.append((e2,e3,e3-c3,cs-P2*e2-P3*e3))
    n=len(s); I=np.arange(n); (a2,a3,ax,av),(b2,b3,bx,bv)=P; W=lambda x:np.where(x>1e-12,np.maximum(q/np.maximum(x,1e-12),1/(2*np.maximum(s,1e-9))),1/(2*np.maximum(s,1e-9))); wa,wb=W(ax),W(bx)
    s1=np.where(ax<=1e-9,av,9.); k1=s1.argmin(0); s2=np.where(bx<=1e-9,bv,9.); k2=s2.argmin(0); t=(wa[:,None]*av[:,None]+wb[None]*bv[None]+2*s*m)/(wa[:,None]+wb[None]); t=t.reshape(-1,n); k3=t.argmin(0); K=len(ax); ia,ib=k3//K,k3%K
    # the other slices: larger pair product in (lo^2, hi^2] : the worst sizes have an equal pair r = lo
    EX=[]
    for hi_,lo_ in zip(EDGE[:-1],EDGE[1:]):
        rr=lo_*s; on=rho>rr; Z=top*bot; r2=np.maximum(rr*rr,1e-300); x2=2*rr*s-3*rr*rr+Z/r2; x3=rr*rr*s-2*rr**3+2*Z/np.maximum(rr,1e-150); qk=np.minimum(top,(hi_*s)**2); Wk=lambda x:np.where(x>1e-12,np.maximum(qk/np.maximum(x,1e-12),1/(2*np.maximum(s,1e-9))),1/(2*np.maximum(s,1e-9))); av_,bv_=[CK*s*s-sg*A*s**3-D_*s*s-F*(sg*s-ww)-G-np.abs(R)*EE-(2-sg*(2*A-B)*s-D_+E)*x2-sg*g*x3 for sg in (1,-1)]; xa,xb=x3-lim[0],x3-lim[1]; ka,kb=Wk(xa),Wk(xb); mq,mkq,hq=mm(qk); tk=np.where(mq>0,(ka*av_+kb*bv_+2*s*mq)/(ka+kb),-9.); c1=np.where(xa<=0,av_,9.); c2=np.where(xb<=0,bv_,9.); EX.append((np.where(on,np.stack([c1,c2,tk]),9.),x2,x3,ka,kb,mkq,hq))
    v=np.stack([s1[k1,I],s2[k2,I],t[k3,I]]); ty=v.argmin(0); v=np.where(m>0,v.min(0),-9.); ia=np.where(ty==0,k1,ia); ib=np.where(ty==1,k2,ib); wa=np.where(ty==0,1.,np.where(ty==1,0.,wa[ia,I])); wb=np.where(ty==1,1.,np.where(ty==0,0.,wb[ib,I])); N_=wa+wb; m2=np.where(ty==2,2*s/N_,0.); o=[v,wa/N_,a2[ia,I],a3[ia,I],wb/N_,b2[ib,I],b3[ib,I],m2,mk,hk]
    for vv,x2,x3,ka,kb,mkq,hq in EX:
        ty=vv.argmin(0); y=vv.min(0); h_=(m>0)&(y<o[0]); wa=np.where(ty==0,1.,np.where(ty==1,0.,ka)); wb=np.where(ty==1,1.,np.where(ty==0,0.,kb)); N_=wa+wb; nw=[y,wa/N_,x2,x3,wb/N_,x2,x3,np.where(ty==2,2*s/N_,0.),mkq,hq]; o=[np.where(h_,p,q_) for p,q_ in zip(nw,o)]
    return tuple(o)
import ctypes
TR=ctypes.CDLL(HERE+'full/trule7.so'); TR.setc(ctypes.c_double(float(os.environ.get('C1','3'))),ctypes.c_double(float(os.environ.get('C2','3'))))
def CUB(D,i,j): # proved rest of the overlap bound: |<E,E'>| <= xi xi' + tr(XX') dl dl' + this
    a=1-D['dl']**2; p=np.sqrt(np.maximum((a-np.sqrt(np.maximum(a*a-4*D['xi']**2,0)))/2,0)); P,Q,d,e,x,y=p[i],p[j],np.abs(D['dl'][i]),np.abs(D['dl'][j]),D['xi'][i],D['xi'][j]; de=d*e; return de*(P+Q)+2*(P*d*y+Q*e*x)+de*(3*P*P+3*Q*Q+5*P*Q+de)
def W2(D,i,j): # |wedge2 x| |wedge2 y|
    N=np.maximum(D['m1']**2+D['m2']**2-4*D['m1']*D['m2']-2*D['xi']**2+(1-D['w']**2)**2/4+((1+D['w']**2)/2-D['dl']**2)**2,0); return np.sqrt(N[i]*N[j])
def trule(c,D,i,j,s):
    n=len(s); lim=limits3(D,i,j); F=np.ascontiguousarray(np.concatenate([c[k] for k in NM]),float); geo=np.ascontiguousarray(np.concatenate([D['m1'][i]*D['m1'][j],D['m2'][i]*D['m2'][j],D['w'][i]*D['w'][j],D['nE'][i]*D['nE'][j],lim[0],lim[1],W2(D,i,j),D['xi'][i]*D['xi'][j],D['dl'][i]*D['dl'][j],CUB(D,i,j)]),float); s=np.ascontiguousarray(s,float); v=np.zeros(n); cut=np.zeros(9*n); inf=np.zeros(n); p=lambda a:a.ctypes.data_as(ctypes.POINTER(ctypes.c_double)); TR.trule(n,p(F),p(geo),p(s),ctypes.c_double(KA),p(v),p(cut),p(inf)); return v,cut.reshape(9,n),inf
def forced(c,D,i,j,s,sg):
    o=forced0(c,D,i,j,s,sg)
    if not NEWR: return o+(np.zeros_like(o[3],bool),None)
    near=((D['w'][i]-W0)**2+(D['w'][j]-W0)**2+D['xi'][i]**2+D['xi'][j]**2)<.003; bad_=(2-sg*(2*c['A']-c['B'])[:,None]*s-(c['D']-c['E'])[:,None])<np.abs(c['A']-c['B']+c['C'])[:,None]*s+.02; M=((o[3]<NTH)|(bad_&(o[3]<8)))&~near[:,None]; aux=None; sl=o[3]; us=np.zeros_like(M)
    if M.any():
        a,b=np.where(M); v,cut,_=trule({k:x[a] for k,x in c.items()},D,i[a],j[a],s[a,b]); g=np.ones(len(v),bool); b_=g; sl=sl.copy(); sl[a[g],b[g]]=np.where(b_[g],v[g],np.maximum(v[g],sl[a[g],b[g]])); us[a[g],b[g]]=True; aux=[np.zeros(M.shape) for _ in range(9)]
        for x,y in zip(aux,cut): x[a[g],b[g]]=y[g]
    return o[:3]+(sl,)+o[4:]+(us,aux)
C1_=float(os.environ.get('C1','3'))
def forced0(c,D,i,j,s,sg):
    g=lambda n:c[n][:,None]; top=(D['m1'][i]*D['m1'][j])[:,None]; bot=(D['m2'][i]*D['m2'][j])[:,None]; Z=top*bot; q4=Z**.25; rho=np.sqrt(top); r=s/3.; feas=s>=4*q4*(1-1e-12)
    for _ in range(30): rr=np.maximum(r,1e-9); r=np.where(feas,r-np.clip((3*r+Z/rr**3-s)/np.maximum(3-3*Z/rr**4,1e-3),-.05,.05),q4)
    r=np.minimum(np.maximum(r,q4),rho); ww=(D['w'][i]*D['w'][j])[:,None]; EE=(D['nE'][i]*D['nE'][j])[:,None]; EX=np.minimum((D['xi'][i]*D['xi'][j])[:,None],EE); EE=np.clip(EX+(sg*s-ww)*(D['dl'][i]*D['dl'][j])[:,None]+C1_*CUB(D,i,j)[:,None],0,EE); gg=g('A')-g('B')+g('C'); P2=np.maximum(2-sg*(2*g('A')-g('B'))*s-g('D')+g('E'),1e-3); P3=sg*gg; al=np.maximum(2*r,np.where(r>=rho*(1-1e-12),s/2-P3*(top-bot)/(2*P2),0)); pp=np.where(r>0,Z/np.maximum(r*r,1e-300),0); al=np.minimum(al,np.maximum(s-2*np.sqrt(np.maximum(pp,0)),2*r)); p=r*r; be=s-al; e2=al*be+p+pp; e3=p*be+pp*al; L=CK*s*s-2*e2; Rs=np.where(c['R']>=0,1.,-1.)
    K=sg*(g('A')*(s**3-2*s*e2+e3)+g('B')*(s*e2-e3)+g('C')*e3)+g('D')*(s*s-e2)+g('E')*e2+g('F')*(sg*s-ww)+g('G')+np.abs(g('R'))*EE; tm=np.minimum(s,1+sg*ww); Vv=[0*s];TA=[0*s];KD=[0*s]
    for kd,cc,dd,fac in ((1,-sg*g('A'),g('D'),2.),(2,-sg*g('B'),g('D')+g('E')-np.abs(gg)*rho/2,1.)):
        for tau in (0*s,tm,np.clip((s+dd/np.where(np.abs(cc)<1e-9,1e-9,cc))/2,0,tm)): Vv.append(fac*s*(s-tau)*(cc*tau-dd)); TA.append(tau); KD.append(0*s+kd)
    Vv=np.stack(Vv); k=Vv.argmax(0)[None]; co=np.take_along_axis(Vv,k,0)[0]; return e2,e3,L,np.where(feas,L-K-co,9.),np.take_along_axis(np.stack(KD),k,0)[0],np.take_along_axis(np.stack(TA),k,0)[0],np.sign(gg)[:,0],rho[:,0],Rs
def rowcut(S,D,i,j,s,q,sg): # q = tuple picked from forced
    e2,e3,L,_,kd,tau,gs,rho,Rs,us,aux=q; t=sg*s; c1=2*s*(s-tau)*(kd==1); c2=s*(s-tau)*(kd==2); h=rho/2*gs
    cf=dict(A=t**3-2*t*e2+sg*e3-c1*sg*tau+c2*h,B=t*e2-sg*e3-c2*sg*tau-c2*h,C=sg*e3+c2*h,D=t*t-e2-c1-c2,E=e2-c2,F=t-D['w'][i]*D['w'][j])
    if aux is not None and np.any(us):
        cf={k:np.where(us,aux[a],cf[k]) for a,k in enumerate('ABCDEF')}; L=np.where(us,aux[7],L)
    EE=D['nE'][i]*D['nE'][j]; EX=np.minimum(D['xi'][i]*D['xi'][j],EE); q4=(D['m1'][i]*D['m1'][j]*D['m2'][i]*D['m2'][j])**.25; EE=np.clip(EX+(t-D['w'][i]*D['w'][j])*D['dl'][i]*D['dl'][j]+C1_*CUB(D,i,j),0,EE)
    if aux is not None and np.any(us): EE=np.where(us,aux[8],EE)
    return S.row(D,i,j,dict(cf,G=1.,R=Rs*EE)),L
CX=float(os.environ.get('CX','8')); CD=float(os.environ.get('CD','0'))
def dist(D,i,j,s,sg):
    w,v=D['w'][i][:,None],D['w'][j][:,None]; q4=4*(D['m1'][i]*D['m1'][j]*D['m2'][i]*D['m2'][j])[:,None]**.25; hi=np.sqrt((1+w*w)*(1+v*v)); b=(w-W0)**2+(v-W0)**2+(CX*(D['xi'][i]**2+D['xi'][j]**2)+CD*(D['dl'][i]**2+D['dl'][j]**2))[:,None]; a=b+np.maximum(s-q4,0)
    a=np.minimum(a,b+np.maximum(hi-s,0)) if sg>0 else np.where(b<.003,a,np.minimum(a,b+np.maximum(hi-s,0)))
    if RIV: c_=(1-w)+(1-v)+(CX*(D['xi'][i]**2+D['xi'][j]**2))[:,None]; a=np.minimum(a,c_+0*s)
    return (.3+w*v)*np.minimum(1,3*a)
def sgrid(D,i,j,m,r):
    lo=4*(D['m1'][i]*D['m1'][j]*D['m2'][i]*D['m2'][j])[:,None]**.25; hi=np.sqrt((1+D['w'][i]**2)*(1+D['w'][j]**2))[:,None]; rho=np.sqrt(D['m1'][i]*D['m1'][j])[:,None]; x=((np.arange(m)+r.random(m))/m)**1.4; h=3*rho+(D['m2'][i]*D['m2'][j])[:,None]/np.maximum(rho,1e-9); f=np.array([0,1e-4,1e-3,.01,.03]); s=np.concatenate([lo+(hi-lo)*x,h,4*rho,lo+(hi-lo)*f,hi-(hi-lo)*f,1+(D['w'][i]*D['w'][j])[:,None]],1); return np.clip(s,lo,hi)
def master(S,rows,rhs,sc,Rr,zw=None,dw=0.,TI=None,cap=float(os.environ.get('CAP','20')),tol=1e-5,mx=110):
    TI=float(os.environ.get('TI','1e-9')) if TI is None else TI; A=rows; b=rhs; q=sc
    if len(Rr): A=np.r_[A,-Rr]; b=np.r_[b,np.full(len(Rr),1.95)]; q=np.r_[q,np.zeros(len(Rr))]
    ST=ipm3.Struct(S.sz,[(m,K-TI*np.eye(m),T) for m,K,T in S.lev]); best=None
    for wm in ((1e-1,1e-1),):
        x,d,inf=ipm3.solve(ST,A,q,b,S.E,S.e,S.z0,-.01,wm,cap=cap,tol=tol,maxit=mx)
        if best is None or inf['gap']<best[2]['gap']: best=(x,d,inf)
        if inf['gap']<3*max(tol,1e-4): break
    return best
def oracle(S,z,D,i,j,s,dl,nmax,XY):
    c=S.forms(z,D,i,j); info=[]; R=[];b=[];q=[];xy=[]
    for sg in (1,-1):
        o=forced(c,D,i,j,s,sg); d=dist(D,i,j,s,sg); f=np.where(o[3]>8,9.,o[3]); x=np.where(d<3e-7,9,f/np.maximum(d,1e-9)); m=x.argmin(1); v=x[np.arange(len(i)),m]; k=np.argsort(v)[:nmax]; k=k[v[k]<dl-1e-5]; info.append((v.min(),(v<dl-1e-4).mean())); m=m[k]
        if len(k): pk=lambda a:a[k,m] if a.ndim==2 else a[k]; r_,b_=rowcut(S,D,i[k],j[k],s[k,m],tuple(pk(a) for a in o[:9])+(o[9][k,m],None if o[10] is None else [a[k,m] for a in o[10]]),sg); R.append(r_);b.append(b_);q.append(d[k,m]);xy.append(np.c_[np.full(len(k),sg),D['w'][i[k]],D['w'][j[k]],D['xi'][i[k]],D['xi'][j[k]],D['dl'][i[k]],D['dl'][j[k]],s[k,m],v[k]])
    # P2 condition at S = Smax
    hi=np.sqrt((1+D['w'][i]**2)*(1+D['w'][j]**2)); g=c['A']-c['B']+c['C']; Rr=[]
    for sg in (1,-1):
        tt_=D['w'][i]*D['w'][j]+sg; p=2-tt_*(2*c['A']-c['B'])-c['D']+c['E']-.05; k=np.argsort(p)[:40]; k=k[p[k]<1e-7]; info.append((p.min(),0))
        if len(k): h=tt_[k]; Rr.append(S.row(D,i[k],j[k],dict(A=-2*h,B=h,D=-1.,E=1.)))
    return R,b,q,xy,Rr,info
def cutsat(S,z,XY):
    """rows for given points XY=(sg,w,w',xi,xi',dl,dl',S,.) with the forced spectrum at z"""
    n=len(XY); R=np.zeros((n,S.nv)); b=np.zeros(n); q=np.zeros(n); D=pt(np.r_[XY[:,1],XY[:,2]],np.r_[XY[:,3],XY[:,4]],np.r_[XY[:,5],XY[:,6]]); i=np.arange(n); j=i+n; c=S.forms(z,D,i,j)
    for sg in (1,-1):
        k=np.where(XY[:,0]==sg)[0]; 
        if not len(k): continue
        cc={a:v[k] for a,v in c.items()}; s=XY[k,7:8]; o=forced(cc,D,i[k],j[k],s,sg); pk=lambda a:a[:,0] if a.ndim==2 else a; r_,b_=rowcut(S,D,i[k],j[k],s[:,0],tuple(pk(x) for x in o[:9])+(o[9][:,0],None if o[10] is None else [a[:,0] for a in o[10]]),sg); R[k]=r_; b[k]=b_; q[k]=dist(D,i[k],j[k],s,sg)[:,0]
    return R,b,q
def worker(a):
    seed,z,dl,n,nmax,reps,hard=a; r=np.random.default_rng(seed); S=G_S; out=[]; Rr=[]; w=[9,9,9]; fr=0
    for rep in range(reps):
        if hard is not None and rep%3==2 and len(hard): q=hard[r.integers(0,len(hard),2500)]; q=q+r.normal(size=q.shape)*r.choice([0,.003,.02,.06],size=(len(q),1))*(r.random(q.shape)<.6); D=clip(np.r_[q[:,1],q[:,2]],np.r_[q[:,3],q[:,4]],np.r_[q[:,5],q[:,6]]); i=np.arange(len(q)); j=i+len(q); lo=4*(D['m1'][i]*D['m1'][j]*D['m2'][i]*D['m2'][j])**.25; hi=np.sqrt((1+D['w'][i]**2)*(1+D['w'][j]**2)); s=np.stack([np.clip(q[:,7],lo,hi),lo,lo+.03*(hi-lo),lo+.1*(hi-lo),hi],1)
        else: D=real(r,n); i,j=np.triu_indices(n); s=sgrid(D,i,j,10,r)
        c=S.forms(z,D,i,j)
        for sg in (1,-1):
            o=forced(c,D,i,j,s,sg); d=dist(D,i,j,s,sg); f=np.where(o[3]>8,9.,o[3]); x=np.where(d<3e-7,9,f/np.maximum(d,1e-9)); m=x.argmin(1); v=x[np.arange(len(i)),m]; k=np.argsort(v)[:nmax]; k=k[v[k]<dl-1e-5]; w[0 if sg>0 else 1]=min(w[0 if sg>0 else 1],v.min()); fr=max(fr,(v<dl-1e-4).mean()); m=m[k]
            if len(k): out.append(np.c_[np.full(len(k),sg),D['w'][i[k]],D['w'][j[k]],D['xi'][i[k]],D['xi'][j[k]],D['dl'][i[k]],D['dl'][j[k]],s[k,m],v[k]])
        hi=np.sqrt((1+D['w'][i]**2)*(1+D['w'][j]**2)); g=c['A']-c['B']+c['C']
        for sg in (1,-1):
            tt_=D['w'][i]*D['w'][j]+sg; p=2-tt_*(2*c['A']-c['B'])-c['D']+c['E']-.05; k=np.argsort(p)[:15]; k=k[p[k]<1e-7]; w[2]=min(w[2],p.min())
            if len(k): h=tt_[k]; Rr.append(S.row(D,i[k],j[k],dict(A=-2*h,B=h,D=-1.,E=1.)))
    # hunt around the words: pairs on spheres of radius rho, S at the contact, resampled around the worst directions
    for sg,kind in ((1,0),(-1,0),(1,1)):
        m=2500; Y=r.uniform(-1,1,(m,6)); keep=[]
        for it in range(5):
            if it: b=Y[np.argsort(v)[:m//8]]; Y=b[r.integers(0,len(b),m)]+r.normal(size=(m,6))*r.choice([.03,.1,.3],size=(m,1))
            Y=Y.copy(); Y[:,[1,4]]=np.abs(Y[:,[1,4]]); Y[:,2]=np.clip(Y[:,2],-Y[:,1],Y[:,1]); Y[:,5]=np.clip(Y[:,5],-Y[:,4],Y[:,4]); Y/=np.abs(Y).max(1)[:,None]; rh=r.choice([.00015,.0012,.01,.03],m); x=Y*rh[:,None]; D=pt(np.r_[W0+x[:,0],W0+x[:,3]],np.r_[x[:,1],x[:,4]],np.r_[x[:,2],x[:,5]]); i=np.arange(m); j=i+m; s=(np.sqrt((1+D['w'][i]**2)*(1+D['w'][j]**2)) if kind else 4*(D['m1'][i]*D['m1'][j]*D['m2'][i]*D['m2'][j])**.25)[:,None]
            c=S.forms(z,D,i,j); f=forced(c,D,i,j,s,sg)[3][:,0]; d=dist(D,i,j,s,sg)[:,0]; v=f/np.maximum(d,1e-14); w[0 if sg>0 else 1]=min(w[0 if sg>0 else 1],v.min()); keep.append(np.c_[np.full(m,sg),D['w'][i],D['w'][j],D['xi'][i],D['xi'][j],D['dl'][i],D['dl'][j],s[:,0],v])
        q=np.concatenate(keep); q=q[np.argsort(q[:,8])]; q=q[q[:,8]<dl-1e-5]; out.append(q[:30]); 
        if len(q)>30: out.append(q[30+r.permutation(len(q)-30)[:30]])
    if RIV: # hunt around the contact at radius 1:  s,k >= 0 small, 1-w >= what the signs require
        m=6000; rh=10.**r.uniform(-4.5,-1.3,m); P_=[]
        for _ in (0,1): s_=rh**r.choice([.5,1.],m)*r.random(m)*(r.random(m)<.7); k_=rh*r.random(m)*(r.random(m)<.5); sm=np.sqrt(1-2*s_**2-2*k_**2); w_=np.minimum(sm-2*k_,1)-rh*r.random(m)*(r.random(m)<.7); P_.append((np.clip(w_,0,1),sm*(s_+k_),s_-k_))
        D=pt(*[np.r_[a,b] for a,b in zip(*P_)]); i=np.arange(m); j=i+m; lo=4*(D['m1'][i]*D['m1'][j]*D['m2'][i]*D['m2'][j])**.25; hi=np.sqrt((1+D['w'][i]**2)*(1+D['w'][j]**2)); ww=D['w'][i]*D['w'][j]; u=r.integers(0,3,m); s=np.where(u==0,hi-rh*r.random(m)*(r.random(m)<.6),np.where(u==1,ww+rh**r.choice([.5,1.],m)*r.normal(size=m)*(r.random(m)<.7),lo+rh*r.random(m)*(r.random(m)<.6))); s=np.clip(s,lo,hi)[:,None]; c=S.forms(z,D,i,j)
        for sg in (1,-1): f=forced(c,D,i,j,s,sg)[3][:,0]; d=dist(D,i,j,s,sg)[:,0]; v=np.where(d<1e-7,9.,f/np.maximum(d,1e-14)); w[0 if sg>0 else 1]=min(w[0 if sg>0 else 1],v.min()); q=np.c_[np.full(m,sg),D['w'][i],D['w'][j],D['xi'][i],D['xi'][j],D['dl'][i],D['dl'][j],s[:,0],v]; q=q[np.argsort(v)]; q=q[q[:,8]<dl-1e-5]; out.append(q[:60]); out.append(q[60:][r.permutation(max(len(q)-60,0))[:60]])
    import adv9m as adv3 # adversary: many independent local descents in cube coordinates
    for start in (0,1,2):
        if start==2 and (hard is None or not len(hard)): continue
        q=adv3.descend(S,z,r,20000 if start<2 else 6000,3500,60,start,(pt,forced,dist),hard); 
        for sg in (1,-1): v=q[q[:,0]==sg,8]; w[0 if sg>0 else 1]=min(w[0 if sg>0 else 1],v.min())
        q=q[q[:,8]<dl-1e-5]; o_=np.argsort(q[:,8])[:400]; out.append(q[o_]); rest=np.setdiff1d(np.arange(len(q)),o_); out.append(q[r.permutation(rest)[:250]])
    return np.concatenate(out) if out else np.zeros((0,9)),np.concatenate(Rr) if Rr else np.zeros((0,S.nv)),w,fr
def embed(S,P):
    z=np.zeros(S.nv)
    for n in NM:
        o,q=P['sz'][n]; Mo=P['Q'][n]@smat(P['z'][o:o+q*(q+1)//2],q)@P['Q'][n].T; ix={tuple(f):t for t,f in enumerate(S.F[n])}; I=[ix[tuple(f)] for f in P['F'][n]]; M=np.zeros((len(S.F[n]),)*2); M[np.ix_(I,I)]=Mo; Qi=np.linalg.pinv(S.Q[n]); o,q=S.sz[n]; z[o:o+q*(q+1)//2]=svec(Qi@M@Qi.T)
    return z
NXM=int(os.environ.get('NXM','2400'))
def thin(X,Y=None,e=.03): # keep the worst first; drop points closer than e*(distance to the word contact) to a kept one
    from scipy.spatial import cKDTree
    rad=lambda q:np.minimum(.3,np.maximum(np.minimum(np.abs(q[:,1:7]-[W0,W0,0,0,0,0]).max(1),np.abs(q[:,1:7]-[1,1,0,0,0,0]).max(1) if RIV else 9.),1e-5)); keep=np.zeros(len(X),bool); lr=np.floor(np.log2(rad(X))*1.0)
    for s in (1,-1):
        for l in np.unique(lr):
            k=np.where((X[:,0]==s)&(lr==l))[0]
            if not len(k): continue
            q=X[k][:,1:8]/2.**l; t=cKDTree(q); dead=np.zeros(len(k),bool)
            if Y is not None:
                y=Y[(Y[:,0]==s)][:,1:8]/2.**l
                if len(y): dead|=cKDTree(y).query(q,k=1)[0]<e/3
            for a in np.argsort(X[k,8]):
                if dead[a]: continue
                keep[k[a]]=True; dead[t.query_ball_point(q[a],e)]=True
    return keep
def permanent(r,h=.085): # same-kind pairs on a net of the whole space of points, edges included ; several S
    a=real(r,40000,0.); T=np.c_[a['w'],a['xi'],a['dl']]; e=(np.abs(T[:,1]-np.abs(T[:,2])*np.sqrt(np.maximum(1-2*T[:,2]**2,0)))<.004)|(a['m2']<1e-4)|(T[:,0]<.01); T=np.r_[T[e],T[~e]]; keep=[]; 
    K=np.zeros((0,3))
    for t in T[:12000]:
        if not len(K) or ((K-t)**2).sum(1).min()>h*h: K=np.r_[K,t[None]]
    w,xi,dl=K.T; P=pt(w,xi,dl); lo=4*(P['m1']*P['m2'])**.5; hi=1+w*w; near=(w-W0)**2*2+2*xi**2<.004; out=[]
    for sg,u in ((1.,1.),(1.,.9),(1.,.75),(1.,.5),(1.,.25),(-1.,.15),(-1.,.4)): s_=lo+(hi-lo)*u; out.append(np.c_[np.full(len(w),sg),w,w,xi,xi,dl,dl,s_,0*w][~near])
    # fine sets on the edges: smallest and largest xi at w=0 and w=1/3.. , and the largest |dl| at every w
    T=[]
    for w0 in (0.,.06,.12,.18,.24,.3,.37,.44,.52,.6,.7,.8,.9): q=np.sqrt(6-2*w0*w0); rp=np.sqrt((1-w0*w0)/2); a_,b_=-min((q-2*w0)/6,rp),min((q+2*w0)/6,rp); d_=np.linspace(a_,b_,34 if w0==0 else 14); T+=[(w0,0.,x) for x in d_]+[(w0,9.,x) for x in d_]
    for w0 in np.linspace(0,1,34): q=np.sqrt(6-2*w0*w0); rp=np.sqrt((1-w0*w0)/2); T+=[(w0,9.,-min((q-2*w0)/6,rp)),(w0,9.,min((q+2*w0)/6,rp))]
    T=np.array(T); P=clip(T[:,0],T[:,1],T[:,2]); w,xi,dl=P['w'],P['xi'],P['dl']; lo=4*(P['m1']*P['m2'])**.5; hi=1+w*w; g=(w-W0)**2*2+2*xi**2>.004
    for sg,u in ((1.,1.),(1.,.94),(1.,.87),(1.,.8),(1.,.7),(1.,.55),(1.,.4),(1.,.2),(-1.,.1),(-1.,.3)): out.append(np.c_[np.full(len(w),sg),w,w,xi,xi,dl,dl,lo+(hi-lo)*u,0*w][g])
    # mixed pairs of far points (w=0): a net of kinds against each other, small S
    a=real(np.random.default_rng(6),20000,0.); q=clip(0*a['w'],a['xi'],a['dl']); T=np.c_[q['xi'],q['dl']]; e=T[:,0]<np.abs(T[:,1])*np.sqrt(np.maximum(1-2*T[:,1]**2,0))+.004; T=np.r_[T[e],T[~e]]; K=T[:1]
    for t in T[:6000]:
        if ((K-t)**2).sum(1).min()>.095**2: K=np.r_[K,t[None]]
    i,j=np.triu_indices(len(K)); w=np.zeros(len(i)); P,Q=pt(w,K[i,0],K[i,1]),pt(w,K[j,0],K[j,1]); lo=4*(P['m1']*Q['m1']*P['m2']*Q['m2'])**.25
    for sg in (1.,-1.):
        for u in (0.,.04,.12,.3): out.append(np.c_[np.full(len(i),sg),w,w,K[i,0],K[j,0],K[i,1],K[j,1],lo+(1-lo)*u,w])
    return np.concatenate(out)
def ratio(S,z,X): # slack / distance for rows (pole w w2 xi xi2 dl dl2 S)
    n=len(X); D=pt(np.r_[X[:,1],X[:,2]],np.r_[X[:,3],X[:,4]],np.r_[X[:,5],X[:,6]]); i=np.arange(n); j=i+n; c=S.forms(z,D,i,j); s=X[:,7:8]; out=np.zeros(n)
    for sg in (1,-1): k=X[:,0]==sg; o=forced({a:v[k] for a,v in c.items()},D,i[k],j[k],s[k],sg)[3][:,0]; d=dist(D,i[k],j[k],s[k],sg)[:,0]; out[k]=np.where(d>1e-6,o/np.maximum(d,1e-9),9.)
    return out
EXA=.003; PCUT=float(os.environ.get('PCUT','.12')); NCP=int(os.environ.get('NCP','3')); KEEP=float(os.environ.get('KEEP','.35')); NPR=int(os.environ.get('NPR','4')); BEST=[-9.]; OKS=[0]
def close_pairs(S,z,r,N=60000,keep=1500,steps=14,free=False): # pairs of nearly the same kind: dense sampling, then random descent
    a=real(r,N,.05); w,xi,dl=a['w'],a['xi'],a['dl']; m=len(w); h=r.choice([0,1e-3,1e-2,.05],m); E=lambda x,h_:x+h_*r.normal(size=len(x)); b=clip(E(w,h),E(xi,h),E(dl,h)); a2_=real(r,m,.05); b=a2_ if free and len(a2_['w'])==m else b; mk_=lambda w,xi,dl,w2,x2,d2,sg,u: None
    def pack(w,xi,dl,w2,x2,d2,sg,u):
        P,Q=pt(w,xi,dl),pt(w2,x2,d2); lo=4*(P['m1']*Q['m1']*P['m2']*Q['m2'])**.25; hi=np.sqrt((1+w*w)*(1+w2*w2)); return np.c_[sg,w,w2,xi,x2,dl,d2,lo+(np.maximum(hi,lo)-lo)*u,0*w]
    u=r.random(m)**r.choice([.15,1,3],m); sg=np.where(r.random(m)<.75,1.,-1.); X=pack(w,xi,dl,b['w'],b['xi'],b['dl'],sg,u); v=ratio(S,z,X); k=np.argsort(v)[:keep]; X,v,u=X[k],v[k],u[k]
    for t in range(steps):
        h=.05*.7**t; P=clip(E(X[:,1],h),E(X[:,3],h),E(X[:,5],h)); Q=clip(E(X[:,2],h),E(X[:,4],h),E(X[:,6],h)); u1=np.clip(E(u,h),0,1); Y=pack(P['w'],P['xi'],P['dl'],Q['w'],Q['xi'],Q['dl'],X[:,0],u1); y=ratio(S,z,Y); g=y<v; X[g],v[g],u[g]=Y[g],y[g],u1[g]
    return X,v
def run(S,T,out,seed,n,mx,warm):
    global G_S; import multiprocessing as mp; HX=[np.loadtxt(HERE+'full/'+f,ndmin=2)[:,:9] for f in os.environ.get('HXY','').split(',') if f]; r=np.random.default_rng(seed); t0=time.time(); G_S=S; pool=mp.get_context('fork').Pool(NPR); z=S.z0; dl=0.; Rr=np.zeros((0,S.nv)); y=None
    if warm:
        XY=[]
        for f in warm.split(','):
            P=pickle.load(open(f if f[0]=='/' else HERE+'full/'+f,'rb'))
            if isinstance(P,tuple): x=P[6]; q=(1-x[:,1:3]**2)/2; XY.append(np.c_[x[:,0:3],q[:,0]*x[:,3],q[:,1]*x[:,4],0*x[:,3:5],x[:,7],x[:,8]])
            else:
                XY.append(P['XY']); 
                if P['desc']==S.desc and P.get('nv')==S.nv and dl==0.: z,dl,Rr=P['z'],P['dl'],P['Rr']; y=1
                elif y is None and 'Q' in P: z=embed(S,P); y=2
        if y==2: y=3
        XY=np.concatenate(XY+HX); XY=XY[np.unique(XY[:,:8].round(12),axis=0,return_index=True)[1]]; rl=lambda w,d:((w-2*d)**2+2*d*d<=1+1e-9)&(d*d<=(1-w*w)/2+1e-9); g=rl(XY[:,1],XY[:,5])&rl(XY[:,2],XY[:,6]); XY=XY[g]; k=thin(XY,None,.01); print('conditions',len(XY),'after thinning',k.sum(),flush=True); XY=XY[k]; y=2 if y==1 else y
    else: XY=np.zeros((0,9))
    if y is None: 
        D=real(r,130); i,j=np.triu_indices(130); s=sgrid(D,i,j,14,r)
        for sg in (1,-1): k=r.permutation(len(i))[:2200]; m=r.integers(0,s.shape[1],len(k)); XY=np.r_[XY,np.c_[np.full(len(k),sg),D['w'][i[k]],D['w'][j[k]],D['xi'][i[k]],D['xi'][j[k]],D['dl'][i[k]],D['dl'][j[k]],s[k,m],0*k]]
    if os.environ.get('ZW'): # start from a good kernel of a nearby price, moved onto the contact conditions of this price
        z=embed(S,pickle.load(open(HERE+'full/'+os.environ['ZW'],'rb'))); z=z+S.E.T@(S.e-S.E@z); y=3; dl=0.; print('start from',os.environ['ZW'],'shifted; equalities hold to %.0e'%np.abs(S.E@z-S.e).max(),flush=True)
    rows,rhs,sc=cutsat(S,z*(0 if y is None else 1),XY); g=sc>1e-9; rows,rhs,sc,XY=rows[g],rhs[g],sc[g],XY[g]
    if y is None: z,dl,inf=master(S,rows,rhs,sc,Rr,tol=1e-4); print('start cuts %d delta %.5f it%d gap%.0e t=%.0f'%(len(rhs),dl,inf['it'],inf['gap'],time.time()-t0),flush=True); y=inf['lam'][:len(rows)]; pickle.dump(dict(z=z,dl=dl,XY=XY,Rr=Rr,y=y,desc=S.desc,nv=S.nv,Q=S.Q,F=S.F,sz=S.sz),open(HERE+'full/'+out,'wb'))
    MIX=float(os.environ.get('MIX','.5')); fr=1.
    if os.environ.get('FRESH'): # the warm kernel belongs to another kappa: keep only its conditions, solve first
        z,dl,inf=master(S,rows,rhs,sc,np.zeros((0,S.nv)),tol=1e-3); rows,rhs,sc=cutsat(S,z,XY); g=sc>1e-9; rows,rhs,sc,XY=rows[g],rhs[g],sc[g],XY[g]; z,dl,inf=master(S,rows,rhs,sc,np.zeros((0,S.nv)),tol=3e-4); Rr=np.zeros((0,S.nv)); y=inf['lam'][:len(rows)]; print('fresh start: conditions %d delta %.5f gap %.0e t=%.0f'%(len(rhs),dl,inf['gap'],time.time()-t0),flush=True)
        pickle.dump(dict(z=z,zb=z,zq=z,wq=np.zeros(3),dl=dl,XY=XY,Rr=Rr,y=y,desc=S.desc,nv=S.nv,Q=S.Q,F=S.F,sz=S.sz),open(HERE+'full/'+out,'wb'))
        if os.environ.get('FRESH')=='only': pool.terminate(); return
    zb=z; PX=permanent(np.random.default_rng(4)); PO=[]; print('permanent conditions',len(PX),flush=True)
    for rd in range(1000):
        zq=zb; res=pool.map(worker,[(int(r.integers(1<<30)),zb,dl,n,int(os.environ.get('NC','90')),6,XY[:,:9] if rd else None) for _ in range(NPR)]); nx=np.concatenate([q[0] for q in res]); w=np.min([q[2] for q in res],0); fr=max(q[3] for q in res)
        cp_=[close_pairs(S,zb,r,N=50000,keep=1000,free=bool(t_%2)) for t_ in range(NCP)]; cX=np.concatenate([q[0] for q in cp_]); cv=np.concatenate([q[1] for q in cp_]); g=cv<dl*.6; cX[:,8]=cv; w[0]=min(w[0],cv[cX[:,0]>0].min()); w[1]=min(w[1],cv[cX[:,0]<0].min() if (cX[:,0]<0).any() else 9); print('close pairs: least %.4f, below %d'%(cv.min(),g.sum()),end=' '); nx=np.concatenate([nx,cX[g]])
        if min(w[0],w[1])>BEST[0]: BEST[0]=min(w[0],w[1]); pickle.dump(dict(z=zb,zb=zb,wq=w,dl=dl,desc=S.desc,nv=S.nv,Q=S.Q,F=S.F,sz=S.sz),open(HERE+'full/best_'+out,'wb')); print('[best %.4f]'%BEST[0],end=' ')
        if min(w[0],w[1])>.0009: OKS[0]+=1; pickle.dump(dict(z=zb,zb=zb,wq=w,dl=dl,desc=S.desc,nv=S.nv,Q=S.Q,F=S.F,sz=S.sz),open(HERE+'full/ok%d_'%OKS[0]+out,'wb'))
        k=thin(nx,XY); print('new',len(nx),'after thinning',k.sum(),end=' ',flush=True); nx=nx[k]
        if len(nx)>NXM: pr=nx[:,8]*np.exp(.0*r.normal(size=len(nx))); hv=np.argsort(pr)[:NXM//2]; rest=np.setdiff1d(np.arange(len(nx)),hv); nx=nx[np.r_[hv,r.choice(rest,NXM-NXM//2,replace=False)]]
        if len(nx): a,b,c=cutsat(S,zb,nx); g=(c>1e-9); rows=np.concatenate([rows,a[g]]);rhs=np.concatenate([rhs,b[g]]);sc=np.concatenate([sc,c[g]]);XY=np.concatenate([XY,nx[g]])
        Rr=np.concatenate([Rr]+[q[1] for q in res])[-1200:]; p1=cutsat(S,zb,PX); rq=(p1[1]-p1[0]@zb)/np.maximum(p1[2],1e-9); kq=rq<PCUT; p1=[a[kq] for a in p1]; PO.append(p1); PO[:]=PO[-3:]; pk_=[np.concatenate([q[a] for q in PO]) for a in range(3)]; g_=pk_[2]>1e-9; t1=time.time(); z,dl,inf=master(S,np.concatenate([rows,pk_[0][g_]]),np.concatenate([rhs,pk_[1][g_]]),np.concatenate([sc,pk_[2][g_]]),Rr,zw=z,dw=dl,tol=float(os.environ.get('CT','2.5e-4')))
        print('perm %d'%sum(len(q[1]) for q in PO),end=' '); print('round %d cuts %d+%d delta %.5f worst %.4f %.4f P2 %.2f share %.4f it%d gap%.0e solve %.0f t=%.0f'%(rd,len(rhs),len(Rr),dl,w[0],w[1],w[2],fr,inf['it'],inf['gap'],time.time()-t1,time.time()-t0),flush=True)
        sk=(rhs-rows@z)/sc-dl; y=inf['lam'][:len(rows)]
        if len(sk)>mx: th=np.sort(sk)[mx]; k=(sk<=th)|(r.random(len(sk))<KEEP); rows,rhs,sc,XY,y=rows[k],rhs[k],sc[k],XY[k],y[k]
        zb=(MIX*z+(1-MIX)*zb) if inf['gap']<4e-3 else zb; zv=(rhs-rows@zb)/sc; print('   average: least ratio on all conditions %.5f, below delta/3: %d'%(zv.min(),(zv<dl/3).sum()),flush=True); pickle.dump(dict(z=z,zb=zb,zq=zq,wq=w,dl=dl,XY=XY,Rr=Rr,y=y,desc=S.desc,nv=S.nv,Q=S.Q,F=S.F,sz=S.sz),open(HERE+'full/'+out,'wb'))
        if time.time()-t0>T: break
    pool.terminate()
def clip(w,xi,dl): # to the real region
    w=np.clip(w,0,1); P=(1-w*w)/2; q=np.sqrt(np.maximum(6-2*w*w,0)); rp=np.sqrt(P); dl=np.clip(dl,-np.minimum((q-2*w)/6,rp),np.minimum((q+2*w)/6,rp))   # (w-2dl)^2+2dl^2<=1, dl^2<=P
    for _ in range(3): lo=np.abs(dl)*np.sqrt(np.maximum(1-2*dl*dl,0)); up=P+w*dl-dl*dl; b=lo>up; dl=np.where(b,dl*.9,dl)
    for _ in range(40): lo=np.abs(dl)*np.sqrt(np.maximum(1-2*dl*dl,0)); up=P+w*dl-dl*dl; dl=np.where(lo>up,dl*.93,dl)
    lo=np.abs(dl)*np.sqrt(np.maximum(1-2*dl*dl,0)); up=np.maximum(P+w*dl-dl*dl,lo); return pt(w,np.clip(xi,lo,up),dl)
if __name__=='__main__':
    desc=tuple(map(int,sys.argv[1].split(','))); t=time.time(); S=Sys(desc); print('setup %.0f s'%(time.time()-t),flush=True); run(S,float(sys.argv[2]),sys.argv[3],int(sys.argv[4]),int(os.environ.get('NP','90')),int(os.environ.get('MX','4800')),os.environ.get('WARM'))
