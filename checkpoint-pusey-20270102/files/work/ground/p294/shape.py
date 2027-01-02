# levels: things whose pasts have the same shape (no names of start things). order of levels: younger maker's level first, then the older's
import numpy as np, sys, multiprocessing as mp
src=open('/tmp/claude-0/s/503938981348/scratchpad/work/ground/p294/line.py').read().split("def worst")[0]; exec(src)
def look(nm,J,st,rounds):
    B=form(J); X=reach(B,st); K=len(X); ix={x:i for i,x in enumerate(X)}
    T=[[(ix[a],ix[a^m]) for a in X if B[a][m]] for m in X]; A0=np.array([[p[0] for p in t] for t in T]); A1=np.array([[p[1] for p in t] for t in T])
    lev=[np.array([1. if x in st else 0. for x in X])]; lo,hi=0,1; out=[]
    for k in range(rounds):
        V=np.array(lev); cum=np.cumsum(V,0); tot=cum[-1].copy(); w=[0,0,9,0]; new=[]; bound=cum[-1].copy(); big=0
        for i in range(lo,hi):
            a=V[i]; older=V[:i+1]
            # ordered pairs: both ways; for the same level each ordered pair once
            F=(a[A0][None,:,:]*older[:,A1]).sum(2)*2; F[i]/=2
            if k<rounds-1: new.extend(F)
            run=np.cumsum(F,0)+bound; prev=np.vstack([bound[None],run[:-1]]); tt=prev.sum(1); r=F.sum(1)/tt; p=run/run.sum(1)[:,None]; d=np.sqrt(((p-1/K)**2).sum(1))
            w[0]=max(w[0],float(d.max())); w[1]=max(w[1],float(p.max())*K); w[2]=min(w[2],float(p.min())*K); w[3]=max(w[3],float(r.max())); bound=run[-1]
        out.append((k+1,hi,'%.3g'%bound.sum(),[round(x,5) for x in w]))
        lev+=new; lo,hi=hi,len(lev)
    print(nm,K); [print('   round',*o) for o in out]; sys.stdout.flush()
jobs=[('one pair',J2,[1,2],6),('two pairs, linked, five',J4,[1,2,4,8,5],6),('rank 6, E',J6,[1,2,4,8,16,32],6),('rank 6, U',J6,[14,13,11,7,16,32],6),('rank 8, E',J8,[1<<i for i in range(8)],6),('rank 8, U',J8,[14,13,11,7,16,32,64,128],6)]
ps=[mp.Process(target=look,args=j) for j in jobs[:4]]; [p.start() for p in ps]; [p.join() for p in ps]
ps=[mp.Process(target=look,args=j[:3]+(5,)) for j in jobs[4:]]; [p.start() for p in ps]; [p.join() for p in ps]
