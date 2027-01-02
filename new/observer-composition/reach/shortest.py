"""No controller as evidence. Count words backward in the terminal frame."""
from shapes import *
def solve(start):
    d={x:0 for x in start};order=list(start)
    for u in order:
        for k in P[u].values():
            v=O[k][2]
            if v not in d:
                d[v]=d[u]+1;order.append(v)
    assert len(d)==1242
    dep=max(d.values())
    h=[[int(v in start) for v in range(len(V))]]
    for j in range(dep+1):
        h.append([sum(h[j][O[k][2]] for k in P[v].values())
                  - ((len(P[v])-int(j>1))*h[j-1][v] if j else 0)
                  for v in range(len(V))])
        assert min(h[-1])>=0
    ways={};size={};paths={}
    for v in order:
        a=[(e,O[k][2],k) for e,k in P[v].items() if d[O[k][2]]<d[v]]
        ways[v]=sum(ways[u]for e,u,k in a)if a else 1
        assert all(h[t][v]==0 for t in range(d[v]))
        assert h[d[v]][v]==ways[v] and ways[v]>0
        if ways[v]!=1:continue
        size[v]=1;paths[v]=[]
        if not a:continue
        assert h[d[v]+1][v]>0
        (e,u,k),=a
        assert rev[k] in good and u in paths
        size[v]=size[u]*len(O[rev[k]][1])
        paths[v]=paths[u]+[rev[k]]
    print('roots',start)
    data=[]
    for m in range(dep+1):
        sub=[v for v in order if d[v]==m]
        loc=[v for v in sub if v in paths]
        entry=(m,len(sub),len(loc),sum(size[v]for v in loc))
        data.append(entry)
        print(*entry)
    print('unique',len(paths),sum(size.values()))
    if start==roots:
        assert [len(paths),sum(size.values())]==[67,4322]
        assert [v for v in paths if d[v]==7]==[1225]
        assert [a[1225] for a in h[:9]]==[0]*7+[1,150]
        print('tree at depths 7,8',h[7][1225],h[8][1225])
        for v in roots:assert h[1][v]==h[2][v]==0<h[3][v]
        save('shortest',dict(layers=data,unique=sorted(paths),distance=[d[v]for v in range(len(V))],
             minimum=[ways[v]for v in range(len(V))],oneMore=[h[d[v]+1][v]for v in range(len(V))]))
for start in (roots[:1],roots[1:],roots):solve(start)
