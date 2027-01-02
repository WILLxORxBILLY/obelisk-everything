"""Independent recount of I3's 2n^2 - 2 and I4 (d)'s '8 of 74,759'.  tracker #226 adversary."""
import itertools
from fractions import Fraction as F
from la import Basis
from board_mine import *
import groupings_n5 as G

# I3: dimension of the space of link-rate vectors (signs ignored) for which every cell of a layer has the same
# total to every other layer
for n in range(2, 6):
    C = cells(n)
    var = [(c, e) for c in C for e in neighbours(n, c, False)]
    eqs = []
    for m in range(-(n - 1), n):
        layer = [c for c in C if c[0] - c[1] == m]
        for m2 in (m - 1, m + 1):
            tots = [[F(1) if (v[0] == c and v[1][0] - v[1][1] == m2) else F(0) for v in var] for c in layer]
            for a, b in zip(tots, tots[1:]):
                eqs.append([x - y for x, y in zip(a, b)])
    B = Basis(len(var))
    for r in eqs: B.add(r)
    print(f'I3 n={n}: {len(var)} link rates, {len(B)} independent equations, free {len(var) - len(B)} (2n^2-2 = {2*n*n-2})')

# I4 (d): groupings of the n = 4 board, links only, at most 7 groups, closable for an irreducible law
n = 4
C = cells(n)
O = [c for c in C if sector(c) == 'O']; S = [c for c in C if sector(c) == 'S']; I = [c for c in C if sector(c) == 'I']
def closable_links(blocks):
    bof = {c: b for b, blk in enumerate(blocks) for c in blk}
    nb = {c: neighbours(n, c, False) for c in C}
    ok = []
    for blk in blocks:
        common = None
        for c in blk:
            t = {bof[e] for e in nb[c]}
            common = t if common is None else common & t
        ok.append(common)
    adj = {c: [e for e in nb[c] if bof[e] == bof[c] or bof[e] in ok[bof[c]]] for c in C}
    def full(a):
        seen = {C[0]}; st = [C[0]]
        while st:
            x = st.pop()
            for y in a[x]:
                if y not in seen: seen.add(y); st.append(y)
        return len(seen) == len(C)
    radj = {c: [] for c in C}
    for a in C:
        for b in adj[a]: radj[b].append(a)
    return full(adj) and full(radj)
tried = 0; found = {}
for a in range(1, 6):
    for b in range(1, 5):
        for c in range(1, 6):
            if a + b + c > 7: continue
            for po in G.set_partitions_k(O, a):
                for ps in G.set_partitions_k(S, b):
                    for pi in G.set_partitions_k(I, c):
                        tried += 1
                        if closable_links(po + ps + pi):
                            found[a + b + c] = found.get(a + b + c, 0) + 1
print(f'I4 (d): {tried} groupings tried; closable for some irreducible law, by number of groups: {found}')
