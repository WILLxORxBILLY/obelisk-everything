"""Graviton propagator with matter loops: 1/D, D = z (1 - g z ln(-z/mu^2)) , z = energy^2 - momentum^2, M=1, g = 2c/(16 pi^2) (constant part of the Weyl term is inside mu)."""
import numpy as np
from scipy.optimize import brentq
def zeros(g,mu2):
    f=lambda z:1-g*z*np.log(-z/mu2)
    R=1e8*max(1,mu2,1/abs(g)); r0=1e-12*min(1,mu2,1/abs(g)); n=60000; t=np.geomspace(r0,R,n)
    up=t*np.exp(1j*1e-9); big=R*np.exp(1j*np.linspace(1e-9,2*np.pi-1e-9,n)); lo=t[::-1]*np.exp(-1j*1e-9); sm=r0*np.exp(1j*np.linspace(2*np.pi-1e-9,1e-9,2000))
    v=np.concatenate([f(up),f(big),f(lo),f(sm)]); N=int(round(np.angle(v[1:]/v[:-1]).sum()/2/np.pi))
    Q=np.geomspace(r0,R,200000); w=1+g*Q*np.log(Q/mu2); real=int((np.sign(w[1:])!=np.sign(w[:-1])).sum()); return N,real
print('   c     mu^2     bad poles   of these: growing waves (real negative z) / complex pairs')
for c in (2.4,.1,-.1,-2.4):
    for mu2 in (1e-6,1.,1e2,1e4,1e7):
        n,r=zeros(2*c/(16*np.pi**2),mu2); print(' %+.1f  %8.0e      %d              %d / %d'%(c,mu2,n,r,(n-r)//2))
from cmath import log
g=2*2.4/(16*np.pi**2); z=20+20j
for _ in range(200): F=1-g*z*log(-z); z-=F/(-g*(log(-z)+1))
print('Standard Model matter, mu = Planck mass: pole at sqrt|z| = %.1f reduced Planck masses, phase %.2f rad, residual %.0e'%(abs(z)**.5,np.angle(z),abs(1-g*z*log(-z))))
