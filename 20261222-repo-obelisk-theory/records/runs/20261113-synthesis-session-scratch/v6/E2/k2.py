import sys, time
from rest import Rest
class RestA(Rest):
    """alpha per surface cell, rescaled by (1/2)/share"""
    def __init__(self, n, join, fac, **kw):
        super().__init__(n, join, **kw)
        self.alk = [self.alpha*f for f in fac]
    def reply(self, x):
        n=self.n; kap=self.kap; lam=self.lam; s=[0.0]*n; ds=[0.0]*n; dz=[0.0]*n; ddz=[0.0]*n
        for k in range(n):
            al=self.alk[k]
            arr=al*x[k]/self.om[k]; darr=al/self.om[k]
            den=kap*arr+lam; f=self.rsc*self.om[k]/self.reach[k]
            s[k]=f*kap*arr*arr/den; ds[k]=f*kap*arr*(kap*arr+2*lam)/(den*den)*darr
            dz[k]=al*lam*x[k]/den; ddz[k]=al*lam*lam/(den*den)
        return s, ds, dz, ddz
mode=sys.argv[1]
for n in [int(v) for v in sys.argv[2].split(",")]:
    t=time.time()
    if mode=='rescale':
        fac=[0.5/(0.5+1/(12*(k+0.5))) for k in range(n)]
        R=RestA(n,2,fac,share_mode='round')
    elif mode=='antirescale':   # file share but alpha scaled as if the true share were used
        fac=[(0.5+1/(12*(k+0.5)))/0.5 for k in range(n)]
        R=RestA(n,2,fac,share_mode='file')
    pts=R.branch(120.0); gf,xf=R.fold(pts)
    print(mode, n, f"{gf:.6f}", f"({time.time()-t:.0f}s)", flush=True)
