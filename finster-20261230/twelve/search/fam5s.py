import sys,numpy as np,itertools; from scipy.optimize import minimize
r=np.random.default_rng(int(sys.argv[1]))
def val(p,m,k,ep):
    a=p[:5*m].reshape(m,5); u=p[5*m:]; c=u*u; s=c.sum(); c=c/s; n2=(a*a).sum(1); d=n2-1; g=1+a@a.T; det=np.outer(d,d); q=g*g; h=np.sqrt((q-det)**2+ep*ep); M=(q+det+h)/2; b=(1+(q-det)/h)/2; C=np.outer(c,c); EM=(C*M).sum(); dm=c@d; f=(4+16*k)*EM-4*dm*dm; A=(4+16*k)*C
    ga=2*((A*b*2*g)@a)+4*a*((A*(1-b))@d)[:,None]-16*dm*c[:,None]*a; gc=2*(4+16*k)*(M@c)-8*dm*d; gu=(gc-gc@c)/s*2*u; pen=np.maximum(0,1-n2); f+=50*(pen**2).sum(); ga+=-200*(pen[:,None]*a); return f,np.r_[ga.ravel(),gu]
def exact(p,m):
    a=p[:5*m].reshape(m,5); c=p[5*m:]**2; c=c/c.sum(); n2=(a*a).sum(1); d=n2-1; g=1+a@a.T; M=np.maximum(np.outer(d,d),g*g); EM=c@M@c; dm=c@d; return 4*(EM-dm*dm),16*EM
def run(a,u,k):
    m=len(a); p=np.r_[a.ravel(),u]
    for ep in (2.,.3,.03,.003,.0003): p=minimize(val,p,args=(m,k,ep),jac=True,method='L-BFGS-B',options=dict(maxiter=600)).x
    S,T=exact(p,m); return S+k*T,S,T,p,m
if __name__=='__main__':
    cube=np.array([v for v in itertools.product((1,-1),repeat=5) if np.prod(v)==1])/5**.5; import time; t0=time.time(); res={}
    ks=list(map(float,sys.argv[2].split(',')))
    while time.time()-t0<85:
        k=ks[int(r.integers(len(ks)))]; m=int(r.integers(11,28)); a=r.normal(size=(m,5)); a*=(r.uniform(1.3,1.9,m)/np.linalg.norm(a,axis=1))[:,None]
        if r.random()<.2: e=r.normal(size=(int(r.integers(1,8)),5)); a=np.r_[cube*2.5**.5+.1*r.normal(size=(16,5)),2*e/np.linalg.norm(e,axis=1)[:,None]]
        z=run(a,np.ones(len(a)),k); res.setdefault(k,[]).append(z)
    for k in ks:
        L=sorted(res.get(k,[]),key=lambda z:z[0])
        for z in L[:2]: a=z[3][:5*z[4]].reshape(-1,5); c=z[3][5*z[4]:]**2; c/=c.sum(); g=c>1e-4; print('k %.4f (%d runs) best-words %+.6f S %.5f T %.4f k0(set) %.6f points %d radii^2 %s'%(k,len(L),z[0]-3.2-28.8*k,z[1],z[2],(3.2-z[1])/(z[2]-28.8) if z[2]>28.9 else 0,g.sum(),' '.join('%.3f'%x for x in np.sort((a[g]**2).sum(1)))[:130]),flush=True)
