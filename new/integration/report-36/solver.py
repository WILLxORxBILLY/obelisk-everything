import time,sys,os
from local import *
import scipy.linalg as la
def groups(q,r,w):
    return [local(d,i<2,w)for i,d in enumerate((16,16,r,q))]
def raw(F,y,pr=0):
    # tensor product transform. swap end axes 0,1 to output positions automatically
    for f in F:
        m=np.concatenate([v.reshape(len(v)**2,-1)for v in f.values()]).astype(float)
        y=(y.reshape(len(m),-1).T@m.T).reshape(y.shape[1:]+(len(m),))
        if pr:y%=pr
        y=np.ascontiguousarray(y)
    return y.reshape(105,105,24,24)
def atoms(F):
    spans=[]
    for f in F:
        s=0;b={}
        for k,v in f.items():
            b[k]=slice(s,s+len(v)**2)
            s+=len(v)**2
        spans.append(b)
    for keys in product(*F):
        if list(F[0]).index(keys[0])>list(F[1]).index(keys[1]):continue
        L=[len(f[k])for f,k in zip(F,keys)]
        k=np.prod(L)
        ix=tuple(d[v]for d,v in zip(spans,keys))
        yield ''.join(keys),ix,L,k
def block(A,b):
    name,ix,L,k=b
    return A[ix].reshape([j for l in L for j in (l,l)]).transpose((0,2,4,6,1,3,5,7)).reshape(k,k)
def pivots(q,r,w,B):
    rng=np.random.default_rng(43)
    a=time.time()
    F=groups(q,r,w)
    pr=1000003
    z=((B.astype(np.int64)%pr)@rng.integers(0,pr,B.shape[1])%pr).astype(float)
    y=raw(F,z[labels],pr)
    print('raw',w,time.time()-a)
    h={}
    for b in atoms(F):
        k=b[0];L=block(y,b)
        assert np.array_equal(L,L.T)
        i=0;ix=[];D=L.astype(np.int64)
        for j in range(len(D)):
            nz=np.flatnonzero(D[i:,j])
            if not len(nz):continue
            hrow=i+nz[0];D[[i,hrow]]=D[[hrow,i]]
            c=pow(int(D[i,j]),-1,pr)
            D[i,j:]=(D[i,j:]*c)%pr
            jj=np.flatnonzero(D[i+1:,j])+i+1
            D[jj,j:]=(D[jj,j:]-D[jj,j,None]*D[i,j:])%pr
            i+=1;ix.append(j)
        if ix:h[k]=np.array(ix)
    print('sum',w,len(h),sum(len(x)**2 for x in h.values()),max(len(x) for x in h.values()),'time',time.time()-a)
    return h
if __name__=='__main__':
    q,r=map(int,sys.argv[1:3])
    B=basis(equations(q,r,q*r==256,q==r))
    T=B/np.linalg.norm(B,axis=0)
    for w in range(3):
        H=pivots(q,r,w,T)
        print(sorted([(len(v),k)for k,v in H.items()],reverse=True)[:10])
