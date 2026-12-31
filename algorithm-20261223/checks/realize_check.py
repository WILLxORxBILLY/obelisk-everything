"""Independent check of section 1.19 row 92 (my own script; reads nothing from the collection).
Builds the graph of Chain.lean's Realize.graph for small n and every relabelling-invariant table R,
then finds, by backtracking search over all proper 3-colourings (palette free), exactly which input
patterns occur. Expected: exactly R."""
import itertools, sys
sys.setrecursionlimit(100000)
TEST = {0: [(1,9),(3,0),(3,1),(3,9),(4,0),(4,1),(4,8)],
        1: [(2,9),(3,0),(3,2),(3,9),(4,0),(4,2),(4,7),(1,2),(1,9)],
        2: [(2,7),(3,0),(3,2),(3,7),(4,0),(4,2),(4,8),(1,9),(5,2),(5,1),(5,9),(6,2),(6,1),(6,7)]}
def embT(n, b, i, v): return i if v == 0 else (b + 6*i + (v-1) if v <= 6 else n + (v-7))
def chain(p0, p2, e, lits, pos):
    if not lits: return []
    if len(lits) == 1:
        l = lits[0]; return [(pos,pos+1),(pos+1,pos+2),(pos,pos+2),(pos,e),(pos+1,l),(pos+2,p0)]
    l = lits[0]
    return [(pos,p2),(pos+1,p2),(pos,pos+1),(pos+2,pos+3),(pos+3,pos+4),(pos+2,pos+4),(pos+2,e),(pos+3,l),(pos+4,pos)] \
        + chain(p0, p2, pos+1, lits[1:], pos+5)
def block(n, f, b):
    E = [(embT(n,b,i,u), embT(n,b,i,v)) for i in range(n) for u, v in TEST[f[i]]]
    return E + chain(n, n+2, n, [b + 6*i for i in range(n)], b + 6*n)
def graph_blocks(n, R):
    """The edges of Realize.graph, split into the palette triangle and the blocks (one per forbidden word)."""
    blocks = []; b = n + 3
    for f in itertools.product(range(3), repeat=n):
        if f not in R: blocks.append(block(n, f, b)); b += 11*n
    return [(n,n+1),(n+1,n+2),(n,n+2)], blocks
def colourable(E, fixed):
    adj = {}
    for u, v in E: adj.setdefault(u, set()).add(v); adj.setdefault(v, set()).add(u)
    if any(u in fixed and v in fixed and fixed[u] == fixed[v] for u, v in E): return False
    dom = {v: ({fixed[v]} if v in fixed else {0,1,2}) for v in adj}
    def prop(dom, v, c):
        stack = [(v, c)]
        while stack:
            v, c = stack.pop()
            for w in adj[v]:
                if c in dom[w]:
                    dom[w] = dom[w] - {c}
                    if not dom[w]: return False
                    if len(dom[w]) == 1: stack.append((w, next(iter(dom[w]))))
        return True
    for v in list(fixed):
        if v in adj and not prop(dom, v, fixed[v]): return False
    def search(dom):
        open_ = [v for v in dom if len(dom[v]) > 1]
        if not open_: return True
        v = min(open_, key=lambda x: len(dom[x]))
        for c in sorted(dom[v]):
            d2 = dict(dom); d2[v] = {c}
            if prop(d2, v, c) and search(d2): return True
        return False
    return search(dom)
def orbit_key(w):
    seen = {}; return tuple(seen.setdefault(x, len(seen)) for x in w)
ok = True; tables = 0
for n in (1, 2, 3):
    words = list(itertools.product(range(3), repeat=n))
    keys = sorted({orbit_key(w) for w in words})
    subsets = list(itertools.chain.from_iterable(itertools.combinations(keys, r) for r in range(len(keys)+1)))
    if n == 3: pass
    for S in subsets:
        R = {w for w in words if orbit_key(w) in S}
        tri, blocks = graph_blocks(n, R)
        # Blocks share only the inputs and the palette. With those fixed (all 6 palette colourings tried),
        # the graph is colourable exactly when every block is: an exact search, block by block.
        def occurs(w):
            for p in itertools.permutations(range(3)):
                fixed = {i: w[i] for i in range(n)}; fixed.update({n: p[0], n+1: p[1], n+2: p[2]})
                if all(colourable(Eb, fixed) for Eb in blocks): return True
            return False
        got = {w for w in words if occurs(w)}
        tables += 1; ok &= (got == R)
# Control: a table that is not invariant is not realized; the graph gives its closure under relabelling.
n = 2; words = list(itertools.product(range(3), repeat=n)); R = {(0, 1)}
tri, blocks = graph_blocks(n, R)
def occurs2(w):
    for p in itertools.permutations(range(3)):
        fixed = {i: w[i] for i in range(n)}; fixed.update({n: p[0], n+1: p[1], n+2: p[2]})
        if all(colourable(Eb, fixed) for Eb in blocks): return True
    return False
got = {w for w in words if occurs2(w)}
closure = {w for w in words if w[0] != w[1]}
print("control: the non-invariant table {(0,1)} gives its relabelling closure, the 6 unequal pairs:",
      "PASS" if got == closure else "FAIL")
print(f"Realize.graph: the occurring input patterns equal the table, for {tables} invariant tables (n = 1, 2, 3: all):", "PASS" if ok else "FAIL")
