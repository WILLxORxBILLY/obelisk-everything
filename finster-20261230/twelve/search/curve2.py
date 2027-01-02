"""least causal action with size <= C, inside the family 1 + a.Gamma (all radii and weights free). augmented penalty"""
import sys,time; from fam5s import *
def g(p,m,C,mu,ep):
    # value and gradient of S + mu*max(0,T-C)^2 : S and T from two calls (linear in k)
    f0,g0=val(p,m,0.,ep); f1,g1=val(p,m,1.,ep); T=f1-f0; gT=g1-g0; h=max(0.,T-C); return f0+mu*h*h+.02*h,g0+(2*mu*h+.02*(h>0))*gT
cube=np.array([v for v in itertools.product((1,-1),repeat=5) if np.prod(v)==1])/2**.5*1.
Cs=list(map(float,sys.argv[2].split(','))); TL=float(sys.argv[3]); t0=time.time(); best={}
while time.time()-t0<TL:
    C=Cs[int(r.integers(len(Cs)))]; b=np.r_[np.eye(5),-np.eye(5)]; kind=int(r.integers(5)); O=np.linalg.qr(r.normal(size=(5,5)))[0]
    if kind==0: a=b*max(1.,min(2.,((max(C,19.3)-16)/3.2)**.5))**.5; w=np.ones(10)
    elif kind==1: e=np.array([x for x in itertools.product((1,-1),repeat=5)])[r.permutation(32)[:int(r.integers(1,17))]]; a=np.r_[b*2**.5,e*r.uniform(.8,1.45)]; w=np.r_[np.ones(10),np.full(len(e),r.uniform(.05,.5))]
    elif kind==2: a=cube*r.uniform(.8,1.1); w=np.ones(16)
    elif kind==3: q=[z for z in best.values()]; z=q[int(r.integers(len(q)))] if q else None; a=z[2][:5*z[3]].reshape(-1,5) if z else b*2**.5; w=np.abs(z[2][5*z[3]:]) if z else np.ones(10)
    else: a=np.r_[b*2**.5,b@O*r.uniform(1,1.5)]; w=np.r_[np.ones(10),np.full(10,r.uniform(.1,1))]
    if r.random()<.4: e=r.normal(size=(3,5)); a=np.r_[a,e*r.uniform(1,3)/np.linalg.norm(e,axis=1)[:,None]]; w=np.r_[w,.1*np.ones(3)]
    a=a+r.choice([.005,.05,.2])*r.normal(size=a.shape); m=len(a); p=np.r_[a.ravel(),w]
    for ep,mu in (((.3,.2),(.03,1.),(.003,5.),(.0005,30.)) if r.random()<.6 else ((.03,2.),(.003,10.),(.0003,50.))): p=minimize(g,p,args=(m,C,mu,ep),jac=True,method='L-BFGS-B',options=dict(maxiter=400)).x
    S,T=exact(p,m)
    if T<=C+2e-3 and (C not in best or S<best[C][0]-1e-7): best[C]=(S,T,p,m)
for C in sorted(best):
    S,T,p,m=best[C]; a=p[:5*m].reshape(m,5); c=p[5*m:]**2; c/=c.sum(); k=c>1e-4; print('C %.2f (%.5f) least causal %.4f (%.6f) size %.3f points %d radii^2 %s'%(C,C/256,S,S/256,T,k.sum(),' '.join('%.2f'%x for x in np.sort((a[k]**2).sum(1)))[:110]))
