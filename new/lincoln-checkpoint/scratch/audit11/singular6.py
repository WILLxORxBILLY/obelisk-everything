# symmetric starts: amounts constant on the orbits of a random group of turns (few free numbers, so the sampling is dense). Any change of the count of negatives?
from lib import *
import time,sys
from collections import Counter
rng=np.random.default_rng(int(sys.argv[1])); fams=sys.argv[2].split(','); T=float(sys.argv[3])
for k in fams:
    F=FAMS[k]; b=int((np.linalg.eigvalsh(F.K(np.ones(F.n)))<0).sum()); t0=time.time(); tot=0; bad=0; dims=Counter(); lowmid=9; ex=None
    turns=[np.array([F.ix[w^s] if F.B(s,w) else i for i,w in enumerate(F.S)]) for s in F.S]
    while time.time()-t0<T:
        gens=[]
        for _ in range(rng.integers(1,4)):
            p=np.arange(F.n)
            for _ in range(rng.integers(1,4)): p=turns[rng.integers(F.n)][p]
            gens.append(p)
        lab=np.arange(F.n)
        while True:
            new=lab.copy()
            for g in gens: new=np.minimum(new,new[g]); np.minimum.at(new,g,new.copy())
            if (new==lab).all(): break
            lab=new
        orb,lab=np.unique(lab,return_inverse=True); dims[len(orb)]+=1
        for _ in range(30):
            l=rng.choice([.5,1.5,3])*rng.normal(size=len(orb)); A,x0,v=F.crit_from_dir(np.exp(l)[lab])
            if v.min()<1e-7: continue
            e=np.linalg.eigvalsh(F.K(v)); tot+=1; c=abs(e).min()/abs(e).max()
            if (e<0).sum()!=b and c>1e-9:
                bad+=1; 
                if ex is None or c>ex[0]: ex=(c,A,x0,v)
            if np.ptp(l)<np.log(30): lowmid=min(lowmid,c)
    print(k,'samples',tot,'orbits:',dict(sorted(dims.items())),'| changes of count:',bad,'| lowest relative eigenvalue with amounts within a factor 30:',round(lowmid,5)); 
    if ex: print(ex)
    sys.stdout.flush()
