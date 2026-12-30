"""Build the deterministic swap from a retained split pair, check all
attained states, and integrate the loss of the original binary defect."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product,permutations
from math import gcd
from pathlib import Path
import runpy
if not __debug__:raise RuntimeError('Enable assertions')
view=runpy.run_path(str(Path(__file__).with_name('cap.py')))['view']
V=defaultdict(lambda:[[],[]])
for x in range(4096):V[view(x)][x.bit_count()%2].append(x)
def cost(a,b):return sum(F((x-y)**2,512*(x+y)) for x,y in zip(a,b))
def profiles(xs):
    cnt=Counter(x.bit_count() for x in xs)
    assert len(xs)==256 and len(cnt)==5
    order=sorted(cnt,key=lambda i:(cnt[i],i))
    return [cnt[i] for i in order],{x:order.index(x.bit_count()) for x in xs}
n=0
loss=0
for v,(xs,ys) in sorted(V.items()):
    a,s=profiles(xs)
    b,t=profiles(ys)
    # All endpoint histograms are primitive with respect to the
    # distinguishing prime. The other side has no such factor.
    if sum(v) in (1,2):a,b,s,t,xs,ys=b,a,t,s,ys,xs
    prime=7 if sum(v) in (0,3) else 59
    assert gcd(*a,*b)==1 and all(x%prime for x in a)
    assert sum(y%prime==0 for y in b)==1 and all(y%prime**2 for y in b)
    assert sum(x*x for x in a)==sum(y*y for y in b)==21286
    cube=lambda y:sum(u**3 for u in y)
    assert cube(a)!=cube(b)
    raw=Counter()
    nxt={}
    for x,y in product(xs,ys):
        for i,j,k,l in [(x,y,t[y],s[x]),(y,x,s[x],t[y])]:
            assert view(i)==view(j) and (i.bit_count()-j.bit_count())%2
            src,dst=(i.bit_count(),k),(j.bit_count(),l)
            assert nxt.setdefault(src,dst)==dst
            raw[src]+=1
            n+=1
    assert len(nxt)==50 and all(nxt[nxt[k]]==k and raw[k]==raw[nxt[k]] for k in nxt)
    # The partner label has the same conditional counts for every raw
    # word of one answer. Joint disclosure preserves all required moments.
    for group in (xs,ys):
        assert all(sum((-1)**((mask&x).bit_count()) for x in group)==0
                   for mask in range(4096) if mask.bit_count() in (1,2,4))
    minimal=min(cost(a,p) for p in permutations(b))
    assert minimal==cost(a,b)>0
    loss+=minimal/8
    print(''.join(map(str,v)),a,b,'third sums',cube(a),cube(b),'minimum defect loss',minimal)
assert n==4096*256
print(n,'states. Mean active defect loss',loss)
assert loss==F(156835,5185024)/4+F(9347,159104)*3/4
print('PASS')
