"""Quadratic and polar test functions. A second component of -1 denotes a paid XOR with Q(1)."""
from functools import cache
from itertools import combinations
from collections import Counter
import json
from pathlib import Path
E=list(range(1,16))
pairs=list(combinations(range(4),2))
def wedge(a,b):
    return sum((((a>>i & b>>j)^(a>>j & b>>i))&1)<<k for k,(i,j) in enumerate(pairs))
def role(a):return a+sum(((a>>i & a>>j)&1)<<(k+4) for k,(i,j) in enumerate(pairs))
def dot(a,b):return (a&b).bit_count()&1
reps={}
for a,b in combinations(E,2):reps.setdefault(wedge(a,b),(a,b))
worlds=[h for h in range(1024) if sum(dot(h,role(z)) for z in E)==6]
assert Counter(h>>4 for h in worlds).most_common()[-1][1]==10
assert len(worlds)==280 and len(reps)==35 and len({h>>4 for h in worlds})==28
names=[reps[w] for w in sorted(reps)]+[(z,0) for z in E]+[(z,-1) for z in E[1:]]
def bit(h,key):
    a,b=key
    return dot(h,role(a)^role(1) if b==-1 else role(a) if b==0 else wedge(a,b)<<4)
