"""Enumerate masks visible to d simultaneous calibrated fusions and independently
enumerate singular spaces of the associated quadratic. No external libraries."""
from itertools import combinations
from collections import Counter
from populations import restriction, coords, parity, span

def check(k):
    m=len(coords(k))
    all_masks=set(range(1<<m))
    columns=range(1<<k)
    one={p:{restriction(p,q,k) for q in columns} for p in columns}
    min_reads={0:0}
    front={0}
    single=set.union(*one.values())
    for d in range(1,k+1):
        front={x^y for x in front for y in single}-min_reads.keys()
        for z in front:min_reads[z]=d
        if not front:break
    assert len(min_reads)==len(all_masks)
    # Build all subspaces once via independent generating lists.
    seen={frozenset([0]):[]}
    for p in columns:
        for A,basis in list(seen.items()):
            if p in A:continue
            C=A|{x^p for x in A}
            if C not in seen:seen[C]=basis+[p]
    # A mask vanishes on vv^T for every v in L iff it kills the span
    # of b_i b_i^T and b_i b_j^T + b_j b_i^T from a basis of L.
    rank1=[sum(((v>>a)&(v>>b)&1)<<i for i,(a,b) in enumerate(coords(k))) for v in columns]
    def orthogonal(conditions):
        basis=[1<<i for i in range(m)]
        for v in conditions:
            pivot=next((u for u in basis if parity(u&v)),0)
            if pivot:
                basis.remove(pivot)
                basis=[u^pivot if parity(u&v) else u for u in basis]
        return span(basis)
    largest={}
    for L,b in sorted(seen.items(),key=lambda x:-len(x[0])):
        constraints=[rank1[v] for v in b]+[rank1[v^w] for v,w in combinations(b,2)]
        sol=orthogonal(constraints)
        assert len(sol)==1<<(m-len(b)*(len(b)+1)//2)
        for z in sol:
            if z not in largest:
                largest[z]=len(b)
                assert all(parity(rank1[v]&z)==0 for v in L)
    assert all(k-largest[z]==min_reads[z] for z in all_masks)
    r=k//2+1
    assert max(min_reads.values())==r
    # The explicit worst cases of Report 04.
    pairs=(k-1)//2
    terms=[(2*i,2*i+1) for i in range(pairs)]+[(k-1,k-1)]
    if k%2==0:terms+=[(k-2,k-2),(k-2,k-1)]
    z=sum(1<<coords(k).index(t) for t in terms)
    assert min_reads[z]==r
    print('k',k,'spaces',len(seen),'masks by least number of reads',sorted(Counter(min_reads.values()).items()),'sharp mask',z)
for k in range(1,6):check(k)
