# H-all round ends by depth: every ordered pair of things that are other (at least one of depth d-1) makes a new thing at depth d.
# Things are words (trees). Meaning = F2 vector; other = B(u,v) = 1. Signed value in a twisted group algebra (beta cocycle).
import itertools, sys
def form(m):
    def B(u, v): return sum(((u >> 2*i & 1) & (v >> (2*i+1) & 1)) ^ ((u >> (2*i+1) & 1) & (v >> 2*i & 1)) for i in range(m)) & 1
    return B
def rounds(start, B, D, cap=200000):
    # start: list of meanings; returns list of levels, each a list of (meaning, acts, depth)
    things = [(s, 0, 0) for s in start]; levels = [list(things)]
    for d in range(1, D + 1):
        new = []
        old = things; last = levels[-1]
        lastset = set(range(len(things) - len(last), len(things)))
        for i, a in enumerate(things):
            for j, b in enumerate(things):
                if (i in lastset or j in lastset) and B(a[0], b[0]):
                    new.append((a[0] ^ b[0], a[1] + b[1] + 1, d))
                    if len(new) > cap: return levels, True
        things = things + new; levels.append(new)
    return levels, False
if __name__ == "__main__":
    B = form(1); lv, cut = rounds([1, 2], B, 3)
    tot = 0
    for d, l in enumerate(lv):
        tot += len(l); print("bare pair, round end", d, "things", tot, "counts of x, y, x+y:", [sum(1 for t in sum(lv[:d+1], []) if t[0] == k) for k in (1, 2, 3)])
