"""Estimate the static coupling and mass from a pair of loop readings.
No theoretical mass, charge or coupling is passed to estimate().
"""
import numpy as np
from lattice import lorentz
from from_readings import Decoder,device

def edge(mesh,y,i,si):
    z=np.array(y,dtype=float)
    z[i]+=si*mesh.h
    if si==1:
        return mesh.link(tuple(y),i),z
    return np.linalg.inv(mesh.link(tuple(z),i)),z

def clover(mesh,y,i,j):
    L=np.zeros((4,4))
    E=0.
    for a in (-1,1):
        for b in (-1,1):
            M,A=edge(mesh,y,i,a)
            N,B=edge(mesh,y,j,b)
            R,D=edge(mesh,A,j,b)
            S,Z=edge(mesh,B,i,a)
            assert np.max(abs(D-Z))<1e-14
            W=M@R@np.linalg.inv(N@S)
            L+=a*b*(lorentz(W)-np.eye(4))/(4*mesh.h**2)
            E+=a*b*np.angle(np.linalg.det(W))/(8*mesh.h**2)
    return L,E

def estimate(mesh,v,r):
    y=np.array([v,r,np.pi/2,0.])
    f=mesh.f(v,r)
    frame=np.eye(4)
    frame[:2,:2]=np.array([[1+f,1-f],[1-f,1+f]])/(2*np.sqrt(f))
    A,E=clover(mesh,y,0,1)
    B,_=clover(mesh,y,0,2)
    a=np.linalg.solve(frame,A@frame)[0,1]
    b=np.linalg.solve(frame,B@frame)[0,2]/(r*np.sqrt(f))
    residual=-2*(a+2*b)
    return E,residual,(residual/2-b)*r**3

if __name__=='__main__':
    print('Four oriented faces per plane, the same links in each incident face.')
    print('h         r    sign     signed E       raw κ          raw mass      extrapolated κ')
    # Record the failed initial absolute error budget. Measure order directly.
    previous={}
    errors={}
    misses=0
    for h in (1/4,1/8,1/16,1/32,1/64):
        for r in (10,20):
            klist=[]
            for sign in (1,-1,0):
                rec=Decoder(h,device(sign))
                E,R,M=estimate(rec,36,r)
                if sign:
                    kappa=R/E**2
                    klist.append(kappa)
                    key=(r,sign)
                    ext='---'
                    if key in previous:
                        ext='%.9f'%((4*kappa-previous[key])/3)
                    print('%-9g %2d    %+d       %+.9f    %.9f    %.9f    %s'%(h,r,sign,E,kappa,M,ext))
                    previous[key]=kappa
                    errors.setdefault(key,[]).append(abs(kappa-1))
                    misses+=int(abs(kappa-1)>=1.1*h*h)
                else:
                    assert abs(E)<1e-10
                    errors.setdefault((r,sign),[]).append(abs(R))
                errors.setdefault((r,sign,'mass'),[]).append(abs(M-1))
                rec.link.cache_clear()
                rec.f.cache_clear()
            assert abs(klist[0]-klist[1])<2e-7
    print('Failed initial heuristic |κ−1| < 1.1 h²:',misses,'of 20. That constant is excluded.')
    ratios=np.array([np.array(x[:-1])/x[1:] for x in errors.values()])
    print('Raw error reductions for step halving (coupling, mass, and neutral residual):',
          np.min(ratios),np.max(ratios))
    assert np.all(ratios>3) and np.all(ratios<5)
    print('Two radii and both signs passed. In the neutral controls both numerator and denominator approach zero.')
