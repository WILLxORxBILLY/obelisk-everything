"""The count of all things that can be made, and its shape. A second road to checks/ShapeOfWhatIsMade.lean, with no Lean and no use of its proofs.
Agent-written, Dec 29, 2026 (Maldacena session). Step 119. A meaning is a number 1 to 4^p - 1, the sum is xor, a start item of meaning m weighs w(m).
1. Builds every thing with up to 8 start items from one x and one y, as trees, and counts them.
2. Adds up the weights of those trees one by one, and compares with half the cosines of the triangle.
3. Random starts on one, two and three pairs. The edge is found from the shape alone (least length nothing). Then the things are counted by depth,
   from nothing, just inside and just outside that edge."""
import math, sys
from collections import Counter
import numpy as np
ok = True
def say(good, text):
    global ok; ok &= bool(good); print(("" if good else "NOT AS PROVED: ") + text)
# 1. real trees
tree = {1: [(1, "x"), (2, "y")]}
for n in range(2, 9): tree[n] = [(m ^ q, (a, b)) for k in range(1, n) for m, a in tree[k] for q, b in tree[n - k] if m != q]
count = {n: Counter(m for m, _ in tree[n]) for n in tree}
odd = [count[2 * k + 1][1] for k in range(4)]
say(all(len(set(tree[n])) == len(tree[n]) for n in tree) and odd == [4 ** k * math.comb(3 * k, k) // (2 * k + 1) for k in range(4)],
    f"one x and one y: things by number of start items {[len(tree[n]) for n in tree]}; those that mean x, for 1, 3, 5, 7 start items: {odd} = 4^k (3k choose k)/(2k + 1)")
big = [math.lgamma(3 * k + 1) - math.lgamma(k + 1) - math.lgamma(2 * k + 1) + k * math.log(4) - math.log(2 * k + 1) for k in (100000, 100001)]
say(abs(math.exp((big[1] - big[0]) / 2) - 3 * 3 ** .5) < 1e-3, f"growth for each further start item: {math.exp((big[1] - big[0]) / 2):.4f}; 3 root 3 = {3 * 3 ** .5:.4f}")
def frame(p):
    N = 4 ** p; f = lambda m, n: sum((m >> 2 * i & 1) * (n >> 2 * i + 1 & 1) + (m >> 2 * i + 1 & 1) * (n >> 2 * i & 1) for i in range(p)) % 2
    return N, np.array([[f(m, n) for n in range(N)] for m in range(N)]), np.arange(N)[:, None] ^ np.arange(N)[None, :]
def Q(P, B, X): return (B * P[None, :] * P[X]).sum(1)
def shape(P, B, X): s = np.flatnonzero(P > 1e-300); return s, (np.eye(len(P)) - 2 * B * P[X])[np.ix_(s, s)]
def solve(w, B, X):
    """the solution, by Newton steps up from nothing; None if a step finds a shape with a negative length"""
    P = w.copy()
    for _ in range(60):
        for _ in range(3): P = w + Q(P, B, X)
        s, G = shape(P, B, X)
        if np.linalg.eigvalsh(G)[0] <= 0: return None
        d = np.zeros_like(P); d[s] = np.linalg.solve(G, (w + Q(P, B, X) - P)[s]); P = P + d
        if abs(d).max() < 1e-14: return P
    return P
def edge(w, B, X):
    lo, hi = 0., 1.
    while solve(hi * w, B, X) is not None: hi *= 2
    for _ in range(46):
        mid = (lo + hi) / 2; lo, hi = (mid, hi) if solve(mid * w, B, X) is not None else (lo, mid)
    return lo
def by_depth(w, B, X, most=20000):
    """count by depth, from nothing: the total, or None once some meaning on a line passes 1/2"""
    P = w.copy(); on = np.flatnonzero((B @ w > 0) & (w > 0))
    for _ in range(most):
        R = w + Q(P, B, X)
        if R[on].max() > .5: return None
        if abs(R - P).max() < 1e-16: return R
        P = R
    return P
deg = lambda c: math.degrees(math.acos(min(1, c)))
# 2. trees added up one by one, against the triangle
N, B, X = frame(1); s = .02
w = np.array([0, s, s, 0]); P = solve(w, B, X); direct = [sum(count[n][m] * s ** n for n in count) for m in (1, 2, 3)]
rest = sum(4 ** k * math.comb(3 * k, k) / (2 * k + 1) * s ** (2 * k + 1) for k in range(4, 30))      # the trees with 9 start items or more that mean x
say(abs(direct[0] + rest - P[1]) < 1e-16 and abs(2 * P[1] * P[2] - P[3]) < 1e-16 and 0 <= P[3] - direct[2] < 1e-11,
    f"weight {s} each, meaning x: trees added up {direct[0]:.15f}, with {rest:.2e} for the longer ones; half the cosine {P[1]:.15f}")
# 3. the edge
def one(p, w, name):
    N, B, X = frame(p); e = edge(w, B, X); inside = by_depth(.998 * e * w, B, X); outside = by_depth(1.002 * e * w, B, X); P = solve(e * w, B, X); near = solve(.5 * e * w, B, X)
    s, G = shape(P, B, X); low = np.linalg.eigvalsh(G)[0]
    sums = lambda P: min(deg(2 * P[m]) + deg(2 * P[n]) + deg(2 * P[m ^ n]) for m in s for n in s if B[m, n])
    good = inside is not None and outside is None and abs(low) < 1e-4 and sums(P) > 179.99 and np.linalg.eigvalsh(shape(near, B, X)[1])[0] > .1
    if p == 1: good &= abs(sums(P) - 180) < .01
    return good, e, P, sums(P), sums(near), len(s)
print("one pair: weights of x, y, x + y; 1/edge; angles at the edge; their sum there, and at half the edge")
for v in ([1, 1, 0], [1, 1, 1], [1, 2, 0], [1, .3, .7], [5, 1, .2]):
    g, e, P, a, h, _ = one(1, np.array([0] + v, float), ""); say(g, f"  {v}: {1 / e:.5f}; {[round(deg(2 * c), 3) for c in P[1:]]}; {a:.3f}, {h:.3f}")
rng = np.random.default_rng(7)
for p, many in ((1, 60), (2, 40), (3, 6)):
    N, B, X = frame(p); n = bad = 0; least = []; made = set()
    while n < many:
        w = np.zeros(N); k = rng.integers(2, 4 if p == 1 else 2 * p + 3); w[rng.choice(np.arange(1, N), k, replace=False)] = rng.random(k) + .05
        if any(w[i] and not (B[i] * w).any() for i in range(N)): continue
        g, e, P, a, h, size = one(p, w, ""); n += 1; bad += not g; least.append(a); made.add(size)
    say(bad == 0, f"{p} pair(s), {n} random starts, {sorted(made)} meanings made: finite by depth at .998 of the flat edge and not at 1.002, wrong {bad}; least sum of three angles on a line, at the edge: {min(least):.2f} to {max(least):.2f}")
print("as Lean says" if ok else "NOT as Lean says"); sys.exit(0 if ok else 1)
