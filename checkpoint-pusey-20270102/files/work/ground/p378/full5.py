"""scratch: the full demands of step 370 in d directions. Unknowns: weights of triples first, weights of pairs last. One Cholesky of the table of the demands (with a very small number put on the diagonal); its last block is the table for the pairs with the best triples put in. Its zeros are the first order laws that go on."""
import sys, time, numpy as np; sys.dont_write_bytecode=True; import StrongScan as T; t0=time.time()
GS={3:[[3,1,0],[1,2,1],[0,1,4]],4:T.ONE,5:[[3,1,0,1,0],[1,2,1,0,0],[0,1,4,1,1],[1,0,1,5,0],[0,0,1,0,-3]]}
d=int(sys.argv[1]); V,cells,L,Q,rows=T.conditions(d,GS[d]); n,m=len(L),len(Q); print('directions',d,'pairs',n,'triples',m,'demands',len(rows),round(time.time()-t0,1),flush=True)
M=np.zeros((n+m,n+m)); new=lambda j:np.where(j<n,j+m,j-n)
for r in rows: j=new(np.fromiter(r,int)); x=np.fromiter(r.values(),float); M[np.ix_(j,j)]+=np.outer(x,x)
del rows; top=float(M.diagonal().max()); print('table',round(time.time()-t0,1),flush=True)
eps=float(sys.argv[2]); N=n+m; M[np.diag_indices(N)]+=eps*top; cuts=list(range(0,m,1200))+[m]; tail=[(m,N)]; B=[(a,b) for a,b in zip(cuts,cuts[1:])]
for k,(a,b) in enumerate(B):                                       # Cholesky by blocks, in place, up to the pairs; what is then left at the pairs is their table with the best triples put in
    F=np.linalg.cholesky(M[a:b,a:b]); I=np.linalg.inv(F); M[b:,a:b]=M[b:,a:b]@I.T
    for c,e in B[k+1:]+tail: M[c:,c:e]-=M[c:,a:b]@M[c:e,a:b].T
    if k%4==0: print('  block',k+1,'of',len(B),round(time.time()-t0,1),flush=True)
R=M[m:,m:]; R=np.tril(R)+np.tril(R,-1).T; np.save(f'left{d}.npy',R/top); e=np.linalg.eigvalsh(R)/top; print('   small number',eps,': laws that go on',int((e<1e-6).sum()),'; lowest',[float('%.1e'%x) for x in e[:20]],round(time.time()-t0,1),flush=True)
