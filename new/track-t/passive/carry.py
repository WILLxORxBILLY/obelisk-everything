"""Complementary path solver and exact binary lifting on the original grid."""
from wedge import H,np,csr_matrix,json,here
from lift import paths,obs,solve
from math import gcd

def decompose(A):
    # Return a right inverse on the image and both nullspaces.
    h,w=A.shape
    T=A.copy()
    R=np.eye(h,dtype='int64')
    J=np.zeros((w,h),dtype='int64')
    piv=[];free=[]
    for i in range(w):
        t=len(piv)
        p=np.flatnonzero(T[t:,i])
        if not len(p):
            free.append(i)
            continue
        j=p[0]+t
        for X in (T,R):X[[t,j]]=X[[j,t]]
        col=T[:,i:i+1].copy()
        col[t]=0
        for X in (T,R):X^=col*X[t]
        piv.append(i)
    J[piv]=R[:len(piv)]
    K=np.eye(w,dtype='int64')[:,free]
    K[piv]=T[:len(piv),free]
    return J,K,R[len(piv):]

class Grid:
    def __init__(self,n,prec):
        self.n=n
        self.mod=2**prec
        self.host=h=H.Cone3D(n)
        sites=h.sites;idx={v:i for i,v in enumerate(sites)}
        N=self.N=len(sites);K=n-1
        self.diag=[idx[u,i,i] for u in 'EI' for i in range(n)]
        self.rows=[[idx['E',i,j] for j in range(i)]+[idx['I',i,j] for j in range(K,i,-1)] for i in range(n)]
        Y=np.zeros((n,N),dtype='int64')
        for j,(_,a,b) in enumerate(sites):
            Y[a,j]=Y[b,j]=2*a+1
        self.Y=csr_matrix(Y)
        r=[];c=[];v=[]
        for (a,b),f in h.links.items():
            for u,w in [(a,b),(b,a)]:
                z=f/h.vol[u]
                g=z.numerator*pow(z.denominator,-1,self.mod)%self.mod
                r.extend([idx[u]]*2);c.extend([idx[w],idx[u]]);v.extend([g,-g])
        self.C=csr_matrix((np.array(v,dtype='int64'),(r,c)),shape=(N,N))
        assert 10*N*self.mod**2 < 2**62
        self.inv=[];self.back=[];self.range=[]
        checks=[];mass=np.zeros((n,K),dtype='int64');G=[]
        self.s=[];self.free=[]
        for i in range(n):
            T=paths(n,i)
            self.back.append(solve(T@T%2))
            J,U,V=decompose(obs(T,K))
            self.inv.append(J);self.free.append(U);self.range.append(V)
            assert U.shape[1]==gcd(2*i+1,n)//2
            self.s.append(U.shape[1])
            checks.append(V)
            mass^=self.depth(i,J)
            G.append(self.depth(i,U))
        mass[:,0]^=1
        A=np.vstack(checks)
        B=np.hstack(G)
        system=np.block([[A,np.zeros((len(A),B.shape[1]),dtype='int64')],[mass[:-1],B[:-1]]])
        self.J,Z,self.tests=decompose(system)
        self.width=len(system)
        self.E=self.scatter(Z)
        self.defect=self.E.shape[1]
        self.base=N-2*n-self.defect

    def depth(self,i,x):
        return np.vstack([x[:i],np.zeros((1,x.shape[1]),dtype='int64'),x[i:][::-1]])

    def scatter(self,z,f=None):
        n=self.n;K=n-1
        x=np.zeros((self.N,z.shape[1]),dtype='int64')
        j=K
        for i,h in enumerate(self.s):
            w=z[:K] if f is None else (z[:K]^f[:,i])
            v=self.inv[i]@w%2
            if h:
                # The inserted free row columns are full eigenpath pairs in sum coordinates.
                U=self.free[i]
                v^=U@z[j:j+h]%2
            x[self.rows[i]]=self.back[i]@v%2
            j+=h
        return x

    def repair(self,y):
        n=self.n;K=n-1
        assert not np.any(y.sum(axis=1)%2)
        f=y[:-1].copy()
        f[:,1:]^=np.cumsum(np.cumsum(y[1:,:K],axis=1),axis=1)%2
        b=y[0]^f[0]
        check=[]
        for i in range(n):
            check.append(self.range[i]@f[:,i]%2)
            b^=self.depth(i,self.inv[i]@f[:,i]%2)
        rhs=np.vstack(check+[b[:-1]])
        return self.scatter(self.J@rhs%2,f),self.tests@rhs%2

    def trace(self,x):
        y=[]
        for j in range(self.n+2):
            y.append(self.Y@x%self.mod)
            x=self.C@x%self.mod
        return np.array(y)

    def start(self):
        x=np.zeros((self.N,2*self.n),dtype='int64')
        x[self.diag]=np.eye(2*self.n,dtype='int64')
        # Lift diagonal inputs to constant rows in residue.
        for i,row in enumerate(self.rows):
            x[row[:i],i]=1
            x[row[i:],self.n+i]=1
        return np.hstack([x,self.E])

    def run(self,retain=False):
        x=self.start()
        B=np.zeros((x.shape[1]-1,0),dtype='int64')
        U=np.zeros((self.N,0),dtype='int64')
        powers=[]
        hist=[];witness=[]
        for j in range(self.mod.bit_length()-1):
            if x.shape[1]==1:break
            y=self.trace(x)
            assert not np.any(y%2**j)
            y=(y>>j)&1
            r,tail=self.repair(y[2:])
            if j==0:assert not tail.any() and not r.any()
            x=(x+(r<<j))%self.mod
            # Binary reading of the repair input, before its two time shifts.
            z=self.Y@r%2
            dz=self.Y@(self.C@r%2)%2
            low=np.vstack([y[0]^z,(y[1]^dz)[:-1]])
            V=np.vstack([low,tail])
            if len(powers):
                J,_,L=decompose(B)
                w=J@V%2
                scale=2**(j-np.array(powers))
                x=(x+(U*scale)@w)%self.mod
                V^=B@w%2
            J,K,_=decompose(V)
            cols=np.flatnonzero(J.any(axis=1))
            hist.append(len(cols))
            if retain and len(cols):witness.append((j,x[:,cols].copy()))
            U=np.hstack([U,x[:,cols]])
            B=np.hstack([B,V[:,cols]])
            powers.extend([j]*len(cols))
            x=x@K%self.mod
        assert x.shape[1]==1 and B.shape[1]+self.base==self.N-1
        assert np.any(x%2)
        return dict(n=self.n,path_system=self.width,binary_fast_loss=self.defect,
                    unit_path_pivots=self.base,additional_pivots_by_valuation=hist),witness

def verify():
    from wedge import smith
    data=[]
    for n in [3,4,5,6,7,8,9,10,11,12,13,15,16,21,24,25,27,32,35,39,45,49,63,64,81,105]:
        g=Grid(n,22)
        rec,_=g.run()
        if n<=13:
            full=g.trace(np.eye(g.N,dtype='int64')).reshape(-1,g.N)
            vals=smith(full,g.mod)
            counts=rec['additional_pivots_by_valuation'].copy()
            counts[0]+=g.base
            assert [vals.count(j) for j in range(max(vals)+1)]==counts
        if n>=9 or n%2==0:data.append(rec)
        print(n,g.width,g.defect,len(rec['additional_pivots_by_valuation'])-1,flush=True)
    (here/'carry.json').write_text(json.dumps(data,indent=1)+'\n')


if __name__=='__main__':verify()
