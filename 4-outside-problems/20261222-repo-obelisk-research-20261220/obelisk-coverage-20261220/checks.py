from collections import Counter
from itertools import product,combinations
from math import log2
# Low two bits for the lower level, high two for the maxima.
events=Counter(i if i<4 else i|3 for i in range(16))
H=lambda n: 0 if not n else -n/16*log2(n/16)
assert sum(map(H,events.values()))==2.5
assert {a^b for a,b in product(events,repeat=2)}==set(range(16))
assert len({((a&3)^(a>>2),bool(a>>2))for a in events})==7
def separated(rows):return len({tuple(bin(x&r).count('1')%2 for r in rows)for x in events})==7
print('Ideal masses / 16',events)
assert not any(separated(r)for r in product(range(16),repeat=3))
print('0 injective linear maps out of 4096. Translating outputs preserves collisions. Nonlinear map injective.')
# Compare sensitivity and conditional entropy calculated separately.
edges=[(i,i^b)for b in (1,2,4,8)for i in range(16) if i&b]
def cube(f):
 if not f:return True
 dims=sum(len({i&b for i in f})>1 for b in (1,2,4,8))
 return len(f)==2**dims
count=Counter()
for t in range(65536):
 y=[t>>i&1 for i in range(16)]
 h=H(sum(y))+H(16-sum(y))
 influence=sum(y[i]!=y[j]for i,j in edges)/8
 fibers=[[i for i in range(16) if y[i]==v]for v in (0,1)]
 dtc=sum(len(f)*log2(len(f))/16 if f else 0 for f in fibers)-sum(sum(i^b in f for i in f) for f in fibers for b in (1,2,4,8))/16
 assert abs(influence-h-dtc)<1e-12 and dtc>=-1e-12
 assert (abs(dtc)<1e-12)==all(map(cube,fibers))
 count[abs(dtc)<1e-12]+=1
print('Zero correction on fair 4-bit Boolean functions',count)
# Independent rank calculation over rationals for even covers
from fractions import Fraction as F
def null(rows,n):
 r=0;free=set(range(n))
 for j in range(n):
  k=next((k for k in range(r,len(rows)) if rows[k][j]),None)
  if k is None:continue
  rows[k],rows[r]=rows[r],rows[k]
  rows[r]=[F(x,rows[r][j])for x in rows[r]]
  for k,row in enumerate(rows):
   if k!=r:rows[k]=[x-row[j]*z for x,z in zip(row,rows[r])]
  free.remove(j);r+=1
 if free:
  assert len(free)==1 and all(abs(a[next(iter(free))])==1 for a in rows[:r])
 return len(free)
cnt=Counter()
for n in range(1,5):
 sets=[s for s in product((0,1),repeat=n) if sum(s) in (2,4)]
 for k in range(1,len(sets)+1):
  for family in combinations(sets,k):
   cols=list(zip(*family))
   if not all(map(any,cols)):continue
   twins=[[int(j==i) for j in range(n)] for i,col in enumerate(cols) if cols.count(col)>1]
   cnt[null(list(family)+twins,n)]+=1
assert cnt=={0:61,1:49}
print('Row families by nullity',cnt)
def flags(u,v):
 x,y,_,w,t=[u>>i&1 for i in range(5)]
 z2,w2=v>>2&1,v>>3&1
 g=(y^z2)&(1^x^w2)
 h=(g^x^w)&(1^t^z2)
 return (g^x,h^t)
states={(x,0) for x in range(32)}|{(0,x) for x in range(32)}
assert len({(x^y,flags(x,y)) for x,y in states})==63
assert len({(x^a,y^b)for x,y in states for a,b in states})==1024
print('TwoFlags: 63 different encodings, 1024 XOR differences')
assert len({(x^y,int(y!=0)) for x,y in states})==63
print('Six-bit construction: all 63 retained, one OR of five bits uses four AND gates with XOR free')
