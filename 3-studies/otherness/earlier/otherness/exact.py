"""Exact finite controls for the static theorems. Python standard library."""
from itertools import combinations, product
from collections import Counter, defaultdict
import json

def partitions(n, prefix=()):
    if len(prefix)==n:
        yield prefix
    else:
        for i in range(2+max(prefix,default=-1)):
            yield from partitions(n,prefix+(i,))

def forest(vertices,edges):
    components=[{i} for i in range(vertices)]
    for u,v in edges:
        a=next(c for c in components if u in c)
        b=next(c for c in components if v in c)
        if a is b: return False
        a.update(b)
        components.remove(b)
    return True

def support_cases():
    # All 2^15 families of partitions of four places.
    parts=list(partitions(4))
    edges=list(combinations(range(4),2))
    assert len(parts)==15
    clauses=set()
    for m in range(64):
        e=[ij for k,ij in enumerate(edges) if m>>k&1]
        by_result=defaultdict(int)
        for i,x in enumerate(parts):
            by_result[tuple(x[a]!=x[b] for a,b in e)] |= 1<<i
        assert (len(by_result)==2**len(e)) == forest(4,e)
        if forest(4,e): clauses.update(by_result.values())
    minimum=sum(1<<i for i,p in enumerate(parts) if max(p)<2)
    good=0
    for allowed in range(1<<len(parts)):
        free=all(mask & allowed for mask in clauses)
        assert free == ((allowed & minimum)==minimum)
        good+=free
    assert good==128
    return {'families':1<<len(parts),'free_on_every_forest':good,
            'partitions_required':bin(minimum).count('1')}

def edgeword(p):
    return sum((p[i]!=p[3+j])<<(3*i+j) for i in range(3) for j in range(3))

def record(x):
    r=0
    for e in range(9):
        if x>>e&1:
            i,j=divmod(e,3)
            r ^= (1<<i) | (1<<(j+3))
    return r

def classify(words):
    sizes=Counter(record(w) for w in words)
    return dict(words=len(words),records=len(sizes),largest=max(sizes.values()),
                size_histogram=dict(sorted(Counter(sizes.values()).items())))

def overlap():
    allwords=set(range(512))
    cuts=set(map(edgeword,product(range(2),repeat=6)))
    out={}
    counts=Counter()
    for mask in range(512):
        raw={x&mask for x in allwords}
        derived={x&mask for x in cuts}
        raw_group=Counter(map(record,raw))
        derived_group=Counter(map(record,derived))
        assert len(set(raw_group.values()))==len(set(derived_group.values()))==1
        assert len(derived)*raw_group[0]==len(raw)
        assert derived_group[0] == len(derived & {x for x in raw if record(x)==0})
        counts[raw_group[0],derived_group[0]]+=1
    assert len(cuts)==32
    assert classify(cuts)['largest']==1 and classify(allwords)['largest']==16
    for n in range(1,7):
        out[n]=classify({edgeword(p) for p in partitions(6) if max(p)<n})
    out['independent entries']=classify(allwords)
    out['all 512 subgraphs, (full fiber, cut fiber) frequencies']={
         str(k):v for k,v in sorted(counts.items())}
    return out

if __name__=='__main__':
    print(json.dumps(dict(four_places=support_cases(),K33=overlap()),indent=2))
