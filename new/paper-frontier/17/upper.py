"""Check settings against every ordered test, including charts and inverse sides."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from panels import *
from joint import E,actual
assert __debug__ and E==actual(8)
assert len(U)==70 and len(P)==1195 and set(settings)==set(U)
assert all(Q(a)for a in U)
masks=[sum(B[i][1<<k]<<k for k in range(8))for i in range(256)]
assert len(set(masks))==256
for a,(x,y,f) in settings.items():
 assert x in range(8) and y in range(8) and f in masks
 assert dot(x,y)==dot(a,f)
for a,c in P:
 x,y,f=settings[a];u,v,g=settings[c]
 assert dot(x,v)^dot(u,y)^dot(c,f)^dot(a,g)==1
rows=[];seen=set();used=set()
for j,Y in enumerate(A):
 count=loss=0
 for t,a,c in addresses(Y):
    seen.add((t,a,c))
    for u in square(t,a,c):
        for p in range(8):
            for s in range(2):
                def act(w,h,strip=False):
                    r,i,k=w
                    assert B[h][r]
                    used.add(edge(r,r^h))
                    return move(r,h,i,k,strip)
                w=u,p,s
                r=act(w,a);v=act(w,c)
                assert act(r,a)==act(v,c)==w
                l,h=act(r,c),act(v,a)
                assert l==(h[0],h[1],h[2]^1)
                loss+=int(act(act(w,a,True),c,True)==act(act(w,c,True),a,True))
                count+=1
 rows.append([j,count,loss])
stats=[]
for q in (0,1):
 edges,I,F=graph(q);T,parts=tree(edges)
 stats.append([len(parts[0]),len(edges),len(F),len(edges)-len(set(i for f in F for i,s in f))])
 assert len(parts)==1 and {edges[i]for f in F for i,_ in f}<=used
 for t,v in edges:
    for p in range(8):
        for s in range(2):
            w=move(t,t^v,p,s)
            assert w[0]==v and move(v,t^v,*w[1:])==(t,p,s)
assert len(used)==4480-sum(row[3]for row in stats) and len(seen)==19120
print(json.dumps(dict(L=L,table=settings,anchors={a:masks.index(f)for a,(_,_,f) in settings.items()},B=masks[:1]+[masks[1<<i]for i in range(8)],counts=rows,stats=stats,charges=list(map(Q,range(256))))))
