"""Exhaust all four-label gauges, including noninvertible T and degenerate D."""
from itertools import product,combinations
from collections import Counter
from verify_records import test
if not __debug__:raise RuntimeError('Use assertions')
X=range(4)
pairs=list(combinations(X,2))
def image(seed):
 a={0}
 for x in seed:a|={x^y for y in a}
 return a
def dot(x,y):return bin(x&y).count('1')%2
result=Counter()
for bits in product([0,1],repeat=6):
 D=[[0]*4 for _ in X]
 for (a,b),d in zip(pairs,bits):D[a][b]=D[b][a]=d
 K=[[D[a][b]^D[a][0]^D[0][b] for b in X] for a in X]
 v=[sum(y<<i for i,y in enumerate(row)) for row in K]
 W=image(v)
 assert len(W) in [1,4]
 def label(x):return next(i for i in range(16) if total(i)==x)
 def total(s):
  y=0
  for i in X:
   if s>>i&1:y^=v[i]
  return y
 def B(x,y):return dot(x,label(y))
 for T in product(X,repeat=4):
  w=[v[i]^v[T[0]] for i in T]
  c=[D[T[x]][T[0]]^D[x][0] for x in X]
  gram=all(B(w[x],w[y])==K[x][y] for x,y in pairs)
  gauge=all(D[T[x]][T[y]]^D[x][y]==c[x]^c[y] for x,y in pairs)
  assert gram==gauge
  if not gram:continue
  assert not any(c) if all(D[T[x]][T[y]]==D[x][y] for x,y in pairs) else any(c)
  def mapped(s):
   y=0
   for i in X:
    if s>>i&1:y^=w[i]
   return y
  assert test(range(16),total,mapped)==(True,len(W))
  L={total(s):mapped(s) for s in range(16)}
  assert set(L.values())==W
  assert all(L[x^y]==(L[x]^L[y]) and B(L[x],L[y])==B(x,y) for x in W for y in W)
  assert all(L[v[x]]^v[T[0]]==v[T[x]] for x in X)
  result[len(W),len(set(T))==4,any(c)]+=1
print('PASS 64 symmetric zero-diagonal tables × 256 updates, all preserving cases below')
print('quotient size, injective, nonzero normalized gauge, count')
for k,n in sorted(result.items()):print(*k,n)
