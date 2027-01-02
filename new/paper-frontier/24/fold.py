import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from base24 import *
from collections import Counter
def star0(t):return {i for i in ax.active if t in E[i]}|{h for a in triangles if (a,t)in X for h,s in paths[a][t]}
V0=[t for t in range(1,256)if not Q(t)]
W={t:star0(t)for t in V0}
def merge(ts):
 history=[]
 par={};ar=set()
 def find(t):
    while t!=par[t]:par[t]=par[par[t]];t=par[t]
    return t
 def join(t,u):
    a,b=sorted((find(t),find(u)));assert a[0]==b[0]
    if a!=b:par[b]=a;return 1
    return 0
 for t in ts:
    for i in W[t]:
        x,y=E[i]
        for v in (x,y):par[v,t]=(v,t)
        ar.add(((x,t),(y,t)))
 for t,u in C(ts,2):
    if edge(t,u)in I and I[edge(t,u)]not in J:
        join((t,u),(t,t));join((u,t),(u,u))
 while True:
    lines=collections.defaultdict(dict);changed=0
    for a,b in ar:
        for x,y in [(find(a),find(b)),(find(b),find(a))]:
            if y[0]in lines[x]:changed+=join(lines[x][y[0]],y)
            lines[x][y[0]]=y
    if changed:continue
    ar={(find(a),find(b))for a,b in ar};n=len(ar)
    history.append((len(lines),n))
    for x,N in lines.items():
        t=x[0]
        for u,v in C(N,2):
            if edge(u^t,v^t)not in Pset:continue
            j,k=N[u],N[v];w=t^u^v
            for m,l in ((j,k),(k,j)):
                if w in lines[m]:ar.add(edge(lines[m][w],l))
    if len(ar)==n:return lines,history,{t:find((t,t))for t in ts}
A=[t for t in V0 if ax.kind[t]==(2,2)]
near=collections.defaultdict(list)
for f in F:
 h={i for i,y in f}
 for i in h:near[i].append(h)
def patch(ts):
 seen={ts[0]}
 for _ in ts:seen.update({u for u in ts if any(edge(u,t)in I and I[edge(u,t)]not in J for t in seen)})
 assert seen==set(ts)
 for t in ts:
    strong=[a for a in R0 if (a,t)in X]
    assert any(h in g[a]for a,h in C(strong,2))
    for u in ts:
        if edge(t,u)in I and I[edge(t,u)]not in J:
            assert check3(gr(carried(t,u)))
 L,history,ctr=merge(ts)
 u=ts[0]
 d={t:r for r in sorted(L,key=lambda x:len(L[x]))for t in [r[0]]}
 d.update(L[ctr[u]]);d[u]=ctr[u]
 b={t:h for t,h in d.items()if len(L[h])>=18 or t in L[ctr[u]]or t==u}
 s={I[edge(t,v)]for t,r in b.items()for v,y in L[r].items()if y==b.get(v)}
 assert W[u]<=s and rank(Z[a][u]for a in triangles if (a,u)in X)==61
 assert all(i in ax.active for i in s)
 initial=len(s);forest=[];waves=[]
 def close(first):
    # Parallel waves. Each row read before its unique unknown is added.
    q=list(first)
    while q:
        plus=set()
        for i in q:
            for f in near[i]:
                if len(f-s)==1:plus.update(f-s)
        if not plus:return
        s.update(plus);waves.append(len(plus));q=list(plus)
 close(s)
 while len({t for i in s for t in E[i]})<135:
    v={t for i in s for t in E[i]}
    i=next(i for i in sorted(ax.active)if len(set(E[i])&v)==1)
    s.add(i);forest.append(i);close([i])
 assert s==ax.active
 assert initial+len(forest)+sum(waves)==2513
 return dict(ts=ts,history=history,initial=initial,forest=forest,waves=waves)
patterns0=json.load(open('patches.json'))
if __name__=='__main__':
 print(json.dumps([patch(ts)for ts in patterns0],separators=(',',':')))
