"""Five symbols of one stride lane. Every permitted append is possible."""
from itertools import combinations
from collections import Counter
from pathlib import Path
import json
assert __debug__
def sig(x,m):return 1-2*((x&m).bit_count()%2)
def letter(x):
    s=sig(x,45)
    q=(1-sig(x,5))//2+(x>>5)*2
    r=(1-sig(x,17))//2+1-sig(x,34)
    return [s*int(i in (q,4+r)) for i in range(8)]
cost=[letter(x) for x in range(64)]
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def neg(a):return tuple(-x for x in a)
zero=(0,)*8
def discover(start,x,seen=0,path=(),t=zero):
    if x<start:return
    if seen>>x&1:
        if x==start:yield path,t
        return
    for e in (x,x+32):
        yield from discover(start,e>>1,seen|1<<x,path+(e,),add(t,cost[e]))
def potentials(E):
    M={}
    for e in E:
        i,j=e%32,e>>1
        M.setdefault(i,[]).append((j,cost[e]))
        M.setdefault(j,[]).append((i,neg(cost[e])))
    G={};roots=[]
    for i in sorted(M):
        if i in G:continue
        roots.append(i);Q=[i];G[i]=zero
        for x in Q:
            for y,r in M[x]:
                b=add(G[x],r)
                if y in G:
                    if b!=G[y]:return None
                else:G[y]=b;Q.append(y)
    return G,roots
good=[];allcy=Counter()
for k in range(32):
    for w,t in discover(k,k):
        assert len({e%32 for e in w})==len(w)
        allcy[len(w)]+=1
        if t==zero:good.append(w)
assert sum(allcy.values())==30176 and len(good)==466
P=[potentials(w)[0]for w in good]
G=[set()for _ in good]
for i,j in combinations(range(len(P)),2):
    a,b=P[i],P[j]
    if len({add(a[x],neg(b[x]))for x in a.keys()&b.keys()})<=1:G[i].add(j);G[j].add(i)
def cliques(candidates,L=()):
    if L:yield L
    for j in sorted(candidates):
        candidates.remove(j)
        yield from cliques(candidates&G[j],L+(j,))
found=Counter();menus={}
for C in cliques(set(range(len(G)))):
    found[len(C)]+=1
    E=tuple(sorted({x for i in C for x in good[i]}))
    if E in menus:continue
    z=potentials(E)
    if not z:continue
    labels,roots=z
    menus[E]=dict(E=E,V=len(labels),dim=len(E)-len(labels),parts=len(roots),witness=C)
L=list(menus.values())
optimal=[k for k,z in enumerate(L) if len(z['E'])==30]
best=[k for k,z in enumerate(L) if not any(set(z['E'])<set(b['E'])for b in L)]
print('Simple, cancelling, cliques, distinct menus, inclusion maximal',sum(allcy.values()),len(good),sorted(found.items()),len(L),len(best))
print('Cancelling by length',sorted(Counter(map(len,good)).items()))
print('Prices',sorted(Counter((t['V'],len(t['E']),t['parts'])for t in L).items()))
assert max(z['V']for z in L)==28 and max(len(z['E'])for z in L)==30 and max(z['dim']for z in L)==2
for k in optimal:
    z=L[k];A=set(z['E'])
    z.update(potential=potentials(A)[0],cycles=[i for i,x in enumerate(good) if set(x)<=A],
        branch=[x for x in range(32)if x in A and x+32 in A])
    print('Maximal coverage',k,z['branch'],z['cycles'])
K={}
for row in Path('tours.log').read_text().splitlines():
    key,*r=row.split()
    if key=='best':word=list(map(int,r[1]))
    if key=='inventory':K[int(r[0])]=int(r[1])
assert K=={0:59117762,1:7622740,2:356566,3:11358,4:424,5:14}
w=word*2
edges=[sum(w[i+j]<<j for j in range(6))for i in range(64)]
assert sorted(edges)==list(range(64))
p=zero;D={};ids=[]
for i,e in enumerate(edges):
    ids.append(D.setdefault((e%32,p),len(D)));p=add(p,cost[e])
assert p==zero and len(D)==59
pairs=[[ids.index(i),63-ids[::-1].index(i)] for i in sorted(set(ids)) if ids.count(i)==2]
print('One of fourteen orders, equal states at',pairs)
Path('menus.json').write_text(json.dumps(dict(all=dict(sorted(allcy.items())),loops=good,menus=L,optimal=optimal,maximal=best,
    tour=dict(counts=K,word=word,edges=edges,state=ids,pairs=pairs)),separators=(',',':'))+'\n')
