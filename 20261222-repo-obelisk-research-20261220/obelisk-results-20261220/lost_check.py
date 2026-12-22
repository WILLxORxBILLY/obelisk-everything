"""Independent verification of the boundaries for the 28 physical turns."""
from parent_check import *
from math import comb
def bits(x):return bin(x).count('1')
def min_report(L):
 # Select independent output patterns arising from one sign flip.
 d={};sel=[]
 for a in N:
  v=sum(1<<i for i,b in enumerate(L) if a in b);t=v
  while t and t.bit_length() in d:t^=d[t.bit_length()]
  if t:d[t.bit_length()]=t;sel.append(v)
 assert len(sel)==21
 v=0;m=len(L)
 for j in range(1,1<<21):
  v^=sel[(j&-j).bit_length()-1]
  m=min(m,bits(v))
 return m
assert [min_report(L) for L in [E,M,Q]]==[4,15,45]
print('All 2^21 patterns in each family checked, minimum positive distances 4, 15, 45.')
# A set on which local production stalls meets each exact block zero or >=2 times.
# Starting at each singleton, a violated block branches into exactly three ways
# to keep that block from having just one missing member in a larger loss set.
blocks=[sum(1<<x for x in t) for t in E]
seen=set();blocked=set()
def visit(x):
 if x in seen:return
 seen.add(x)
 for b in blocks:
  t=b&x
  if t and not (t&(t-1)):
   if bits(x)==12:return
   y=b^t
   while y:
    f=y&-y;visit(x|f);y^=f
   return
 blocked.add(x)
for a in N:visit(1<<a)
assert len(blocked)==231 and all(bits(x)==12 for x in blocked)
def srank(x):return rank([64+a for a in N if not (x>>a)&1])
assert Counter(srank(x) for x in blocked)=={6:63,7:168}
print('No stopping set below 12. At 12, 63 have ambiguous signs and 168 have unique signs but cannot begin.')
hidden={h for h in range(64) if not q(h) and h&(h>>3)&7}
assert len(hidden)==9
def trans(a,h):return h^a if B(a,h) else h
def read(h):return {a for a in N if trans(a,h) not in hidden}
assert Counter(len(read(h)) for h in hidden)=={12:3,13:6}
miss={sum(1<<a for a in read(h)) for h in hidden if len(read(h))==12}
assert len(miss)==3 and not (miss&blocked)
for x in miss:
 assert srank(x)==7
 s=[a for a in N if not x&(1<<a)]
 assert all(any(trans(b,trans(a,h)) not in hidden for a in s for b in s) for h in hidden)
print('Three distinct additional 12-loss cases fail single-turn readout. Two turns suffice. Other cases passing all three tests:',comb(28,12)-234)
# Two turns can hide h only if every survivor misses h and every surviving
# second axis also misses each image u of h. For distinct h,u the intersection
# is too small once twelve or more survive, so every axis has to fix h.
masks={h:set(N)-read(h) for h in hidden}
assert Counter(len(masks[h]&masks[j]) for h,j in combinations(hidden,2))=={8:15,9:12,11:9}
fixed={frozenset(a for a in N if trans(a,h)==h) for h in hidden}
assert len(fixed)==9 and all(len(t)==12 and rank([64+x for x in t])==6 for t in fixed)
print('Nine 12-survivor obstructions. Maximum two-coordinate miss intersection 11. At least 13 survivors guarantee readout by two turns.')
