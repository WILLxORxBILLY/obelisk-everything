"""row, by size, far out: the numbers N(s) and R(s) are the coefficients of N(w) = (1 - e)/4 and R(w) = 2 w/e, where e = e0(w) solves: mean over all waves of sqrt(e^2 + 32 w sin^2) = 1 (step 158).
They are read off a circle in w just inside the edge (a Fourier sum). The mean is an elliptic integral, by the arithmetic-geometric mean."""
import numpy as np
from math import pi,log
def KE(k2c):      # complete elliptic integrals K, E for the complementary parameter 1 - m = k2c, complex
    a=np.ones_like(k2c); b=np.sqrt(k2c); s=(1-k2c)/2; p=1.0
    for _ in range(12):
        c=(a-b)/2; a,b2=(a+b)/2,np.sqrt(a*b); b=np.where((b2*np.conj(a)).real<0,-b2,b2); s=s+p*c*c; p*=2
        if np.abs(c).max()<1e-14: break
    K=pi/2/a; return K,K*(1-s)
def solve(w,steps=14):
    u=np.ones_like(w)
    for t in np.linspace(0,1,steps+1)[1:]:
        M=32*w*t
        for _ in range(3 if t<1 else 9):
            q=u+M; K,E=KE(u/q); r=np.sqrt(q); F=2/pi*r*E-1; dF=K/r/pi; d=F/dF; u=u-d
            if np.abs(d).max()<1e-14: break
    return u,np.abs(F).max()
wc=pi*pi/128; n=2**17; c=24.0; rho=np.exp(-c/n); w=wc*rho*np.exp(2j*pi*np.arange(n//2+1)/n)
u,err=solve(w); e=np.sqrt(u); s=np.arange(n)
N=np.fft.irfft(np.conj((1-e)/4),n); R=np.fft.irfft(np.conj(2*w/e),n)      # both carry the factor (wc rho)^s
def direct(S,K=1024):
    Z=np.zeros((S+1,K)); Z[1]=wc*2*np.cos(2*pi*np.arange(K)/K)
    for k in range(2,S+1): v=2*np.einsum('ij,ij->j',Z[1:k],Z[k-1:0:-1]); Z[k]=v-v.mean()
    r=np.zeros(S+1); r[1]=2*wc
    for k in range(2,S+1): r[k]=4*np.dot(r[1:k],Z[k-1:0:-1,0])
    return {k:r[k]/Z[k,0]/k for k in (30,240,480)}
q={k:R[k]/N[k]/k for k in [30*2**j for j in range(12)]}
print('solved to %.0e'%err,'| check against the direct sums:',{k:'%.6f %.6f'%(v,q[k]) for k,v in direct(480).items()})
L=list(q); print('mean square over size:',{k:'%.4f'%v for k,v in q.items()}); print('more for each doubling, over log 2:',['%d-%d: %.4f'%(a,b,(q[b]-q[a])/log(2)) for a,b in zip(L,L[1:])])
