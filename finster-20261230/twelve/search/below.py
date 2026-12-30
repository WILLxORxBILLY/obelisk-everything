import sys; sys.argv=['x',sys.argv[1],'1','0']; from curve2 import *
b=np.r_[np.eye(5),-np.eye(5)]; t0=time.time(); out={}
while time.time()-t0<50:
    C=float(r.choice([21.,23.,25.,27.,28.,28.5])); t4=(C-16)/3.2; w=np.ones(10); a=b*t4**.25
    kd=int(r.integers(4))
    if kd==1: a=b*np.sqrt(np.clip(np.sqrt(t4)*(1+r.normal(size=10)*.2),1,2.4))[:,None]
    if kd==2: q=np.repeat(r.uniform(1,2,5),1); a=b*np.sqrt(np.r_[q,q])[:,None]
    if kd==3: e=r.normal(size=(6,5)); a=np.r_[a,e/np.linalg.norm(e,axis=1)[:,None]*1.2]; w=np.r_[w,np.full(6,.3)]
    a=a+r.choice([1e-3,.02,.1])*r.normal(size=a.shape); m=len(a); p=np.r_[a.ravel(),w]
    for ep,mu in ((.02,3.),(.003,30.),(.0004,300.)): p=minimize(g,p,args=(m,C,mu,ep),jac=True,method='L-BFGS-B',options=dict(maxiter=500)).x
    S,T=exact(p,m)
    if T<C+2e-3 and (C not in out or S<out[C][0]): out[C]=(S,T,p,m)
for C in sorted(out):
    S,T,p,m=out[C]; a=p[:5*m].reshape(m,5); c=p[5*m:]**2;c/=c.sum(); k=c>1e-4; x=((C-16)/3.2)**.5; print('C %.2f least %.4f T %.3f | shrunk words %.4f | line from kappa=1/6: %.4f | points %d r2 %s'%(C,S,T,8*x-3.2*x*x,3.2+(28.8-C)/6,k.sum(),' '.join('%.2f'%q for q in np.sort((a[k]**2).sum(1)))[:90]))
