"""Recover and audit a complete parametrization of the homogeneous rows."""
from five import *
from scipy import sparse
from fractions import Fraction
from math import lcm,isqrt
import time,os,sys
def rec(a,p):
    b,c=0,1;g=p
    while a>isqrt(p//2):
        t=g//a
        g,a=a,g-a*t
        b,c=c,b-c*t
    return Fraction(a,c)
def build(s,sq,d):
    p=1000000007;q=p+2
    a,b=[np.fromfile(f'{d}/n5{t}{sq}',dtype=np.int32).reshape(-1,3)for t in ('kernel','alt')]
    assert np.array_equal(a[:,:2],b[:,:2])
    z,id=np.unique(((a[:,2].astype(np.int64)-b[:,2])*((q+1)//2)%q)*p+a[:,2],return_inverse=True)
    r=[rec(int(x),p*q)for x in z]
    num=np.array([x.numerator for x in r])[id]
    den=np.array([x.denominator for x in r])[id]
    i,j=a[:,0],a[:,1]
    m=int(j.max()+1)
    L=np.ones(m,dtype=np.int64)
    np.lcm.at(L,j,den)
    v=L[j]//den*num
    assert np.array_equal(L[j]//den*den,L[j])
    B=sparse.csr_matrix((v,(i,j)),(s.size,m))
    print('matrix',sq,B.shape,B.nnz,'max',abs(v).max(),L.max())
    assert (np.diff(B.indptr)>0).all() and abs(v).max()<10**14
    for A in s.rows(sq):
        for j0 in range(0,len(A),20000):
            H=A[j0:j0+20000]
            Y=sparse.coo_matrix((H[:,1::2].ravel().astype(np.int64),(np.repeat(np.arange(len(H)),5),H[:,::2].ravel())),(len(H),s.size)).tocsr()
            Y.eliminate_zeros()
            assert not (Y@B).nnz
    a=np.flatnonzero(np.diff(B.indptr)==1)
    ix,u=np.unique(B.indices[B.indptr[a]],return_index=True)
    assert len(ix)==m
    print('checked',sq,m)
    np.save(f'{d}/free{sq}',a[u]);sparse.save_npz(f'{d}/B{sq}',B)
    return B
def low(s,sq,d):
    import json
    r=Register(4)
    from four import reps,labels,N
    a,b,e=r.reps.T
    addr=labels[a,b,e,0]
    assert len(set(addr))==N==r.size
    places=s.lift(r)
    B=sparse.load_npz(f'{d}/B{sq}.npz')
    t=1+B[places].indices.max()
    assert t==(300 if sq else 502)
    uni=places[addr==3472]
    assert uni[0]==s.unit
    order=places[addr.argsort()]
    np.save(f'{d}/place',order)
    # For each saved fourth-order table, compute exact boundary values on homogeneous coordinates.
    for tag in (['32-8'] if sq else ['26-20','28-24']):
        z=json.load(open('inputs/baseline/'+tag+'.json'))
        U=B[order,:t]
        j=np.flatnonzero(np.diff(U.indptr)==1)
        ix,v=np.unique(U.indices[U.indptr[j]],return_index=True)
        assert len(ix)==t
        x=[Fraction(z[h],int(U.data[U.indptr[h]]))for h in j[v]]
        assert all(sum(x[k]*int(f) for k,f in zip(U[i].indices,U[i].data))==y for i,y in enumerate(z))
        D=lcm(*(f.denominator for f in x))
        raw=[int(f*D)for f in x]
        json.dump(raw,open(f'{d}/fix{tag}.json','w'))
        print('exact restriction',tag,t,D)
if __name__=='__main__':
    s=Register(5);d=os.environ['M']
    for mode in map(int,sys.argv[1:]):
        if mode>=0:build(s,mode,d)
        low(s,abs(mode),d)
