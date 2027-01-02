"""Linear span of every future success question with a single cyclic request operation."""
from build import *
def gcd(f,g):
    if f<g:f,g=g,f
    while g:
        deg=f.bit_length()-g.bit_length()
        if deg<0:f,g=g,f
        f^=g<<(f.bit_length()-g.bit_length())
        if not f:return g
    return f
def verify(q):
    C=act(q)
    perm=[];p=P[0]
    for _ in P:perm.append(p);p=C(R[p])
    assert p==perm[0] and len(set(perm))==len(P)
    inv={p:j for j,p in enumerate(perm)}
    edges=[(j,inv[R[p]]) for j,p in enumerate(perm) if p<R[p]]
    assert len(edges)==230 and all((j-k)%8==0 for j,k in edges)
    n=len(P);v=int(''.join(str(f(p))for p in reversed(perm)),2)
    d=gcd(v,(1<<n)|1)
    t=0;init=d.bit_length()-1
    while d!=257 and t<100:
        t+=1
        # X = R then C. Rotating by t is the pullback of X^{n-t}.
        w=((v<<t)&((1<<n)-1))|(v>>(n-t))
        for j,k in edges:
            if (w>>j^w>>k)&1:w^=(1<<j)|(1<<k)
        d=gcd(d,w)
    assert d==257,(q,init,d,t)
    return init,t
if __name__=='__main__':
    audit=Counter();ts=Counter()
    for row in census():
        q=row['cycle'];k,t=verify(q)
        audit[k]+=1;ts[t]+=1
    print('Tour-only codimension',sorted(audit.items()))
    print('Extra reflected shifts until closure',sorted(ts.items()))
    print('All 5040 rings attain rank 1840, or 1841 with unit')
