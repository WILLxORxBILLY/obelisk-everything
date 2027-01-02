"""Prime-size elimination by complementary depth paths, lifting all low columns at once."""
from wedge import H,np,csr_matrix,smith,json,here
def path(l):
    # State index zero at free end
    M=np.zeros((l,l),dtype=np.int64)
    if l:
        M[0,0]=1
        for i in range(1,l):M[i-1,i]=M[i,i-1]=1
    return M
def solve(A):
    n=A.shape[0];B=np.column_stack([A,np.eye(n,dtype=np.int64)])
    for j in range(n):
        i=j+np.flatnonzero(B[j:,j])[0]
        B[[j,i]]=B[[i,j]]
        c=B[:,j].copy();c[j]=0
        B^=c[:,None]*B[j]
    assert np.array_equal(B[:,:n],np.eye(n))
    return B[:,n:]
def paths(n,i):
    K=n-1
    M=np.zeros((K,K),dtype=np.int64)
    M[:i,:i]=path(i)
    M[i:,i:]=path(K-i)
    return M
def obs(A,k):
    row=np.ones(A.shape[0],dtype=np.int64)
    H=[]
    for _ in range(k):
        H.append(row)
        row=row@A%2
    return np.array(H)
class Prime:
    def __init__(self,n,p):
        self.n=n;self.p=p
        m=n//2;K=n-1
        self.inv=[solve(obs(paths(n,i),K)) for i in range(m)]
        self.back=[solve(paths(n,i)@paths(n,i)%2) for i in range(n)]
        self.central=obs(path(m),K)
        host=H.Cone3D(n)
        sites=list(host.sites)
        ix={a:i for i,a in enumerate(sites)}
        self.diag=[ix[side,i,i] for side in 'EI' for i in range(n)]
        self.rows=[[ix['E',i,j] for j in range(i)]+[ix['I',i,j] for j in range(K,i,-1)] for i in range(n)]
        self.N=N=len(sites)
        S=np.zeros((n,N),dtype=np.int64)
        for k,(_,i,j) in enumerate(sites):
            S[i,k]=S[j,k]=2*i+1
        self.S=csr_matrix(S)
        a=[];b=[];v=[];mod=2**p
        for (x,y),g in host.links.items():
            for u,w in [(x,y),(y,x)]:
                q=g/host.vol[u]
                r=q.numerator*pow(q.denominator,-1,mod)%mod
                a.extend([ix[u]]*2);b.extend([ix[w],ix[u]]);v.extend([-r,r])
        self.M=csr_matrix((np.array(v,dtype='int64'),(a,b)),shape=(N,N))
        assert N*mod*mod<2**60

    def invert(self,Y):
        # Y at orders 2..n+1 is the trace of T²x on the binary off-diagonal space.
        n=self.n;K=n-1;m=n//2
        assert not np.any(Y.sum(axis=1)%2)
        z=np.cumsum(np.cumsum(Y[1:,:K,:],axis=1),axis=1)%2
        f=Y[:K].copy();f[:,1:]^=z
        f^=f[:,m:m+1].copy()
        # f[:,i] now contains the i-th mass sequence relative to the middle one.
        b=Y[0]^f[0]
        folded=b[:m]^b[:m:-1]
        for i in range(m):
            w=self.inv[i]@(f[:,i]^f[:,K-i])%2
            v=np.insert(w,i,0,axis=0);v[i+1:]=v[i+1:][::-1].copy()
            folded^=v[:m]^v[:m:-1]
        central=self.central@folded%2
        f^=central[:,None,:]
        b=Y[0]^f[0]
        result=np.zeros((self.N,Y.shape[-1]),dtype=np.int64)
        for i in range(m):
            for j in (i,K-i):
                src=f[:,j]
                inv=self.inv[i]
                u=inv@src%2
                if j!=i:u=np.vstack([u[i:],u[:i]])
                b[:j]^=u[:j];b[j+1:]^=u[j:][::-1]
                result[self.rows[j]]=self.back[j]@u%2
        assert not np.any(b[m])
        result[self.rows[m]]=self.back[m]@np.vstack([b[:m],b[:m:-1]])%2
        return result

    def run(self):
        n=self.n;mod=2**self.p
        x=np.zeros((self.N,2*n),dtype=np.int64);x[self.diag]=np.eye(2*n,dtype=np.int64)
        for j in range(self.p+1):
            u=x
            low=np.vstack([self.S@u,(self.S@(self.M@u))[:-1]])%mod
            u=self.M@u%mod
            y=[]
            for _ in range(n):
                u=self.M@u%mod
                y.append(self.S@u%mod)
            y=np.array(y)
            assert not np.any(y%2**j)
            if j<self.p:x+=self.invert(y//2**j%2)*2**j
        vals=smith(low,mod)
        assert len(vals)==2*n-1
        print('lifted',n,'blocks',len(vals),'largest exponent',max(vals),flush=True)
        return dict(n=n,precision=self.p,low=vals)

if __name__=='__main__':
    out=[Prime(n,14).run() for n in [3,7,41,43]]
    (here/'lift.json').write_text(json.dumps(out,indent=1)+'\n')
