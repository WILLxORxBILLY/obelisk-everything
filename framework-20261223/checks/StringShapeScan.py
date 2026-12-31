# StringShapeScan.py. Agent-written, Dec 31, 2026 (Maldacena session), for Pusey's step 270, question (c).
# Equal weight over strings of fixed (N, P): for many links, the steps are tilted, p(e) ~ exp(lam e.n). Length^2 ~ N Var(e.n), width^2 ~ N Var(e.t); fixed M = N sqrt(1 - v^2).
import numpy as np, itertools
def sets():
    h=[(np.cos(k*np.pi/3),np.sin(k*np.pi/3)) for k in range(6)]
    cub=[s*np.eye(3)[i] for i in range(3) for s in (1,-1)]
    fcc=[np.array(v)/np.sqrt(2) for v in set(itertools.permutations((1,1,0)))|set(itertools.permutations((1,-1,0)))|set(itertools.permutations((-1,-1,0)))|set(itertools.permutations((-1,1,0)))]
    rng=np.random.default_rng(1); sph=rng.normal(size=(200000,3)); sph/=np.linalg.norm(sph,axis=1)[:,None]
    ang=rng.uniform(0,2*np.pi,200000); cir=np.c_[np.cos(ang),np.sin(ang)]
    return {"circle":(np.array(cir),[(1,0)]),"6 ways of the triangle net":(np.array(h),[(1,0),(np.cos(np.pi/6),np.sin(np.pi/6))]),
            "sphere":(sph,[(0,0,1)]),"6 ways of the cube":(np.array(cub),[(0,0,1),np.array((1,1,1))/np.sqrt(3)]),"12 ways (fcc)":(np.array(fcc),[(0,0,1),np.array((1,1,1))/np.sqrt(3),np.array((1,1,0))/np.sqrt(2)])}
for name,(E,dirs) in sets().items():
    d=E.shape[1]
    for n in dirs:
        n=np.array(n,float); n/=np.linalg.norm(n); out=[]
        for v in (0.05,0.1,0.2):
            lo,hi=0,20
            for _ in range(80):
                lam=(lo+hi)/2; w=np.exp(lam*E@n); w/=w.sum(); m=(w*(E@n)).sum()
                lo,hi=(lam,hi) if m<v else (lo,lam)
            z=E@n; Vz=(w*z*z).sum()-v*v; T=E-np.outer(z,n); Vt=(w*(T*T).sum(1)).sum()/(d-1)
            w0=np.ones(len(E))/len(E); z0=E@n; Vz0=(w0*z0*z0).sum(); Vt0=(w0*((E-np.outer(z0,n))**2).sum(1)).sum()/(d-1)
            N=1/np.sqrt(1-v*v); L=np.sqrt(N*Vz/Vz0); W=np.sqrt(N*Vt/Vt0)
            out.append(f"v={v}: length {(L-1)/v/v:+.3f} v^2, width {(W-1)/v/v:+.3f} v^2")
        print(f"{name}, motion along {np.round(n,2)}: "+"; ".join(out))
print("Lorentz: length -0.500 v^2, width +0.000 v^2")
for d in (2,3,4): print(f"isotropic, {d} directions, by the formula: length {(0.5-3*d/(d+2))/2:+.3f} v^2, width {(2-d)/(4*(d+2)):+.3f} v^2")
