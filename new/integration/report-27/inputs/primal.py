"""Two independent reconstructions using FLINT. Run in this directory."""
from pathlib import Path
from flint import fmpq as Q, fmpq_mat as Mat, arb, ctx
import json
from itertools import product
from math import comb
ctx.prec=240
def build(n,m,f):
    return Mat(n,m,[f(i,j) for i in range(n) for j in range(m)])
def eye(n):
    return build(n,n,lambda i,j:int(i==j))
def tensor(a,b):
    m,n=b.nrows(),b.ncols()
    return build(a.nrows()*m,a.ncols()*n,lambda i,j:a[i//m,j//n]*b[i%m,j%n])
def tr(a):
    return sum(a[i,i] for i in range(a.nrows()))
def red(a):
    return build(4,4,lambda i,j:sum(a[i+t,j+t] for t in range(0,16,4)))
def upper(it):
    a=Mat(8,8)
    for i in range(8):
        for j in range(i,8):
            a[i,j]=a[j,i]=next(it)
    return a
X=Mat([[0,1],[1,0]])
b=Mat([[5,1],[1,5]])/10
d=Mat([[2,0],[0,-2]])/5
B=tensor(b,b)
S=build(4,4,lambda i,j:int([0,2,1,3][i]==j))
J=tensor(eye(2),Mat([[0,1],[-1,0]]))
T=tensor(J,S)
def target(i,a=1,c=1):
    return tensor(b+a*d,b) if i==0 else tensor(b,b+c*d)
def sign(a,c):
    return tensor(Mat([[1,0,0,0],[0,1,0,0],[0,0,c,0],[0,0,0,a]]),
                  tensor(X if a<0 else eye(2),X if c<0 else eye(2)))
def lift(v,y,i):
    # Ten symmetric unknowns, not the old 16-by-16 inversion.
    rhs=target(i)/2-red(v*y*v.transpose())
    ix=[(a,c) for a in range(4) for c in range(a,4)]
    def small(values):
        r=Mat(4,4)
        for (a,c),x in zip(ix,values):
            r[a,c]=r[c,a]=x
        return r
    def col(h):
        return Mat([[h[a,c]] for a,c in ix])
    cols=[col(red(v*tensor(eye(2),small(e))*v.transpose())) for e in eye(10).tolist()]
    L=Mat([u.entries() for u in cols]).transpose()
    R=small(L.solve(col(rhs)).entries())
    h=v*(y+tensor(eye(2),R))*v.transpose()
    assert 2*red(h)==target(i)
    return h
def read(path,den):
    return iter(Q(int(s),den) for s in Path(path).read_text().split())
def old():
    it=read('../capacity/compact.txt',10**10)
    v,w=(Mat(16,8,[next(it) for _ in range(128)]) for _ in range(2))
    w=w-v*(v.transpose()*v).solve(v.transpose()*w)
    h,g=lift(v,upper(it),0),lift(w,upper(it),1)
    assert not list(it)
    return h,g
def new():
    it=read('certificates/frame16.txt',10**14)
    a,y=upper(it),upper(it)
    assert not list(it)
    L=build(16,8,lambda i,j:int(i==j+4*(j//4)))
    v=L+T*L*a
    assert T*T==-eye(16) and v.transpose()*T*v==Mat(8,8)
    h=lift(v,y,0)
    return h,T*h*T.transpose()
def roots(m,bits=68):
    # Exact shifts of the characteristic polynomial. All roots are real.
    assert m==m.transpose()
    p=m.charpoly().numer()
    d=p.degree()
    coeff=[int(p[i]) for i in range(d+1)]
    def above(x,n):
        v=[c<<(n*(d-i)) for i,c in enumerate(coeff)]
        for i in range(d):
            for j in range(d-1,i-1,-1):
                v[j]+=x*v[j+1]
        signs=[c>0 for c in v if c]
        return sum(a!=b for a,b in zip(signs,signs[1:]))
    def bisect(x,n,a,c):
        if a==c:return []
        if n==bits:return [(x,x+1)]*(a-c)
        k=above(2*x+1,n+1)
        assert a>=k>=c
        return bisect(2*x,n+1,a,k)+bisect(2*x+1,n+1,k,c)
    assert above(0,0)==d and above(1,0)==0
    return bisect(0,0,d,0)
def entropy(intervals,bits=68):
    total=arb(0)
    for l,r in intervals:
        assert l>0
        x=arb(Q(l,2**bits)).union(arb(Q(r,2**bits)))
        total-=x*x.log()/arb(2).log()
    return total
def certificate(h,g,exchange):
    assert h*g==Mat(16,16) and tr(h)==tr(g)==Q(1,2)
    m=h+g
    avg=Mat(16,16)
    for a,c in product((1,-1),repeat=2):
        u=sign(a,c)
        assert u*u==eye(16) and T*u==sign(c,a)*T
        for i,t in enumerate([h,g]):
            assert 2*red(u*t*u)==target(i,a,c)
        avg+=u*m*u/4
    if exchange:assert T*m==m*T and T*avg==avg*T
    spec=[roots(y) for y in (m,avg)]
    cost=1+entropy(spec[1])-entropy(spec[0])
    assert cost>arb('1.270586289361') and cost<arb('1.270586289362')
    print('dimension',16 if exchange else 32,'cost',cost,flush=True)
    return dict(bits=68,spectra=[[[str(i),str(j)] for i,j in l] for l in spec],cost=str(cost))
if __name__=='__main__':
    if not __debug__:raise RuntimeError('assertions required')
    out=[certificate(*old(),False),certificate(*new(),True)]
    Path('certificates/spectra.json').write_text(json.dumps(out,indent=1)+'\n')
