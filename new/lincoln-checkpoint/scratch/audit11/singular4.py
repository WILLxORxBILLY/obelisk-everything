# drive the smallest |eigenvalue| of the scaled K(v) towards 0 by hill climbing over log A (amounts>0). Track whether x0>=0.
from lib import *
import time,sys
seed=int(sys.argv[1]); fams=sys.argv[2].split(','); T=float(sys.argv[3]); need=sys.argv[4]=='1'
rng=np.random.default_rng(seed)
def val(F,l):
    A,x0,v=F.crit_from_dir(np.exp(l-l.max())); 
    if v.min()<1e-7 or (need and (x0<-1e-15).any()): return 9,None,None
    d=np.sqrt(A/v); e=np.linalg.eigvalsh(2*d[:,None]*F.K(v)*d[None,:]); return abs(e).min(),int((e<0).sum()),x0.min()/x0.max()
for k in fams:
    F=FAMS[k]; t0=time.time(); bestall=9; res=[]
    while time.time()-t0<T:
        l=rng.choice([.3,1,2,4])*rng.normal(size=F.n); f,_,_=val(F,l); 
        if f==9: l=np.zeros(F.n); f,_,_=val(F,l)
        step=.5; stall=0; t1=time.time()
        while step>1e-3 and time.time()-t0<T and time.time()-t1<T/4:
            g=l+step*rng.normal(size=F.n)*(rng.random(F.n)<rng.choice([.1,.3,1])); h,n,x=val(F,g)
            if h<f: f,l,ng,xg=h,g,n,x; stall=0; step*=1.3
            else:
                stall+=1
                if stall>60: step*=.6; stall=0
        res.append(round(f,5)); 
        if f<bestall: bestall=f; keep=l
    A,x0,v=F.crit_from_dir(np.exp(keep-keep.max())); print(k,'need x0>=0:',need,'| lows',sorted(res)[:8],'| A at best',(A/A.max()).round(6),'| x0',(x0/x0.max()).round(6)); sys.stdout.flush()
