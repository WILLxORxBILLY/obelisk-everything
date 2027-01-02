"""Antiunitary coverage uses distinct coefficient systems. No recombination of twisted classes."""
import json,itertools
from pathlib import Path
from collections import Counter
M=json.loads(Path('data/machine.json').read_text())
G=M['G'];Q=set(G)
def b(x,y):return (x in Q)^(y in Q)^((x^y) in Q)
planes=sorted({tuple(sorted((a,c,a^c))) for a in G for c in G if b(a,c)})
U=(1<<len(planes))-1
V=list(range(1,256))
masks={i:sum(1<<j for j,(a,d,e) in enumerate(planes) if not b(a,i) and not b(d,i)) for i in V}
print('one orientation',sorted(Counter(x.bit_count() for x in masks.values()).items()))
# Any rank-three dual subspace meets the annihilator of every plane.
roster=list(range(1,8))
assert all(any(masks[a]>>i&1 for a in roster) for i in range(len(planes)))
print('witness',roster)
def solve(R,F,k,w):
    nodes[len(w)]+=1
    if not R:return w
    if not k:return
    cap=R.bit_count()
    gains=[((R&masks[i]).bit_count(),i) for i in F]
    if not gains:return
    best=max(gains)[0]
    if best*k<cap:return
    viable=[(n,i) for n,i in gains if n+(k-1)*best>=cap]
    viable.sort(reverse=True)
    cand=[i for n,i in viable]
    for j,(n,a) in enumerate(viable):
        if n*k<cap:break
        r=solve(R&~masks[a],cand[j+1:],k-1,w+[a])
        if r:return r
# Fix first and second placements only up to Witt's lemma on their span.
for k in range(4,7):
    nodes=Counter();found=None
    reps=set()
    for i in V:
        for j in V:
            if i==j:continue
            kind=(i in Q,j in Q,b(i,j))
            if kind in reps:continue
            reps.add(kind)
            found=solve(U&~(masks[i]|masks[j]),[a for a in V if a!=i and a!=j],k-2,[i,j])
            if found:break
        if found:break
    print('budget',k,'pairs',len(reps),'nodes',sorted(nodes.items()),'found',found,flush=True)
    if found:break
assert found is None and len(reps)==8
hot=[1,2,3,252,250,245,243]
def covered(L):
    u=0
    for a in L:u|=masks[a]
    return u
assert set(hot)<=Q and covered(hot)==U
print('charged optimum',hot,'private counts',[1120-covered([x for x in hot if x!=a]).bit_count() for a in hot])
ps=json.loads(Path('tomography/panels.json').read_text())
for s in ['five','six','ten']:
    I=sorted({x for d in ps['schemes'][s] for x in d['word']})
    r=U^covered(I)
    extras=next((u for k in range(1,4) for u in itertools.combinations(G,k) if not r&~covered(u)),None) if r else ()
    print(s,len(I),'missed',r.bit_count(),'least extra through three',extras)
# Independent finite check on pair symmetry: the eight native turns suffice.
left={(a,c) for a in V for c in V if a!=c};pairs={}
while left:
    a,c=min(left);left.remove((a,c))
    key=(int(a in Q),int(c in Q),int(b(a,c)))
    assert key not in pairs
    todo=[(a,c)]
    for i,j in todo:
        for z in [1<<k for k in range(8)]:
            t=i^(z*b(z,i)),j^(z*b(z,j))
            if t in left:left.remove(t);todo.append(t)
    pairs[key]=len(todo)
assert len(pairs)==8
print('pair orbits',sorted(pairs.items()))
