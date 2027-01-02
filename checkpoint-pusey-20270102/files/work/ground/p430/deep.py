import numpy as np, sys, time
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
    t0=time.time()
    with Pool(4) as p: R=p.map(run,[('places',300,11,s) for s in (11,12,13,14)])
    for kind,o in R:
        print(kind); last=None
        for n,m,u,g,s in o: print('  depth',n,': start things %.1f, different ones %.1f, radius %.2f, places in the meaning %.1f'%(m,u,g,s),'' if not last or not last[1] else ', powers %.2f and %.2f'%(np.log(m/last[0])/np.log(g/last[1]),np.log(u/last[2])/np.log(g/last[1]))); last=(m,g,u)
    print(round(time.time()-t0,1),'s')
