"""Count record states from areas. The transforms are integral at every step."""
from fractions import Fraction as Q
import os,json,sys
from pathlib import Path
if not __debug__:raise RuntimeError('enable assertions')
os.chdir(Path(__file__).resolve().parent)
s=list(map(int,Path('../cycle/winner.txt').read_text().strip()))
W=[sum(s[(i+j)%512]<<j for j in range(9)) for i in range(512)]
assert sorted(W)==list(range(512)) and W==json.loads(Path('packet.json').read_text())['charts']['literal']['phase']
def transform(a):
    x=a[:]
    for j in range(9):
        for i in range(512):
            k=i^1<<j
            if i<k:x[i],x[k]=x[i]+x[k],x[i]-x[k]
    return x
def assess(label):
    sets={}
    for i,y in enumerate(label):sets.setdefault(y,[]).append(i)
    sums=[Q(0)]*512
    for t in sets.values():
        n=len(t)
        bits=[0]*512
        for i in t:bits[W[i]]=1
        a=transform(bits)
        assert sum(x*x for x in a)==512*n and a[0]==n
        assert all(a[1<<j]==sum(1-2*s[(i+j)%512] for i in t) for j in range(9))
        assert transform(a)==[512*x for x in bits]
        for j,x in enumerate(a):
            if x:sums[j]+=Q(x*x,512*n)
    assert sums[0]==1
    sums[0]=0
    assert sum(sums)==len(sets)-1
    orders=[sum(x for j,x in enumerate(sums) if j.bit_count()==d)for d in range(1,10)]
    return orders,sums
out={}
for mode in ('res','seq'):
    out[mode]=[]
    for b in range(10):
        p=1<<b
        a,v=assess([i%p for i in (range(512) if mode=='res' else W)])
        if mode=='seq':assert all(x==(0<j<p) for j,x in enumerate(v))
        if mode=='res':assert (a[0]==0)==(b<=5)
        assert all((512*512*x).denominator==1 for x in v)
        out[mode].append([int(512*512*x) for x in v])
        print(mode,b,'area / pi',sum(v),'by degree',*a)
for labels in ([i==0 for i in range(512)],[i<256 for i in range(512)],[min(i,71) for i in range(512)]):
    assert sum(assess(labels)[0])==len(set(labels))-1
# Weighted identity for every partition on four points. Singleton signs.
from itertools import product
parts=set()
for labels in product(range(4),repeat=4):
    cells=tuple(sorted(tuple(i for i in range(4) if labels[i]==k)for k in set(labels)))
    parts.add(cells)
assert len(parts)==15
for p in ([Q(1,4)]*4,[Q(i,10)for i in (1,2,3,4)]):
    for cells in parts:
        def area(a):
            m=sum(x*y for x,y in zip(a,p))
            return sum(sum(a[i]*p[i] for i in t)**2/sum(p[i] for i in t) for t in cells)-m*m
        assert sum(area([1-2*(j==i) for j in range(4)])/(4*p[i]) for i in range(4))==len(cells)-1
        count=sum(area([(-1)**((j&u).bit_count())for j in range(4)])for u in range(1,4))
        if len(cells)==4:print('complete cut',*p,'uncorrected sum',count)
        assert count==4*(sum(sum(p[i]**2 for i in t)/sum(p[i] for i in t) for t in cells)-sum(x*x for x in p))
txt=json.dumps(out,separators=(',',':'))+'\n'
path=Path('area.json')
if '--build' in sys.argv:path.write_text(txt)
assert path.read_text()==txt
print('PASS')
