"""17 lifted pointwise duals. Search uses floats, checking uses integers only."""
from bridge import write
from pathlib import Path
import numpy as np, json, sys
S = 10**9
file=Path("certificates/shared.json")
def space(n,kind,ell):
    x=np.arange(1<<n,dtype=np.int64)
    q=sum((x>>i)&(x>>(i+1))&1 for i in range(0,n,2))
    if n==6:q=q+x+(x>>1)
    q &= 1
    basis={6:dict(X=[1,2,4],Y=[4,8,1],L=[1]),
           8:dict(X=[3,13,16],Y=[1,2,12])}[n][kind]
    z=np.arange(1<<len(basis))
    members=np.bitwise_xor.reduce([i*((z>>j)&1) for j,i in enumerate(basis)])
    assert len(set(members))==len(z)
    assert q[members].sum()==dict(X=6,Y=4,L=1)[kind]
    assert not any(u and v and u!=v and q[u]+q[v]+q[u^v]==0 for u in members for v in members)
    F=1-2*np.array([int(i).bit_count()%2 for i in x])[x[:,None]&x]
    assert np.all(F[ell,members]==1)
    return F,q,x==0,np.isin(x,members),F[ell]
def cases():
    yield 8,"L","X",0
    yield 8,"L","Y",0
    yield 6,"Y","Y",0
    for j in ["X","Y"]:
        for ell in range(1,64):
            if not ell & dict(X=7,Y=13)[j]:yield 6,"X",j,ell
def mask(a,b):
    _,x,u,m,h=a
    _,y,v,n,g=b
    p=np.outer(u,v)
    ok=(p | (x[:,None]+y>0)) & (m[:,None]==n) & (h[:,None]==g)
    return p,ok,np.outer(1-2*x,1-2*y)
def pack(a):
    F,q,u,m,h=a
    tags=u+2*q+4*m+8*(h<0)
    for _ in range(5):
        y=F@np.eye(max(tags)+1,dtype=int)[tags]
        inv=np.unique(y,axis=0,return_inverse=True)[1].ravel()
        z=F@np.eye(max(inv)+1,dtype=int)[inv]
        tags=np.unique(np.c_[tags,z],axis=0,return_inverse=True)[1].ravel()
    A=np.eye(max(tags)+1,dtype=int)[tags]
    f,inv,count=np.unique(F@A,axis=0,return_inverse=True,return_counts=True)
    return A,f,inv.ravel(),count
def search(a,b,p,ok,t):
    from scipy.optimize import linprog
    A,f,i,c=pack(a)
    B,g,j,d=pack(b)
    def agg(x):return (A.T@x@B).ravel()
    choice=agg(ok)>0
    size=agg(np.ones_like(t))
    G=np.vstack([np.kron(f,g),agg(1+8*t),agg(1-8*t)])
    r=linprog(-size[choice],-G[:,choice],np.zeros(len(G)),A_eq=agg(p)[None,choice],b_eq=[1])
    assert r.success
    w=-r.ineqlin.marginals
    z=(w[:-2].reshape(len(f),len(g))/np.outer(c,d))[np.ix_(i,j)]
    return np.rint(np.r_[z.ravel(),w[-2:]]*S).astype(int).tolist()
def check(a,b,p,ok,t,v):
    assert all(type(i)==int and i>=0 for i in v) and 9*sum(v)<2**58
    W=np.array(v[:-2],dtype=np.int64).reshape(t.shape)
    row=a[0].T@W@b[0]+v[-2]*(1+8*t)+v[-1]*(1-8*t)
    unit=int(row[0,0])
    floor=int(-np.max(row[ok & ~p]))
    assert floor>0 and 5*unit<312*floor
    assert 9*(v[-2]+v[-1])<=floor
    # If every comparison were dropped the strict test would fail.
    assert np.any(ok & ~p)
    return dict(floor=floor,unit=unit,cells=int(ok.sum()),terms=sum(i>0 for i in v))
if __name__=='__main__':
    make='--search' in sys.argv
    bank=[] if make else json.loads(file.read_text())
    result=[]
    for idx,(n,i,j,l) in enumerate(cases()):
        a=space(6,i,8 if l else 0)
        b=space(n,j,l)
        args=(a,b,*mask(a,b))
        if make:bank.append(search(*args))
        info=check(*args,bank[idx])
        try:check(*args,[0]*len(bank[idx]))
        except AssertionError:pass
        else:raise AssertionError("zero passed")
        result.append(dict(n=n,left=i,right=j,ell=l,**info))
    if make:file.write_text(json.dumps(bank,separators=(',',':'))+'\n')
    assert len(bank)==len(result)==17
    print("shared restrictions",len(result),"pointwise inequalities",sum(x["cells"] for x in result),"strict cap 317/5")
    write("shared",result)
