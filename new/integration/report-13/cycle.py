"""Numerical controls for the finite cycle lift and weighted path converse."""
from pathlib import Path
import numpy as np,json,sys
from math import pi,sin
def test(m,r):
    # Signed shift and its orthogonal polar factor, independently by SVD.
    S=np.roll(np.eye(m),1,axis=0)
    if m%2==0:S[0,-1]=-1
    X,D,Y=np.linalg.svd(np.eye(m)+S)
    U=X@Y
    B=1/(m*sin(pi/(2*m)))
    assert np.max(np.abs((U-B*np.sign(np.eye(m)+S))*(np.eye(m)+S)))<1e-11
    banks=np.empty((m,2*m))
    banks[:,::2]=np.eye(m);banks[:,1::2]=U
    for i in range(1,2*m):
        if banks[:,i-1]@banks[:,i]<0:banks[:,i]*=-1
    Z=(banks[:,:-1]+banks[:,1:])/np.sqrt(2*(1+B))
    q=1/(r-1+B-8/(r-1));a=q/(1+4*q)
    def root(A):
        lam,T=np.linalg.eigh(np.eye(len(A))-a*A)
        assert lam.min()>0
        return (T*np.sqrt(lam))@T.T
    g=2*m-1
    K=np.block([[root(Z.T@Z),np.sqrt(a)*Z.T],[np.sqrt(a)*Z,-root(Z@Z.T)]])
    assert np.linalg.norm(K@K.T-np.eye(g+m))<1e-11
    assert min(np.diag(K)[:g])**2>=1-q-1e-12
    idx=[[j for j in (i-1,i) if 0<=j<g] for i in range(2*m)]
    for i,links in enumerate(idx):
        F=K[links,g:] if i%2==0 else K[g:,links].T
        assert np.linalg.norm(F@banks[:,i])**2>=q*(len(links)-1+B-8/(r-1))-1e-12
    n=g+1
    d=np.sin(pi*np.arange(1,n+1)/(n+1))
    edge=d[:-1]*d[1:]
    tr=np.sum(np.abs(np.linalg.eigvalsh(np.diag(edge,1)+np.diag(edge,-1))))
    assert tr/2<=2/pi*(d@d)+1e-12
    assert abs(np.sum(np.diff(np.r_[0,d,0])**2)/(d@d)-4*sin(pi/(2*(n+1)))**2)<1e-12
    return dict(M=2*m,r=r,cycle=B,bank=min(np.abs(U[S!=0])),weighted=tr/2/(d@d),
                link=min(np.diag(K)[:g])**2,target=1-q)
if __name__=='__main__':
    rows=[test(m,r) for r in [65,4096,1000000001] for m in [*range(2,41),64,100,128]]
    p=Path('certificates/cycles.json')
    if '--write' in sys.argv:p.write_text(json.dumps(rows,indent=1)+'\n')
    saved=json.loads(p.read_text())
    assert len(rows)==len(saved)
    for row,s in zip(rows,saved):
        assert all(abs(row[k]-s[k])<1e-11 for k in row)
    print(len(rows),'numerical cycle lifts and weighted nuclear norms. Tolerance 1e-11.')
