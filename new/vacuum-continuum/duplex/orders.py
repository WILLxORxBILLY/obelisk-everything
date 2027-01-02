"""Exhaust all 8! orders using a row computation independent of the native column replay."""
from itertools import permutations
from collections import Counter
from pathlib import Path
import json,sys
assert __debug__
J=[22,41,73,134,97,146,148,104]
eye=tuple(1<<i for i in range(8))
def sweep(p):
    rows=list(eye)
    for j in p:
        for i in range(8):
            if J[j]>>i&1:rows[j]^=rows[i]
    return tuple(rows)
def apply(rows,v):return sum(((row&v).bit_count()&1)<<i for i,row in enumerate(rows))
def B(x,y):return sum((v&y).bit_count() for i,v in enumerate(J) if x>>i&1)&1
def Q(x):return (x.bit_count()+sum((r&x&((1<<i)-1)).bit_count() for i,r in enumerate(J) if x>>i&1))&1
T=Counter(sweep(p) for p in permutations(range(8)))
assert sum(T.values())==40320
periods=Counter();distinct=Counter();wrong=Counter();counts={}
for rows,n in T.items():
    tab=[apply(rows,x) for x in range(256)]
    assert sorted(x^y for x,y in enumerate(tab))==list(range(256))
    order=1;r=list(map(tab.__getitem__,eye))
    while tuple(r)!=eye:
        r=list(map(tab.__getitem__,r));order+=1
        assert order<=100
    periods[order]+=n;distinct[order]+=1
    bad=[x for x,y in enumerate(tab) if B(x,y)!=Q(x)]
    assert all(Q(x^y)==B(x,y) for x,y in enumerate(tab))
    assert (not bad)==(order==3)
    wrong[len(bad)]+=n
    counts[rows]=[order,len(bad)]
assert len(T)==1862 and periods[3]==7296
print('sweep periods',sorted(periods.items()),'distinct maps',len(T),sorted(distinct.items()))
print('wrong direct comparisons out of 256, multiplicities',sorted(wrong.items()))
samples=[]
for i in sorted(periods):
    p=next(p for p in permutations(range(8)) if counts[sweep(p)][0]==i)
    samples.append([''.join(str(j+1) for j in p),i,counts[sweep(p)][1]])
print('example orders',samples)
Path(sys.argv[1]).write_text(json.dumps(dict(J=J,samples=samples,periods=sorted(periods.items()),wrong=sorted(wrong.items())),separators=(',',':'))+'\n')
