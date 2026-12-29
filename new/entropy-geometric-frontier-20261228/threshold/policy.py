"""Small supports under the extra demand of a second pivot that separates."""
import runpy
from collections import Counter,defaultdict
from pathlib import Path
from itertools import combinations
from functools import reduce,lru_cache
if not __debug__:raise RuntimeError("Use assertions")
root=Path(__file__).resolve().parent
g=runpy.run_path(str(root/'generic.py'))
v=g['laws']
def allowed(t,s):
    a=[x for x in range(8) if t>>(8*s+x)&1]
    return 254-sum(1<<b for b in {i^j for i,j in combinations(a,2)})

@lru_cache(None)
def policy(t):
    r=[allowed(t,s) for s in range(8)]
    if not all(r):return 4
    if reduce(int.__and__,r):return 0
    for j in range(1,8):
        if all(reduce(int.__and__,(r[s] for s in range(8) if (j&s).bit_count()%2==i)) for i in range(2)):
            return 1
    if any(all((1<<a|1<<b)&z for z in r) for a,b in combinations(range(1,8),2)):return 2
    return 3

@lru_cache(None)
def name(tags):
    return tuple(y for _,y in g['u']['canon'](tuple((0,r) for r in tags)))

def record(order):
    D=defaultdict(Counter)
    def collect(tags,n,group):
        t=reduce(int.__or__,group)
        D[name(tags),n][policy(t)]+=1
    g['lower'](order,collect)
    return D

if __name__=='__main__':
    D=record(list(v))
    print("0 fixed, 1 affine feedback, 2 binary feedback, 3 arbitrary feedback, 4 impossible")
    for (a,n),data in sorted(D.items(),key=lambda x:x[0][1]):
        if '++++' in a or n==22 and len(a)==1:print(n,*a,sorted(data.items()))
    h=runpy.run_path(str(root/'high.py'))
    A=h['large']()
    print("At 26",sorted(Counter(policy(t) for t in A).items()))
    print("At 27 with a large vertex",sorted(Counter(policy(t|x) for t in A for x in v if (t|x).bit_count()==27).items()))
    B=(0x2040800104080210,0x8010024004082001,0x2004801008400102,0x0810204080040102,0x0204081040802001)
    assert [v[x] for x in B]==[v[x] for x in g['masks'][:5]]
    for group in [B,(*g['masks'][:4],g['masks'][5])]:
        t=reduce(int.__or__,group)
        assert t.bit_count()==28
        print("28 union",*[format(x,'016x') for x in group])
        print("Safe directions",[[j for j in range(1,8) if allowed(t,s)>>j&1] for s in range(8)])
        print("Policy",policy(t))
    assert D==record(list(reversed(v)))
