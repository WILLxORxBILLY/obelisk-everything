import sys, time
from chk_join2_lens_model import Model
def fold(m, g0, verbose=False):
    n=m.n; m.build_outside()
    # start: rest at g0 from top state, by Newton from integrated state
    E = m.tau*g0/m.mu
    u=[E*x for x in m.a]; sig=[1.0]*n
    dt = 0.05 if n<=6 else 0.05
    if n<=6: u,sig = m.rk4(u,sig,g0,dt,int(150/dt))
    else:
        sig=[]
        for k in range(n):
            arr=m.alpha*u[m.surf[k]]/m.omega[k]; sig.append(m.kappa*arr/(m.lam+m.kappa*arr))
    z = sig+[u[q] for q in m.core]
    z, ok = m.newton(z, gamma=g0)
    if not ok:
        # fallback integrate
        u,sig = m.rk4(u,sig,g0,0.05,int(300/0.05)); z=sig+[u[q] for q in m.core]; z,ok=m.newton(z,gamma=g0)
    assert ok
    c = sum(z[n:]); zz=[g0]+z
    hist=[(g0,c)]
    step = 0.04*c
    best=(g0,c)
    while True:
        c2 = c-step
        if c2<=0: break
        prev = list(zz)
        # predictor: linear extrapolation
        zn, ok = m.newton(zz, target=c2)
        if not ok:
            step/=2; 
            if step<1e-6*c: break
            continue
        zz=zn; c=c2; hist.append((zz[0],c))
        if zz[0]<best[0]: best=(zz[0],c)
        if len(hist)>3 and zz[0]>best[0]+0.3: break
        if verbose: print(' c %.5f gamma %.6f'%(c,zz[0]), flush=True)
    # refine minimum by golden search on c around best
    from math import sqrt
    def gam(cc, guess):
        zn, ok = m.newton(guess, target=cc); return zn[0] if ok else None, zn
    # bracket from hist
    i=min(range(len(hist)),key=lambda k:hist[k][0])
    lo=hist[min(i+1,len(hist)-1)][1]; hi=hist[max(i-1,0)][1]
    gz=zz
    _,gz=gam(hist[i][1],zz)
    a,b=lo,hi
    for _ in range(40):
        c1=b-(b-a)/1.618; c2=a+(b-a)/1.618
        g1,_=gam(c1,gz); g2,_=gam(c2,gz)
        if g1<g2: b=c2
        else: a=c1
    gmin,_=gam((a+b)/2,gz)
    return gmin,(a+b)/2,hist
if __name__=='__main__':
    for alpha,g0 in [(1,12),(4,6),(12,3)]:
        t=time.time()
        m=Model(6,alpha=alpha)
        g,c,h=fold(m,g0)
        print('alpha',alpha,'least gain %.5f at Ucore %.4f'%(g,c),'time',round(time.time()-t,1),flush=True)
