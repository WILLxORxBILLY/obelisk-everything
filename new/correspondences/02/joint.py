"""Check Theorem J by finite elimination and direct enumeration of patch handles."""
from itertools import product,combinations
from math import comb
def basis(rows):
    piv={}
    for x in rows:
        while x:
            k=x.bit_length()
            if k not in piv:
                piv[k]=x
                break
            x^=piv[k]
    return tuple(piv.values())
def spaces(n):
    current={frozenset([0])}
    for j in range(n+1):
        yield j,current
        current={s.union(x^y for y in s) for s in current for x in range(1,1<<n) if x not in s}
for n,low in [(4,3),(6,9)]:
    patches=[]
    for w in [1,2,4,7]:
        u=(w if n==6 else w&1)<<3
        B={0,w,u,w^u}
        patches.append(B)
        def wedge(x,y):
            a,b=x;c,d=y
            return ((a&1)*(c>>1)^(c&1)*(a>>1))<<(2*n) | ((a&1)*d^(c&1)*b) | (((a>>1)*d^(c>>1)*b)<<n)
        def t(q):return q|((q if n==6 else q&1)<<(n+3))
        assert {q for q in range(8) if q in B and (t(q)>>n) in B}=={0,w}
        pairs=list(product(range(4),B))
        steps={wedge(x,y) for x,y in product(pairs,repeat=2)}
        assert t(w) in {x^y for x in steps for y in steps}
        assert (t(w) in steps)==(not u)
    terms=[sum(1<<i for i in S) for k in (1,2,3) for S in combinations(range(n),k)]
    def diag(x):return sum(int(x&t==t)<<j for j,t in enumerate(terms))
    rows=basis(diag(x) for B in patches for x in B)
    def flux(u):
        for i,j in combinations(range(n),2):
            x,y=1<<i,1<<j
            yield diag(u)^diag(x)^diag(y)^diag(u^x)^diag(u^y)^diag(x^y)^diag(u^x^y)
    ans=[];count=0
    for d,collection in spaces(n):
        dims={len(terms)-len(basis([*rows,*(z for x in basis(U) for z in flux(x))])) for U in collection}
        assert dims=={low+comb(n-d,3)}
        ans.append(2*d+min(dims))
        count+=len(collection)
    assert count=={4:67,6:2825}[n]
    costs=[2*(len(B).bit_length()-1)+1 for B in patches]
    verdict=min(ans)+sum(costs)
    promised=sum(costs)-max(costs)
    assert (verdict,promised)=={4:(22,11),6:(36,15)}[n]
    print('joint n',n,'flux spaces',count,'panel costs',ans,'replicas',costs,'decision',verdict,'promised',promised)
