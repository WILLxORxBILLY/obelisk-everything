"""Recompute from signed means and xor counts without using transported tags."""
from fractions import Fraction as F
from collections import Counter
import csv
assert __debug__
raw=list(csv.DictReader(open('../../partners/transport/packet.csv')))
X=[int(r['X8'])%64 for r in raw if r['name']=='286']
assert len(X)==512
masks=[0]
for b in [3,4,8,48]:masks.extend([x^b for x in masks])
W=F(47,50)
g=F(1016,625)
out=list(csv.DictReader(open('balance.csv')))
assert len(out)==240 and len(set((r['u'],r['v']) for r in out))==240
for r in out:
 u,v=int(r['u']),int(r['v'])
 law=Counter(X)
 groups=[[x for x in law if ((x&u).bit_count()%2,(x&v).bit_count()%2)==(i,j)] for i in range(2) for j in range(2)]
 def var(m):
    z=F(0)
    for c in groups:
        n=sum(law[x] for x in c)
        w=sum(law[x]*(-1)**(x&m).bit_count() for x in c)
        z+=F(n*n-w*w,n*512)
    return z
 Y=[W+g*var(m)/2 for m in masks[1:]]
 assert all(F(r['m'+str(j+1)])==a for j,a in enumerate(Y))
 assert F(r['D'])-W+F(5,4)/g*(sum(Y)-15*W)==F(75,8)
 assert F(r['frame_mean'])==sum(Y)/15
for k in range(1,16):
 p=[F(2+(-1)**(i&k).bit_count(),32) for i in range(16)]
 assert sum(p)==1 and sum(a*a for a in p)==F(5,64)
 for j in range(1,16):
    c=sum(p[i]*(-1)**(i&j).bit_count() for i in range(16))
    assert c==F(j==k,2)
print('240 public planes, 3600 character prices and 15 omission controls passed')
