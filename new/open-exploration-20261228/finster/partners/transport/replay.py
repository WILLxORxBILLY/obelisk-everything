"""Rebuild 651 planes as subgroups, compute price by all fifteen comparisons."""
from fractions import Fraction as Q
from itertools import combinations
from collections import Counter
import math,csv
assert __debug__
P=[(int(r['X6']),int(r['Fx']),int(r['four_slide'])) for r in csv.DictReader(open('packet.csv')) if r['name']=='286']
def ip(a,b):return bin(a&b).count('1')%2
def price(cells):
 return Q(47,50)+Q(5,4096)*sum(Q(sum((-1)**ip(m,y) for x,y,s in cell)**2,len(cell)) for m in range(1,16)for cell in cells)
planes={tuple(sorted((u,v,u^v))) for u,v in combinations(range(1,64),2)}
assert len(planes)==651
ledger=[]
for g in sorted(planes):
 d={}
 for x,y,s in P:d.setdefault(tuple(ip(x,v)for v in g),[]).append((x,y,s))
 if any(sum(s for x,y,s in l) for l in d.values()):continue
 t={len(set(y for x,y,s in l)) for l in d.values()}
 assert len(t)==1
 ledger.append([*g,t.pop(),max(map(len,d.values())),price([P]),price(d.values())])
with open('planes.csv') as h:
 assert ledger==[list(map(Q,r.values())) for r in csv.DictReader(h)]
a=Counter(x for x,y,s in P);n=Counter(y for x,y,s in P)
assert math.gcd(*n.values())==1
D=math.lcm(*(Q(a[x],n[y]).denominator for x,y,s in P))
assert D==99681120
# Allocate integer copies to contiguous ranges. Every artificial r has n[y] copies of tag y.
cuts={0,D}
for y,m in n.items():
 end=0
 for w in sorted(a[x]for x in {x for x,t,s in P if t==y}):
    width,rem=divmod(w*D,m)
    assert not rem and width*m==w*D
    end+=width;cuts.add(end)
 assert end==D
assert len(cuts)==25
p=[(r[-1],r[4])for r in ledger if r[3]==16]
assert sorted(set(p))==sorted(set(p),key=lambda z:-z[1])
print('651 planes, exact dual Walsh prices matched, 24 intervals, minimum',D)
print(min(p),max(p))
