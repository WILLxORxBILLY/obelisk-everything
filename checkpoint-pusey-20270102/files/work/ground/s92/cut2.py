"""row, by size, very far out. N(s) and R(s) are integrals over the cut w > wc of (1 - e)/4 and 2 w/e, times w^(-s-1). On the cut e solves mean sqrt(e^2 + 32 w sin^2) = 1; near the edge by the series of the elliptic
integrals for small k' = e/sqrt(e^2 + M), with the logarithm carried on (the angle of e goes past a quarter turn)."""
import numpy as np
from math import pi,log
n0=np.arange(40); an=np.cumprod(np.r_[1.0,((n0[1:]-.5)/n0[1:])]); dn=log(4)-np.r_[0,np.cumsum(2*(1/(2*n0[1:]-1)-1/(2*n0[1:])))]      # (1/2)_n/n!, psi(n+1)-psi(n+1/2)
bn=an*np.cumprod(np.r_[1.0,(n0[1:]+.5)/(n0[1:]+1)])      # (1/2)_n (3/2)_n/((2)_n n!)
def F(le,M):      # le = log e, kept with its angle
    e=np.exp(le); q=e*e+M; r=np.sqrt(q); lk=le-np.log(r); k2=np.exp(2*lk)
    P=k2[:,None]**n0; K=(P*an**2*(-lk[:,None]+dn)).sum(1); E=1+.5*k2*(P*bn*(-lk[:,None]+dn-1/((2*n0+1)*(2*n0+2)))).sum(1)
    return 2/pi*r*E-1,2/pi*K/r*e*e      # value, and its change with log e
x=np.linspace(log(1e-60),log(.3),20000); dl=np.exp(x); mc=pi/2; M=mc*mc*(1+dl)
le=np.log(mc)+.5*np.log(dl)-1j*pi/2; base=le.copy()
for _ in range(60): le=base-.5*np.log(np.log(4*mc)-le+.5)
for _ in range(30): f,g=F(le,M); le=le-f/g
err=np.abs(F(le,M)[0]).max(); e=np.exp(le); h=x[1]-x[0]
def ratio(s):
    g=np.exp(-(s+1)*np.log1p(dl))*dl*h; N=(-(e/4).imag*g).sum(); R=((2*(pi*pi/128)*(1+dl)/e).imag*g).sum(); return abs(R/N)/s
q={s:ratio(s) for s in [240*2**j for j in range(100)]}
print('solved to %.0e'%err,'| at 480, 1920, 61440: %.4f %.4f %.4f (before: 3.3023 3.6572 4.5542)'%(q[480],q[1920],q[61440])); L=list(q)
print('more for each doubling, over log 2:',['%.1e: %.4f'%(b,(q[b]-q[a])/log(2)) for a,b in list(zip(L,L[1:]))[7::6]])
