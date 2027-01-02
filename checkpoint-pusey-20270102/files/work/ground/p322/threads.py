"""threads: each act joins the thing made last with any earlier thing. How do the pasts of all threads with n acts look? Counted with weights: a thread is followed with weight = the number of its continuations, by many followers that are redrawn in proportion (fixed seeds)."""
import sys, math, time; sys.dont_write_bytecode=True
import numpy as np, LineScan as Q
J,st=Q.J4,[1,2,4,8,5]; B,X,K,ix,A,h,lam,T=Q.frame(J,st); I=np.array([[ix.get(x^m,0) for m in X] for x in X]); start=np.array([1. if x in st else 0. for x in X])
planes=sorted({tuple(sorted((a,b,I[a][b]))) for a in range(K) for b in range(K) if A[a][b]}); PM=np.zeros((len(planes),K)); 
for i,p in enumerate(planes): PM[i,list(p)]=1
# three classes: a pair's plane, each meaning with its shift by one z that is silent to the plane
six=sorted({tuple(sorted({v for m in p for v in (X[m],X[m]^z)})) for p in planes for z in X if all(not B[z][X[m]] for m in p)}); SM=np.zeros((len(six),K))
for i,p in enumerate(six): SM[i,[ix[v] for v in p]]=1
def follow(N,marks,seed):
    rng=np.random.default_rng(seed); c=np.tile(start,(N,1)); last=np.full(N,-1); lw=0.; out=[]
    # first act: any two start things that are other
    prs=[(a,b) for a in range(K) for b in range(K) if A[a][b] and start[a] and start[b]]; z=rng.integers(len(prs),size=N); last=np.array([I[prs[q][0]][prs[q][1]] for q in z]); made=np.zeros((N,K)); made[np.arange(N),last]+=1; c=c+made
    for n in range(2,max(marks)+1):
        pool=c*A[last]; w=pool.sum(1); g=w.mean(); lw+=math.log(2*g); idx=rng.choice(N,size=N,p=w/w.sum()); c=c[idx]; made=made[idx]; last=last[idx]; pool=pool[idx]; cs=np.cumsum(pool,1); a=(rng.random(N)[:,None]*cs[:,-1:]>=cs).sum(1); last=I[last,a]; c[np.arange(N),last]+=1; made[np.arange(N),last]+=1
        if n in marks:
            sh=made/made.sum(1,keepdims=True); best=(sh@PM.T).max(1); b6=(sh@SM.T).max(1); out.append((n,round(float(g/n),3),'best plane holds: middle',round(float(np.median(best)),3),'; best six hold: middle',round(float(np.median(b6)),3),'; threads with 9 of 10 in six',round(float((b6>.9).mean()),3),'; largest share times 15, middle',round(float(np.median(sh.max(1))*15),2)))
    return out
t=time.time()
for seed in (1,2,3):
    print('seed',seed); [print('   ',*x) for x in follow(20000,(5,10,30,100,300,1000,2000),seed)]
print(len(planes),'planes',len(six),'sixes',round(time.time()-t,1))
