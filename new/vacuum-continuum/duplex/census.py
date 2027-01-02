"""Exact inverse and sensing prices for the order-three solutions."""
from pathlib import Path
from functools import lru_cache
from collections import Counter
from itertools import permutations,combinations
import json,sys
assert __debug__
J=[22,41,73,134,97,146,148,104]
def act(x,i):return x^(((J[i]&x).bit_count()%2)<<i)
def b(x,y):return sum((r&y).bit_count() for i,r in enumerate(J) if x>>i&1)%2
def B3(p):
    a=[1<<k for k in range(8)]
    for i in p:a=[act(x,i) for x in a]
    return tuple(a)
def mul(A,v):
    q=0
    for i,t in enumerate(A):
        if v>>i&1:q^=t
    return q
def ok(A):return all(mul(A,x)==x^(1<<k) for k,x in enumerate(A))
maps={}
for p in permutations(range(8)):
    A=B3(p)
    if ok(A):maps.setdefault(A,p)
assert len(maps)==38
edges=[(i,j) for i in range(8) for j in range(i) if J[i]>>j&1]
eye=[1<<k for k in range(8)]
lines=set()
for t in maps:
    orbit={tuple(sorted((x,mul(t,x),x^mul(t,x)))) for x in range(1,256)}
    assert len(orbit)==85 and sum(b(x,y) for x,y,z in orbit)==40
    lines.add(frozenset(orbit))
    for i,x in enumerate(eye):
        for j,y in enumerate(eye):
            a,c=b(x,t[j]),b(x,y)
            assert b(y,t[i])==a^c and b(t[i],t[j])==c and b(t[i],y)==a^c
assert len(lines)==19
print('38 field actions, 19 partitions of 40 charged and 45 silent lines')
def signature(A):return sum(b(A[i],1<<j)<<k for k,(i,j) in enumerate(edges))
words=[signature(A) for A in maps]
assert len(set(words))==38
for A,s in zip(maps,words):
    for i in range(8):
        for j in range(8):
            ans=b(A[i],1<<j)
            assert ans==(1 if i==j else ((J[i]>>j)&1) * int(maps[A].index(i)<maps[A].index(j)))
    assert tuple(x^(1<<k) for k,x in enumerate(A)) in maps
def rank(vs):
    a=set(vs);n=0
    while max(a):
        x=max(a)
        a={min(y,y^x) for y in a};n+=1
    return n
diffs={x^y for x in words for y in words}
assert rank(diffs)==7 and len(diffs)==128
fixed=next(K for K in combinations(range(12),7) if len({tuple(w>>k&1 for k in K) for w in words})==38)
@lru_cache(None)
def tree(s,d):
    if len(s)==1:return s[0]
    if len(s)>1<<d:return None
    for i in range(12):
        a=tuple(j for j in s if words[j]>>i&1)
        if a and len(a)<len(s):
            yes=tree(a,d-1)
            if yes is not None:
                no=tree(tuple(j for j in s if j not in a),d-1)
                if no is not None:return [i,no,yes]
t=tree(tuple(range(38)),6)
depths=[]
for j,w in enumerate(words):
    q=t;k=0
    while isinstance(q,list):
        q=q[1+((w>>q[0])&1)];k+=1
    assert q==j and k<=6
    depths.append(k)
print('38 maps, 19 inverse pairs, difference rank 7, all 128 differences')
print('seven fixed port pairs (1-based)',[(edges[i][0]+1,edges[i][1]+1) for i in fixed])
print('adaptive depth',sorted(Counter(depths).items()))
Path(sys.argv[1]).write_text(json.dumps(dict(edges=edges,orders=[''.join(str(i+1) for i in p) for p in maps.values()],words=words,fixed=fixed,tree=t),separators=(',',':'))+'\n')
