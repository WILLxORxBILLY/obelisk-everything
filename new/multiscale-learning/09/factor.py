"""Exact inverse problem for the 2 x 4 closed mechanical experiment."""
from itertools import product,combinations
from collections import defaultdict,Counter
import json
def trace(x,y,t):
    return tuple((a*b,(a*b)^c) for a in x for b,c in zip(y,t))
def recover(obs):
    x=tuple(int(any(a for a,b in obs[4*i:4*i+4])) for i in range(2))
    y=tuple(obs[j][0]|obs[j+4][0] for j in range(4))
    t=tuple(a^b for a,b in obs[:4])
    if trace(x,y,t)!=obs:return None
    return x,y,t
def analyze():
    buckets=defaultdict(list)
    full=[]
    for bits in product(range(2),repeat=10):
        x,y,t=bits[:2],bits[2:6],bits[6:]
        obs=trace(x,y,t);buckets[obs].append(bits)
        assert recover(obs) is not None
        if any(x) and any(y):assert recover(obs)==(x,y,t)
        if len({(a,b,c) for a in x for b,c in zip(y,t)})==8:full.append(obs)
    assert len(full)==len(set(full))==48
    def distance(a,b):return sum(x!=y for x,y in zip(a,b))
    d=Counter(distance(a,b) for a,b in combinations(full,2))
    assert min(d)==2
    # A row/column challenge value is missing. Recover any one erased cell.
    for j in range(8):assert len({a[:j]+a[j+1:] for a in full})==48
    # Minimum distance 2 is attained when two columns with equal target swap Y.
    a,b=next((a,b) for a,b in combinations(full,2) if distance(a,b)==2)
    hybrid=list(a)
    i=next(i for i in range(8) if a[i]!=b[i]);hybrid[i]=b[i]
    assert distance(hybrid,a)==distance(hybrid,b)==1
    return dict(programs=1024,answers=len(buckets),fibers=dict(Counter(map(len,buckets.values()))),
                full=len(full),distances=dict(sorted(d.items())),ambiguous=[a,hybrid,b])
if __name__=='__main__':print(json.dumps(analyze(),indent=2))
