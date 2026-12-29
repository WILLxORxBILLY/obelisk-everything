"""Exact alternating-form response checks. Integer arithmetic, standard library."""
import sys
from itertools import combinations,product
from math import prod
if not __debug__:
    raise RuntimeError("Run with assertions.")
print("Python",sys.version.split()[0])

def field(n):
    # Irreducible binary polynomials. Check inverses and trace directly.
    poly={1:3,3:11,5:37,7:131}[n]
    L=1<<n
    def mul(a,b):
        v=0
        while b:
            if b&1:v^=a
            a<<=1
            if a&L:a^=poly
            b>>=1
        return v
    def frob(x,i):
        for _ in range(i):x=mul(x,x)
        return x
    def trace(x):
        y=0
        for _ in range(n):
            y^=x
            x=mul(x,x)
        return y
    for a in range(L):
        assert frob(a,n)==a and trace(a) in (0,1)
        if a:assert {mul(a,x) for x in range(L)}==set(range(L))
    return mul,frob,trace

def family(t,j):
    even=int(t%2==0)
    n=t-even
    L=1<<n
    mul,frob,tr=field(n)
    def basic(i,c,x,y):
        if x==L or y==L:return 0
        return tr(mul(c,mul(x,frob(y,i))^mul(y,frob(x,i))))
    def extra(a,x,y):
        if y==L:return tr(mul(a,x))
        return tr(mul(mul(a,a),mul(x,y)))^(tr(mul(a,x))&tr(mul(a,y)))
    pairs=list(combinations([1<<i for i in range(t)],2))
    def pack(fn):
        return sum(fn(x,y)<<bit for bit,(x,y) in enumerate(pairs))
    S=[pack(lambda x,y: extra(a,x,y)) for a in range(L)] if even else [0]
    for i in range(1,j+1-even):
        row=[pack(lambda x,y: basic(i,c,x,y)) for c in range(L)]
        S=[x^y for x in S for y in row]
    assert len(S)==len(set(S))==1<<(j*n)
    return S

def rank(t,a):
    rows=[0]*t
    for k,(i,j) in enumerate(combinations(range(t),2)):
        if a>>k&1:
            rows[i]|=1<<j
            rows[j]|=1<<i
    piv=[0]*t
    for x in rows:
        while x:
            i=x.bit_length()-1
            if not piv[i]:
                piv[i]=x
                break
            x^=piv[i]
    return sum(x!=0 for x in piv)

def spectrum(N,S):
    out=[0]*N
    for i in S:out[i]+=1
    d=1
    while d<N:
        for a in range(0,N,2*d):
            for b in range(a,a+d):
                out[b],out[b+d]=out[b]+out[b+d],out[b]-out[b+d]
        d*=2
    return out

for t in range(2,8):
    m=t//2
    N=1<<(t*(t-1)//2)
    ranks=bytes(rank(t,x) for x in range(N))
    assert all(r%2==0 for r in ranks)
    counts=[ranks.count(2*i) for i in range(m+1)]
    print('dimension',t,'rank counts',counts)
    for j in range(1,m+1):
        size=1<<((t-(t%2==0))*j)
        def value(r):
            return prod((1<<(t-r))-(1<<(t%2+2*i)) for i in range(j))
        # Exact polynomial bound by uniform reference, using all ranks.
        assert all(value(r)>=0 for r in range(0,t+1,2))
        assert size*sum(c*value(2*i) for i,c in enumerate(counts))==N*value(0)
        if j==m:
            assert size==N
            print('  j',j,'uniform law on all',N,'verified bound')
            continue
        S=family(t,j)
        F=spectrum(N,S)
        assert F[0]==size and all(not F[a] for a in range(1,N) if ranks[a]<=2*j)
        first=min(ranks[a] for a in range(1,N) if F[a])
        assert first==2*j+2
        # Differences are translations of one linear subspace in odd dimension.
        if t%2:
            assert all(t-ranks[x]<=2*j-1 for x in S if x)
        else:
            assert all(t-ranks[x^y]<=2*j-2 for x,y in combinations(S,2))
        print('  j',j,'support',size,'first detectable Fourier rank',first,'verified bound')

# In dimension eight test the whole difference family without a 2^28 array.
for j in [1,2]:
    S=family(8,j)
    block=128**(j-1)
    differences={x^y for x in S[::block] for y in S}
    assert all(rank(8,x)>=8-2*j+2 for x in differences if x)
    print('dimension 8 j',j,'support',len(S),'nonzero differences',len(differences)-1)
