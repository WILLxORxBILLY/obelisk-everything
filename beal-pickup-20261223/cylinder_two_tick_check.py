"""Section 37: section 7g's n = 2 construction (a) matches the cylinder for ONE tick, but two ticks
without a reset inside the blocks are not the square of one tick (the partition is not lumpable)."""
from fractions import Fraction as Fr
def Bf(x, y, m=2):
    s = 0
    for i in range(m): s ^= ((x >> 2*i) & 1) & ((y >> (2*i+1)) & 1) ^ ((x >> (2*i+1)) & 1) & ((y >> 2*i) & 1)
    return s
T = lambda v, x: x ^ (v if Bf(v, x) else 0)
blocks = {'A': [1, 2], 'B': [3, 5], 'C': [0, 4, 6, 7, 8, 11], 'D': [9, 10, 12, 13, 14, 15]}   # cylinder_f18.out (a)
law = [(7, Fr(1, 2)), (9, Fr(1, 2))]
site = {x: s for s, xs in blocks.items() for x in xs}; S = list(blocks)
def compressed(steps):
    out = {}
    for s in S:
        dist = {x: Fr(1, len(blocks[s])) for x in blocks[s]}
        for _ in range(steps):
            nd = {}
            for x, p in dist.items():
                for v, q in law: nd[T(v, x)] = nd.get(T(v, x), 0) + p * q
            dist = nd
        out[s] = {t: sum(p for x, p in dist.items() if site[x] == t) for t in S}
    return out
one, two = compressed(1), compressed(2)
sq = {s: {t: sum(one[s][u] * one[u][t] for u in S) for t in S} for s in S}
diff = [(s, t) for s in S for t in S if two[s][t] != sq[s][t]]
print("two ticks without reset differ from the square of one tick in", len(diff), "of 16 entries;",
      "return to A:", two['A']['A'], "actual against", sq['A']['A'], "for the square")
