"""Unreduced integer verification. No search eigenvalues, tolerances or claimed face dimensions."""
from solver import *
import flint
import json
from pathlib import Path
def round_table(q,r,mode=''):
    args=() if mode=='R' else (q,r,q*r==256,q==r)
    B=basis(equations(*args))
    pivot=int(np.flatnonzero(B[unit])[0])
    B=B[:,[j for j in range(B.shape[1]) if j!=pivot]+[pivot]]
    v=np.load(os.environ['M']+'/v%d-%d%s.npy'%(q,r,mode))
    ints=np.array([int(round(x*10**20))for x in v],dtype=object)
    z=B@ints
    if z[unit]<0:z=-z
    assert z[unit]>0
    Path('certificates').mkdir(exist_ok=True)
    Path('certificates/%d-%d.json'%(q,r)).write_text(json.dumps(list(z))+'\n')
def exact(F,z):
    # certified integer tensor transform via small-prime residues
    bound=max(map(abs,z));cap=0
    for f in F:
        k=max(int(abs(v).sum(axis=2).max())for v in f.values())
        bound*=k;cap=max(cap,k)
    pr=2**31
    assert cap*pr<2**53
    t=1
    while t<=2*bound:
        pr=int(sy.prevprime(pr))
        y=raw(F,np.array([x%pr for x in z],dtype=float)[labels],pr).astype(np.int64)
        if t==1:
            h=y.astype(object)
        else:
            new=(y-(h%pr).astype(np.int64))%pr*pow(t,-1,pr)%pr
            h+=new.astype(object)*t
        t*=pr
    h[h>t//2]-=t
    return h
def cols(L,pr=1000003):
    i=0;ix=[];D=(L%pr).astype(np.int64)
    for j in range(len(D)):
        nz=np.flatnonzero(D[i:,j])
        if not len(nz):continue
        a=i+nz[0];D[[i,a]]=D[[a,i]]
        c=pow(int(D[i,j]),-1,pr)
        D[i,j:]=(D[i,j:]*c)%pr
        jj=np.flatnonzero(D[i+1:,j])+i+1
        D[jj,j:]=(D[jj,j:]-D[jj,j,None]*D[i,j:])%pr
        i+=1;ix.append(j)
    return ix
def psd(M):
    assert np.array_equal(M,M.T)
    ok=M.diagonal()>0
    assert not M[~ok].any()
    if not ok.any():return 0
    A=M[np.ix_(ok,ok)]
    # modular columns choose a candidate principal minor only
    j=cols(A)
    k=len(j)
    B=flint.fmpz_mat(A[np.ix_(j,j)].tolist())
    P,L,D,U=B.fflu()
    assert P.is_diagonal() and L.transpose()==U
    assert all(D[i,i]>0 for i in range(k))
    if len(A)>k:assert flint.fmpz_mat(A.tolist()).rank()==k
    return k
def audit(q,r,mode='',emit=False):
    z=json.loads(Path('certificates/%d-%d.json'%(q,r)).read_text())
    args=() if mode=='R' else (q,r,q*r==256,q==r)
    rows=equations(*args)
    assert len(z)==N and z[unit]>0 and all(type(x)==int for x in z)
    for row in rows:assert sum(v*z[k] for k,v in row)==0
    print('verified equations',len(rows),z[unit],max(map(abs,z)))
    table=[]
    a=time.time()
    for w in range(3):
        fs=groups(q,r,w);y=exact(fs,z);print('crt',w,time.time()-a)
        for i,b in enumerate(atoms(fs)):
            try:k=psd(block(y,b))
            except Exception:print('FAIL',w,b[0],b[-1]);raise
            table.append([str(w)+b[0],int(b[-1]),k])
        del y
        print('verified',w,len(table),time.time()-a)
    Path('data').mkdir(exist_ok=True)
    target=Path('data/blocks-%d-%d.json'%(q,r))
    expected=json.dumps(table,separators=(',',':'))+'\n'
    if emit:target.write_text(expected)
    assert target.read_text()==expected
if __name__=='__main__':
    args=(*map(int,sys.argv[1:3]),*sys.argv[3:])
    if os.getenv('ROUND'):round_table(*args)
    audit(*args)
