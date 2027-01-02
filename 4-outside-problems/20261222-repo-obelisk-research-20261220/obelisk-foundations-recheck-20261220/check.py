from itertools import combinations,product
from collections import Counter
from math import log2
def B(x,y):return (x.bit_count()*y.bit_count()+(x&y).bit_count())%2
def obs(x,w):
 for q in w:x^=q*B(q,x)
 return B(7,x)
def path(q):
 out=[]
 for h in range(4):
  ws=[w for k in range(h+1) for w in product([1,2,4,q],repeat=k)]
  out.append(len({tuple(obs(x,w) for w in ws) for x in range(16)}))
 return tuple(out)
print(path(8),Counter(path(q) for q in range(16)))
assert path(8)==(2,4,16,16)
def width(diffs, m):
 # Enumerate possible kernels by growing subspaces avoiding every forbidden difference.
 def grow(K,v):
  b=len(K)
  for x in range(v,1<<m):
   if x in K:continue
   L={x^y for y in K}
   if L.isdisjoint(diffs):b=max(b,grow(K|L,x+1))
  return b
 return m-(grow({0},1).bit_length()-1)
for m in range(1,7):
 E=list(combinations(range(m),2));n=0; sat=0
 for bits in range(1<<len(E)):
  below=[1<<i for i in range(m)];above=below.copy()
  for t,(x,y) in enumerate(E):
   if bits>>t&1:below[y]|=1<<x;above[x]|=1<<y
  if any(below[x]&~below[y] for x,y in E if below[y]>>x&1):continue
  n+=1;J=[0]*(1<<m)
  for i in range(1,1<<m):
   J[i]=J[i&(i-1)]|below[(i&-i).bit_length()-1]
  freq=Counter(J);diff={x^y for x in freq for y in freq}
  assert all(c&(c-1)==0 for c in freq.values())
  h=sum(c*(m+1-c.bit_length()) for c in freq.values())
  assert h==sum(1<<(m+1-a.bit_count()) for a in above)
  assert (h<2<<m)==(bits==(1<<len(E))-1)
  convex={s for s in range(1<<m) if all(s>>i&1 or not(s&below[i] and s&above[i]) for i in range(m))}
  assert diff==convex
  d=width(diff-{0},m)
  if d==m:
   sat+=1
   assert h/(1<<m)>=min(b+(m-b)/2**b for b in range(1,m+1))
  for k in [d,(len(freq)-1).bit_length()]:
   assert 2-2**(1-2**(k-1))<=h/(1<<m)<=k
  if m==4 and below==[1,2,7,11]:
   enc=lambda x:((x&3)^(x>>2))|((x>3)<<2)
   assert len(set(map(enc,freq)))==7
   print('two levels:',len(freq),len(diff),d,h/16)
 print(m,'natural orders',n,'saturated',sat)
# unique even representatives with last coordinate zero
V={x for x in range(128) if x.bit_count()%2==0}
A={x for x in V if x.bit_count() in [2,6]}
C={x for x in V if x.bit_count()==4}
allK=[];K={frozenset([0])}
while K:
 allK+=list(K)
 K={s|frozenset(x^y for y in s) for s in K for x in V-s}
print('subspaces',len(allK))
assert len(allK)==2825
for W in [A,C,A|C]:
 valid=[s for s in allK if not W&s]
 size=max(map(len,valid))
 opts=[s for s in valid if len(s)==size]
 d=6-(size.bit_length()-1)
 assert all(len({min(x^y for y in s) for x in W})==(1<<d)-1 for s in opts)
 print(len(W),'differences',d,'bits',len(opts),'optima')
