import sys, math, time; sys.dont_write_bytecode=True
import numpy as np; from multiprocessing import Pool; from collections import Counter
sys.path.insert(0,'/tmp/claude-0/s/503938981348/scratchpad/work/ground/p346'); import LineScan as Q, BehindScan as H
src=open('/tmp/claude-0/s/503938981348/scratchpad/work/ground/keep330/BendScan.py').read(); i=src.index('    nm,J,st,B,X,K'); j=src.index("    links=[(a,b) for a in range(5,N2)",i)
import textwrap; exec(textwrap.dedent(src[i:j]))
T3=ends[4]-ends[3]; L=[lists[3,m] for m in range(K)]; off=np.cumsum([0]+[len(x) for x in L]); order=np.concatenate(L); g=np.array([1.-2*((size[t]-1)%2) for t in order],np.float32); mea=np.repeat(np.arange(K),[len(x) for x in L])
vec={}
def sv(t):
    if t not in vec: vec[t]=tuple(int(x==t) for x in range(5)) if mk[t] is None else tuple(a+b for a,b in zip(sv(mk[t][0]),sv(mk[t][1])))
    return vec[t]
def past(n,rng):
    r=np.array([int(rng.choice(K,p=P[n]))])
    for i in range(1,n-3+1):
        c=np.cumsum(Wm[min(n-i,40)],1)[r]; u=rng.random(len(r)); a=np.zeros(len(r),int)
        for m in range(K): w=r==m; a[w]=np.minimum(np.searchsorted(c[w][0] if w.any() else [1.],u[w],'right'),K-1)
        if i==n-3: break
        r=np.concatenate([a,I[r,a]])
    b=I[r,a]; l=np.array([len(x) for x in L]); u=off[a]+(rng.random(len(r))*l[a]).astype(int); v=off[b]+(rng.random(len(r))*l[b]).astype(int); Y=np.zeros((T3,T3),np.int8); Y[u,v]=1; return Y
def four(Z,w):
    Z=Z.astype(np.float32); D=Z*w[:,None]; q=D@D; e=Z*Z; d=(e*w[None,:]).sum(1); return (float((q*q.T).sum())-2*float((d**2).sum())+float(e.sum()))/8
def run(a):
    n,seed=a; rng=np.random.default_rng(seed); Y=past(n,rng); J=(Y+Y.T)>0; Z=Y-Y.T; out=[]
    for ma,mb in ((0,1),(3,8),(5,6)):
        ma,mb=[(p,q) for p in range(K) for q in range(p+1,K) if A[p][q]][ma*7+mb]; sub=np.argwhere(J[off[ma]:off[ma+1],off[mb]:off[mb+1]]); pick=sub[rng.choice(len(sub),size=min(12,len(sub)),replace=False)]; row=[]
        for x,y in pick: x+=off[ma]; y+=off[mb]; c=np.nonzero(J[x]&J[y])[0]; row.append((four(Z[np.ix_(c,c)],g[c]),four(np.abs(Z[np.ix_(c,c)]),np.ones(len(c),np.float32)),len(c)))
        out.append(row)
    far=(J.astype(np.float32)@J.astype(np.float32))>0; np.fill_diagonal(far,True); return n,J.mean(),out,float((far|J).mean())
if __name__=='__main__':
    print('size-vectors: classes among the 3,568 things of depth 3',len({(M[t],sv(t)) for t in order}),'; for each meaning',sorted(Counter(M[t] for t in order).items())[:3],[len({sv(t) for t in L[m]}) for m in range(K)])
    t0=time.time()
    with Pool(4) as Po:
        for n,R in ((20,8),(22,8),(23,8),(24,12),(25,12),(26,8),(27,4)):
            o=Po.map(run,[(n,1000*n+q) for q in range(R)]); s2=[];cr=[];N=[];C=[]
            for _,_,out,_ in o:
                for row in out:
                    x=np.array(row)[:,0]; N+=list(np.array(row)[:,1]); C+=list(np.array(row)[:,2]); s2+=list(x*x); cr+=[x[a]*x[b] for a in range(len(x)) for b in range(a)]
            print(n,'; part of the pairs joined',round(float(np.mean([x[1] for x in o])),4),'; joined to both ends',round(float(np.mean(C)),1),'; own rings round a link',round(float(np.mean(N)),1),'; root mean square of the bend',round(math.sqrt(np.mean(s2)),1),'; two links with the same meanings at their ends: mean product over mean square',round(float(np.mean(cr)/max(np.mean(s2),1e-9)),3),'; pairs within two steps',round(float(np.mean([x[3] for x in o])),3),round(time.time()-t0,1),flush=True)
