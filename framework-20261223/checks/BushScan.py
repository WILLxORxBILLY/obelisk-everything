"""How fast does a past take in places, if the places are the start things? (CHAIN step 430, on a lead of the Lincoln session) Agent-written, Jan 2, 2027.
Two starts without an end in three directions. Links: as in step 426, one start thing for each link, a thing means its two ends. Places: one start thing for each place, other to its 6 next ones, a thing means a set of places.
All things up to a depth count alike, each once, wherever they stand. They are too many to go through, so they are drawn. To draw [x, y] one depth up: x and y from the things drawn before, and the shift between them evenly from all shifts at which the two are other. A pair is taken as often as it has such shifts.
For each depth: start things in the past, how many of them are different, the radius (root of the mean square distance from their middle), and the power k in 'number goes as radius to the k' from the depth before. Means of four runs of 300 (places) and of four of 700 (links) things. The links are the check: step 426 has 243.7 start things at depth 8 and the power 2, worked out without lot."""
import os
for v in ('OPENBLAS_NUM_THREADS','OMP_NUM_THREADS'): os.environ.setdefault(v,'1')
import numpy as np
from multiprocessing import Pool
B=1<<12; enc=lambda c:(c[:,0]*B+c[:,1])*B+c[:,2]
def dec(k):
    z=((k+B//2)%B)-B//2; k=(k-z)//B; y=((k+B//2)%B)-B//2; x=(k-y)//B; return np.stack([x,y,z],1)
def odd(k): u,n=np.unique(k,return_counts=True); return u[n&1==1]
NB=enc(np.array([(s*(i==0),s*(i==1),s*(i==2)) for i in range(3) for s in (1,-1)]))
def offsets(S,O):
    if len(S)*len(O)<400000: return odd((S[:,None]-O).ravel())
    s,o=dec(S),dec(O); lo=s.min(0)-o.max(0); hi=s.max(0)-o.min(0); L=[int(x) for x in hi-lo+1]; L=[next(n for n in (16,20,24,27,30,32,36,40,45,48,54,60,64,72,80,90,96,108,120,128,144,160,180,192,216,240,256,288) if n>=x) for x in L]
    a=np.zeros(L,np.float32); b=np.zeros(L,np.float32); a[tuple(((s-s.min(0))%L).T)]=1; b[tuple(((-(o-o.max(0)))%L).T)]=1
    c=np.rint(np.fft.irfftn(np.fft.rfftn(a)*np.fft.rfftn(b),s=L,axes=(0,1,2))).astype(np.int64)&1; return enc(np.argwhere(c)+lo)
def run(a):
    kind,P,D,seed=a; r=np.random.default_rng(seed)
    if kind=='places': start=[(np.array([0]),np.array([0]))]; look=lambda S:odd((S[:,None]+NB).ravel())
    else: e=enc(np.eye(3,dtype=int)); start=[(np.array([0,x]),np.array([0])) for x in e]; look=lambda S:S       # a link: its two ends; placed by its first end
    pool=[start[i%len(start)] for i in range(P)]; N=float(len(start)); out=[]
    for n in range(D+1):
        m=np.mean([len(l) for _,l in pool]); u=np.mean([len(np.unique(l)) for _,l in pool]); g=np.sqrt(np.mean([dec(l).var(0).sum() for _,l in pool])); out.append((n,m,u,g,np.mean([len(S) for S,_ in pool])))
        if n==D: break
        O=[look(S) for S,_ in pool]; new=[]; cs=[]; cmax=0
        for _ in range(60):
            i,j=r.integers(P,size=2); cs.append(len(offsets(pool[i][0],O[j])))
        mean=np.mean(cs); cmax=max(cs)*1.5; N2=len(start)+N*N*mean; ps=len(start)/N2
        while len(new)<P:
            if r.random()<ps: new.append(start[r.integers(len(start))]); continue
            while True:
                i,j=r.integers(P,size=2); t=offsets(pool[i][0],O[j]); cmax=max(cmax,len(t))
                if len(t) and r.random()*cmax<len(t): break
            t=t[r.integers(len(t))]; new.append((odd(np.concatenate([pool[i][0],pool[j][0]+t])),np.concatenate([pool[i][1],pool[j][1]+t])))
        pool=new; N=N2 if N2<1e150 else 1e150
    return kind,out
if __name__=='__main__':
    with Pool(4) as p: R=p.map(run,[('places',300,11,s) for s in range(4)]+[('links',700,8,s) for s in range(4)],chunksize=1)
    for kind in ('links','places'):
        o=np.mean([[x[1:4] for x in y] for k,y in R if k==kind],0); print('start of',kind,'; depth at most : start things, different ones, radius, power')
        for n,(m,u,g) in enumerate(o): print('   %2d : %.0f , %.0f , %.1f'%(n,m,u,g),'' if n<3 else ', %.1f'%(np.log(m/o[n-1][0])/np.log(g/o[n-1][2])))
        a,b=(4,8) if kind=='links' else (7,11); print('   from depth',a,'to',b,': power %.1f'%(np.log(o[b][0]/o[a][0])/np.log(o[b][2]/o[a][2])))
