"""One partition recurrence for every parent cut. No circuit cache."""
from anonymous import *
from collections import defaultdict
def shared(T):
    n=10
    # Compute projection counts of the occupied keys once. Every mask is
    # projected from a single parent, with no change to the projected set.
    sizes={};projections={};ops=0
    top=(1<<n)-1
    for x in range(top,-1,-1):
        if x==top:here=set(T)
        else:
            parent=x|((top^x)&-(top^x))
            here={k&x for k in projections[parent]}
            ops+=len(projections[parent])
        projections[x]=here;sizes[x]=len(here)
    memo={};candidates=0
    for w in range(top+1):
        best=((1<<w.bit_count())-1-w.bit_count(),0)
        a=(w-1)&w
        while a:
            b=w^a
            if a<b:
                candidates+=1
                best=min(best,(sizes[w]+memo[a][0]+memo[b][0],a))
            a=(a-1)&w
        memo[w]=best
    assert candidates==(3**n-2*2**n+1)//2
    rows=[]
    for w in range(top+1):
        a=n-w.bit_count();N=1<<a;lo=N-a-1
        if lo>len(T):continue
        # Stack case vectors (1,y). The first coordinate removes exactly one
        # dimension if the slice is complete, otherwise include its zero row.
        chunks={};counts=defaultdict(int)
        for key,y in T.items():
            h=key&w;counts[h]+=1
            if h not in chunks:chunks[h]=Span()
            chunks[h].add((y<<1)|1)
        rank=0
        # Add (1,0) iff the slice contains an unoccupied local address.
        for h,B in chunks.items():
            if counts[h]<N:B.add(1)
            rank+=len(B)-1
        rows.append((lo+memo[w][0]+rank,w,lo,memo[w][0],rank))
    return sorted(rows),dict(states=len(memo),projectionRows=ops,splits=candidates,rankTables=len(rows))
