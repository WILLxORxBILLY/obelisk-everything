"""Historical rows in the parent order and Integration 31 order."""
from itertools import combinations,permutations,product
from collections import Counter
from functools import lru_cache, reduce
from operator import xor
from pathlib import Path
import json
assert __debug__
S=[24,72,88,96,132,144,152,205,219,242]
I=[24,205,242,132,96,144,72,88,152,219]
assert sorted(I)==S
V=range(256)
E=[1<<i for i in range(8)]
p=[4,1,2,32,8]
def plus(s):return reduce(xor,s,0)
def par(x):return x.bit_count()%2
def read(x,L=p):return sum(par(x&a)<<i for i,a in enumerate(L))
def span(L):
 s=[0]
 for u in L:s.extend([u^v for v in s])
 return s
R=[plus(x for x in S if x&a)for a in E]
assert R==[22,41,73,134,97,146,148,104]
B=span(R)
assert all(B[B[x]]==x for x in V)
def pair(a,b):return par(B[a]&b)
def turn(a,x):return x^a if pair(a,x)else x
def run(w,x):
 z=[x]
 for a in w:z.append(z[-1]^B[a] if par(z[-1]&a)else z[-1])
 return z
def Q(a):return read(a,S).bit_count()//2%2
A=[a for a in V if Q(a)]
Sy=[a for a in V if a and not Q(a)]
assert (len(A),len(Sy))==(120,135)
def cocycle(L):
 v=[read(x,L) for x in V]
 f=[plus((1<<k)-1 for k in range(10) if w>>k&1) for w in v]
 C=[[par(i&j)for j in v]for i in f]
 assert all(C[a][b]^C[b][a]==pair(a,b)for a in V for b in V)
 assert all(C[a][a]==Q(a) for a in V)
 return C
def literal(w,C,sign=None):
 z={0:1}
 for j,a in enumerate(w):
  y=z.copy()
  for b,m in z.items():y[a^b]=y.get(a^b,0)+m*(-1)**C[a][b]*(1 if sign is None else sign[j])
  z={a:m for a,m in y.items() if m}
 return z
def save(name,data):
 Path('evidence/'+name+'.json').write_text(json.dumps(data,separators=(',',':'),sort_keys=True)+'\n')
