"""Wide blur, points spread evenly.  Density with mean 1 is 1+e.  The two spaces agree on the means of e^2,e^3,e^4 (ties) and first differ at e^5.
So for any f the leading difference is f'''''(1)/120 * (difference of the means of e^5).  For x^q that is q(q-1)(q-2)(q-3)(q-4)/120: it switches at 1,2,3,4."""
import numpy as np
from concurrent.futures import ProcessPoolExecutor
AL=(.5,'S',1.5,2.5,3.5,4.5,5.5); m=np.arange(1,8.)
def f(P,q): return P*np.log(P) if q=='S' else P**q
def lead(q): return -6/120 if q=='S' else q*(q-1)*(q-2)*(q-3)*(q-4)/120      # (x ln x)''''' = -6/x^4
def job(a):
    s,seed,N=a; y=np.random.default_rng(seed).uniform(0,2,(N,16)); c=np.sqrt(2*np.pi)*s
    # one-dimensional sums as Fourier series, exact and fast at wide blur
    w=np.exp(-2*np.pi**2*s*s*m**2); h=np.exp(-2*np.pi**2*s*s*(m-.5)**2); A=2*np.pi*y[...,None]
    a0=1+2*(np.cos(A*m)@w); b0=1+2*((np.cos(A*m)*np.where(m%2,-1,1))@w); a1=2*(np.cos(A*(m-.5))@h); b1=2*(np.sin(A*(m-.5))*np.where(m%2,1,-1)@h)
    p8=lambda i:(a0[:,i].prod(1)+a1[:,i].prod(1)+b0[:,i].prod(1)+b1[:,i].prod(1))/2
    E=p8(slice(0,8))*p8(slice(8,16))*2; D=(a0.prod(1)+a1.prod(1)+b0.prod(1)+b1.prod(1)); return E/2,D/2,
def mean(s): return None
if __name__=='__main__':
    ex=ProcessPoolExecutor(4)
    for s in (.36,.40,.45):
        R=list(ex.map(job,[(s,5000+1000*int(100*s)+k,125000) for k in range(12)])); E=np.concatenate([r[0] for r in R]); D=np.concatenate([r[1] for r in R])
        k=E.mean(); E=E/round(k*2)*2; D=D/round(D.mean()*2)*2; e,d=E-1,D-1; C=np.stack([e**j for j in (1,2,3,4)]+[d**j for j in (1,2,3,4)],1); C=np.stack([e-d,e**2-d**2,e**3-d**3,e**4-d**4],1)
        print('s=%.2f means %.4f %.4f  smallest density %.3f  z of ties'%(s,E.mean(),D.mean(),min(E.min(),D.min())),np.round(C.mean(0)/(C.std(0)/len(E)**.5),1)); c=C/C.std(0); G=np.linalg.pinv(c-c.mean(0))
        five=e**5-d**5; five=five-c@(G@(five-five.mean())); m5=five.mean(); print('   difference of means of e^5 (E8+E8 minus D16+): %+.2e, z=%.1f'%(m5,m5/(five.std()/len(E)**.5)))
        for q in AL:
            v=f(E,q)-f(D,q); w=v-c@(G@(v-v.mean())); se=w.std()/len(w)**.5; sign=1 if q=='S' or q>1 else -1
            print('   order %-4s'%q,'z=%+.1f'%(-sign*w.mean()/se),'E8+E8 more mixed' if -sign*w.mean()>0 else 'D16+ more mixed',' measured/leading term %.2f'%(w.mean()/(lead(q)*m5)),flush=True)
