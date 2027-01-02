"""Points with xi=delta=0 (x = 1 + r sigma, sigma an involution of trace 0): two exact angles.  Best share of V that a kernel of zonal degree <= d can prove, completely free coefficients on a list of radii.
usage: NW=9 python3 equal_radii.py 3 1/6 0.10 0.06        about 1 minute for each price (numerical, not a proof)"""
import os,sys,time; import numpy as np, ipm3
from ipm3 import smat
from numpy.polynomial import legendre as Lg
W=np.unique(np.r_[.5**.5,1/2.5**.5,1.,np.linspace(.15,1,int(os.environ.get('NW','13'))),.5]); n=len(W); I,J=np.triu_indices(n)
def sizes(w,v,u1,u2):
    p=(w*w-1)*(v*v-1)/16; a=[]
    for u in (u1,u2): t=np.abs(w*v+u)/2; a.append(np.maximum(t,2*np.sqrt(p)))
    return a[0]+a[1],2*p+a[0]*a[1]
def P(k,u): c=np.zeros(k+1); c[k]=1; return Lg.legval(u,c)
def zon(l1,l2,u1,u2):
    d=u1-u2; near=np.abs(d)<1e-5; d_=np.where(near,1e-5,d); u2_=np.where(near,u1-1e-5,u2); return (P(l1+1,u1)*P(l2,u2_)-P(l2,u1)*P(l1+1,u2_))/d_
def run(deg,ka,ver=False):
    mus=[(a,b) for a in range(deg+1) for b in range(a+1) if a+b<=deg]; V=3.2+28.8*ka; m=n*(n+1)//2; sz={mu:(k*m,n) for k,mu in enumerate(mus)}; sz['dum']=(len(mus)*m,1); Ed=np.zeros((1,len(mus)*m+1)); Ed[0,-1]=1.;  nm={mu:zon(*mu,np.array([1.-1e-9]),np.array([1.-3e-5]))[0] for mu in mus}
    q=W*W; lev=[(1,np.ones((1,1)),[(1e-9,'dum',np.eye(1))])]+[(n,-V/16*np.outer(q,q) if mu==(0,0) else np.zeros((n,n)),[(1.,mu,np.eye(n))]) for mu in mus]; ST=ipm3.Struct(sz,[(a,K-1e-10*np.eye(a),T) for a,K,T in lev])
    g=np.cos(np.linspace(0,np.pi,61)); U1,U2=[x.ravel() for x in np.meshgrid(g,g)]; k=U1>=U2; U1,U2=U1[k],U2[k]; r2=2**.5; sc=(W[I]*W[J])**2/16
    Z=np.stack([zon(*mu,U1,U2)/nm[mu] for mu in mus]); z=np.zeros(ST.nv); t=0.; A=[];b=[];qq=[]; fac=np.where(I==J,1,r2)
    def L_(ii,u1,u2): S,e2=sizes(W[I[ii]],W[J[ii]],u1,u2); return (.75+ka)*S*S-2*e2
    for rd in range(40):
        F=np.stack([z[a:a+m]/np.where(I==J,1,r2) for k,(a,_) in sz.items() if k!='dum']) # values of the coefficient for pair
        ii=np.repeat(np.arange(m),len(U1)); u1,u2=np.tile(U1,m),np.tile(U2,m); K=(F.T@Z).ravel(); f=(L_(ii,u1,u2)-K).reshape(m,-1)-t*sc[:,None]; worst=f.min()
        # refine the 6 worst of each pair
        sel=np.argsort(f,1)[:,:6] if rd else np.argsort(np.random.default_rng(0).random(f.shape),1)[:,:14]; a=np.repeat(np.arange(m),sel.shape[1]); x1,x2=U1[sel.ravel()],U2[sel.ravel()]
        if rd:
            h=.05
            for it in range(14):
                best=L_(a,x1,x2)-sum(F[k][a]*zon(*mu,x1,x2)/nm[mu] for k,mu in enumerate(mus)); bx,by=x1.copy(),x2.copy()
                for dx,dy in ((h,0),(-h,0),(0,h),(0,-h),(h,h),(-h,-h),(h,-h),(-h,h)):
                    y1,y2=np.clip(x1+dx,-1,1),np.clip(x2+dy,-1,1); v=L_(a,y1,y2)-sum(F[k][a]*zon(*mu,y1,y2)/nm[mu] for k,mu in enumerate(mus)); c=v<best; best=np.where(c,v,best); bx=np.where(c,y1,bx);by=np.where(c,y2,by)
                x1,x2=bx,by; h*=.6
            v=best-t*sc[a]; worst=min(worst,v.min()); k=v<-1e-7; a,x1,x2=a[k],x1[k],x2[k]
            if worst>-2e-6: break
        R=np.zeros((len(a),ST.nv))
        for k,mu in enumerate(mus): R[np.arange(len(a)),k*m+a]=zon(*mu,x1,x2)/nm[mu]*fac[a]/np.where(I[a]==J[a],1,2)
        A.append(R);b.append(L_(a,x1,x2));qq.append(sc[a]); AA,bb,qc=np.concatenate(A),np.concatenate(b),np.concatenate(qq)
        if len(bb)>4500: s=bb-AA@z-t*qc; o=np.argsort(s)[:2500]; A,b,qq=[AA[o]],[bb[o]],[qc[o]]; AA,bb,qc=A[0],b[0],qq[0]
        z,t,inf=ipm3.solve(ST,AA,qc,bb,Ed,np.zeros(1),np.zeros(ST.nv),-1.,(1e-1,1e-1),cap=80.,tol=1e-7,maxit=150)
        if ver: print('   round',rd,'rows',len(bb),'worst %.1e share %.5f'%(worst,1+t/V),flush=True)
    return 1+t/V,worst
if __name__=='__main__':
    for ka in sys.argv[2:]: t0=time.time(); s,w=run(int(sys.argv[1]),float(eval(ka)),bool(os.environ.get('VER'))); print('degree',sys.argv[1],'kappa %.4f share %.5f (last worst %.1e) t %.0f'%(eval(ka),s,w,time.time()-t0),flush=True)
