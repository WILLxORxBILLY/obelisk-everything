"""A complete rank-four positive polar delivery plus signed role policy.
Coordinates are binary vectors 0..15, coefficients in lexicographic pair order.
No synthetic answers. A zero second endpoint in a stored question denotes Q(first).
"""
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
names=[reps[w] for w in sorted(reps)]+[(z,0) for z in E]
def bit(h,key):
    a,b=key
    return dot(h,role(a) if b==0 else wedge(a,b)<<4)
panels=[sum(bit(h,q)<<i for i,h in enumerate(worlds)) for q in names]
allPairs=(1<<280)-1
fibres=[1023<<(10*i) for i in range(28)]
def size(U):return U.bit_count()
# Free polar hits, paid polar misses and paid role answers. Every retained
# transition shrinks the set of possibilities, even when it costs zero.
@cache
def can(U,r):
    if size(U)<=1:return True
    if not r:return False
    if r<4 and any(size(U&L)>1<<r for L in fibres):return False
    for j,p in enumerate(panels):
        hi=p&U
        if hi and hi!=U and can(U^hi,r-1) and can(hi,r-(j>=35)):return True
    return False

# For the upper witness we further insist on exactly four positive polar calls.
def intersect(qs):
    t=allPairs
    for j in qs:t&=panels[j]
    return t
def covers(L):
    return [sum(1<<j for j in J) for J in combinations([i for i,p in enumerate(panels[:35]) if p&L],4) if intersect(J)==L]
C=[covers(L) for L in fibres]
assert all(len(t)==90 for t in C)
which={}
@cache
def choose(U,r,S):
    a=size(S)
    if not U or r<4-a or size(U)>1<<r:return False
    for i,L in enumerate(fibres):
        if U&L and (size(U&L)>1<<(r+a-4) or not any(S&c==S for c in C[i])):return False
    if size(U)==1:return True
    # Cheap relaxations prune the strategy search. Only the returned table is needed.
    if r-4+a<=2 and not can(U,r-4+a):return False
    for j,p in enumerate(panels):
        hi=p&U
        if not hi or hi==U:continue
        Sn=S|1<<j if j<35 else S
        if choose(U^hi,r-1,S) and choose(hi,r-1,Sn):
            which[U,r,S]=j
            return True
    return False
def construct():
    assert choose(allPairs,11,0)
    # Indices start at zero. HALT = -1, breach of the promise = -2.
    nodes=[]
    def add(U,r,S):
        if size(U)==1:
            if size(S)==4:return -1
            c=next(c for c in C[(U.bit_length()-1)//10] if S&c==S)
            j=next(j for j in range(35) if c>>j&1 and not S>>j&1)
        else:j=which[U,r,S]
        idx=len(nodes)
        nodes.append([])
        hi=U&panels[j]
        assert hi and r>0
        miss=add(U^hi,r-1,S) if hi!=U else -2
        hit=add(hi,r-1,S|1<<j if j<35 else S)
        nodes[idx]=[*names[j],miss,hit]
        return idx
    assert add(allPairs,11,0)==0
    return nodes
if __name__=='__main__':
    # Any nonconstant first polar question can be taken to (1,2) and
    # any first role to Q(1) by changing coordinates in the proof.
    for i in (0,35):
        assert not can(allPairs^panels[i],5)
        print('First zero at',names[i], 'leaves',size(allPairs^panels[i]),'unclearable at charged budget 5')
    print('Lower test',can.cache_info())
    nodes=construct()
    print('Policy records',len(nodes),'pointer bits',(len(nodes)+1).bit_length())
    Path(__file__).with_name('policy.json').write_text(json.dumps(nodes,separators=(',',':'))+'\n')
