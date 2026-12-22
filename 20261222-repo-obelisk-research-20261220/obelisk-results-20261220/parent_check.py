"""Independent finite checks on binary comparison labels. No project imports."""
from itertools import combinations
from collections import Counter
from functools import reduce
from operator import xor
def beta(x,y):return bin((x>>3)&y).count('1')%2
def q(x):return beta(x,x)
def B(x,y):return beta(x,y)^beta(y,x)
def span(a):
 v={0}
 for t in a:v|={x^t for x in v}
 return frozenset(v)
def retain(a):
 t=[(x,y,x^y) for x,y in combinations(range(1,64),2) if y<x^y and all(B(x,j) or B(y,j) for j in a)]
 return {j for tri in t for j in tri},len(t)
def grow(a):return a|{x^y for x,y in combinations(a,2) if B(x,y)}
a={1,2,8,24,31,57,25,29,49}
r,c=retain(a);g=grow(a)
assert c==36 and retain(r)[0]==a
assert (len(g),len(r),len(g&r),len(grow(g)),len(grow(r)))==(27,27,18,36,63)
assert grow(grow(g))==grow(g)
print('Nine questions. Both expansions have 27, intersection 18. Closures 36 and 63. Retention twice returns all nine.')
def rank(rows):
 d={}
 for x in rows:
  while x and x.bit_length() in d:x^=d[x.bit_length()]
  if x:d[x.bit_length()]=x
 return len(d)
N=[x for x in range(64) if q(x)]
Z=[x for x in range(64) if not q(x)]
def sign(word):return sum(beta(x,y) for i,x in enumerate(word) for y in word[i+1:])%2
Q=[v for v in combinations(N,4) if not reduce(xor,v)]
M=[v for v in Q if all(not B(x,y) for x,y in combinations(v,2))]
E=[v for v in M if sign(v)]
assert (len(Q),len(M),len(E))==(315,105,28)
for blocks in [Q,M,E]:assert rank([sum(1<<N.index(i) for i in t) for t in blocks])==21
assert rank([64+x for x in N])==7
print('315 incidence blocks, 105 commuting blocks and 28 exact blocks each give 21 independent checks on 28 signs.')
# Every quadratic-form-preserving split is a direct sum of complementary totally singular 3-spaces.
planes={span(s) for s in combinations(Z[1:],3) if rank(s)==3 and all(not B(x,y) for x,y in combinations(s,2))}
pairs=[(p,t) for p,t in combinations(planes,2) if len(p&t)==1]
assert len(planes)==30 and len(pairs)==120
word=[11,15,18,19,13,22,23,26,25,29,30]
assert 9 not in word and reduce(xor,word)==9
def move(x,o):return x^o if not B(x,o) else x
for o in Z:
 assert {move(x,o) for x in N}==set(N)
for p,t in pairs:
 coords={i^j:(i,j) for i in p for j in t}
 for o in Z:
  # The affine relabeling x -> x + (1+B(x,o))o carries o to zero and preserves N.
  # Evaluate the product with the bilinear convention from the chosen ordered split.
  signs=[0,0];x=0
  for j in word:
   y=move(j,o);u,v=coords[x];a,b=coords[y]
   signs[0]^=B(v,a);signs[1]^=B(u,b);x^=y
  assert x==move(9,o) and signs==[0,0]
print('Eleven factors yield parent 9 in all 36 × 120 origin and split cases, tested in both orders.')
# Vanishing moment equations are necessary by the split variation argument in Universal.md.
rows=[sum(1<<i for i,x in enumerate(N) if x&m==m) for m in range(64) if bin(m).count('1')<=2]
assert rank(rows)==21
lin=[sum(1<<i for i,x in enumerate(N) if x&m==m) for m in [0,1,2,4,8,16,32]]
assert all(not bin(x&y).count("1")%2 for x in rows for y in lin)
assert rank(lin)==7
w=Counter(bin(x).count("1") for x in span(lin))
assert w=={0:1,12:63,16:63,28:1}
print('Degree-two test rank 21. Necessary support weights',sorted(w.items()))
# Reconstruct the elementary blocks from their two singular 3-spaces.
# For the exact commuting blocks test the phase of the ordered product directly.
def library(p,t):
 coords={u^v:(u,v) for u in p for v in t}
 members=[]
 for j in M:
  val=sum(B(coords[u][1],coords[v][0]) for u,v in combinations(j,2))
  if val%2:members.append(j)
 assert len(members)==28
 return members
libs=set()
for p,t in pairs:
 start=library(p,t)
 for o in Z:
  libs.add(frozenset(tuple(sorted(move(x,o) for x in j)) for j in start))
assert len(libs)==4320 and frozenset(E) in libs
appear={b:0 for b in Q}
for i,c in enumerate(libs):
 for b in c:appear[b]|=1<<i
def count(x):return bin(x).count('1')
assert {count(x) for x in appear.values()}=={384}
assert min(count(appear[x]&appear[y]) for x,y in combinations(E,2))==18
assert sum(count(appear[x]&appear[y]&appear[z])==1 for x,y,z in combinations(E,3))==336
print('4,320 distinct elementary libraries. Single block leaves 384, pairs at least 18. Of 3,276 triples from the reference library, 336 identify it.')
