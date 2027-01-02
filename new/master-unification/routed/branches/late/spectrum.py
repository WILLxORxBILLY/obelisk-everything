"""Exact sharp covariance cost for three undirected pair banks."""
from itertools import combinations,product
import sympy as S
from functools import lru_cache
J=(22,41,73,134,97,146,148,104)
V=range(256)
def B(v,w):return sum((J[i]&w).bit_count() for i in range(8) if v>>i&1)%2
def q(v):return (v.bit_count()+sum(B(v%(1<<i),1<<i) for i in range(8) if v>>i&1))%2
Q=list(map(q,V))
A=[tuple(x^(B(t,x)*t) for x in V) for t in [1<<i for i in range(8)]]
def product_perm(f,g):return tuple(f[i] for i in g)
@lru_cache(None)
def loops(v):
    W={v:tuple(V)}
    queue=[v]
    for x in queue:
        for a in A:
            y=a[x]
            if y not in W:W[y]=product_perm(a,W[x]);queue.append(y)
    inv={}
    for x,p in W.items():
        d=[0]*256
        for i,j in enumerate(p):d[j]=i
        inv[x]=tuple(d)
    return W,{product_perm(inv[a[x]],product_perm(a,p)) for x,p in W.items() for a in A}
def orbit_partition(space,generators):
    remaining=set(space)
    res=[]
    while remaining:
        orbit=[min(remaining)]
        remaining.remove(orbit[0])
        for x in orbit:
            for m in generators:
                y=m[x] if isinstance(x,int) else (m[x[0]],m[x[1]])
                if y in remaining:remaining.remove(y);orbit.append(y)
        res.append(orbit)
    return res
for mode in range(3):
    E=[]
    for v,w in combinations(V,2):
        if [v==0,(v==0 and Q[w]) or (Q[v] and Q[w] and not Q[v^w]),Q[v] and Q[w]][mode]:
            E.append((v,w))
    vertices={x for p in E for x in p}
    print('Pairs',len(E),'translation sectors',len(vertices))
    total=0
    for orb in orbit_partition(vertices,A):
        v=orb[0];W,grp=loops(v)
        assert set(W)==set(orb)
        N=[j if i==v else i for i,j in E if v in (i,j)]
        cells=orbit_partition(N,grp)
        assert len(cells)<=2
        diag=[len(orbit_partition(product(c,c),grp)) for c in cells]
        assert max(diag)<=4
        common=cross=0
        if len(cells)==2:
            u,w=cells
            cross=len(orbit_partition(product(u,w),grp))
            assert cross in (1,2)
            common=1
            if cross==2:
                M=S.Matrix([[B(x,y) for y in w] for x in u])
                assert len(set(M))==2 and len(set(M*S.ones(len(w),1)))==1
                common=M.to_DM().rank()
                assert common>1
        price=len(orb)*(len(N)-common)
        total+=price
        print('endpoint',v,'orbit',len(orb),'partner orbit sizes',list(map(len,cells)),'diagonal ranks',diag,'cross rank',cross,'common dimension',common,'charge',price)
    print('Sharp D',total)
