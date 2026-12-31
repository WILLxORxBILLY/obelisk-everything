"""Independent search over reachable tuples of actual lines with hidden heads."""
from itertools import product,combinations
from collections import Counter
from graph import subsets,reach

def menus(n):
    return product(*(list(subsets(set(range(n))-{x})) for x in range(n)))

def states(maps,J):
    # All arms initially expose the same tip 0, tails constant at j.
    return {(j,tips) for j in J for tips in product(*(reach(g,0,j) for g in maps))}

def empirical(maps,J):
    S=states(maps,J)
    c={(j,t):tuple(frozenset((j,x)) for x in t) for j,t in S}
    while True:
        d={}
        index={}
        for j,t in S:
            nxt=[]
            for i,g in enumerate(maps):
                for v in g[t[i]]-{j}:
                    nxt.append((i,t[i],v,c[j,t[:i]+(v,)+t[i+1:]]))
            key=c[j,t],frozenset(nxt)
            d[j,t]=index.setdefault(key,len(index))
        if len(index)==len(set(c.values())):
            break
        c=d
    return {tuple(sorted((j,k))) for (j,t),(k,u) in combinations(S,2)
            if j!=k and d[j,t]==d[k,u]}

def formula(maps,J):
    return {(a,b) for a,b in combinations(sorted(J),2)
            if all(b in reach(g,0,a) and a in reach(g,0,b) and
                   g[b]<={a} and g[a]<={b} for g in maps)}

def extend(maps,P):
    g=maps[0]
    z=len(g)
    return (tuple(v|{z} if i in P else v for i,v in enumerate(g))+(frozenset(),),)+maps[1:]

def audit(maps,J):
    E=formula(maps,J)
    assert empirical(maps,J)==E
    tau=min(len(C) for C in subsets(J) if all(C.intersection(e) for e in E))
    for P in subsets(J):
        repaired=extend(maps,P)
        wanted={e for e in E if not P.intersection(e)}
        assert formula(repaired,J)==wanted
        if len(P)==tau and not wanted:
            assert not empirical(repaired,J)
    return tau

if __name__=='__main__':
    for n,m in [(4,1),(3,2)]:
        prices=Counter(audit(G,set(range(1,n))) for G in product(menus(n),repeat=m))
        print(n,'ports',m,'arms',sum(prices.values()),'menus. By minimum repair size',sorted(prices.items()))
    # Arbitrary initial tips and unequal decoys are also allowed by the local lemma.
    cases=0
    for (a,b,x,y,t,u) in product(range(5),repeat=6):
        if a==b or a in (x,y) or b in (t,u):
            continue
        same=({a,x},{a,y})==({b,t},{b,u})
        assert same==(x==y==b and t==u==a)
        cases+=1
    print('All distinct-junction ordered pairs of two-arm states on five ports',cases)
