# is K(v) ever singular? sample starts of many shapes, count negative eigenvalues of K(v) (at the equal start the count is fixed; a change means a singular one in between)
from lib import *
import sys,time
rng=np.random.default_rng(7)
def inertia(F,v):
    e=np.linalg.eigvalsh(F.K(v)); return int((e<0).sum()), abs(e).min()/abs(e).max()
for k in ('full3','full15','edges5','edges7','quad28','quad36','edges9','full63'):
    F=FAMS[k]; base=inertia(F,np.ones(F.n)); t0=time.time(); seen={}; low=9; n=0; bad=0; ex=None
    while time.time()-t0<6:
        s=rng.choice([.1,.5,1,2,3,5,8]); mode=rng.integers(3)
        A=np.exp(s*rng.normal(size=F.n))
        if mode==1: A=np.where(rng.random(F.n)<.3,A,1e-3*A)
        A,x0,v=F.crit_from_dir(A)
        # pull towards the equal point until x0>=0
        U=np.full(F.n,1/(2*F.adj.sum(1)[0]))
        if (x0<0).any():
            lo,hi=0,1
            for _ in range(20):
                m=(lo+hi)/2; Am,xm,vm=F.crit_from_dir(np.exp((1-m)*np.log(A)+m*np.log(U)))
                if (xm<0).any(): lo=m
                else: hi=m; best=(Am,xm,vm)
            A,x0,v=best if hi<1 else F.crit_from_dir(U)
        i,c=inertia(F,v); n+=1; seen[i]=seen.get(i,0)+1
        if c<low: low=c; ex=(x0/x0.max()).round(4)
    print(k,'tries',n,'| at equal start: negatives',base[0],'| negatives seen',seen,'| smallest relative eigenvalue',round(low,5)); 
    if k in('full15','edges5'): print('   lowest at start',ex)
    sys.stdout.flush()
