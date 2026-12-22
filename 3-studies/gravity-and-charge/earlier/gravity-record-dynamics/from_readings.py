"""Blind radial reconstruction. The solver gets only simulated Pauli means,
a calendar, an areal radius and a chosen exposure/area calibration.
No random sampling, intermediate measurement costs or physical data are claimed.
"""
from functools import lru_cache
import numpy as np
from lattice import P, Mesh, driver, K

G=np.sqrt(np.log(2.))
H=np.array([np.kron(P[1+(j+1)%3],P[1+(j+2)%3].T) for j in range(3)])
v0=np.array([1.,0,0,1])/np.sqrt(2)
def device(sign):
    # The generator knows the source, never the analytic metric.
    def read(v,r,s,horizontal):
        v=np.atleast_1d(v)
        ell,q,dq=driver(v,sign)
        flux=(ell-q*dq/r)/r**2
        assert np.min(flux)>=0.
        x=np.array([horizontal*q/r**2,0*v,np.sqrt(flux)])
        theta=s*(G/2)*x
        psi=np.tile(v0[:,None],(1,len(v)))
        for j in range(3):
            psi=np.cos(theta[j])*psi-1j*np.sin(theta[j])*np.einsum('ab,bt->at',H[j],psi)
        M=psi.T.reshape(-1,2,2)
        rho=np.einsum('tij,tkj->tik',M,M.conj())
        return np.einsum('tij,aji->ta',rho,np.array(P[1:])).real
    return read

class Decoder(Mesh):
    def __init__(self,h,read):
        self.h=h
        self.read=read
    def slope(self,v,r,horizontal):
        return (self.read(v,r,self.h,horizontal)-self.read(v,r,-self.h,horizontal))/(2*self.h)
    def focusing(self,v,r,horizontal):
        return np.sum(self.slope(v,r,horizontal)**2,axis=1)/np.log(2.)
    @lru_cache(None)
    def f(self,v,r):
        if v<=0:return 1.
        dt=self.h/2
        n=round(v/dt)
        assert abs(v-n*dt)<1e-10
        rad=self.focusing((np.arange(n)+.5)*dt,r,0)
        return 1.-r*dt*np.sum(rad)
    def potential(self,v,r):
        return r*self.slope(v,r,1)[0,0]/G
    def mismatch(self,v,r):
        f=self.f(v,r); h=self.h
        angular=(self.f(v,r+h)-2*f+self.f(v,r-h))/(2*h*h)+(1-f)/(r*r)
        return angular-(self.focusing(v,r,1)-self.focusing(v,r,0))[0]

if __name__=='__main__':
    print('Readout-only reconstruction at r=10 in calibrated units. Exposure W=3√(ln2)/2.')
    print('h          sign    odd field      f           radial         commutator12   max |oblique residual|')
    errors=[]
    for h in (1/4,1/8,1/16,1/32,1/64):
        cases={}
        for sign in (1,-1,0):
            d=Decoder(h,device(sign))
            E,U,T,C=d.observe(36,10)
            f=d.f(36,10)
            hold=max(abs(d.mismatch(t,r)) for t in (9,15,25,36) for r in (10,20))
            # Independent targets enter only now.
            a=.002-.00015*sign**2; b=-.001+.00005*sign**2
            assert abs(f-(.8+.005*sign**2))<.001*h*h
            assert abs(E-.01*sign)<.0011*h
            assert np.max(np.abs(U-a*K(1)))<.0004*h
            # The forward theta face has a first-order K1 leakage: the
            # half-edge commutator [sqrt(f) L21,b K2] h/2.
            # An initial .0004 h raw bound failed. Keep the raw value in the log.
            predicted=-np.sqrt(.8+.005*sign**2)*b/2
            if sign==1: print('  Raw transverse off-axis / h %.10f, limit %.10f'%(T[0,1]/h,predicted))
            assert abs(T[0,1]/h-predicted)<.0004*h*h
            assert np.max(np.abs(T-b*K(2)-predicted*h*K(1)))<.0004*h*h
            assert abs(C[1,2]-a*b)<.0000015*h
            assert hold<.000025*h*h
            if sign:
                print('%-10g %+d      %+.9f  %.9f   %.9f   %.9e    %.5e'%
                     (h,sign,E,f,U[0,1],C[1,2],hold))
            cases[sign]=np.array([E,f,U[0,1],C[1,2],hold])
            d.link.cache_clear()
            d.f.cache_clear()
        assert np.max(abs(cases[1]*[-1,1,1,1,1]-cases[-1]))<1e-10
        errors.append(abs(cases[1]-[.01,.805,.00185,-1.7575e-6,0.]))
    print('Absolute error reduction factors:',np.round(errors[0]/errors[-1],2))
    assert np.min(errors[0]/errors[-1])>10.
    print('Opposite sign and neutral control checks passed at all resolutions.')
