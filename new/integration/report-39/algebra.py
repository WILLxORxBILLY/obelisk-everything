"""Check every multiplication and adjoint in integral diagram coordinates."""
from solver import *
import flint
def check(d,real,w):
    fs=local(d,real,w)
    n=105 if real else 24
    W=[flip(p,w) for p in (O if real else U)]
    trans=np.array([W.index(rel(p,(4,5,6,7,0,1,2,3))) for p in W])
    J,L=mul(real,w)
    H=np.vstack([v.reshape(len(v)**2,n)for v in fs.values()])
    assert flint.fmpz_mat(H.tolist()).rank()==n
    bound=int(abs(H).sum(1).max())**2*d**int(L.max())
    assert bound<2**62
    # left multiplication on every basis element, in the diagram basis
    A=np.eye(n,dtype=np.int64)[J]*(d**L)[:,:,None]
    Z=H@A.reshape(n,-1)
    Z=Z.reshape(n,n,n)
    R=H@Z
    i=0
    for k,v in fs.items():
        m=len(v)
        assert np.array_equal(v.transpose(1,0,2),v[:,:,trans])
        T=R[i:i+m*m]
        assert not T[:,:i].any() and not T[:,i+m*m:].any()
        T=T[:,i:i+m*m].reshape(m,m,m,m,n)
        a=int(np.argmax(abs(v[0,0])))
        h=int(v[0,0,a])
        G=T[0,:,:,0,a]*int(np.sign(h))
        assert np.array_equal(G,G.T)
        assert bound*abs(h)<2**63 and bound*int(abs(v).max())<2**63
        assert np.array_equal(T*abs(h),v[:,None,None,:,:]*G[None,:,:,None,None])
        assert all(flint.fmpz_mat(G[:j,:j].tolist()).det()>0 for j in range(1,m+1))
        i+=m*m
    assert i==n
    print('local',d,'O' if real else 'U',w,n*n,'products',n,'adjoints')
if __name__=='__main__':
    for w in range(3):
        check(8,True,w);check(16,True,w)
        for d in sorted(set(map(int,sys.argv[1:]))):check(d,False,w)
