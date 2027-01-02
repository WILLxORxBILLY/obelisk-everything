import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from split import *
for bm,c in patterns1():
 exc,omit,L,p=data(c)
 if len(exc)==2:assert ax.close(ax.base|{h for h in ax.active if actor(h)not in omit})[0]==ax.active
 for j,z in enumerate(vals(omit,L|{(x,) for x in U},p)):
    if (bm,j)not in ((1,4),(1,9),(11,14),(11,15)):continue
    i=1 if bm==1 else 3
    q={a:ss(i,z[a])for a in z}
    for x in sorted(omit):
        l={1^parity(q[y,] for y in a if y!=x)for a in triangles if x in a and len(set(a)&omit)==1 for t in g[a]&set(Ts[:10])if z[t]==i and any(all(k in ax.grid for k,s in paths[t][v])for v in paths[t].keys()&paths[a].keys())}
        q[x,],=l
    d={a:parity(q[y,]for y in a)for a in triangles}
    odd={a for a in triangles if d[a]}
    trips=[(a,b,c)for a in odd for b in g[a]&odd for c in g[a]&g[b]&odd if a<b<c]
    cl=set(sum(trips,()))
    print(bm,j,len(odd),len(trips),len(cl),[idx[t]for t in cl&set(Ts)],'even links',sum(len(g[a]-odd)for a in set(triangles)-odd))
    assert (len(odd),len(trips),len(cl))==(233,450,153)
    assert not any(g[a]-odd for a in set(triangles)-odd)
    assert all(any(set(w)<={a for a in odd if (a,t)in X}for t in paths[w[0]])for w in trips)
    for a in cl:
        assert all(any(all(t in paths[b]for b in w)for t in G for w in trips if a in w)for G in components(a))
    print('omitted',sorted(exc),'odd periods by actor type')
    print(sorted(collections.Counter((tuple(sorted(ax.kind[x]for x in a)),len(set(a)&omit),d[a])for a in triangles).items()))
    if j in (4,14):
        V0={v for e in E for v in e}
        def local(t):
            T=[w for w in trips if all(t in paths[a]for a in w)]
            h=[{a}for a in cl if (a,t)in X]
            for w in T:
                q=[p for p in h if p.intersection(w)]
                h=[p for p in h if p not in q]+[set.union(*q)]
            return max(h,key=len)
        group={t:local(t)for t in V0}
        print('local',sorted(collections.Counter(map(len,group.values())).items()))
        coverage=[len(group[t]&group[u]&set(carried(t,u))) for k,(t,u)in enumerate(E)if k in ax.active]
        assert min(coverage)>0
        print('coverage',len(coverage),min(coverage))
        for a in cl:
            assert all(any(a in group[t]for t in Q0)for Q0 in components(a))
        print('rigid union',len(cl|set(R0)),sum(a in cl or a in R0 for a,t in X))
