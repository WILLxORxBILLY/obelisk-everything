from itertools import combinations
from collections import Counter
for bits,poly in [(1,3),(2,7),(4,19)]:
 q=1<<bits
 def scale(a,x):
  r=0
  while a:
   if a&1:r^=x
   x<<=1
   if x>=q:x^=poly
   a>>=1
  return r
 def mul(a,x):
  return sum(scale(a,(x>>i)%(1<<bits))<<i for i in range(0,8,bits))
 D=set()
 for v in range(1,256):
  L=tuple(sorted(mul(a,v) for a in range(q)))
  assert len(set(L))==q
  D.add(L)
 B=set()
 for L in D:
  rest=set(range(256))
  while rest:
   x=min(rest)
   line=tuple(sorted(x^t for t in L))
   assert all(j in rest for j in line)
   rest.difference_update(line)
   B.add(line)
 pairs=Counter(pair for b in B for pair in combinations(b,2))
 points=Counter(j for b in B for j in b)
 assert len(points)==256 and set(points.values())=={255//(q-1)}
 assert len(pairs)==32640 and set(pairs.values())=={1}
 assert len(B)*q*(q-1)==256*255
 print('d',q-1,'directions',len(D),'lines',len(B),'bits',(len(B)-1).bit_length())
print('minimax d=1',256+32640,'bits',(256+32640-1).bit_length())
