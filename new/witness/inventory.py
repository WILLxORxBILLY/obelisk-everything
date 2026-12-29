"""Retained positive outputs. All seed graphs through five vertices and paths to eleven."""
import json
from collections import Counter
from itertools import combinations
assert __debug__

def sums(values):
    a=[0]
    for v in values: a+=[z^v for z in a]
    return a

def check(m,edges,path=False):
    rows=[0]*m
    for i,j in edges:
        rows[i] |= 1<<j
        rows[j] |= 1<<i
    def adjacent(a,b):return (B[a]&b).bit_count()%2
    # Retain formal coefficients, equivalent to adjoining independent dual
    # probes to the table. No coefficient vectors are identified here.
    B=sums(rows)
    rad={x for x,t in enumerate(B) if not t}
    r=len(rad).bit_length()-1
    stock={1<<i for i in range(m)}
    available=list(stock)
    born=set()
    events=[]
    for j,x in enumerate(available):
        for y in available[:j]:
            if adjacent(x,y):
                z=x^y
                if z not in born: events.append((x,y,z))
                born.add(z)
                if z not in stock:
                    stock.add(z)
                    available.append(z)
    replay={1<<i for i in range(m)}
    for x,y,z in events:
        assert {x,y} <= replay and adjacent(x,y) and z==x^y
        replay.add(z)
    assert replay==stock and {z for x,y,z in events}==born
    dist={0:0}
    words={0:()}
    todo=[0]
    for u in todo:
        for y in born:
            z=u^y
            if z not in dist:
                dist[z]=dist[u]+1
                words[z]=words[u]+(y,)
                todo.append(z)
    active=[1<<i for i,w in enumerate(rows) if w]
    assert set(dist)==set(sums(active))
    hist=Counter()
    for z in rad-{0}:
        if z not in dist:
            hist['unavailable']+=1
            continue
        k=dist[z]
        assert 2<=k and 2*k<=m+r
        assert len(set(sums(words[z]))) == 1<<k
        assert all(not adjacent(x,y) for x,y in combinations(words[z],2))
        hist[str(k)]+=1
    assert born.isdisjoint(rad)
    if path:
        q=(m+1)//2
        z=sum(1<<i for i in range(0,m,2))
        assert rad=={0,z} and dist[z]==q
        assert born=={
            (1<<j)-(1<<i) for i,j in combinations(range(m+1),2)}
        return dict(actors=m,positive_outputs=len(born),radical_profile=z,
                    least_number_of_outputs=q,example=list(words[z]))
    return hist

total=Counter()
count=0
for m in range(1,6):
    pairs=list(combinations(range(m),2))
    for bits in range(1<<len(pairs)):
        total.update(check(m,[a for j,a in enumerate(pairs) if (bits>>j)&1]))
        count+=1
paths=[check(m,[(i,i+1) for i in range(m-1)],True) for m in range(3,12,2)]
print(json.dumps(dict(status='PASS',scope='All simple seed graphs through 5 initial profiles with independent formal coordinates. Includes edgeless controls. Costs count retained outputs read by other.',tables=count,nonzero_radical_profiles=total,paths=paths),indent=2))
