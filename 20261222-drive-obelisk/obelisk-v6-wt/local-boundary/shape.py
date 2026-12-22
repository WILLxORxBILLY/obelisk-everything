import json,random
from pathlib import Path
from itertools import combinations,permutations
from collections import deque
M=json.loads(Path('sharp57.json').read_text())
def generators():
 rng=random.Random(571)
 best=64
 for it in range(10000):
    S=set([0]);G=[];w=[]
    while len(S)<64:
        x=rng.choice(sorted(set(range(64))-S));S.add(x);G.append(x)
        while True:
            old=len(S)
            for t in M:
                if len(S.intersection(t))==2:
                    a,b=sorted(S.intersection(t));w.append((a,b,a^b));S.add(a^b)
            if len(S)==old:break
    if len(G)<best:
        best=len(G);ans=G,w
    if best==8:break
 return ans
def paths():
 G,W=generators()
 def pair(a,b):return a*64+b
 def rev(a):return a%64*64+a//64
 def turn(x,y):return pair(y//64,x//64),pair(y%64,x%64)
 parent=list(range(4096));cl=[[i] for i in parent];q=deque()
 graph=[[] for i in parent]
 proof={}
 def union(a,b,why):
    g,h=parent[a],parent[b]
    if g==h:return
    if len(cl[h])>len(cl[g]):g,h=h,g
    for v in cl[h]:parent[v]=g
    cl[g].extend(cl[h]);cl[h]=[]
    q.append((a,b))
    graph[a].append(b);graph[b].append(a)
    proof[(a,b)]=why
 def path(a,b):
    prev={a:None};todo=[a]
    while b not in prev:
        x=todo.pop()
        for y in graph[x]:
            if y not in prev:todo.append(y);prev[y]=x
    s=[]
    while b!=a:
        s.append((prev[b],b));b=prev[b]
    return s[::-1]
 for a in range(1,64):union(a*65,0,('sq',));union(a,a*64,('unit',))
 for t in M:
    for a,b,c in permutations(t):union(pair(a,b),c,('line',))
 while q:
    a,b=q.popleft()
    union(rev(a),rev(b),('rev',[(a,b)]))
    for x in [a,b]:
        for y in cl[parent[x]].copy():
            u,v=turn(x,y)
            if parent[u]!=parent[v]:union(u,v,('turn',path(x,y)))
 assert all(parent[i]==parent[rev(i)] for i in parent) and all(parent[i]==parent[rev(i)] for i in range(4096))
 targets=[path(pair(a,b),pair(b,a)) for a,b in combinations(sorted(G),2)]
 needed=set()
 def keep(e):
    if e not in proof:e=e[::-1]
    if e in needed:return
    needed.add(e)
    for r in proof[e][1:]:
        for j in r:keep(j)
 for p in targets:
    for e in p:keep(e)
 return sorted(G),W,{e:why for e,why in proof.items() if e in needed},targets
if __name__=='__main__':
 G,W,proof,targets=paths();print(G,len(W),len(proof),len(targets))
