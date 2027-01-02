"""Construct with only the ten ordered cases, signed lift and eight actors as geometry input."""
from roots import *
from itertools import combinations
import os
D=Path(os.environ['OUT'])
# Recompute charges and distances. Keep one path, count all geodesics.
dual=[m for m in range(1,1024) if all((m&M[a]).bit_count()%2==0 for a in E)]
local=[v for v in axes if any(M[v]&~m==0 for m in dual if m.bit_count()==5)]
paths={v:[v,[],0] for v in local};ways={v:1 for v in local}
todo=deque(local)
while todo:
    v=todo.popleft()
    for a in E:
        u=T(a,v)
        if u not in paths:
            r,route,s=paths[v]
            paths[u]=[r,route+[a],s^(B(a,v)&coc(a,v))]
            todo.append(u);ways[u]=0
        if len(paths[u][1])==1+len(paths[v][1]):ways[u]+=ways[v]
d={v:len(paths[v][1]) for v in axes}
assert all(d[T(a,v)]<=d[v]+1 for a in E for v in axes)
# Every exterior transversal plus its center is a nine-point ovoid.
ov={v:[] for v in axes}
def clique(S,R):
    if len(S)==9:
        for v in S:ov[v].append(tuple(z for z in S if z!=v))
        return
    while len(S)+len(R)>=9:
        x=R.pop()
        clique(S+[x],[v for v in R if B(x,v)])
clique([],sorted(axes,reverse=True))
assert all(len(z)==64 for z in ov.values())
# Build planes from pairwise orthogonality on a single perpendicular quotient.
x=min(axes)
def rep(y):return min(y,y^x)
W=sorted({rep(y) for y in axes if y!=x and not B(x,y)})
def plane(t):
    a,b,c=t
    return tuple(sorted({a,b,c,rep(a^b),rep(a^c),rep(b^c),rep(a^b^c)}))
planes=sorted({plane(t) for t in combinations(W,3) if all(not B(u,v) for u,v in combinations(t,2)) and rep(t[0]^t[1])!=t[2]})
assert len(planes)==30 and all(len(p)==7 for p in planes)
def options(p):
    for a,b,c in combinations(p,3):
        if rep(a^b)!=c:
            s=(1<<a)|(1<<b)|(1<<c)
            yield s,sum(1<<y for y in p)^s
bases=[]
def fill(rows,S,N):
    if not rows:
        panel=tuple(z for v in W if S>>v&1 for z in (v,v^x))
        assert len(panel)==30
        bases.append(panel);return
    Q=[[(a,b) for a,b in r if not a&N and not b&S] for r in rows]
    for a,b in Q.pop(min(range(len(Q)),key=lambda i:len(Q[i]))):fill(Q,S|a,N|b)
fill([list(options(p)) for p in planes],0,0)
assert len(set(bases))==len(bases)==672
transport={x:bytes(V)};todo=deque([x])
while todo:
    v=todo.popleft()
    for t in turns:
        if t[v] not in transport:transport[t[v]]=transport[v].translate(t);todo.append(t[v])
assert set(transport)==set(axes)
def price(panel):return sum(d[v] for v in panel)
def tally(family,k):return Counter(price(p) for p in family if max(d[v] for v in p)<=k)
def conv(a,b):return Counter({z:sum(v*b[z-i] for i,v in a.items()) for z in {x+y for x in a for y in b}})
profiles={};hist={3:Counter(),4:Counter()};winners=[];best=999
for v in axes:
    g=transport[v];pairs=[tuple(g[i] for i in b) for b in bases]
    left=min(map(price,pairs));right=min(map(price,ov[v]))
    profiles[v]=[left,right]
    for k in hist:
        a=tally(pairs,k);b=tally(ov[v],k)
        hist[k].update(conv(a,b))
        profiles[v].append([dict(sorted(a.items())),dict(sorted(b.items()))])
    if left+right<best:winners=[];best=left+right
    if left+right==best:
        winners.extend((v,sorted(p),sorted(o)) for p in pairs if price(p)==left for o in ov[v] if price(o)==right)
import math
print('ovoids',sum(map(len,ov.values()))//9,'assignments',len(bases),'prices',len(axes)*(64+len(bases)))
for k,z in hist.items():print('depth',k,'panels',sum(z.values()),'minimum',min(z),'ties',z[min(z)])
result=[]
for v,p,o in sorted(winners):
    panel=p+o
    w=math.prod(ways[i] for i in panel)
    result.append(dict(center=v,pairs=price(p),exterior=price(o),paths=w,plan=[[i,*paths[i]] for i in panel]))
    print('winner',v,price(p),price(o),Counter(d[i] for i in panel),w)
for f,data in [('profiles',profiles),('minima',result),('hist',hist)]:
    (D/(f+'.json')).write_text(json.dumps(data,sort_keys=True)+'\n')
