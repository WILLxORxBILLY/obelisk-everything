"""All-order modular blindness, constructed on the actual Cone3D(24) host."""
from wedge import H,np,smith,here
import json

def pivot(A,mod):
    """Return an invertible change of columns and the number of nonzero pivots."""
    A=A.copy()%mod
    R=np.eye(A.shape[1],dtype='int64')
    j=0
    while np.any(A[j:,j:]):
        V=A[j:,j:]
        W=V&-V; W[W==0]=mod
        a,b=np.unravel_index(W.argmin(),W.shape)
        q=int(W[a,b]);a+=j;b+=j
        A[[j,a]]=A[[a,j]]
        A[:,[j,b]]=A[:,[b,j]]
        R[:,[j,b]]=R[:,[b,j]]
        u=pow(int(A[j,j])//q,-1,mod)
        A[j]=A[j]*u%mod
        A[j+1:]=(A[j+1:]-(A[j+1:,j:j+1]//q)@A[j:j+1])%mod
        f=A[j:j+1,j+1:]//q
        for M in [A,R]:M[:,j+1:]=(M[:,j+1:]-M[:,j:j+1]@f)%mod
        j+=1
    return R,j

def verify():
    n=24;mod=32;t=8
    h=H.Cone3D(n)
    ix={u:i for i,u in enumerate(h.sites)}
    N=len(ix)
    C=np.zeros((N,N),dtype='int64');Y=np.zeros((n,N),dtype='int64')
    for (u,v),g in h.links.items():
        for a,b in ((u,v),(v,u)):
            f=g/h.vol[a]
            q=f.numerator*pow(f.denominator,-1,mod)%mod
            C[ix[a],ix[b]]+=q
            C[ix[a],ix[a]]-=q
    E=[]
    for v,k in ix.items():
        side,i,j=v
        if side=='E':E.append(k)
        m=4*n*h.vol[v];assert m.denominator==1
        Y[i,k]+=int(m);Y[j,k]+=int(m)
    assert not np.any(Y%2)
    Y//=2;C%=mod
    A=C[np.ix_(E,E)]
    d=len(E)
    # For eigenvalue 1 use the product of path
    # polynomials with the single factor X+1 removed wherever present.
    Q=[1,3]
    while len(Q)<n:Q.append((Q[-1]<<1)^Q[-2])
    P=A.copy()
    import scipy.sparse as sp
    L=sp.csr_matrix(A)
    for f in Q[1:]:
        if f.bit_count()%2==0:
            g=0
            while f:
                v=f.bit_length()-2
                g^=1<<v;f^=3<<v
            f=g
        assert f.bit_count()%2
        V=P
        for k in range(f.bit_length()-2,-1,-1):
            V=(L@V+((f>>k)&1)*P)%mod
        P=V
    for _ in range(3):
        B=P@P%mod
        P=(3*B-2*B@P)%mod
    assert not np.any((P@P-P)%mod) and not np.any((P@A-A@P)%mod)
    R,rank=pivot(P,mod)
    assert rank==t
    X=P@R[:,:t]%mod
    U,k=pivot(X.T,mod);assert k==t
    V=U[:,:t].T
    F=V@X%mod
    J=np.eye(t,dtype='int64')
    for _ in range(4):J=(J@(2*np.eye(t,dtype='int64')-F@J))%mod
    G=J@V@A@X%mod
    assert not np.any((A@X-X@G)%mod)
    assert not np.any((G-np.eye(t,dtype='int64'))%2)
    D=X[[E.index(ix['E',i,0]) for i in range(n)]]
    w=2*np.arange(n)+1
    diff=np.diff(np.eye(n,dtype='int64'),axis=0)
    Hrad=(-(diff.T*(2*np.arange(1,n)))@diff)*np.array([pow(int(z),-1,mod) for z in w])[:,None]%mod
    prev=cur=D
    Z=np.zeros((N,t),dtype='int64')
    for j in range(n):
        for i in range(n):
            if i>=j:Z[ix['E',i,j]]=cur[i]
            if i<=j:Z[ix['I',i,j]]=cur[i]
        prev,cur=cur,(2*cur+cur@G-Hrad@cur-prev)%mod
    assert np.array_equal(prev,cur) and np.array_equal(Z[E],X)
    assert not np.any((C@Z-Z@G)%mod)
    W=[w@D%mod]
    for _ in range(4):W.append(W[-1]@G%mod)
    assert smith(np.stack(W[:2]),mod)==[0,3]
    V,k=pivot(np.stack(W),mod)
    F=V[:,k:]
    assert F.shape[1]>=6 and len(smith(Z@F,2))==F.shape[1]
    # The three-bit lemma makes just two reads sufficient. Also test five.
    assert not np.any((G+np.eye(t,dtype="int64"))%8)
    assert not np.any(np.linalg.matrix_power(G+np.eye(t,dtype="int64"),2)%mod)
    assert not np.any(np.linalg.matrix_power(G-np.eye(t,dtype='int64'),5)%mod)
    for j in range(5):
        assert not np.any(Y@Z@F%mod)
        F=G@F%mod
    out=dict(n=n,modulus=mod,sector=t,guaranteed=6,independent=t-k,
             sites=h.sites,columns=(Z@V[:,k:]%mod).tolist())
    (here/'precision.json').write_text(json.dumps(out,separators=(',',':'))+'\n')
    print('All orders, n=24, modulo 32, independent directions',t-k)

if __name__=='__main__':verify()
