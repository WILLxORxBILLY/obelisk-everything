"""Independent v6 transmission quadrature in momentum, physical temperatures and full logs."""
from scipy.integrate import quad_vec
from scipy.special import expit
import numpy as np
import csv
with open('seam.csv') as f:
    target=next(float(r['adaptive']) for r in csv.DictReader(f) if (r['a'],r['b'],r['c'])==('1','1','3'))
def physical(T,t):
    def integrand(k):
        E=-2*np.cos(k)
        v=2*np.sin(k)
        trans=abs(t*(1-np.exp(2j*k))/(1-t*t*np.exp(2j*k)))**2
        L,R=expit(-E/T),expit(-2*E/T)
        g=trans*(L-R)
        J=E*v*g
        z=np.exp(1j*k*np.arange(5))
        return np.r_[J,E**2*J,(R+g)*z+R*z.conj()]/(2*np.pi)
    out,e=quad_vec(integrand,0,np.pi,points=[np.pi/2+s*T for s in [-10,-2,0,2,10]],epsabs=2e-14,epsrel=2e-14)
    J,H=out[:2].real
    G=out[2:]
    d=np.arange(5)[:,None]-np.arange(5)[None,:]
    C=np.where(d>=0,G[abs(d)],G[abs(d)].conj())
    def block(sl):
        p,V=np.linalg.eigh(C[sl,sl])
        h=np.zeros_like(C)
        h[sl,sl]=(V*np.log(1/p-1))@V.conj().T
        return h
    U=block(slice(0,2))
    V=block(slice(1,5))
    com=1j*(U@V-V@U)
    M=np.trace(C@com).real
    assert abs(-2*G[2].imag-J)<2e-15
    C[4,0]=C[4,0].real+1j*J
    C[0,4]=C[4,0].conj()
    inferred=(M-np.trace(C@com).real)/(J*(U[0,1]*V[1,4]).real)
    assert abs(inferred-H/J)<1e-10
    return M/(J*(np.pi**2*5/8)),H/J
for t in [1,.6,.15]:
    rows=[physical(T,t) for T in (.016,.008,.004,.002)]
    err=np.abs(np.array(rows)[:,0]-target)
    assert np.all((err[:-1]/err[1:]>3.5)&(err[:-1]/err[1:]<4.5)),rows
    print(f'v6 seam hopping {t:.2f}, adaptive/F per J at T=.016,.008,.004,.002:',*(f'{u:.8f}' for u,v in rows))
