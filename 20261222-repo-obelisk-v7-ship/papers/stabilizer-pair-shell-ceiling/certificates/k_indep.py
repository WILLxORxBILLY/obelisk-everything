"""Exact independence number of the host graph for p = 3.

Host graph: vertices F_2^9, x ~ y iff Hamming distance 6.  Distance 6 is even,
so edges stay inside a weight-parity class and the odd class is the translate of
the even class by a unit vector; alpha = 2 * alpha(even class).

An independent set in the even class is a clique of the compatibility graph
(distances 2, 4, 8).  Symmetry reduction (translations by even words and
coordinate permutations preserve the even class and all distances):
  case 1: some pair at distance 2      -> WLOG contains 0 and 0b11
  case 2: no pair at distance 2, some pair at distance 4
                                       -> WLOG contains 0 and 0b1111, distances in {4,8}
  case 3: all pairs at distance 8      -> at most 2 words (two weight-8 words are at distance 2)
Branch and bound with greedy colouring bounds (exact).  Python 3 stdlib only.

Run:  python3 -B k_indep.py > k_indep.out
"""
import time

p = 3
n = 3 * p
EVEN = [x for x in range(1 << n) if bin(x).count("1") % 2 == 0]
idx = {x: i for i, x in enumerate(EVEN)}


def dist(x, y):
    return bin(x ^ y).count("1")


def max_clique(rows, start_mask):
    best = []

    def visit(mask, chosen):
        nonlocal best
        if len(chosen) > len(best):
            best = chosen
        todo = mask
        order = []
        c = 0
        while todo:
            c += 1
            cand = todo
            while cand:
                b = cand & -cand
                v = b.bit_length() - 1
                order.append((v, c))
                todo ^= b
                cand = (cand ^ b) & ~rows[v]
        for v, c in reversed(order):
            if c + len(chosen) <= len(best):
                return
            visit(mask & rows[v], chosen + [v])
            mask ^= 1 << v

    visit(start_mask, [])
    return best


def solve(allowed):
    rows = []
    for x in EVEN:
        r = 0
        for y in EVEN:
            if x != y and dist(x, y) in allowed:
                r |= 1 << idx[y]
        rows.append(r)
    return rows


t0 = time.time()
rows1 = solve({2, 4, 8})
seed1 = [0, 0b11]
mask1 = rows1[idx[0]] & rows1[idx[0b11]]
c1 = max_clique(rows1, mask1)
set1 = seed1 + [EVEN[v] for v in c1]
rows2 = solve({4, 8})
seed2 = [0, 0b1111]
mask2 = rows2[idx[0]] & rows2[idx[0b1111]]
c2 = max_clique(rows2, mask2)
set2 = seed2 + [EVEN[v] for v in c2]
best = max(set1, set2, key=len)
assert all(dist(x, y) != 2 * p for x in best for y in best)
assert len(set(best)) == len(best)
b = 1 + 9 + 36
print("p = 3, host graph on F_2^9 with distance-6 edges")
print("case 1 (a pair at distance 2): largest independent set in the even class =", len(set1))
print("case 2 (no distance 2, a pair at distance 4): largest =", len(set2))
print("case 3 (all distances 8): largest = 2")
print("alpha(even class) =", len(best), "; alpha(host) = 2 * alpha(even) =", 2 * len(best))
print("bounds: b =", b, "<= alpha(host) =", 2 * len(best), "<= 2b =", 2 * b)
print("weights of an optimal even-class set:", sorted(bin(x).count("1") for x in best))
print("time %.1f s" % (time.time() - t0))
