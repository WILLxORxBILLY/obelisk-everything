"""Unbounded-language product reachability. Bit i means table i is required bijective."""
from itertools import product,permutations
from collections import Counter
up=[(0,1),(0,2),(1,3),(2,3)]
edges=up+[(v,u)for u,v in up]
adj=[[(j,v)for j,(a,v) in enumerate(edges)if a==u]for u in range(4)]
def works(w):
    todo=[(0,0,False)]
    seen=set(todo)
    while todo:
        v,x,bad=todo.pop()
        for j,u in adj[v]:
            q=(u,w[j][x],bad or j>=4)
            if q not in seen:
                seen.add(q)
                todo.append(q)
    return all((v,x,not bad)not in seen for v,x,bad in seen)
tables=list(product(range(2),repeat=2))
good=set()
for w in product(tables,repeat=8):
    if works(w):good.add(w)
assert len(good)==8
masks={sum((len(set(t))==2)<<i for i,t in enumerate(w))for w in good}
assert masks=={15}
print('two states 65536 tables, legal',len(good),'bijective masks',sorted(masks))
counts=Counter()
for mask in range(256):
    # enumerate all required paths through length four
    J=[j for j in range(8)if mask>>j&1]
    paths=[(v,)for v in range(4)]
    b=[1]*4
    for _ in range(4):
        paths=[p+(v,) for p in paths for j,v in adj[p[-1]]if j in J]
        for p in paths:
            b[p[-1]]=max(b[p[-1]],1+sum(x>y for x,y in zip(p,p[1:])))
    if paths:
        counts['infinite']+=1
        assert mask&240
        continue
    M=1+max(b)
    counts[M]+=1
    assert (M==2)==any((mask&k)==mask for k in masks)
    w=[]
    for j,(u,v)in enumerate(edges):
        if j in J:
            k=int(j>=4)
            assert b[v]>=b[u]+k
            w.append(tuple((x+k)%M for x in range(M)))
        else:w.append(tuple(int(j>=4 or x>0)for x in range(M)))
    assert works(w)
print('exact minimum for 256 direction sets',dict(counts))

def payload(b,J,d,retain):
    # Explore side-state, input, vertex and excess flag jointly from all seeds.
    size=1 if not retain else d
    blocks=[d+size+d*(x-1)for x in b]
    M=max(blocks)
    todo=[(0,x,x,False)for x in range(d)]
    seen=set(todo)
    while todo:
        u,x,label,bad=todo.pop()
        assert x<blocks[u] and (x>=d)==bad
        if not bad or retain:assert x%d==label
        for j,v in adj[u]:
            if j in J:y=(x+d*int(j>=4))%M
            elif bad or j>=4:y=d+(x%d if retain else 0)
            else:y=x
            q=(v,y,label,bad or j>=4)
            if q not in seen:seen.add(q);todo.append(q)
    return M

runs=0
for mask in range(256):
    J=[j for j in range(8)if mask>>j&1]
    b=[1]*4
    for _ in range(4):
        prev=b.copy()
        for j in J:
            u,v=edges[j]
            b[v]=max(b[v],prev[u]+int(j>=4))
    if b!=prev:continue
    for d in (2,3,7):
        for retain in (0,1):
            runs+=1
            assert payload(b,J,d,retain)==d*max(b)+(d if retain else 1)
assert runs==474
print('PASS',runs,'payload tables including rejection retention')
