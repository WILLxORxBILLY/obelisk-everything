"""Independent count of distinct actions behind one sum on a silent menu."""
from collections import Counter,defaultdict
from itertools import combinations
import json
assert __debug__
def rank(items):
    basis={}
    for x in items:
        while x:
            b=x.bit_length()
            if b in basis:x ^= basis[b]
            else:
                basis[b]=x
                break
    return len(basis)

def routes(k,items):
    # Actors (a,0) and targets (u,v) with B((a,0),(u,v))=a dot v.
    # u is translated by the resulting function of v. Work on every v.
    values=range(1<<k)
    words=[(0,tuple(0 for v in values))]
    for a in items:
        rows=[]
        for s,t in words:
            row=tuple(t[v]^a if (v&a).bit_count()%2 else t[v] for v in values)
            rows.append((s^a,row))
        words.extend(rows)
    images=defaultdict(set)
    for s,t in words:
        assert all(((v&t[v]).bit_count()-(v&s).bit_count())%2==0 for v in values)
        images[s].add(t)
    d=rank(items)
    outer=[sum((a<<(k*i)) for i in range(k) if a&(1<<i)) for a in items]
    r=rank(outer)
    assert len(images)==1<<d
    assert {len(outs) for outs in images.values()}=={1<<(r-d)}
    assert (r==d)==(d==len(items))
    return r-d,len(words)

rows=[]
for k in range(1,5):
    items=list(range(1,2**k))
    tally=Counter()
    words=0
    for size in range(len(items)+1) if k<=3 else [len(items)]:
        for subset in combinations(items,size):
            cost,n=routes(k,subset)
            tally[cost]+=1
            words+=n
    assert routes(k,items)[0]==k*(k-1)//2
    rows.append(dict(k=k,menus_tested=sum(tally.values()),words=words,
            menus_by_extra_bits=tally,full_menu_actions_per_sum=2**(k*(k-1)//2)))
print(json.dumps(dict(status='PASS',scope="All subsets of the nonzero elements of a silent space through dimension three. Full silent space in dimension four. Include empty word.",runs=rows),indent=2))
