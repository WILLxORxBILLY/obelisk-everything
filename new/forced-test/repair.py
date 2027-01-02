"""Binary receipt rank, destructive completion, and fixed-row positive certificates."""
from tracecheck import *

def invert(F):
    n=len(F)
    rows=[x|(1<<(n+i)) for i,x in enumerate(F)]
    for i in range(n):
        j=next(j for j in range(i,n) if bit(rows[j],i))
        rows[i],rows[j]=rows[j],rows[i]
        for j in range(n):
            if j!=i and bit(rows[j],i):rows[j]^=rows[i]
    assert all(x%(1<<n)==1<<i for i,x in enumerate(rows))
    return [x>>n for x in rows]
def replay_bits(n,L,q):
    F=units(n);W=[]
    for k,(i,j) in enumerate(L):
        W.append(wedge(n,F[i],F[j]))
        if bit(q,k):F=update(F,i,j)
    return F,W
def decode(n,L,q):
    _,W=replay_bits(n,L,q)
    D={}
    for k,w in enumerate(W):
        x=(w<<1)|bit(q,k)
        extend(D,x)
    assert 0 not in D and len(D)==len(pairs(n))
    y=0
    for j in sorted(D):
        if ((D[j]>>1)&y).bit_count()%2!=bit(D[j],0):y|=1<<(j-1)
    return matrix(n,y)
def orient(n,F,W):
    # W holds current coefficient rows of the previous receipts, expressed in the original frame.
    # Re-express them in the basis of current named pair tests, taking high pivots first.
    invF=invert(F)
    T=[wedge(n,invF[i],invF[j])for i,j in pairs(n)]
    D={}
    for x in W:extend(D,vec(T,x))
    return [p for k,p in enumerate(pairs(n)) if k not in D]
def read(A,L,F):
    trace=0;rows=[];n=len(A)
    for t,(i,j) in enumerate(L):
        rows.append(wedge(n,F[i],F[j]))
        if B(A,F[i],F[j]):trace|=1<<t;F=update(F,i,j)
    return trace,F,rows
def receipt(G,L):
    n=len(G);q=read(G,L,units(n))[0]
    F,W=replay_bits(n,L,q)
    nexts=orient(n,F,W)
    bits,J,T=read(G,nexts[::-1],F)
    assert rank(W+T)==len(pairs(n))==rank(W)+len(nexts)
    assert decode(n,list(L)+nexts[::-1],q|(bits<<len(L)))==G
    return nexts[::-1],bits
def exhaustive():
    for n in [3,4]:
        # Try every once-per-unordered-pair order and direction on the putative all-positive path.
        R=Counter();failed=None
        def go(F,P,D,W,L):
            nonlocal failed
            if not P:
                r=rank(W);legal=rank([2*x+1 for x in W])==r
                R[r,legal]+=1
                if r<len(W) and legal and not failed:
                    C=[x for x in range(1<<len(W))if all((x&w).bit_count()&1 for w in W)]
                    assert len(C)==2**(len(W)-r)
                    failed=(L,C)
                return
            for i,j in sorted(P):
                a=wedge(n,F[i],F[j])
                for u,v in [(i,j),(j,i)]:
                    go(update(F,u,v),P-{(i,j)},D,W+[a],L+[(u,v)])
        go(units(n),set(pairs(n)),{},[],[])
        print('Single sweep positive branch',n,sorted(R.items()),'collision',failed)
        if n==4:assert failed
    # Every possible four-label graph, every length-two ordered prefix, all completions.
    T=[matrix(4,k)for k in range(64)]
    count=0
    for W in product(directed(4),repeat=2):
        groups={}
        for G in T:
            q=read(G,W,units(4))[0]
            L,bits=receipt(G,W)
            k,R,seen=groups.setdefault(q,(len(L),L,set()))
            assert L==R and bits not in seen
            seen.add(bits);count+=1
        assert all(len(v)==1<<k for k,_,v in groups.values())
    print(count,'destructive completions verified')
def block(n):
    # The four-dimensional all-positive gadget of 8b5b4bdb, on adjacent symplectic pairs.
    L=[]
    for i in range(0,n-2,4):
        L.extend((x<<i,y<<i) for x,y in [(2,3),(6,7),(9,11),(11,12)])
        L.extend((x<<i,(y<<i)^(1<<k))for x,y in [(2,3),(3,2),(6,7),(9,11)]for k in range(i+4,n))
    return L
def certificate(n):
    A=tuple(1<<(i^1)for i in range(n));X=(1,2)+tuple(2^k for k in units(n)[2:])
    G=gram(A,X);assert G[0]==(1<<n)-2 and rank(G)==n
    star=[(1,k)for k in units(n)[1:]]
    extra=[(2,1^k)for k in units(n)[2:]]
    def encode(m):return (m<<2)^((m.bit_count()%2)<<1)
    extra+=[(encode(u),encode(v))for u,v in block(n-2)]
    W=[wedge(n,x,y)for x,y in star+extra]
    assert all(B(G,x,y)for x,y in star+extra)
    assert len(W)==rank(W)==n*(n-2)//2+1
    # Restrict the full system to the homogeneous kernel using high pivots.
    D={}
    for r in W:extend(D,r)
    H=[]
    for i in range(len(pairs(n))):
        if i in D:continue
        x=1<<i
        for j in sorted(D):
            if (D[j]&x).bit_count()&1:x^=1<<j
        assert all((r&x).bit_count()%2==0 for r in W)
        H.append(x)
    assert sum(rank(matrix(n,code(G)^vec(H,m)))==n for m in range(1<<len(H)))==1
    print('Fixed row certificate',n,'star',n-1,'extra',len(extra),'residual checks',1<<len(H))
    return dict(n=n,table=G,star=star,extra=extra)
if __name__=='__main__':
    exhaustive()
    L=eu();A=gram(E,I);C=gram(E,U)
    W,a=receipt(A,L);V,b=receipt(C,L)
    assert W==V and a!=b and len(W)==19
    print('E/U completion',W,a,b)
    result=dict(repair=W,answers=[a,b],certificates=[certificate(n)for n in (4,6,8,10,12)])
    Path('evidence/repair.json').write_text(json.dumps(result,sort_keys=True,separators=(',',':'))+'\n')
