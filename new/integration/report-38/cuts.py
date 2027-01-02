"""Exhaust the local preservation lemma on labelled graph states, including equality and traps."""
from bridge import Counter,write
from itertools import combinations
def inspect(n,A,B,j):
    # q_j: support bit j of the candidate Pauli measurement. Multipliers 1 X, 2 Z, 3 Y.
    full=(1<<n)-1
    aux=full^A^B^j
    cuts=[A|v for v in range(full+1) if not v & ~aux]
    pairs=list(combinations(range(n),2))
    dist=Counter();mult=Counter();ex={}
    for o in range(1<<len(pairs)):
        a=[0]*n
        for i,(u,v) in enumerate(pairs):
            if o>>i&1:a[u]^=1<<v;a[v]^=1<<u
        z=[0]*(full+1)
        # Exact support of graph stabilizer with X part x.
        for x in range(1,full+1):z[x]=z[x&(x-1)]^a[(x&-x).bit_length()-1]
        arr=[]
        for c in cuts:
            keep=c|j
            q=[int(bool(t&j))+2*bool(z[t]&j)for t in range(full+1) if not (t|z[t])&~keep]
            u=c.bit_count()-(q.count(0).bit_length()-1)
            v=keep.bit_count()-(len(q).bit_length()-1)
            # project a nonzero branch in each basis, quotienting out any isolated ancilla
            w=[u-int(r in q and (j if r&2 else 0)!=z[j if r&1 else 0])for r in range(1,4)]
            arr.append([u,v,*w])
        before=min(min(b[:2])for b in arr)
        after=[min(b[i] for b in arr)for i in range(2,5)]
        bad=tuple(i+1 for i,v in enumerate(after)if v<before)
        assert max(after)<=before and len(bad)<=1
        dist[before]+=1;mult[bad]+=1
        if bad and bad[0]not in ex:ex[bad[0]]=dict(graph=o,before=before,after=after,cuts=arr)
    print('cuts',n,A,B,dict(dist),dict(mult))
    return dict(n=n,A=A,B=B,j=j,count=sum(dist.values()),loss={str(k):v for k,v in mult.items()},examples=ex)
out=[inspect(5,1,2,4),inspect(6,3,12,16)]
assert sum(t['count']for t in out)==33792
write('cuts',dict(graphs=out))
