import itertools
def tables(n):
    """tables G on answers 0..n that commute with every renaming of the ways 1..n"""
    W=range(1,n+1); perms=[(0,)+p for p in itertools.permutations(W)]; pairs=[(0,0),(0,1),(1,0),(1,1)]+([(1,2)] if n>1 else [])
    for vals in itertools.product(range(n+1),repeat=len(pairs)):
        G={}; ok=True
        for (s,t),r in zip(pairs,vals):
            for p in perms:
                if G.setdefault((p[s],p[t]),p[r])!=p[r]: ok=False; break
            if not ok: break
        if ok: yield G
def world(G,start,items,depth,sym,cap=70):
    """all things up to that depth; None if two ways of opening disagree, or a thing is other to itself, or (sym) a to b is not b to a"""
    memo={}; bad=[False]
    def D(c,d):
        if (c,d) in memo: return memo[c,d]
        L=G[D(c[0],d),D(c[1],d)] if isinstance(c,tuple) else None; R=G[D(c,d[0]),D(c,d[1])] if isinstance(d,tuple) else None
        if L is not None and R is not None and L!=R: bad[0]=True
        memo[c,d]=L if L is not None else R if R is not None else start[c,d]; return memo[c,d]
    T=list(items)
    for _ in range(depth):
        T+=[m for m in ((u,v) for u in T for v in T if D(u,v)) if m not in T]; T=T[:cap]
        for c in T:
            if D(c,c): return None
            for d in T:
                if D(c,d)!=D(d,c) and sym: return None
                if bad[0]: return None
    return T,D
def fresh(D,x='x',y='y'):
    P=lambda c:(D(c,x),D(c,y),D(x,c),D(y,c)); return P((x,y)) not in ((0,0,0,0),P(x),P(y))
