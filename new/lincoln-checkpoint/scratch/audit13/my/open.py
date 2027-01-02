# Laws that see which meanings are present, from an OPEN start on two pairs. At each world a nameless law may choose any union of the kinds of other pairs (orbits under the symmetries of that world).
import itertools
from collections import Counter
exec(open('/tmp/claude-0/s/717049487620/scratchpad/audit13/my/counts.py').read().split("rng=random")[0])
b,G=mk(2)
def canon(S): return min(tuple(sorted(g[x] for x in S)) for g in G)
def kinds(S):
    st=[g for g in G if all(g[x] in S for x in S)]; left={(u,v) for u in S for v in S if b[u][v]}; out=[]
    while left:
        u,v=next(iter(left)); o={(g[u],g[v]) for g in st}; left-=o; out.append(o)
    return out
memo={}
def ends(c):
    """worlds in which some nameless law comes to rest (no new meaning any more), starting at c; and whether an act is made there"""
    if c in memo: return memo[c]
    S=set(c); K=kinds(S); res=set(); memo[c]=res
    for r in range(len(K)+1):
        for ch in itertools.combinations(K,r):
            new={u^v for o in ch for u,v in o}-S
            if not new: res.add((c,'acts' if ch else 'rests'))
            else: res|=ends(canon(S|new))
    return res
# four in a row: a-b, b-c, c-d other
def row(n):
    for t in itertools.permutations(range(1,16),n):
        if all(b[t[i]][t[j]]==(abs(i-j)==1) for i in range(n) for j in range(n) if i!=j): return t
starts={'x, y (one pair)':(1,4),'four in a row':row(4)}
xy=(1,4); zw=(2,8); starts['two separate pairs x,y and z,w']=xy+zw; starts['x,y,x+y and z,w']=xy+(5,)+zw
for name,s in starts.items():
    memo.clear(); c=canon(s); T=reach(s,b); K=kinds(set(c)); e=ends(c)
    full=lambda w: len(w)==len(T)
    print(name,'| meanings',len(s),'reach',len(T),'| kinds of other pair at the start',len(K),'| end worlds: closed',sorted({(len(w),a) for w,a in e if full(w)}),'open',sorted({(len(w),a) for w,a in e if not full(w)}), '| number of different open end worlds',len({w for w,a in e if not full(w)}),'| worlds met',len(memo))
# the law of CHAIN 81 "act while fewer than five things are present", read on meanings
S=set(starts['four in a row']); n=0
while len(S)<5:
    S|={u^v for u in S for v in S if b[u][v]}; n+=1
print('"act while fewer than five meanings are present", four in a row: rounds',n,'meanings',len(S),'of',len(reach(S,b)),'closed',len(S)==len(reach(S,b)))
# smallest law that closes nothing: act only if exactly the start's number of meanings is present and only on the middle pair
