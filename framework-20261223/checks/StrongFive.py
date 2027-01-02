"""Five directions, one order beyond weak fields (CHAIN step 378; asked by the Ellis session). Needs StrongScan.py and NewtonScan.py beside it, 5 GB of memory and about a minute on four kernels. tools/run_all.sh runs it last of the counts, and leaves it out with SKIP_FIVE=1. python3 StrongFive.py 4 gives step 370 again. Agent-written, Jan 2, 2027.
The demands are those of step 370: a law that is a sum over cells has each flat placement at rest, to second order. Unknown are the weights of triples and of pairs of links. The demands are squared and added up in one table. A Cholesky of it by blocks, the triples first, with 1e-10 of the largest number put on the diagonal, leaves at the pairs the table with the best triples put in. Its zeros are the laws of first order that go on.
Then these laws for long waves: each is put on 40 waves by lot. How many are of the order k^2, and how do the others go?"""
import os, sys, itertools, numpy as np
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import StrongScan as T
GS={4:T.ONE,5:[[3,1,0,1,0],[1,2,1,0,0],[0,1,4,1,1],[1,0,1,5,0],[0,0,1,0,-3]]}
def run(d):
    V,cells,L,Q,rows=T.conditions(d,GS[d]); n,m=len(L),len(Q); print('directions',d,'; weights for pairs',n,'for triples',m,'; demands',len(rows),flush=True)
    N=n+m; M=np.zeros((N,N)); new=lambda j:np.where(j<n,j+m,j-n)
    for r in rows: j=new(np.fromiter(r,int)); x=np.fromiter(r.values(),float); M[np.ix_(j,j)]+=np.outer(x,x)
    del rows; top=float(M.diagonal().max()); M[np.diag_indices(N)]+=1e-10*top; cuts=list(range(0,m,1200))+[m]; B=[(a,b) for a,b in zip(cuts,cuts[1:])]
    for k,(a,b) in enumerate(B):
        I=np.linalg.inv(np.linalg.cholesky(M[a:b,a:b])); M[b:,a:b]=M[b:,a:b]@I.T
        for c,e in B[k+1:]+[(m,N)]: M[c:,c:e]-=M[c:,a:b]@M[c:e,a:b].T
    R=M[m:,m:]/top; R=np.tril(R)+np.tril(R,-1).T; e,U=np.linalg.eigh(R); z=int((e<1e-6).sum()); print('laws of first order that go on:',z,'; what counts as zero is below 1e-7:',bool(e[z-1]<1e-7),', the next number is above 1e-3:',bool(e[z]>1e-3),flush=True)
    rng=np.random.default_rng(1); VA=np.array(V,float); K=list(L.items()); ij=np.array([j for _,j in K]); ks=[rng.normal(size=d) for _ in range(40)]; hs=[(lambda a:a+a.T)(rng.normal(size=(d,d))) for _ in range(40)]; o=[]
    for t in (.8,.4,.2):
        W=np.zeros((40,z))
        for i,(k,h) in enumerate(zip(ks,hs)): k=t*k/np.linalg.norm(k); q=np.einsum('ai,ij,aj->a',VA,h,VA)*np.exp(.5j*VA@k); W[i]=np.array([(1 if x==y else 2)*(np.conj(q[x[0]])*q[y[0]]*np.exp(1j*np.dot(k,T.sub(y[1],x[1])))).real for (x,y),_ in K])@U[ij,:z]
        o.append(np.linalg.svd(W,compute_uv=False))
    print('their sizes for waves of 0.4 and 0.2: the largest',['%.1f'%x[0] for x in o[1:3]],'; the next',['%.0e'%(x[1] if z>1 else 0) for x in o[1:3]],'; powers of k from 0.4 to 0.2: the largest %.1f'%np.log2(o[1][0]/o[2][0]),', the next %.1f'%np.log2(o[1][1]/o[2][1]) if z>1 else '')
if __name__=='__main__': run(int(sys.argv[1]) if sys.argv[1:] else 5)
