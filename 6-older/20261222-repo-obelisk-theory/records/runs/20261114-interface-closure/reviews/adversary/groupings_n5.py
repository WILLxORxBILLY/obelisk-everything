"""Extends the owner's exhaustive grouping search (n = 3, 4) to n = 5: links and all paired moves, straight
across ALLOWED, groupings of the 25 cells with each group inside one sector and at most 4 = 2D+2 groups.
A grouping is closed for some irreducible law with rates not negative iff the moves that may carry a positive
rate (inside a group, or from a cell of B into a group B2 that EVERY cell of B can move into) join every cell
to every other (take every such move positive with equal group totals).  tracker #226 adversary."""
import itertools
from board_mine import *

def set_partitions_k(items, k):
    """all partitions of items into exactly k blocks"""
    if k == 1:
        yield [list(items)]; return
    if len(items) < k: return
    first, rest = items[0], items[1:]
    for p in set_partitions_k(rest, k - 1):
        yield [[first]] + p
    for p in set_partitions_k(rest, k):
        for t in range(len(p)):
            yield p[:t] + [[first] + p[t]] + p[t + 1:]

def closable(n, blocks):
    C = cells(n)
    bof = {}
    for b, blk in enumerate(blocks):
        for c in blk: bof[c] = b
    nb = {c: neighbours(n, c, True) for c in C}
    ok = []
    for blk in blocks:
        common = None
        for c in blk:
            t = {bof[e] for e in nb[c]}
            common = t if common is None else common & t
        ok.append(common)
    adj = {c: [e for e in nb[c] if bof[e] == bof[c] or bof[e] in ok[bof[c]]] for c in C}
    def full(adjm):
        seen = {C[0]}; st = [C[0]]
        while st:
            a = st.pop()
            for b in adjm[a]:
                if b not in seen: seen.add(b); st.append(b)
        return len(seen) == len(C)
    radj = {c: [] for c in C}
    for a in C:
        for b in adj[a]: radj[b].append(a)
    return full(adj) and full(radj)

n = 5
C = cells(n)
O = [c for c in C if sector(c) == 'O']; S = [c for c in C if sector(c) == 'S']; I = [c for c in C if sector(c) == 'I']
tried = closed = 0
for a, b, c in itertools.product(range(1, 3), repeat=3):
    if a + b + c > 4: continue
    for po in set_partitions_k(O, a):
        for ps in set_partitions_k(S, b):
            for pi in set_partitions_k(I, c):
                tried += 1
                closed += closable(n, po + ps + pi)
print(f'n=5, straight across allowed: {tried} groupings into at most 4 groups; closed for some irreducible law: {closed}')
# control: the same test finds the I9 (b) grouping by levels (5 groups) closable
def level(c):
    i, j = c if c[0] > c[1] else (c[1], c[0]); D = (n - 2) // 2
    return min(i - j - 1, D - min(j, n - 1 - i))
g = {}
for x in C:
    g.setdefault('S' if sector(x) == 'S' else (sector(x), level(x)), []).append(x)
print('control: the level grouping (', len(g), 'groups) is closable:', closable(n, list(g.values())))
