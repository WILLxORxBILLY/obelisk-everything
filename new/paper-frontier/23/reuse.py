"""Smallest failure of reusing local tensor factors on links at one grade."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from ground import *
m=json.load(open('colors.json'))
d,b,e=[{a:sum(row[U.index(x)]for x in a)%2 for a in triangles} for row in m]
def p(a,h):return 1^(d[a]*b[h])^(d[h]*b[a])
def verify():
 assert all(d[a] and not e[a]and not any(p(a,h)for h in g[a])for a in Ts[:10])
 assert all(not d[a] and b[a]for a in Ts[10:])
 assert all(sum(row[U.index(actor(i))]for i,s in f)%2==0 for row in m for f in F)
 # For each name allow I=(0,0), J=(1,1), or either reflection X,Z.
 def tags(a):
    if e[a]:return [(1,0),(0,1)]
    if any(p(a,h)for h in g[a]):return [(1,1)]
    return [(0,0)]
 def ok(a,h,x,y):return (x[0]*y[1]^x[1]*y[0])==p(a,h)
 def works(T):
    return any(all(ok(a,h,r[i],r[j])for i,a in enumerate(T) for j,h in enumerate(T[:i]) if h in g[a])for r in product(*map(tags,T)))
 pairs=[(a,h)for a in triangles for h in g[a]if a<h]
 assert all(works(v)for v in pairs)
 triples=[(a,h,j)for a,h in pairs for j in g[a]&g[h] if h<j]
 assert all(works(v)for v in triples)
 # Simultaneously toggling X,Z at every node is a symmetry.
 # Thus joins at one vertex always succeed. Look for a four-cycle.
 print('pairs and triangles',len(pairs),len(triples))
 def conflict(t,allow):
    T={a for a in triangles if e[a]and t in paths[a]}
    best=None
    adj={v:sorted(g[v]&T)for v in T}
    for a in sorted(T):
        q=[(a,0)];w={(a,0):[a]}
        for u,y in q:
            if best and len(w[u,y])>=len(best):break
            for v in adj[u]:
                z=y^p(u,v)
                if v in g[a]and p(a,v)and not z:
                    best=w[u,y]+[v];break
                if (v,z)not in w and (allow or not z):
                    w[v,z]=w[u,y]+[v];q.append((v,z))
    return best
 for allow in [False,True]:
    bad={t:conflict(t,allow)for t in range(1,256)if not Q(t)}
    print('shortest cycle lengths, allow any odd sum',allow,sorted(collections.Counter(len(v or [])for v in bad.values()).items()))
    n,t=min((len(q),t)for t,q in bad.items()if q)
    assert len(bad)==135 and all(len(q)==5 and len(set(q))==5 for q in bad.values())
    if not allow:assert all([p(a,h)for a,h in around(q)]==[0,0,0,0,1] for q in bad.values())
    assert not works(bad[t])
    print('grade and cycle',t,bad[t])
    print('tags',[(d[a],b[a],e[a])for a in bad[t]])
    if not allow:assert bad[t]==[(124,185,197),(84,176,228),(91,134,221),(84,177,229),(62,157,163)]
if __name__=='__main__':verify()
