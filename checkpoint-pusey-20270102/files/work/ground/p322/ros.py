import sys, math, time; sys.dont_write_bytecode=True
import numpy as np, LineScan as Q
from multiprocessing import Pool
def follow(a):
    (nm,J,st,_),N,marks,seed=a; B,X,K,ix,A,h,lam,T=Q.frame(J,st); I=np.array([[ix.get(x^m,0) for m in X] for x in X]); start=np.array([1. if x in st else 0. for x in X]); rng=np.random.default_rng(seed); out=[]
    prs=[(a,b) for a in range(K) for b in range(K) if A[a][b] and start[a] and start[b]]; z=rng.integers(len(prs),size=N); last=np.array([I[prs[q][0]][prs[q][1]] for q in z]); made=np.zeros((N,K),dtype=np.float32); made[np.arange(N),last]+=1; c=made+start.astype(np.float32)
    for n in range(2,max(marks)+1):
        pool=c*A[last]; w=pool.sum(1).astype(float); g=w.mean(); idx=rng.choice(N,size=N,p=w/w.sum()); c=c[idx]; made=made[idx]; last=last[idx]; cs=np.cumsum(pool[idx],1); a=np.minimum((rng.random(N)[:,None]*cs[:,-1:]>=cs).sum(1),K-1); last=I[last,a]; c[np.arange(N),last]+=1; made[np.arange(N),last]+=1
        if n in marks:
            sh=np.sort(made/made.sum(1,keepdims=True),1)[:,::-1]; k=(np.cumsum(sh,1)<.95).sum(1)+1; out.append((n,round(float(g/n),3),'meanings that hold 95 of 100: middle',int(np.median(k)),'from',int(np.percentile(k,5)),'to',int(np.percentile(k,95))))
    return nm,K,out
if __name__=='__main__':
    t=time.time()
    with Pool(4) as P:
        for o in P.imap(follow,[(s,4000,(30,100,300,1000,2000),7) for s in Q.STARTS[1:]]): print(o[0],o[1]); [print('    ',*x) for x in o[2]]
    print(round(time.time()-t,1))
