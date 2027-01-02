"""Independent validation from small shifted v6 stacks modulo sixteen."""
from wedge import H, np, here, json, csr_matrix
from impulse import wanted

def rank(A):
    # Binary rank by ordinary elimination.
    r=0
    for i in range(A.shape[1]):
        rows=np.flatnonzero(A[r:,i]%2)
        if len(rows):
            j=r+rows[0]
            A[[r,j]]=A[[j,r]]
            A[r+1:]^=(A[r+1:,i:i+1]%2)*A[r]
            r+=1
    return r

def check(rec):
    n=rec["n"]
    h=H.Cone3D(n)
    idx={u:j for j,u in enumerate(h.sites)}
    C=np.zeros((len(idx),len(idx)),dtype="int64")
    Y=np.zeros((n,len(idx)),dtype="int64")
    for (u,v),link in h.links.items():
        for x,y in ((u,v),(v,u)):
            z=link/h.vol[x]
            rate=z.numerator*pow(z.denominator,-1,16)%16
            C[idx[x],idx[y]]+=rate
            C[idx[x],idx[x]]-=rate
    for x,i in idx.items():
        for j in x[1:]:Y[j,i]+=int(4*n*h.vol[x])
    C=csr_matrix(C)
    Y=Y//2
    P=np.eye(len(idx),dtype="int64")[:,[i for x,i in idx.items() if x[1]!=x[2]]]
    for _ in range(4):P=C@P%16
    rows=[]
    for _ in range(n):
        rows.append((Y[:-1]@P%16).astype("uint8"))
        P=C@P%16
    A=np.vstack(rows)
    w=np.zeros((len(A),1),dtype="uint8")
    w[:n-1,0]=8*wanted(n)[:-1]
    A=np.hstack([A,w])
    # Reduce all ordinary fast pivots through valuation two. Carry the
    # separate 8w column along without choosing it as a pivot.
    for e in range(3):
        r=0
        for i in range(A.shape[1]-1):
            u=np.flatnonzero(A[r:,i]%2)
            if not len(u):continue
            j=r+u[0];A[[r,j]]=A[[j,r]]
            A[r]=A[r]*pow(int(A[r,i]),-1,16)
            A[r+1:]-=A[r+1:,i:i+1]*A[r]
            r+=1
        if e==1:assert not r
        A=(A[r:]%16)//2
    assert A.shape[0]==rec['eta']
    if rec['eta']:
        S=np.array(rec['matrix'],dtype='uint8')
        assert rank(A[:,:-1].copy())==rank(S[:,:-1].copy())
        assert rank(A.copy())==rec['first_rank']
    print(n,'direct fast and augmented ranks passed',flush=True)

if __name__=="__main__":
    for d in json.loads((here/'residual.json').read_text()):
        if d['n']<=39:check(d)
