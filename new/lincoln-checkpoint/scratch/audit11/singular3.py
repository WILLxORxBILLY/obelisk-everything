# A>0 arbitrary (x0 = A-M(A) may be negative): does the count change? And a search that drives the smallest eigenvalue down, with x0>=0 kept.
from lib import *
import time,sys
from collections import Counter
rng=np.random.default_rng(12)
def Sm(F,A,v): 
    d=np.sqrt(A/v); return 2*d[:,None]*F.K(v)*d[None,:]
for k in ('full15','edges5','edges7','quad28','quad36','full63'):
    F=FAMS[k]; base=int((np.linalg.eigvalsh(F.K(np.ones(F.n)))<0).sum()); t0=time.time(); c=Counter(); cpos=Counter(); mild=None; lowpos=9
    while time.time()-t0<7:
        s=rng.choice([.2,.5,1,2,4]); A,x0,v=F.crit_from_dir(np.exp(s*rng.normal(size=F.n)))
        if v.min()<1e-9: continue
        e=np.linalg.eigvalsh(Sm(F,A,v)); neg=int((e<0).sum()); ok=(x0>=0).all()
        (cpos if ok else c)[neg]+=1
        if ok: lowpos=min(lowpos,abs(e).min())
        if neg!=base:
            r=x0.min()/x0.max()
            if mild is None or r>mild[0]: mild=(r,A.max()/A.min())
    print(k,'base',base,'| amounts>0, x0 with a negative entry:',dict(c),'| x0>=0:',dict(cpos),'lowest |eig|',round(lowpos,4),'| exception nearest to x0>=0: (min x0/max x0, A ratio)',mild); sys.stdout.flush()
