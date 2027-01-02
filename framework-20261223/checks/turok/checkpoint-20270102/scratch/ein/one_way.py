"""One normal and one ghost oscillator with the conformally flat gravity potential, cut at N quanta.
V = 1/2 (v+phi)^2 (psi - beta*phi/2)^2 :  v = the background metric is switched on,  beta = the Einstein term.
Process family: everything built from H0 and V.  Test: is tr(A+ A) >= 0 on the whole span of words?"""
import os; os.environ['OPENBLAS_NUM_THREADS']='2'
import numpy as np, itertools, sys
def model(N,v,beta,lamc=0.):
    M=N+4; idx=[(i,j) for i in range(M+1) for j in range(M+1-i)]; pos={s:k for k,s in enumerate(idx)}; D=len(idx)
    a=np.zeros((D,D)); c=np.zeros((D,D))
    for (i,j),k in pos.items():
        if i: a[pos[i-1,j],k]=np.sqrt(i)
        if j: c[pos[i,j-1],k]=np.sqrt(j)
    G=np.diag([(-1.)**j for i,j in idx]); dag=lambda X:G@X.T@G
    w=(a+dag(a))/np.sqrt(2); x=(c+dag(c))/np.sqrt(2); phi=(w-x)/np.sqrt(2); psi=(w+x)/np.sqrt(2)     # null pair
    I=np.eye(D); A=v*I+phi; Bm=psi-beta*phi/2; W=(A@A@Bm@Bm+Bm@Bm@A@A)/4+lamc*phi@phi@phi@phi
    keep=[k for k,s in enumerate(idx) if sum(s)<=N]; r=np.ix_(keep,keep)
    H0=np.diag([float(i+j+1) for i,j in idx]); return G[r],H0[r],W[r]
def gram(G,H0,V,L):
    n=len(G); V=V/np.linalg.norm(V,2); H0=H0/np.linalg.norm(H0,2); basis=[np.eye(n)/np.sqrt(n)]; new=[basis[0]]
    for _ in range(L):                      # orthonormal basis (ordinary product) of the span of words
        nxt=[]
        for X in new:
            for Y in (H0,V):
                Z=Y@X
                nz=np.linalg.norm(Z)
                if nz<1e-12: continue
                Z=Z/nz
                for _ in range(2):
                    B=np.array(basis); Z=Z-np.tensordot(np.tensordot(B,Z,([1,2],[0,1])),B,1)
                m=np.linalg.norm(Z)
                if m>1e-7: Z/=m; basis.append(Z); nxt.append(Z)
        new=nxt
        if not new: break
    B=np.array(basis); BG=np.array([G@b.T@G for b in basis])
    K=np.einsum('aij,bji->ab',BG,B); K=(K+K.T)/2; return np.linalg.eigvalsh(K),len(basis)
if __name__=='__main__':
    print('case                       N  words   lowest    highest   negative directions')
    for N,L in ((2,8),(3,6),(4,5)):
        for name,v,b,l in (('no metric, no Einstein',0,0,0),('metric, no Einstein',1,0,0),('no metric, Einstein',0,1,0),('no metric, Einstein + Lambda',0,1,.3),('metric + Einstein b>0',1,1,0),('metric + Einstein b<0',1,-1,0),('metric + Lambda only',1,0,.3)):
            e,k=gram(*model(N,v,b,l),L); print('%-27s%d %4d  %+.2e  %+.2e  %d'%(name,N,k,e[0],e[-1],(e<-1e-9).sum()))
    print('strength of the damage against b (N=3, metric on):')
    for b in (1,.3,.1,.03,.01,.003): e,k=gram(*model(3,1,b),5); print('   b=%-6s lowest %.3e'%(b,e[0]))
