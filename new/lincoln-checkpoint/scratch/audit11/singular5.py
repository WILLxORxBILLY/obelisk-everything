# same search, but K(v) is rescaled (rows and columns) so that every row has norm 1: only a true crossing drives the signed value below 0
from lib import *
import time,sys
seed=int(sys.argv[1]); fams=sys.argv[2].split(','); T=float(sys.argv[3]); need=sys.argv[4]=='1'
rng=np.random.default_rng(seed)
BASE={k:int((np.linalg.eigvalsh(F.K(np.ones(F.n)))<0).sum()) for k,F in FAMS.items() if k in fams}
def val(F,l,b):
    A,x0,v=F.crit_from_dir(np.exp(l-l.max()))
    if v.min()<1e-7 or (need and (x0<-1e-15).any()): return 9,None,None
    K=F.K(v); d=np.sqrt(A/v)
    for _ in range(30): d=d/np.sqrt(np.sqrt(((d[:,None]*K*d[None,:])**2).sum(1)))
    e=np.linalg.eigvalsh(d[:,None]*K*d[None,:]); return min(-e[b-1],e[b]),int((e<0).sum()),x0.min()/x0.max()
for k in fams:
    F=FAMS[k]; b=BASE[k]; t0=time.time(); best=9; res=[]
    while time.time()-t0<T:
        l=rng.choice([.3,1,2,4])*rng.normal(size=F.n); f,n,x=val(F,l,b)
        if f==9: l=np.zeros(F.n); f,n,x=val(F,l,b)
        step=.5; stall=0; t1=time.time()
        while step>3e-3 and time.time()-t0<T and time.time()-t1<T/4:
            g=l+step*rng.normal(size=F.n)*(rng.random(F.n)<rng.choice([.1,.3,1])); h,n2,x2=val(F,g,b)
            if h<f: f,l,n,x=h,g,n2,x2; stall=0; step=min(step*1.3,3)
            else:
                stall+=1
                if stall>50: step*=.6; stall=0
            if f<-1e-6: break
        res.append((round(float(f),6),n)); 
        if f<best: best=f; keep=l
    A,x0,v=F.crit_from_dir(np.exp(keep-keep.max())); print(k,'need x0>=0:',need,'base',b,'| lows',sorted(res)[:6],'\n A',(A/A.max()).round(7).tolist(),'\n x0',(x0/x0.max()).round(7).tolist(),'\n v',(v/v.max()).round(7).tolist()); sys.stdout.flush()
