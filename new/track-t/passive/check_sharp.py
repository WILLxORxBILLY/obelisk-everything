"""Independent exact modular check, with no overlap projector or boundary lifting."""
from wedge import np,H,smith
from scipy.sparse import csr_matrix
from math import gcd

def check(n):
    a=(n&-n).bit_length()-1
    b=n>>a
    s=b//2
    t=sum((gcd(2*i+1,b)-1)//2 for i in range(n))
    m=2**(a+3)
    h=H.Cone3D(n)
    ix={u:i for i,u in enumerate(h.sites)}
    N=len(ix)
    Y=np.zeros((n,N),dtype='int64')
    L=np.zeros((N,N),dtype='int64')
    F=[]
    for u,i in ix.items():
        _,j,k=u
        r=4*n*h.vol[u]
        assert r.denominator==1
        Y[j,i]+=int(r);Y[k,i]+=int(r)
        if j!=k:F.append(i)
    assert not np.any(Y%2)
    Y//=2
    for (u,v),c in h.links.items():
        for x,y in [(u,v),(v,u)]:
            r=c/h.vol[x]
            p=r.numerator*pow(r.denominator,-1,m)%m
            L[ix[x],ix[y]]+=p
            L[ix[x],ix[x]]-=p
    # C^(a+3) kills the slow component modulo m. On the fast component
    # this shift is invertible, and the indicated columns span in residue.
    L=csr_matrix(L%m)
    P=np.eye(N,dtype='int64')[:,F]
    for _ in range(a+3):P=L@P%m
    v=[]
    for _ in range(2*n-1 if n%2 else 2*n+4):
        v.append(Y@P%m)
        P=L@P%m
    z=smith(np.vstack(v),m)
    assert len(z)==n*(n-1)
    non=[i for i in z if i]
    assert len(non)==t-s
    assert non.count(a+2)>=t-s*((a+4)//3)
    if n%2:assert non==[2]*(t-s)
    print('fast',n,'positive Smith valuations',non)
if __name__=='__main__':
    for n in range(3,16):check(n)
