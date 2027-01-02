"""Free K, conditions from every spectrum (e1,e2,e3) of xy inside chosen limits:  LIM=pair123 means pair inequality and the von Neumann limits on wedge 1, 2, 3.   usage: LIM=p123 KAPPA=0.165 python3 relax.py list.npy"""
import os; os.environ.setdefault('CX','1')
import real; from real import *; import itertools
LIM=os.environ.get('LIM','p123')
def vn(lam,k):
    L=np.stack([lam[:,list(c)].prod(1) for c in itertools.combinations(range(4),k)],1); L=np.sort(L,1); return L[:,::-1]@L.T,L@L.T
def run(T,rounds=40,cap=60.,seed=0,nst=150,verbose=True):
    r=np.random.default_rng(seed); D,lam,Ev,ne=setup(T); S=Free(D); n=S.n; i0,j0=np.triu_indices(n); z=S.z0; t=0.; A=[];b=[];q=[]; ST=ipm3.Struct(S.sz,[(m,K-1e-10*np.eye(m),T_) for m,K,T_ in S.lev]); hist=[]; pool=None; PI,PJ,PE=[],[],[]
    bx=[vn(lam,k) for k in (1,2,3)]; lo=np.stack([x[0] for x in bx]); hi=np.stack([x[1] for x in bx]); T1=np.outer(D['m1'],D['m1']); e4=np.outer(lam.prod(1),lam.prod(1)); al=np.abs(lam); al.sort(1); Sm=al@al.T
    for k in (1,2,3):
        if str(k) not in LIM: lo[k-1]=[-Sm,-Sm**2,-Sm**3][k-1]; hi[k-1]=[Sm,Sm**2,Sm**3][k-1]
    if 'h' in LIM:
        from scipy.spatial import ConvexHull
        PM=np.array(list(itertools.permutations(range(4)))); FA=[]
        for a,b_ in zip(i0,j0):
            p=lam[a][None]*lam[b_][PM]; x1=p.sum(1); x2=(x1**2-(p**2).sum(1))/2; x3=(x1**3-3*x1*(p**2).sum(1)+2*(p**3).sum(1))/6; V_=np.stack([x1,x2,x3],1); sc=np.ptp(V_,0)+1e-9; H=ConvexHull(V_/sc,qhull_options='QJ1e-8'); FA.append(np.c_[H.equations[:,:3]/sc,H.equations[:,3]-1e-7])
        nf=max(len(x) for x in FA); FA=np.stack([np.r_[x,np.tile([[0,0,0,-1.]],(nf-len(x),1))] for x in FA]); HI=np.zeros((n,n),int); HI[i0,j0]=np.arange(len(i0))
    if 'f' in LIM: # Fiedler: for every real s, prod(1+s*eig) lies between the least and largest permutation value
        sv=np.r_[-np.geomspace(.15,60,22),np.geomspace(.15,60,22)]; PM=np.array(list(itertools.permutations(range(4)))); fl=np.zeros((len(sv),n,n)); fh=fl.copy()
        for a,b_ in zip(i0,j0): g=np.prod(1+sv[:,None,None]*(lam[a][None]*lam[b_][PM])[None],2); fl[:,a,b_]=g.min(1); fh[:,a,b_]=g.max(1)
    x2=lam**2; n2=(x2.sum(1)**2-(x2**2).sum(1))/2; Q2=np.sqrt(np.outer(n2,n2)); x6=lam.prod(1)[:,None]/np.where(np.abs(lam)<1e-12,1e-12,lam); Q3=None; N2=lambda w,m1,m2,xi,dl:m1*m1+m2*m2-4*m1*m2-2*xi*xi+(1-w*w)**2/4+((1+w*w)/2-dl*dl)**2; print('polynomial for |wedge2 x|^2 agrees: %.1e'%np.abs(n2-N2(D['w'],D['m1'],D['m2'],D['xi'],D['dl'])).max())
    for rd in range(rounds):
        i=np.repeat(i0,nst); j=np.repeat(j0,nst); E4=e4[i,j]; q_=np.sqrt(np.maximum(E4,0)); T_1=T1[i,j]; N=len(i); p1=q_*(np.maximum(T_1,1e-14)/np.maximum(q_,1e-14))**np.where(r.random(N)<.25,1.,np.where(r.random(N)<.25,0.,r.random(N)))
        p2=E4/np.maximum(p1,1e-30); sm=Sm[i,j]; g1=2*np.sqrt(p1); g2=2*np.sqrt(p2); u=r.random(N); s1=np.where(u<.3,g1,g1+(sm)*r.random(N)**2)*r.choice([1,-1],N); u=r.random(N); s2=np.where(u<.3,g2,g2+(sm)*r.random(N)**2)*r.choice([1,-1],N); e=np.stack([s1,s2,np.log(np.maximum(p1,1e-30))])
        if pool is not None: m=min(len(pool[0]),len(i)//2); sel=r.choice(len(pool[0]),m,replace=False); i=np.r_[i,pool[0][sel]]; j=np.r_[j,pool[1][sel]]; e=np.c_[e,pool[2][:,sel]]
        L_,H_,T_1,E4=lo[:,i,j],hi[:,i,j],T1[i,j],e4[i,j]; c=S.forms(z,D,i,j); ww=D['w'][i]*D['w'][j]; EE=np.abs(c['R'])*D['nE'][i]*D['nE'][j]; lp0=np.log(np.maximum(np.sqrt(np.maximum(E4,0)),1e-30)); lp1=np.log(np.maximum(np.maximum(T_1,Sm[i,j]**2/4),1e-30)); lpT=np.log(np.maximum(T_1,1e-30)); CS=((1+D['w'][i]**2)*(1+D['w'][j]**2))**.5
        FF=FA[HI[i,j]] if 'h' in LIM else None
        def ev(e):
            s1,s2,lp=e; p1=np.exp(lp); p2=np.where(E4>1e-25,E4/p1,0.); a1=np.maximum(np.abs(s1),2*np.sqrt(p1)); a2=np.maximum(np.abs(s2),2*np.sqrt(p2)); s=a1+a2; e1=s1+s2; e2=p1+p2+s1*s2; e3=p1*s2+p2*s1; e2a=p1+p2+a1*a2
            d1=np.sqrt(np.maximum(a1*a1-4*p1,0)); d2=np.sqrt(np.maximum(a2*a2-4*p2,0)); x1,y1,x2,y2=(a1+d1)/2,(a1-d1)/2,(a2+d2)/2,(a2-d2)/2; ro=np.sort(np.stack([x1,y1,x2,y2]),0); big=np.maximum(ro[3]*ro[0],ro[2]*ro[1]); h2=e1*e1-e2; h3=e1**3-2*e1*e2+e3; s21=e1*e2-e3; K=c['A']*h3+c['B']*s21+c['C']*e3+c['D']*h2+c['E']*e2+c['F']*(e1-ww)+c['G']+EE
            tl=1e-10; bad=(s>CS*(1+1e-12))
            if 'p' in LIM: bad=bad|(big>T_1*(1+1e-12)+1e-15)
            if 'h' in LIM: bad=bad|(((FF[:,:,0]*e1[:,None]+FF[:,:,1]*e2[:,None]+FF[:,:,2]*e3[:,None]+FF[:,:,3])>0).any(1))
            if 'f' in LIM:
                for k_,x in enumerate(sv): g=1+x*(e1+x*(e2+x*(e3+x*E4))); tl_=1e-10*(1+np.abs(x))**4; bad=bad|(g>fh[k_,i,j]+tl_)|(g<fl[k_,i,j]-tl_)
            if 'q' in LIM: bad=bad|(np.abs(e2)>Q2[i,j]+1e-10)
            if 'c' in LIM: T_2=np.where(T_1>1e-15,E4/np.maximum(T_1,1e-15),0); bad=bad|((np.abs(s1)<2*np.sqrt(p1)*(1-1e-9))&(p1>T_1*(1+1e-12)+1e-15))|((np.abs(s2)<2*np.sqrt(p2)*(1-1e-9))&(p2<T_2*(1-1e-12)-1e-15))
            if 's' in LIM: m2=(s1*s2<0)&(np.abs(s1)>=2*np.sqrt(p1))&(np.abs(s2)>=2*np.sqrt(p2)); bad=bad|(m2&(np.maximum(p1,p2)>T_1*(1+1e-12)+1e-15))
            for k_,x in enumerate((e1,e2,e3)):
                if str(k_+1) in LIM: bad=bad|(x>H_[k_]+tl)|(x<L_[k_]-tl)
            d=np.maximum(dist(D,i,j,s[:,None],1)[:,0],0); return np.where(bad,9.,CK*s*s-2*e2a-K-t*d),(h3,s21,e3,h2,e2,e1-ww,CK*s*s-2*e2a),d
        f,_,_=ev(e); st=np.full(len(i),.2)
        for it in range(40 if rd==0 else 120):
            g_=e+st*np.stack([Sm[i,j],Sm[i,j],lp1-lp0+1e-9])*r.normal(size=e.shape)*(r.random(e.shape)<.6); g_[2]=np.clip(g_[2],lp0,lp1); m=r.random(e.shape[1]); p1=np.exp(g_[2]); k=m<.12; g_[0]=np.where(k,np.sign(g_[0])*2*np.sqrt(p1),g_[0]); k=(m>.06)&(m<.18); g_[1]=np.where(k,np.sign(g_[1])*2*np.sqrt(np.where(E4>1e-25,E4/p1,0)),g_[1]); k=(m>.18)&(m<.22); g_[2]=np.where(k,lpT,g_[2]); k=(m>.22)&(m<.26); g_[2]=np.where(k,lp0,g_[2])
            g,_,_=ev(g_); k=g<f; e[:,k]=g_[:,k]; f[k]=g[k]; st=np.clip(np.where(k,st*1.4,st*.87),1e-6,.5)
        f,v,d=ev(e); k=(d>1e-6)&(f<8); worst=f[k].min(); hist.append(t)
        if rd>3 and (worst>-2e-5 or max(hist[-4:])-min(hist[-4:])<3e-6): break
        key=i*n+j; o=np.argsort(f); o=o[k[o]]; cnt=np.zeros(n*n,int); keep=[]
        for a in o:
            if (rd==0 or f[a]<-1e-6) and cnt[key[a]]<(30 if rd==0 else 8): cnt[key[a]]+=1; keep.append(a)
        k=np.array(keep)
        if not len(k): break
        for sg in (1,-1): A.append(S.row(D,i[k],j[k],dict(zip('ABCDEF',[x[k] for x in v[:6]]),G=1.,R=sg*D['nE'][i[k]]*D['nE'][j[k]]))); b.append(v[6][k]); q.append(d[k])
        PI.append(i[k]);PJ.append(j[k]);PE.append(np.stack([v[5][k]+ww[k],v[4][k],v[2][k],v[6][k]])); pool=(i[k],j[k],e[:,k]); AA=np.concatenate(A);bb=np.concatenate(b);qq=np.concatenate(q)
        if len(bb)>7000: k=np.argsort(bb-AA@z-t*qq)[:5000]; A,b,q=[AA[k]],[bb[k]],[qq[k]]; AA,bb,qq=A[0],b[0],q[0]
        z,t,inf=ipm3.solve(ST,AA,qq,bb,S.E,S.e,S.z0,-1.,(1e-1,1e-1),cap=cap,tol=TOL,maxit=140)
        if verbose: print('  round',rd,'rows',len(bb),'worst %.1e margin %.5f gap %.0e'%(worst,t,inf['gap']),flush=True)
    sl=bb-AA@z-t*qq; globals()['ACT']=dict(AA=AA,bb=bb,qq=qq,z=z,t=t,S=S,D=D,lam=lam,Ev=Ev,lo=lo,hi=hi,E4=e4,T1=T1,P=(np.concatenate(PI),np.concatenate(PJ),np.concatenate(PE,1)),y=inf.get('y'))
    return t,worst,inf['gap']
if __name__=='__main__':
    t0=time.time(); T=np.load(sys.argv[1]); t,w,gp=run(T); print('LIMITS',LIM,'kappa %.4f %s: margin %.5f (last violation %.1e, gap %.0e) t %.0f'%(KA,sys.argv[1],t+gp,w,gp,time.time()-t0))
