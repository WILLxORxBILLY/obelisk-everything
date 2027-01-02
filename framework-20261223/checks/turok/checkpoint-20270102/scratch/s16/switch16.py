"""Does the choice switch at orders 2, 3 and 4 in the real spaces?  Prediction made first: D16+ below 2, E8+E8 in (2,3), D16+ in (3,4), E8+E8 above 4."""
import numpy as np
from concurrent.futures import ProcessPoolExecutor
from shannon16 import dens
AL=(.5,1.5,2.5,3.5,4.5,5.5)
def job(a):
    s,seed,N=a; r=np.random.default_rng(seed); y=s*r.standard_normal((N,16)); odd=1-2*(np.abs(np.round(y))%2); a0,a1,b0,b1=dens(y,s); a1=a1*odd; b1=b1*odd
    p8=lambda i:(a0[:,i].prod(1)+a1[:,i].prod(1)+b0[:,i].prod(1)+b1[:,i].prod(1))/2
    E=p8(slice(0,8))*p8(slice(8,16)); D=(a0.prod(1)+a1.prod(1)+b0.prod(1)+b1.prod(1))/2; k=1.; 
    return np.stack([(E**(q-1)-D**(q-1))/(1-q) for q in AL],1),np.stack([E-D,E**2-D**2,E**3-D**3],1)      # >0: E8+E8 more mixed
if __name__=='__main__':
    ex=ProcessPoolExecutor(4); print('z-score of [mixing of E8+E8 minus mixing of D16+] by order (positive: E8+E8 more mixed)'); print('blur ',AL)
    for s in (.21,.24,.27,.30):
        R=list(ex.map(job,[(s,77000+1000*int(100*s)+k,250000) for k in range(12)])); Y=np.concatenate([r[0] for r in R]); C=np.concatenate([r[1] for r in R]); c=C/C.std(0); z=[]
        for i in range(len(AL)):
            v=Y[:,i]/Y[:,i].std(); B=np.linalg.lstsq(c-c.mean(0),v-v.mean(),rcond=None)[0]; w=v-c@B; z.append(w.mean()/(w.std()/len(w)**.5))
        print('%.2f '%s,['%+.1f'%q for q in z],flush=True)
