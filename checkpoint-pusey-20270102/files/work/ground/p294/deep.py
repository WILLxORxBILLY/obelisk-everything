import numpy as np, sys
sys.argv=['x']; src=open('/tmp/claude-0/s/503938981348/scratchpad/work/ground/p294/line.py').read().split("def worst")[0]; exec(src)
def look(nm,J,st,n0):
    B=form(J); X=reach(B,st); K=len(X); ix={x:i for i,x in enumerate(X)}; A=np.array([[B[a][m] for a in X] for m in X],dtype=float); h=int(A[0].sum()); assert (A.sum(0)==h).all()
    ev=np.linalg.eigvalsh(A); lam=max(abs(ev[0]),abs(ev[-2])); T=[[(i,ix[a^m]) for i,a in enumerate(X) if B[a][m] and i<ix[a^m]] for m in X]; P0=[np.array([p[0] for p in t]) for t in T]; P1=[np.array([p[1] for p in t]) for t in T]
    s=run(J,st,10**7 if K<20 else 4*10**6,'line')[0]
    c=np.array([(s[:n0]==x).sum() for x in X],dtype=np.int64); M0=len(st)+int(c@A@c); assert M0<len(s),(M0,len(s))
    hi=[[0,0,9] for _ in range(9)]; cur=c.astype(float)
    for lo in range(n0,M0,20000):
        seg=s[lo:min(lo+20000,M0)]; C=np.array([np.cumsum(seg==x) for x in X],dtype=float)+cur[:,None]; cur=C[:,-1].copy(); p=C/C.sum(0)
        for j in range(9):
            d=p-1/K; hi[j][0]=max(hi[j][0],float(np.sqrt((d*d).sum(0)).max())); hi[j][1]=max(hi[j][1],float(p.max()*K)); hi[j][2]=min(hi[j][2],float(p.min()*K))
            p=np.array([2*(p[a]*p[b]).sum(0) for a,b in zip(P0,P1)]); p/=p.sum(0)
    print(nm,'meanings',K,'each other to',h,'second number',round(lam,6),'gain',round(2*lam/h,4),'n0',n0,'M(n0)',M0); print('   at pass j, worst distance, highest, lowest (times K):',[tuple(round(v,5) for v in x) for x in hi],flush=True)
    return
import multiprocessing as mp
jobs=[('one pair',J2,[1,2],1000),('two pairs, linked, five',J4,[1,2,4,8,5],1000),('rank 6, E',J6,[1,2,4,8,16,32],1000),('rank 6, U',J6,[14,13,11,7,16,32],1000),('rank 8, E',J8,[1<<i for i in range(8)],1000),('rank 8, U',J8,[14,13,11,7,16,32,64,128],1000)]
ps=[mp.Process(target=look,args=j) for j in jobs]; [p.start() for p in ps]; [p.join() for p in ps]
