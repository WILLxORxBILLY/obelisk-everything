import numpy as np, scipy.sparse as sp, scipy.sparse.linalg as spl, sys
sys.path.insert(0,'.')
from mt_indep import cone, diluted
def kern(G,col,ncol,c,ss):
    n=G.shape[0]
    P=sp.csr_matrix((np.ones(n),(col,np.arange(n))),shape=(ncol,n)); Nc=np.asarray(P.sum(1)).ravel()
    R=sp.csr_matrix((1.0/Nc[col],(np.arange(n),col)),shape=(n,ncol)); Q=sp.identity(n,format='csc')-(R@P).tocsc()
    H=(Q@G@Q).tocsc(); b=Q@(G@(R@(c*Nc))); out=[]
    for s in ss:
        x=spl.expm_multiply(H*s,b); out.append(c@(P@(G@(Q@x))))
    return np.array(out)
ss=np.logspace(-6.5,-4,6); M=64; h=1/M
G,col,nc=cone(M,1/h**2,10/h**2); u=np.arange(-M,M+1)*h; kc=kern(G,col,nc,np.cos(np.pi*u/2),ss)
print('cone K(s):',kc); print('cone local slopes',np.diff(np.log(np.abs(kc)))/np.diff(np.log(ss)))
for blk in (0.125,0):
    rng=np.random.default_rng(5); G,col,nc=diluted(M,M,1/h**2,10/h**2,rng,block=max(1,int(blk*M)) if blk else 1)
    kd=kern(G,col,nc,np.cos(2*np.pi*np.arange(M)/M),ss)
    print('dil block',blk,'K(s):',kd); print('local slopes',np.diff(np.log(np.abs(kd)))/np.diff(np.log(ss)))
