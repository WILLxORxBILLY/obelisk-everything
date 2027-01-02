"""Full-grade census, ordered positive-pair orbit, and actual named preparations."""
from itertools import combinations,product
from collections import Counter
import json
from pathlib import Path
assert __debug__
def save(name,p):
    Path('evidence/'+name+'.json').write_text(json.dumps(p,sort_keys=True,separators=(',',':'))+'\n')
E=tuple(1<<i for i in range(8));U=(14,13,11,7,16,32,64,128)
G=(22,41,73,134,97,146,148,104)
def bit(x,i):return x>>i&1
def xor(X):
    t=0
    for x in X:t^=x
    return t
def row(G,a):return xor(x for i,x in enumerate(G)if bit(a,i))
def table(G):
    R=[row(G,a)for a in range(1<<len(G))]
    assert len(set(R))==len(R) and all(not (k&x).bit_count()%2 for k,x in enumerate(R))
    return tuple(bytes((x&b).bit_count()&1 for b in range(len(R)))for x in R)
B=table(G)
def q(x):return (x.bit_count()+sum(bit(x,i)*bit(x,j)*B[1<<i][1<<j]for i,j in combinations(range(8),2)))%2
Q=tuple(map(q,range(256)))
R=tuple(i for i in range(256) if Q[i])
def hit(a,x):return x^a if B[a][x] else x
def full(n):
    P=table(tuple(1<<(i^1) for i in range(n)))
    V=range(len(P));L=len(V)
    F=[set() for _ in V];A=[set() for _ in V]
    for a,x in product(V,repeat=2):
        y=x^a if P[a][x] else x
        A[y].add(a)
        if P[a][x]:
            F[y].add(a)
            assert P[a][y] and y^a==x and P[x][y] and x!=a
            assert P[y]==bytes(s^t for s,t in zip(P[a],P[x]))
    assert all(len(t)==L for t in A) and not F[0]
    for y in range(1,L):
        assert F[y]=={a for a in V if P[y][a]} and len(F[y])==L//2
        assert set().union(*(F[z] for z in F[y]))==set(range(1,L))
        for a in range(1,L):
            assert len(F[y]&F[a])==(L//2 if a==y else L//4)
    print('Full rank',n,'positive ordered pairs',sum(map(len,F)),'candidate count',L//2,'unordered',L//4)
def move(X,i,j):
    assert B[X[i]][X[j]]
    return X[:j]+(X[i]^X[j],)+X[j+1:]
def roster(base,path):
    X=base;actions=[]
    for k in reversed(path):
        a=X[k]
        for j in range(8):
            if B[a][X[j]]:
                X=move(X,k,j);actions.append((k,j))
    return X,actions
def orbit(base):
    root=base[:2];paths={root:()};queue=[root]
    for a,x in queue:
        for k,p in enumerate(base):
            key=(hit(p,a),hit(p,x))
            if key not in paths:
                paths[key]=paths[a,x]+(k,);queue.append(key)
    assert set(paths)=={(a,x)for a,x in product(R,repeat=2)if B[a][x]}
    # Each step is now expanded into directed positive named hits on the changing roster.
    photos={}
    for (a,x),path in paths.items():
        X,W=roster(base,path)
        assert X[:2]==(a,x) and move(X,0,1)[1]==a^x
        photos[a,x]=len(W)
    print('Orbit',base[0],'ordered',len(paths),'max sweeps',max(map(len,paths.values())),'max hits before final contact',max(photos.values()))
    return paths
def witness(base,paths):
    # Two genuinely different input pairs. One cannot be obtained by reversing the other.
    a,x=base[:2];y=a^x
    n,b=min((len(p),b)for (b,c),p in paths.items()if b^c==y and b not in (a,x))
    return [dict(start=base,actor=t,old=t^y,prep=roster(base,paths[t,t^y])[1])for t in (a,x,b)]
def charged():
    assert len(R)==120 and all(Q[a]^Q[b]^Q[a^b]==B[a][b]for a,b in product(range(256),repeat=2))
    F={y:{a for a in R if B[a][y]}for y in R}
    assert all(len(h)==56 for h in F.values())
    common=Counter((B[a][b],len(F[a]&F[b]))for a,b in combinations(R,2))
    print('Charged common-positive counts',sorted(common.items()))
    assert min(n for _,n in common)>0
    for y,H in F.items():
        assert {a^b for a,b in product(H,repeat=2)}=={t for t in range(256)if not B[t][y]}
        assert set().union(*(F[z]for z in H))==set(R)
    rec={}
    for name,base in [('E',E),('U',U)]:
        P=orbit(base);rec[name]=witness(base,P)
        print(name,[(a['actor'],a['old'],a['prep'])for a in rec[name]])
    return rec
if __name__=='__main__':
    for n in (2,4,6,8):full(n)
    save('witness',charged())
