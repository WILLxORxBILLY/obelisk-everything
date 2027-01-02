"""Closed-loop acquisition. Every walk checked on signed permutations, in path order."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from schedule import *
from joint import solve
def examine(q,root,T0,S0,anywhere):
 E,I,F=graph(q)
 n=len(S0);assert n==[62,65][q]
 D0=run(q,T0,S0,root)
 masks=[int(v,16)for v in D0['masks']]
 G={t:set()for e in E for t in e}
 A={t:set()for t in G}
 for i,(t,u)in enumerate(E):
    if D0['depth'][i]>=0:G[t].add(u);G[u].add(t)
    if i in T0:A[t].add(u);A[u].add(t)
 def edgeid(t,u):return I[edge(t,u)]
 def sign(p):return parity(masks[edgeid(x,y)]for x,y in zip(p,p[1:]))
 def walk(p):
    m=one
    for t,u in zip(p,p[1:]):m=mul(m,read((t,u)))
    return m
 def tri(t):
    return [sign([t,x,y,t]) for x,y in C(sorted(G[t]),2)if y in G[x]]
 counts={t:rank(tri(t))for t in G}
 r=max(counts.values());assert r==counts[root]==[61,63][q]
 alltri=[x for t in G for x in tri(t)]
 assert rank(alltri)==n-1
 paths0={root:[root]};todo=[root]
 for x in todo:
    for y in A[x]:
        if y not in paths0:paths0[y]=paths0[x]+[y];todo.append(y)
 paths1=[paths0[E[i][0]]+paths0[E[i][1]][::-1] for i in S0]
 assert list(map(len,paths1))==[4]*r+[5]*(n-r)
 assert [sign(p)for p in paths1]==[1<<i for i in range(n)]
 actual={i:one for i in T0}
 actual.update({i:walk(p)for i,p in zip(S0,paths1)})
 def fill(k,actual):
    f=F[D0['recipe'][k]];j=next(j for j,(h,s)in enumerate(f)if h==k)
    m=minus
    for i,s in f[j+1:]+f[:j]:m=mul(m,actual[i]if s>0 else inv(actual[i]))
    actual[k]=inv(m) if f[j][1]>0 else m
 for i in sorted(range(len(E)),key=lambda k:D0['depth'][k]):
    if D0['depth'][i]>0:fill(i,actual)
 for i,M in actual.items():
    x,y=E[i];assert M==walk(paths0[x]+paths0[y][::-1])
 # Canonical orientation twin for each missing quadrilateral. Each row is a linear
 # constraint in rooted seed coordinates. One seed toggled, all same-root triangles fixed.
 for i in range(r,n):
    assert all(not (v>>i)&1 for v in tri(root))
    assert (sign(paths1[i])>>i)&1
 print('root, triangle ranks, lengths',root,sorted(collections.Counter(counts.values()).items()),sum(len(v)-1 for v in paths1))
 # Now allow independently based tests in supplied tree frames.
 init=json.load(open('seeds.json'))[q][0]
 adj={t:{}for t in G}
 inc=[[]for e in E]
 for f in F:
    a=[i for i,s in f]
    for i in a:inc[i].append(a)
 known=set()
 def update(X):
    Q=list(X);known.update(X)
    for i in Q:
        x,y=E[i];adj[x][y]=adj[y][x]=i
        for f in inc[i]:
            m=[h for h in f if h not in known]
            if len(m)==1:known.add(m[0]);Q.append(m[0])
 update(init);freer=[]
 for k in anywhere:
    assert k not in known
    t,u=E[k]
    h={t:[t]};todo=[t]
    for x in todo:
        if u in h:break
        for y in sorted(adj[x]):
            if y not in h:h[y]=h[x]+[y];todo.append(y)
    freer.append(h[u]+[t]);update([k])
 assert len(known)==len(actual) and list(map(len,freer))==[4]*(n-1)+[5]
 assert rank(sign(p)for p in freer)==n
 assert any(sign(p)>>r for p in freer)
 print('mobile walks, cost',len(freer),sum(len(p)-1 for p in freer))
 if q:
    # Switch one read to an adjacent site, using the transported tree frame there.
    assert edgeid(3,2) in T0 and root==2
    B1={k:actual[k] for k in T0+S0[:-1]}
    def saturate():
        while True:
            last=len(B1)
            for f in F:
                miss=[i for i,s in f if i not in B1]
                if len(miss)!=1:continue
                j=next(j for j,(i,s)in enumerate(f)if i in miss)
                m=minus
                for i,s in f[j+1:]+f[:j]:m=mul(m,B1[i]if s>0 else inv(B1[i]))
                B1[miss[0]]=inv(m)if f[j][1]>0 else m
            if last==len(B1):break
    saturate()
    assert len(B1)==1404
    i,j,k=edgeid(1,4),edgeid(4,3),edgeid(3,1)
    assert i not in B1 and j in B1 and k in B1
    # Conjugating by the one-edge coordinate identification is free only in the
    # prealigned interface. Otherwise it takes two further moves on this path.
    observed=walk([2,3,1,4,3,2])
    B1[i]=mul(B1[k],mul(observed,B1[j]))
    assert B1[i]==actual[i]
    saturate()
    assert B1==actual and sign([1,4,3,1])>>64==1
    print('second station 3, triangle 3 1 4 3, recovered',len(B1))
 # Relative error coefficients in independent seed reads, conservative unfolding.
 L=[int(i in S0)for i in range(len(E))]
 for i in sorted(range(len(E)),key=lambda i:D0['depth'][i]):
    if D0['depth'][i]>0:L[i]=sum(L[k]for k,s in F[D0['recipe'][i]] if k!=i)
 print('max error coefficient',max(L),'distinct mobile starts',len({p[0]for p in freer}))
 D0.update(root=root,ranks=counts,walks=paths1,free=freer,err=L)
 return D0
if __name__=='__main__':
 d=[examine(q,*b)for q,b in enumerate(json.load(open('roots.json')))]
 Path('loops.json').write_text(json.dumps(d,separators=(',',':'))+'\n')
