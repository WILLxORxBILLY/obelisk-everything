"""Independent full-coordinate checks. No hash compression or quotient decoding."""
from rotate import *
from functools import reduce

assert rank(G)==10 and not any((x&r).bit_count()%2 for x in G)
assert sum((x&r&~((2<<j)-1)).bit_count() for j,x in enumerate(G) if r>>j&1)%2==1
assert not r.bit_count()%2
live={G[0]};L=list(live)
for y in L:
    for i,g in enumerate(G):
        if y>>i&1 and y^g not in live:live.add(y^g);L.append(y^g)
assert live=={i for i in range(1,2048) if not (r&i).bit_count()%2}
assert all(reduce(int.__xor__,[y for y in Y if y>>j&1])==G[j] for j in range(11))
S=[]
for y in range(2048):
    x,b,_=run(G,y,W)
    assert x==r*((r&y).bit_count()%2)
    S.append(b)
assert sum(S[y] for y in Y)%2==1
print('reachable',len(live),'negative',sum(S[y] for y in live),'trace panel',sum(S[y] for y in Y))
# All letters are compulsory on the off-image guard 4.
for j in range(11):
    pool=[0]
    for x in pool:
        for i,g in enumerate(G):
            if i!=j and ((x&g).bit_count()%2)^(i==2) and (x^1<<i) not in pool:
                pool.append(x^1<<i)
    assert r not in pool
    print('omit',j,'reachable',len(pool))
def raw(names,fn):
    z=(0,)*len(names);seen={z};cur={z}
    for depth in range(1,23):
        nxt=set()
        for x in cur:
            for i,g in enumerate(G):
                a=tuple(t^((((t&g).bit_count()%2)^(i==j))<<i) for t,j in zip(x,names))
                if a not in seen:nxt.add(a)
        seen.update(nxt);cur=nxt
        assert list(map(int,Path(fn+'.txt').read_text().splitlines()[depth].split()))[:3]==[depth,len(cur),len(seen)]
    print('raw',names,len(seen),'at depth 22')
raw([2,7,10,5],'gate')
raw([2,7,10,6],'four')
raw([2,7,10,5,0],'five')
d=catalogue()
assert d['liveRank']==55 and d['panelRank']==11
# Recompute the dimension using direct sign tables on all nonzero live guards.
profiles=[]
for t in range(len(W)):
    word=W[t:]+W[:t]
    profiles.append(sum(run(G,h,word)[1]<<j for j,h in enumerate(L)))
assert rank(profiles)==55
print('full rotation rank',rank(profiles),'distinct',len(set(profiles)))
# A unit travel toll for actor 9. Check a shortest-path potential.
from heapq import heappush,heappop
dist={0:0};queue=[(0,0)]
while queue:
    t,x=heappop(queue)
    if t!=dist[x]:continue
    for j,g in enumerate(G):
        if ((g&x).bit_count()%2)^(j==2):
            y=x^(1<<j);a=t+(j==9)
            if a<dist.get(y,10000):dist[y]=a;heappush(queue,(a,y))
for x,t in dist.items():
    for j,g in enumerate(G):
        if ((g&x).bit_count()%2)^(j==2):assert dist[x^(1<<j)]<=t+(j==9)
assert dist[r]==10
print('minimum fork count',dist[r],'reachable',len(dist))
