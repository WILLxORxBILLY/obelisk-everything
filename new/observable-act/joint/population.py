"""Exact rational elimination for the bridge, independent of native charge fixtures."""
from fractions import Fraction as Q
from itertools import product
from pathlib import Path
import json
def basis(rows):
 b={}
 for row in rows:
  a=list(map(Q,row))
  for j,r in sorted(b.items()):
   if a[j]:a=[x-a[j]*y for x,y in zip(a,r)]
  if any(a):
   j=next(i for i,x in enumerate(a) if x)
   b[j]=[v/a[j] for v in a]
 return len(b)
def y(x,m):return (x&m).bit_count()%2
def closed(f):
 b={0}
 for m in f:b|={m^x for x in b}
 return b
def run():
 X=range(8)
 sets={tuple(sorted(closed([m+1 for m in range(7) if f>>m&1]))) for f in range(128)}
 stats=dict(spaces=len(sets),domains=0,rank_checks=0,menu_checks=0,missing_can_be_redundant=0)
 for support in range(1,256):
  A=[x for x in X if support>>x&1]
  signs=[[1-2*y(x,m) for x in A] for m in X]
  stats['domains']+=1
  for H in sorted(sets):
   answer=[tuple(y(x,m) for m in H) for x in A]
   cols=[[int(a==v) for a in answer] for v in sorted(set(answer))]
   joint=[signs[m] for m in H]
   assert basis(joint)==len(cols)==basis(cols+joint)
   stats['rank_checks']+=1
   if support not in [255,129]:continue
   for menu in range(1,256,2):
    W=[signs[m] for m in X if menu>>m&1]
    full=all(menu>>m&1 for m in H)
    determined=basis(W+cols)==basis(W)
    if support==255:assert full==determined
    if not full and determined:stats['missing_can_be_redundant']+=1
    stats['menu_checks']+=1
 print(stats);Path('data/incidence.json').write_text(json.dumps(stats,sort_keys=True,indent=1)+'\n')
if __name__=='__main__':run()
