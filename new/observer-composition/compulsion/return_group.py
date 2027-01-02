"""Nonabelian edge elimination. No linearity, matrices, signs or finite carrier assumed."""
from roots import *
from math import gcd

def certificate(A,hit,name):
    E={p:i for i,p in enumerate((a,b) for a,b in combinations(A,2) if hit(a,b))}
    edges=list(E)
    d={A[0]};tree=[]
    while len(d)<len(A):
        n=len(d)
        for a,b in E:
            if (a in d)^(b in d):tree.append(E[a,b]);d.update([a,b])
        assert len(d)>n
    tri=[];fold=[]
    for a,b,c in combinations(A,3):
        if (a,b)in E and (a,c)in E and (b,c)in E:
            (fold if a^b==c else tri).append((E[a,b],E[b,c],E[a,c]))
    known={k:0 for k in tree};seed=None;checks=[];phase=[]
    # Composition in traversal order. After gauging the tree only literal
    # identity words are used until seed is introduced. Later, powers of ONE edge.
    while True:
        n=len(known)
        for i,j,k in tri:
            count=sum(x in known for x in (i,j,k))
            if count!=2:continue
            if k not in known:known[k]=known[i]+known[j]
            elif j not in known:known[j]=known[k]-known[i]
            else:known[i]=known[k]-known[j]
            checks.append([i,j,k])
        if n==len(known):
            phase.append(n)
            if n==len(E):break
            assert seed is None
            seed=next(i for i in range(len(E)) if i not in known)
            known[seed]=1
    def power(t):i,j,k=t;return known[i]+known[j]-known[k]
    rels=Counter(map(power,tri));wind=Counter(map(power,fold))
    if seed is not None:
        assert gcd(*rels)==2 and set(wind)=={-1,1}
        checks.append(list(next(t for t in tri if abs(power(t))==2)))
    else:assert set(wind)=={0}
    assert len(checks)==len(E)-len(A)+1
    print(name,len(A),'vertices',len(E),'edges',len(tri),'flat triangles',len(fold),'folds, tree closure',phase)
    print('  generator',edges[seed] if seed is not None else None,'relators',sorted(rels.items()),'folds',sorted(wind.items()),'minimum flat tests',len(checks))
    # Check exactly the finite hypotheses of formal/Transport.lean.
    # For a flat triangle, traversal of two edges equals traversal of the third.
    clear=set(tree)
    for t in checks:
        if sum(e in clear for e in t)>=2:clear.update(t)
    assert clear=={k for k in known if known[k]==0}
    if seed is not None:
        linked={i:set() for e in known if e not in clear for i in [e+1,-e-1]}
        for i,j,k in checks:
            walk=[x for x in [i+1,j+1,-k-1] if abs(x)-1 not in clear]
            if not walk:continue
            a,b=walk
            for v,w in [(a,-b),(-a,b)]:
                linked[v].add(w);linked[w].add(v)
        done={seed+1};q=list(done)
        for e in q:
            for j in linked[e]-done:done.add(j);q.append(j)
        assert done==set(linked)
        print('  Lean coverage',len(clear),'clear edges and',len(done),'linked directions')
    if name=='8+':
        assert edges[seed]==(2,3)
        gauge={1:1}
        for i in tree:
            a,b=edges[i]
            if b in gauge:a,b=b,a
            gauge[b]=gauge[a]*ip(a,b)
        assert all(gauge[a]*gauge[b]*ip(a,b)==(-1)**known[i] for (a,b),i in E.items())
        save('certificate.json',dict(edges=edges,tree=tree,seed=seed,checks=checks,exponents=[known[i] for i in range(len(E))]))
        # The 5-offer chart, completely mobile. Explore ordered triples by moving the whole stock.
        start=(2,3,7)
        reachable={start};q=[start]
        for z in q:
            for a in BANKS['E']:
                v=tuple(T(a,b)for b in z)
                if v not in reachable:reachable.add(v);q.append(v)
        assert len(q)==6*len(tri) and all(a^b!=c and B(a,b)*B(a,c)*B(b,c) for a,b,c in q)
        print('  all',len(q),'ordered flat triangles in one broadcast orbit')
        for a,b,c in q:
            x,p,r=a,a^b,b^c
            assert T(p,x)==b and T(r,b)==c and T(p,r)==a^c and T(a^c,c)==x
def other(m,t):
    def hit(a,b):return ((a&(b>>m))^(b&(a>>m))).bit_count()%2
    A=[x for x in range(4**m) if ((x&(x>>m)).bit_count()+(x^(x>>m) if t<0 else 0))%2]
    certificate(A,hit,str(2*m)+('+' if t>0 else '-'))
if __name__=='__main__':
    certificate(CHARGED,B,'8+')
    other(3,-1);other(4,-1)
