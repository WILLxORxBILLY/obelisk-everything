"""How many ways are there of being other? Step 188, by trying. Agent-written, Dec 31, 2026 (Maldacena session).
Answers 0..n: 0 is "not other", 1..n are ways of being other. A table G gives what [u, v] is to w from what u and v are to w; it stays the same when the ways change places (they have no names).
Every comparison is worked out, a thing on either side opened by the same table. Left out are tables where two ways of opening disagree or a thing is other to itself.
1. With "a to b is b to a", and no maker preferred: which tables are left on x and y, and which answers occur. 2. Linked starts of three items in which two different ways are used.
3. Without "a to b is b to a": which worlds of x and y are left, for one way."""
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
def fair(G): return all(G[s, t] == G[t, s] for s, t in G)
ok = True
for n in (1, 2, 3, 4):
    left = []
    for G in tables(n):
        w = world(G, {('x','x'): 0, ('y','y'): 0, ('x','y'): 1, ('y','x'): 1}, ['x', 'y'], 3, True)
        if w and fair(G) and fresh(w[1]): left.append((G, sorted({w[1](c, d) for c in w[0] for d in w[0]})))
    good = all(a == [0, 1] and G[0,1] == 1 and G[1,1] == 0 for G, a in left); ok &= good and len(left) > 0
    mixed = {}
    for ans in itertools.product(range(min(n, 3) + 1), repeat=3):
        if n == 1 or sum(a > 0 for a in ans) < 2 or len({a for a in ans if a}) < 2: continue
        s = {(p, p): 0 for p in 'uvw'}
        for (p, q), a in zip((('u','v'), ('v','w'), ('u','w')), ans): s[p, q] = s[q, p] = a
        for G, _ in left:
            if G[0,0] == 0 and world(G, s, list('uvw'), 2, True, 50): mixed[G[1,2]] = mixed.get(G[1,2], 0) + 1
    ok &= mixed.keys() == ({3} if n == 3 else set())
    print(f"{n} way(s): {len(left)} table(s) left on x and y, and there only the answers 0 and 1 occur: {good}. Starts of three with two different ways, by what way 1 and way 2 give together: {mixed if mixed else 'none works'}")
seen = {}
for G in tables(1):
    for b in (0, 1):
        w = world(G, {('x','x'): 0, ('y','y'): 0, ('x','y'): 1, ('y','x'): b}, ['x', 'y'], 3, False)
        if w and fair(G) and fresh(w[1]):
            T, D = w; K = {}
            for c in T: K.setdefault((D(c,'x'), D(c,'y'), D('x',c), D('y',c)), c)
            r = list(K.values()); seen[tuple(tuple(D(a, c) for c in r) for a in r)] = b
print("one way, no maker preferred, nothing asked about both directions; worlds left (row to column):", *seen); ok &= set(seen) == {((0,1,1),(1,0,1),(1,1,0)), ((0,1,0),(0,0,1),(1,0,0))}
print("as proved" if ok else "NOT as proved")
