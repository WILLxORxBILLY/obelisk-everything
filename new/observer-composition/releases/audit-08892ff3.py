"""Adaptive extension for Report 42. Supply the published ZIP as the sole argument.
Reuses only the C++ incidence census. The panels, group and decision proof are
computed here without importing the compiler, orientations or Python cover code.
"""
import sys, zipfile, subprocess, tempfile
from pathlib import Path
from functools import cache,reduce
from itertools import combinations
from operator import xor
from hashlib import sha256
assert __debug__
data=Path(sys.argv[1])
assert sha256(data.read_bytes()).hexdigest()=='3f2fe4beaf7e1e64e7943a5b9297cc5d9ba6a2bef47653efe3b81442a1085d22'
with tempfile.TemporaryDirectory() as d:
    src=Path(d)/'gram.cpp';exe=Path(d)/'emit'
    with zipfile.ZipFile(data)as f:
        src.write_bytes(f.read('obelisk-common/new/observer-composition/common/boundary/gram.cpp'))
    subprocess.check_call(['g++','-std=c++20','-O3',src,'-o',exe])
    lines=subprocess.check_output([exe]).splitlines()
target=[int(s.split()[0])for s in lines[:2]]
assert [int(s.split()[1])for s in lines[:2]]==[720,720]
assert sum(map(int,lines[2].split()))==75611761
examples={}
for s in lines[3:]:
    i,_,*v=map(int,s.split())
    examples[i]=v
assert len(examples)==22437
def linear(v,x):return reduce(xor,(q for i,q in enumerate(v)if x>>i&1),0)
J=[linear([36,20,11,4,2,1],x) for x in range(64)]
def B(x,y):return (x&J[y]).bit_count()&1
def profile(f):
    def m(p,q):return reduce(xor,(v for v in f if B(p,v)*B(q,v)),0)
    s,c,l=m(7,7),m(7,39),m(39,39)
    h,t=m(s,s),m(l,l)
    return [7,39,s,c,l,h,t,m(h,t)]
def sig(f):
    r=profile(f)
    return int(''.join(str(B(x,y)) for x,y in combinations(r,2))[1:],2)
assert all(sig(f)==k for k,f in examples.items())
pairs=[''.join(x) for x in combinations('xySCLHTY',2)][1:][::-1]
def bit(x):return 1<<pairs.index(x)
def panel(w):return ' '.join(p for p in pairs if w&bit(p))
F=[[1,2,4,8,16,32],[14,13,11,7,16,32]]
assert list(map(sig,F))==target
# Choose images of axes recursively preserving all earlier pairings.
# The first two chosen images must be the original marked pair.
base=[7,39,1,2,8,16]
allwords=[linear(base,i)for i in range(64)]
assert len(set(allwords))==64
def maps(a):
    k=len(a)
    if k==6:
        yield tuple(linear(a,allwords.index(v))for v in range(64));return
    for v in range(1,64):
        if all(B(v,u)==B(base[k],base[i]) for i,u in enumerate(a)) and v not in {linear(a,j)for j in range(1<<k)}:
            yield from maps(a+[v])
G=list(maps(base[:2]));assert len(G)==720
refs=[(62,58),(10,10),(18,18),(18,34),(38,10),(4,14)]
def ref(f):
    x,y,s,_,l,h,t,_=profile(f)
    a=[linear([x,y,s,l,h,t],j)for j in [12,62,51,39,18,3]]
    return sum(B(p,linear(a,q))<<i for i,(p,q)in enumerate(refs))
for j,f in enumerate(F):
    masks={ref([g[v]for v in f])^8 for g in G}
    assert all(1<<k in masks for k in range(6))
    assert sum(ref([g[v]for v in f])==8 for g in G)==1
def minimal(rows):
    result=[]
    for r in sorted(set(rows),key=lambda x:(x.bit_count(),x)):
        if not any((x&r)==x for x in result):result.append(r)
    return tuple(result)
# Decide by include/exclude on a most frequent coordinate, using forced
# unit rows. This uses a different branching recurrence from the archive.
@cache
def cover(rows):
    if not rows:return 0
    if not rows[0]:return (1<<36)-1
    if rows[0].bit_count()==1:b=rows[0]
    else:b=max((1<<i for i in range(27)),key=lambda p:sum(bool(m&p)for m in rows))
    a=cover(tuple(m for m in rows if not m&b))|b
    if rows[0]==b:return a
    c=cover(minimal(m&~b for m in rows))
    return min([a,c],key=int.bit_count)
@cache
def aligned(k):
    for g in G:
        f=[g[v]for v in examples[k]]
        if ref(f)==8:
            assert sig(f)==k
            return True
    return False
def check(goals,compulsory,price):
    constraints=[(v^w,v)for w in goals for v in examples if v!=w]
    rows=minimal([d for d,v in constraints]+[bit(compulsory)] if compulsory else [d for d,v in constraints])
    top=cover(rows)
    selected=set(rows)
    low=minimal([d for d,v in constraints if d in selected and aligned(v)]+([bit(compulsory)] if compulsory else []))
    # For a free choice of first question, the lower bound must not depend
    # on the particular splitter used by the construction.
    assert top.bit_count()==price and cover(low).bit_count()==price
    assert all(d&top for d,v in constraints)
    print('Target',goals,'required',compulsory or 'none','aligned constraints',len(low),'optimum',price+6,'internal panel',panel(top))
    return top
check(target,'SC',13)
check(target,'',12)
for i,t in enumerate(target):
    check([t],'SC',11-i)
    a=check([t],'',11-2*i)
    b=check([t],'LY',11-2*i)
    assert (target[0]^target[1])&bit('LY')
print('Joint fixed with / without SC: 19 / 18. Adaptive path lengths E,U: 17,16 / 17,15.')
