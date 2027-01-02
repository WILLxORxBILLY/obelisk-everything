"""Independent local positivity proof by diagram multiplication and full-span check."""
from three import *
def multiply(p,q,d):
    # identify the lower three ends of p with upper three of q
    groups=list(range(9))
    for a,b in list(p)+[(i+3,j+3)for i,j in q]:
        left=groups[a];right=groups[b]
        groups=[left if t==right else t for t in groups]
    ext=groups[:3]+groups[6:]
    loops=len(set(groups)-set(ext))
    r=mp((i,j)for i,j in combinations(range(6),2)if ext[i]==ext[j])
    assert len(r)==3
    return r,d**loops
def fullrank(A):
    A=A.copy()%1009
    for j in range(len(A)):
        a=next(i for i in range(j,len(A))if A[i,j])
        A[[a,j]]=A[[j,a]]
        A[j]=A[j]*pow(int(A[j,j]),-1,1009)%1009
        A[j+1:]=(A[j+1:]-A[j+1:,j,None]*A[j])%1009
def verify_local(d,real,bar):
    b=O if real else U
    if bar:b=[flip(p,0)for p in b]
    tr=[b.index(rel(p,(3,4,5,0,1,2)))for p in b]
    table=np.zeros((len(b),)*3,dtype=np.int64)
    for i,p in enumerate(b):
        for j,q in enumerate(b):
            r,m=multiply(p,q,d)
            table[i,j,b.index(r)]=m
    f=mats(d,real,bar)
    k=len(f['c'])if 'c'in f else 0
    den=(d-1)*(d+k-1) if k else 1
    rows=[];names=[]
    G={'p':[[den*(6 if 's'in f else 2)]],'m':[[den*(6 if 's'in f else 2)]],
       's':[[6*den,0],[0,18*den]],'c':(d-1)*np.eye(k,dtype=int)+1}
    for x,T in f.items():
        assert np.array_equal(T[:,:,tr],T.swapaxes(0,1))
        for i,j in product(range(len(T)),repeat=2):
            rows.append(T[i,j]);names.append((x,i,j))
    H=np.stack(rows)
    assert H.shape==(len(b),len(b)) and abs(H).max()<=100000 and d<=64
    fullrank(H)
    # Bound on any intermediate magnitude is 15^2 * 64 * 10^10 < 2^63.
    tensor=np.einsum('ia,jb,abc->ijc',H,H,table)
    for i,(x,a,b0) in enumerate(names):
        for j,(y,c,e) in enumerate(names):
            want=G[x][b0][c]*f[x][a,e] if x==y else 0
            assert not (tensor[i,j]-want).any()
if __name__=='__main__':
    for b in (False,True):
        for d in (6,7,8,16):verify_local(d,True,b)
        for d in (8,12,14):verify_local(d,False,b)
    print('PASS · 14 local product tables, adjoints and spans verified')
