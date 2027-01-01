"""All pair and triple comparison tables. Independent formal parents."""
from itertools import permutations,product,combinations
from collections import Counter
import json
def parity(a):return a.bit_count()%2
def tensor(n,mask):
    g=[1<<(i^1) for i in range(2*n)]
    for a,b in combinations(range(n),2):
        p=mask&15;mask>>=4
        for i,j in product(range(2),repeat=2):
            if p>>(i*2+j)&1:
                g[2*a+i]^=1<<(2*b+j)
                g[2*b+j]^=1<<(2*a+i)
    return tuple(g)
def orbit(g):
    n=len(g)//2
    for p in permutations(range(n)):
        for z in product(range(2),repeat=n):
            s=[2*i+(j^z[i]) for i in p for j in range(2)]
            yield tuple(sum((g[x]>>y&1)<<k for k,y in enumerate(s)) for x in s)
def search(g):
    n=len(g)//2
    # Ordered involutions 0..5. For right multiplication commute across higher indices.
    mul=[[(x^(1<<i),(-1)**parity(x&g[i]&(-2<<i))) for x in range(1<<(2*n))] for i in range(2*n)]
    Q=[(((0,1),),0,'')];seen={(Q[0][0],0)}
    for u,p,w in Q:
        for j in range(n):
            v=Counter()
            for i in [2*j,2*j+1]:
                for x,b in u:
                    y,s=mul[i][x];v[y]+=s*b
            f=1
            while all(not b%(2*f) for b in v.values()):f*=2
            assert all(not b%f for b in v.values())
            r=tuple(sorted((y,b//f) for y,b in v.items() if b))
            h=p^(1<<j);t=w+str(j)
            if not h and r==((0,-1),):return t
            if (r,h) not in seen:
                seen.add((r,h));Q.append((r,h,t))
    return ''
def rank(g):
    S={0}
    for v in g:S|={a^v for a in S}
    return len(S).bit_length()-1
def good(g):
    # Adjacency equals different colors inside a block, zero across blocks.
    S=set(range(len(g)))
    while S:
        T={min(S)}
        while True:
            U=T|{y for y in S if any((g[x]>>y)&1 for x in T)}
            if U==T:break
            T=U
        if len({g[x] for x in T})>3:return False
        if any((g[x]>>y&1)!=(g[x]!=g[y]) for x,y in combinations(T,2)):return False
        S-=T
    return True
def census(n):
    seen=set();rows=[];bins=Counter()
    for m in range(16**(n*(n-1)//2)):
        g=tensor(n,m)
        if g in seen:continue
        o=set(orbit(g));seen.update(o)
        w=search(g)
        if w:
            assert any(all(w.count(i)==2*(w+w)[p:p+len(w)//2].count(i) for i in set(w))
                       for p in range(len(w)//2))
        assert good(g)==(not w)
        r=rank(g);bins[r,len(w)]+=len(o)
        assert not w or len(w)<= {2:8,4:12,6:20}[r]
        rows.append([m,g,r,len(o),w])
    assert len(seen)==16**(n*(n-1)//2)
    return dict(orbits=rows,totals=[[*k,bins[k]] for k in sorted(bins)])
if __name__=='__main__':
    print(json.dumps({n:census(n) for n in (2,3)},indent=1))
