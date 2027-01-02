"""Shannon entropy of the two real spaces of size 16 under Gaussian blur of width s.  Same random numbers for both spaces.
Density at y: (1/2)(prod a0 + prod a1 + prod b0 + prod b1), a0 = sum g(y-n), a1 with signs (-1)^n, b the same at n+1/2."""
import numpy as np, sys
from concurrent.futures import ProcessPoolExecutor
n=np.arange(-4,5.); sg=1-2*(np.abs(n)%2)
def dens(y,s):
    y=y-np.round(y); g=np.exp(-(y[...,None]-n)**2/(2*s*s)); h=np.exp(-(y[...,None]-n-.5)**2/(2*s*s)); return g.sum(-1),g@sg,h.sum(-1),h@sg
def job(a):
    s,seed,N=a; r=np.random.default_rng(seed); z=r.standard_normal((N,16)); y=s*z; m=np.round(y); odd=1-2*(np.abs(m)%2)   # shift by whole numbers changes the sign sums
    a0,a1,b0,b1=dens(y,s); a1=a1*odd; b1=b1*odd
    p8=lambda i:(a0[:,i].prod(1)+a1[:,i].prod(1)+b0[:,i].prod(1)+b1[:,i].prod(1))/2
    E=p8(slice(0,8))*p8(slice(8,16)); D=(a0.prod(1)+a1.prod(1)+b0.prod(1)+b1.prod(1))/2
    L=np.log2(E/D); C=np.stack([E-D,E**2-D**2,E**3-D**3],1); X=E**4-D**4; return np.stack([L,X],1),C
if __name__=='__main__':
    with ProcessPoolExecutor(4) as ex:
        print('blur s   entropy(D16+) - entropy(E8+E8) in bits: plain mean +- error;  with the three exact ties used to cut the error;  ties: z-scores')
        for s in (.18,.21,.24,.27,.30,.34,.38,.43):
            R=list(ex.map(job,[(s,1000*int(100*s)+k,250000) for k in range(16)])); Y=np.concatenate([r[0] for r in R]); C=np.concatenate([r[1] for r in R]); N=len(Y); L=Y[:,0]
            c=C/C.std(0); B=np.linalg.lstsq(c-c.mean(0),L-L.mean(),rcond=None)[0]; W=L-c@B
            print('%.2f   %+.3e +- %.0e   %+.3e +- %.0e   z of ties'%(s,L.mean(),L.std()/N**.5,W.mean(),W.std()/N**.5),np.round(C.mean(0)/(C.std(0)/N**.5),1),' order 5: %+.2e +- %.0e'%(Y[:,1].mean()/1,Y[:,1].std()/N**.5),flush=True)
