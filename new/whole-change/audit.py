"""Secondary audit on raw bits. No lookup of pairing tables from study.py."""
from itertools import combinations
from collections import Counter
from pathlib import Path
from functools import reduce
import json
assert __debug__
def verify(r):
 # d and z are the two independently varying signatures in a basis of raw probes.
 n=1<<r
 total=misleading=0
 for d in range(1,n):
  active=[1<<i for i in range(r) if d>>i&1]
  tree=[active[0]+j for j in active[1:]]
  valid=0
  for z in range(n):
   before=not z&~d
   extra=[p for p in tree if (p&z).bit_count()%2]
   assert (before and not extra)==(z in (0,d))
   valid+=before
   misleading+=before and z not in (0,d)
   total+=1
  assert valid==2**len(active)
  for a in active[1:]:
   assert [p for p in tree if p&a]==[a+active[0]]
 for a,b in combinations((1<<i for i in range(r)),2):
  choices=[p for p in range(1,n) if p.bit_count()==2 and not (p&(a+b)).bit_count()%2 and p&a]
  assert choices==[a+b]
 assert misleading==3**r-2**(r+1)+1
 return (r,total,misleading)
def planeandbank():
 S=[24,72,88,96,132,144,152,205,219,242]
 cols=[sum(((x&y).bit_count()%2)<<j for j,y in enumerate(S))for x in range(256)]
 def B(x,y):return (cols[x]&cols[y]).bit_count()%2
 def Q(x):return cols[x].bit_count()//2%2
 g=json.loads(Path('evidence/results.json').read_text())['chart']
 assert list(map(Q,range(256)))==g['Q']
 assert [sum(B(x,1<<i)<<i for i in range(8))for x in range(256)]==g['dual']
 # All masks on the four hot pairs of rank four.
 cuts=set()
 for m in range(16):
  sig=tuple(((m>>i)^(m>>j))&1 for i,j in combinations(range(4),2))
  assert sig==tuple((((m^15)>>i)^((m^15)>>j))&1 for i,j in combinations(range(4),2))
  cuts.add(sig)
 assert len(cuts)==8
 byweight=Counter()
 for a in range(1,256):
  if not Q(a):continue
  h=[x for x in range(256)if B(x,a)]
  assert len(h)==128
  support=[i for i in range(8) if B(a,1<<i)]
  best=9
  # Enumerate every possible elementary acquisition subset via unobserved directions.
  for mask in range(256):
   missing=[i for i in range(8)if not mask>>i&1]
   if len(missing)>2:continue
   if all(any(B(x,1<<i) and mask>>i&1 for i in range(8))
          for x in range(1,256) if x!=a and not B(x,a)):
    best=min(best,mask.bit_count())
  assert best==len(g['prices'][str(a)])
  byweight[len(support),best]+=1
 assert sum(byweight.values())==120
 print('Direct ten-position audit by (raw weight, elementary cost)',sorted(byweight.items()))
print('Raw signatures [rank, trials, misleading]',[verify(k)for k in (2,4,6,8)])
planeandbank()
