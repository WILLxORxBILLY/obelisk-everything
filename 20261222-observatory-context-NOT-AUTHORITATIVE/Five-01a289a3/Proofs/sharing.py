from itertools import combinations
from collections import Counter
from fractions import Fraction
def B(x,y):
 return bin(((x>>4)&y)^((y>>4)&x)).count("1")%2
def times(x,y):
 a=0
 while y:
  if y&1:a^=x
  x<<=1
  if x&16:x^=19
  y>>=1
 return a
def tr(x):
 y=0
 for _ in range(4):
  y^=x;x=times(x,x)
 assert y in [0,1]
 return y
def dual(x):
 return sum(tr(times(x,1<<i))<<i for i in range(4))
Z=set(range(16))
def test(lines,c):
 for L in lines:
  assert len(L)==16 and all((x^y) in L and not B(x,y) for x in L for y in L)
 K=set.intersection(*lines)
 assert len(K)==c and all(x&y==K for x,y in combinations(lines,2))
 count=Counter(t for L in lines for t in L if t)
 assert sum(Fraction(v,len(lines)) for v in count.values())==15
 assert all(v==(len(lines) if t in K else 1) for t,v in count.items())
 H={x^y for x in lines[0] for y in lines[1]}
 assert {x for x in H if all(not B(x,y) for y in H)}==K
 assert len(H)==c*(16//c)**2
 print(len(lines),c,len(count),16//c,Fraction(1+len(lines),2*len(lines)))
for k in range(4):
 mask=(1<<k)-1
 test([Z,{(x&mask)|((x&~mask)<<4) for x in Z}],1<<k)
test([{x|dual(times(s,x))<<4 for x in Z} for s in Z]+[{x<<4 for x in Z}],1)
