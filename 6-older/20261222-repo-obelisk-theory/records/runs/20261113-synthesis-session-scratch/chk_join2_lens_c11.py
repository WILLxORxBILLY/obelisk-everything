import sys, time
from chk_join2_lens_model import Model
def classify(m, gamma, E0, dt, Uclit, sig0=0.0, mmax=4000, integ='rk4'):
    u=[0.0]*len(m.places)
    for q in m.core: u[q]=E0*m.a[q]
    sig=[sig0]*m.n; t=0.0; Umax=sum(u)
    step = m.rk4 if integ=='rk4' else m.heun
    while t<mmax:
        u,sig=step(u,sig,gamma,dt,int(round(1/dt))); t+=1
        Uc=sum(u[q] for q in m.core); Umax=max(Umax,sum(u))
        if Uc<1e-4: return 'silent',t,Umax
        if Uc>0.98*Uclit: return 'lit',t,Umax
    return 'undecided',t,Umax
def least_start(gamma, dt, sig0=0.0, integ='rk4', lo=0.1, hi=60.0, rel=0.003, alpha=1.0, Rmax=6):
    m=Model(6,alpha=alpha,Rmax=Rmax); m.build_outside()
    E=m.tau*gamma/m.mu; u=[E*x for x in m.a]; sig=[1.0]*6
    u,sig=m.rk4(u,sig,gamma,0.05,int(200/0.05))
    z,ok=m.newton(sig+[u[q] for q in m.core],gamma=gamma); Uclit=sum(z[6:])
    assert classify(m,gamma,hi,dt,Uclit,sig0,integ=integ)[0]=='lit'
    while hi/lo>1+rel:
        mid=(lo*hi)**0.5
        c=classify(m,gamma,mid,dt,Uclit,sig0,integ=integ)[0]
        if c=='lit': hi=mid
        elif c=='silent': lo=mid
        else: print('undecided at',mid); lo=mid
    return lo,hi
if __name__=='__main__':
    dt=float(sys.argv[1]); integ=sys.argv[2] if len(sys.argv)>2 else 'rk4'
    sig0=float(sys.argv[3]) if len(sys.argv)>3 else 0.0
    for g in [8.59,12,24]:
        t=time.time(); lo,hi=least_start(g,dt,sig0,integ)
        print('gamma',g,'dt',dt,integ,'sig0',sig0,'least start in [%.4f, %.4f]'%(lo,hi),'time',round(time.time()-t),flush=True)
