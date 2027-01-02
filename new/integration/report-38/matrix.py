"""Construct the actual joint frame and independently contract its two reduced tensors."""
from frame import *
from bridge import save
import json
def act(g,U):
    a,b=g
    tag=1j**(q[a]+q[b])
    T=np.kron(G[a],G[b])
    return tag*T[np.arange(256),abs(T).argmax(axis=1),None]*U[abs(T).argmax(axis=1)]
def matrix():
    # The joint plus projector has rank one. Generate its translates.
    H=HW+HC
    A=np.eye(256,dtype=complex)
    for x,z in H:A+=act(z,A)
    v=A[:,[abs(A).max(axis=0).argmax()]]
    assert np.max(abs(v))>0
    v/=min(abs(v[abs(v)>0]))
    # Rephase by a Gaussian unit or common unit modulus.
    v/=v[np.flatnonzero(v[:,0])[0],0]
    assert np.array_equal(v.real,np.rint(v.real)) and np.array_equal(v.imag,np.rint(v.imag))
    for x,z in H:v=np.hstack([v,act(x,v)])
    A=v.conj().T
    c=int(np.vdot(A[0],A[0]).real)
    assert 0<c<=256 and np.array_equal(A@v,c*np.eye(256))
    for j,(x,z) in enumerate(H):
        i=np.arange(256)
        assert np.array_equal(act(z,v),v*(1-2*((i>>j)&1)))
        assert np.array_equal(act(x,v),v[:,i^(1<<j)])
    return A.reshape(32,8,16,16),c
def direct(A,c):
    # Sum over output matrix units. Real symmetric projection in A and B separately.
    n,m=A.shape[:2]
    Y=A.reshape(n,m,-1)
    h=0
    for i in range(n):
        for j in range(i+1):
            Z=(Y[i].conj().T@Y[j]).reshape(16,16,16,16)
            S=Z+Z.transpose(2,1,0,3)
            S+=S.transpose(0,3,2,1)
            if i==j:S.reshape(256,256)[np.diag_indices(256)]-=4*c/n
            a=np.vdot(S,S)
            assert a.imag==0 and a.real==int(a.real)
            h+=int(a.real)*(1 if i==j else 2)
    return F(h,(4*256*c)**2)
def check():
    A,c=matrix()
    assert np.max(abs(A))==1
    # With integral entries every dot and norm sum is below the exact integer limit.
    assert 1024*256**2*(8*256)**2 < 2**53
    a=direct(A.transpose(1,0,2,3),c);b=direct(A,c)
    assert (a,b)==(F(3,2048),F(135,8192))
    z=A.reshape(256,256)
    i,j=np.nonzero(z)
    entries=[[int(u),int(v),int(z[u,v].real),int(z[u,v].imag)]for u,v in zip(i,j)]
    save('data/isometry.json',json.dumps(dict(norm2=c,entries=entries),separators=(',',':'))+'\n')
    print('isometry',len(i),c,'retained',a,'message',b)
if __name__=='__main__':check()
