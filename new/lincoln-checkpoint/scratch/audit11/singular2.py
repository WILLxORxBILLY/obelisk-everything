# K(v) for ANY v>0 (not only those that come from a start): does the count of negative eigenvalues ever change?
from lib import *
import time,sys
from collections import Counter
rng=np.random.default_rng(11)
for k in ('full3','full15','edges5','edges7','quad28','full63'):
    F=FAMS[k]; base=int((np.linalg.eigvalsh(F.K(np.ones(F.n)))<0).sum()); t0=time.time(); c=Counter(); ex=None; low=9
    while time.time()-t0<8:
        s=rng.choice([.3,1,2,4]); v=np.exp(s*rng.normal(size=F.n)); e=np.linalg.eigvalsh(F.K(v)); neg=int((e<0).sum()); 
        if abs(e).min()/abs(e).max()<1e-11: continue
        c[neg]+=1
        if neg!=base:
            r=v.max()/v.min()
            if r<(ex[0] if ex else 1e99): ex=(r,v,neg)
    print(k,'equal: negatives',base,'| seen over arbitrary v>0:',dict(c),'| mildest exception ratio',None if ex is None else round(ex[0],2))
    if ex is not None:
        v=ex[1]; A=np.linalg.solve(F.K(v),v)/2; print('   does it come from amounts >0?',(A>0).all(), 'min A/max A',(A.min()/A.max()).round(4))
    sys.stdout.flush()
