"""Simulate all cyclic starts on a polarization basis, directly check one full sheet."""
from stock import *
from collections import Counter
def response(w,y):
    x=N=C=0
    for i in w:
        if p(G[i]&x)^(y>>i&1):
            N^=p((G[i]&x)>>i)
            C^=(x>>i)&1
            x^=1<<i
    assert x==p(y&r)*r
    return N,C,N^C
def analyze():
    _,depth=closure(G)
    pool={v^r for v in depth if depth[v]<=4}
    lines=sorted((a,b,a^b)for a,b in it.combinations(sorted(pool),2)if a^b in pool and a^b>b)
    assert not any(all(x^v in pool for x in L)for L in lines for v in pool)
    d={1<<j:0 for j in range(11)}
    for a,b,c in fixed()['dag']:
        assert a^b==c and dot(G,a,b)
        d[c]=1+max(d[a],d[b])
    assert max(d.values())==5
    basis=[1<<i ^ (4 if r>>i&1 else 0) for i in range(11) if i!=2]
    pairs=list(it.combinations(range(10),2))
    tests=basis+[basis[i]^basis[j]for i,j in pairs]
    sig=[];pol=[];rows=[]
    for i in range(169):
        w=W[i:]+W[:i]
        Z=list(zip(*(response(w,y) for y in tests)))
        code=[sum(b<<j for j,b in enumerate(z))for z in Z]
        polar=[sum((z[j]^z[k]^z[10+l])<<l for l,(j,k) in enumerate(pairs))for z in Z]
        assert polar[0]==polar[1] and not polar[2]
        sig.append(code);pol.append(polar)
        rows.append([str(t)for t in code])
    pop=[response(W,y) for y in range(2048) if y and not p(y&r)]
    assert all(response([i,i],y)==(0,(y>>i)&1,(y>>i)&1) for y in tests for i in range(11))
    return dict(sizes=sorted(Counter(depth.values()).items()),lines4=len(lines),masks=tests,
           ranks=list(map(rank,zip(*sig))),polarRanks=list(map(rank,zip(*pol))),
           distinct=[len(set(z))for z in zip(*sig)],weights=list(map(sum,zip(*pop))),readings=rows)
if __name__=='__main__':print(json.dumps(analyze(),separators=(',',':')))
