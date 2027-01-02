# hunt for a start x0>=0 on a given family with a changed count of negatives. Symmetric amounts. Two-stage: find a change, then push x0 up to >=0 while keeping the change.
from lib import *
import time,sys,pickle
rng=np.random.default_rng(int(sys.argv[1])); k=sys.argv[2]; T=float(sys.argv[3])
F=FAMS[k]; b=int((np.linalg.eigvalsh(F.K(np.ones(F.n)))<0).sum()); t0=time.time()
turns=[np.array([F.ix[w^s] if F.B(s,w) else i for i,w in enumerate(F.S)]) for s in F.S]
def orbits():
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
    return np.unique(lab,return_inverse=True)[1]
def look(l,lab):
    A,x0,v=F.crit_from_dir(np.exp(l)[lab])
    if v.min()<1e-7: return None
    K=F.K(v); d=1/np.sqrt(np.sqrt((K**2).sum(1)))
    for _ in range(25): d=d/np.sqrt(np.sqrt(((d[:,None]*K*d[None,:])**2).sum(1)))
    e=np.linalg.eigvalsh(d[:,None]*K*d[None,:]); neg=int((e<0).sum()); return neg,abs(e).min(),(x0/A).min(),A,x0,v
best=(-9,); 
while time.time()-t0<T:
    lab=orbits(); m=lab.max()+1
    if m<3 or m>25: continue
    for _ in range(20):
        l=rng.choice([1.5,3,4])*rng.normal(size=m); r=look(l,lab)
        if r and r[0]!=b and r[1]>1e-6: break
    else: continue
    step=.5; stall=0; t1=time.time(); f=r[2]
    while step>1e-3 and time.time()-t1<12 and time.time()-t0<T:
        g=l+step*rng.normal(size=m)*(rng.random(m)<rng.choice([.2,.5,1])); q=look(g,lab)
        if q and q[0]!=b and q[1]>1e-6 and q[2]>f: l,f,r=g,q[2],q; stall=0; step*=1.3
        else:
            stall+=1
            if stall>40: step*=.6; stall=0
        if f>=0: break
    if f>best[0]:
        best=(f,r,lab,l); print(k,'orbits',m,'best min(x0/A)',round(float(f),6),'negatives',r[0],'base',b,'eig',r[1]); sys.stdout.flush()
        pickle.dump(best,open('best_%s_%s.pkl'%(k,sys.argv[1]),'wb'))
    if f>=0: break
