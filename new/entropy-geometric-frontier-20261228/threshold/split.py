"""Classify the three behaviours at a fixed 27-point minimum. No floating decisions."""
from collections import Counter
from functools import reduce
from itertools import product
import runpy
from pathlib import Path
from math import prod,log2
if not __debug__:raise RuntimeError("Use assertions")
root=Path(__file__).resolve().parent
w=runpy.run_path(str(root/'twins.py'))
p=w['pol']['policy']
A=w['high']['large']()
g=w['g']
v=g['laws']
D={}
for x,f in v.items():D.setdefault(g['u']['fmt'](f),[]).append(x)
C=Counter()
B=set()
incidence=Counter(w['pattern'](w['masks'][0]))
print('Membership masks in order -G2 G2 G3 H')
print(sorted((''.join(map(str,z)),n) for z,n in incidence.items()))
def check(L):
    t=reduce(int.__or__,L)
    if t.bit_count()!=27:return
    assert t not in B
    B.add(t)
    # There is no alternative decomposition on these supports.
    assert {x for x in v if x|t==t} | {x for x in A if x|t==t}==set(L)
    n=tuple(sum((x>>i&1)*a if isinstance(a,int) else a.get(divmod(i,8),0)//2 for x,a in L.items())
            for i in range(64))
    assert sum(n)==80
    k=p(t)
    if len(L)==4:
        assert Counter(w['pattern'](L))==incidence
        assert k in (2,4)
    else:assert k==0
    C[k,tuple(sorted(Counter(x for x in n if x).items()))]+=1
for a,b,c,d in product(*(D[f] for f in ('---+','++-+','+++-','++++'))):
    check({a:1,b:1,c:2,d:3})
    # Exchange x=2 and x=3
for a,b,c,d in product(*(D[f] for f in ('--+-','+++-','++-+','++++'))):
    check({a:1,b:1,c:2,d:3})
for a,L in A.items():
    if w['high']['profile'](L)==(4,4,0,0):
        for b in D['++++']:check({a:L,b:3})
assert {k:n for (k,h),n in C.items()}=={0:64,2:128,4:128} and len(C)==3
for (k,h),n in sorted(C.items()):
    m=prod(a**(a*b) for a,b in h)
    print('policy',k,n,'supports. Histogram',h,'product',m,'bits',format(log2(80)-log2(m)/80,'.12f'))
