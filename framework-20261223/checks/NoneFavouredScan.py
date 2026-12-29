"""Which comparison goes next, if none is favoured? A second road to checks/NoneFavoured.lean and checks/DifferencesDie.lean, with no Lean.
Agent-written, Dec 29, 2026 (Maldacena session). Step 132. At each act, every ready comparison is as likely as any other."""
import math, random, sys
import numpy as np
ok = True
def say(good, text):
    global ok; ok &= bool(good); print(("" if good else "NOT AS PROVED: ") + text)
def frame(p):
    N = 4 ** p; f = lambda m, n: sum((m >> 2 * i & 1) * (n >> 2 * i + 1 & 1) + (m >> 2 * i + 1 & 1) * (n >> 2 * i & 1) for i in range(p)) % 2
    return N, np.array([[f(m, n) for n in range(N)] for m in range(N)]), np.arange(N)[:, None] ^ np.arange(N)[None, :]
# 1. real things, one by one: how many comparisons are ready
rng = random.Random(1); good = True
for s in [(1, 1, 0), (2, 1, 0), (1, 2, 1)]:
    R = [(m, ("start", m, j)) for m in range(3) for j in range(s[m])]; done = set()
    for _ in range(40):
        rd = [(u, v) for u in R for v in R if u[0] != v[0] and (u[1], v[1]) not in done]; k = [sum(u[0] == m for u in R) for m in range(3)]
        good &= [sum(3 - u[0] - v[0] == m for u, v in rd) for m in range(3)] == [2 * k[(m + 1) % 3] * k[(m + 2) % 3] + s[m] - k[m] for m in range(3)]
        u, v = rng.choice(rd); done.add((u[1], v[1])); R.append((3 - u[0] - v[0], (u[1], v[1])))
say(good, "one pair, real things: ready comparisons that make m = 2 k(m+1) k(m+2) + s(m) - k(m), in 120 records")
# 2. the process on one pair
g = np.random.default_rng(0)
for s in [(1, 1, 0), (10, 1, 0), (30, 2, 0), (5, 5, 5)]:
    s0 = np.array(s, float); k = np.tile(s0, (3000, 1)); d = lambda k: (k[..., 0] - k[..., 1]) ** 2 + (k[..., 1] - k[..., 2]) ** 2 + (k[..., 2] - k[..., 0]) ** 2; v0 = d(s0); seen = []
    for t in range(1, 3001):
        r = np.stack([2 * k[:, 1] * k[:, 2] + s0[0] - k[:, 0], 2 * k[:, 2] * k[:, 0] + s0[1] - k[:, 1], 2 * k[:, 0] * k[:, 1] + s0[2] - k[:, 2]], 1).cumsum(1)
        k[np.arange(3000), (g.random(3000)[:, None] * r[:, 2:] > r).sum(1)] += 1
        if t in (10, 100, 3000): m = d(k).mean(); seen.append((t, [round(float(c), 3) for c in (k / k.sum(1, keepdims=True)).mean(0)], round(float(m / t), 2))); good = m <= v0 + t * (2 + v0 / 2); ok &= bool(good)
    say(abs(seen[-1][2] - 2 / 3) < .06 and max(seen[-1][1]) - min(seen[-1][1]) < .002, f"start {s}: acts, mean shares, mean squared distance for each act: {seen}")
# 3. a large start keeps the differences of the squares
s = [30000, 10000, 5000]; k = s[:]
for _ in range(150000):
    r = [2 * k[1] * k[2] + s[0] - k[0], 2 * k[2] * k[0] + s[1] - k[1], 2 * k[0] * k[1] + s[2] - k[2]]; k[rng.choices(range(3), r)[0]] += 1
q = [c / 1e4 for c in k]; say(abs(q[0] ** 2 - q[1] ** 2 - 8) < .25 and abs(q[0] ** 2 - q[2] ** 2 - 8.75) < .25, f"large start 3 : 1 : 0.5, after 150000 acts {[round(c, 3) for c in q]}: x² - y² = {q[0] ** 2 - q[1] ** 2:.2f} (8), x² - z² = {q[0] ** 2 - q[2] ** 2:.2f} (8.75)")
# 4. the time left, and the ellipsoid
def left(a2, b2, c2):
    """a quarter of the integral of 1/root((u + a²)(u + b²)(u + c²)) from 0 on: Carlson's duplication, for half of R_F"""
    x, y, z = a2, b2, c2
    for _ in range(60): l = math.sqrt(x * y) + math.sqrt(y * z) + math.sqrt(z * x); x, y, z = (x + l) / 4, (y + l) / 4, (z + l) / 4
    return .5 / math.sqrt((x + y + z) / 3)
def runaway(v):
    v = np.array(v, float); t = 0.; f = lambda v: 2 * np.array([v[1] * v[2], v[2] * v[0], v[0] * v[1]])
    while v.max() < 1e7:
        h = .004 / v.max(); a = f(v); b = f(v + h / 2 * a); c = f(v + h / 2 * b); d = f(v + h * c); v = v + h / 6 * (a + 2 * b + 2 * c + d); t += h
    return t + 1 / (2 * v.mean())
for v in ((1, 1, 0), (1, 2, 0), (3, 1, .5)):
    say(abs(runaway(v) - left(*(c * c for c in v))) < 1e-7, f"start {v}: the growth law runs away at time {runaway(v):.8f}; 1 / (2 × capacity of the ellipsoid with these half axes) = {left(*(c * c for c in v)):.8f}" + (f"; π/4 = {math.pi / 4:.8f}" if v == (1, 1, 0) else ""))
def tau(p, a=(3., 1., .5)):
    lo, hi = 0., 1e4
    for _ in range(200): mid = (lo + hi) / 2; lo, hi = (mid, hi) if sum(q * q / (e * e + mid) for q, e in zip(p, a)) > 1 else (lo, mid)
    return left(*(e * e + lo for e in a))
def miss(h):
    """the largest second-difference sum, for its size, at three points: it must fall as h² if the function solves Laplace's equation"""
    return max(abs(sum(tau([c + h * (i == j) for j, c in enumerate(p)]) + tau([c - h * (i == j) for j, c in enumerate(p)]) - 2 * tau(p) for i in range(3)) / h ** 2) / tau(p) for p in ((4., 1., 1.), (1., 3., 2.), (2., 2., -3.)))
m = [miss(h) for h in (.16, .08, .04)]
say(3.8 < m[0] / m[1] < 4.2 and 3.8 < m[1] / m[2] < 4.2, f"the time left, as a function on space through these ellipsoids, solves Laplace's equation: the miss at steps .16, .08, .04 is {[f'{c:.1e}' for c in m]}, a quarter each time; far out, time left × 2 × distance = {tau((60., 0., 0.)) * 120:.4f}")
# 5. more pairs
def closure(st, B):
    c = set(st)
    while (n := {u ^ v for u in c for v in c if B[u, v]} - c): c |= n
    return sorted(c)
def joined(c, B):
    t = [c[0]]; seen = {c[0]}
    while t: m = t.pop(); new = [n for n in c if B[m, n] and n not in seen]; seen.update(new); t += new
    return len(seen) == len(c)
g = np.random.default_rng(3); kinds = []; worst = 0.
for p, many in ((2, 30), (3, 8)):
    N, B, X = frame(p); n = 0
    while n < many:
        k = g.integers(2, 2 * p + 3); st = g.choice(np.arange(1, N), k, replace=False); c = closure(st, B)
        if len(c) < 3 or not joined(c, B): continue
        v = np.zeros(N); v[st] = g.random(k) + .05
        for _ in range(3000): v /= v.sum(); q = (B * v[None, :] * v[X]).sum(1); v = v + .5 * (q / q.sum() - v)
        n += 1; kinds.append(len(c)); worst = max(worst, v[c].max() / v[c].min() - 1)
say(worst < 1e-6, f"growth law, {len(kinds)} joined starts on two and three pairs that make {sorted(set(kinds))} kinds: all kinds equally common in the end, largest miss {worst:.0e}")
N, B, X = frame(2); R = [1, 2, 5, 8]; s = np.bincount(R, minlength=N); k = s.astype(float); pyr = random.Random(5)      # the process itself, by numbers, from the path of four
for t in range(60000): r = (B * k[None, :] * k[X]).sum(1) - (k - s); k[pyr.choices(range(N), r)[0]] += 1
c = closure(R, B); f = k[c] / k.sum(); say(f.max() / f.min() < 1.25, f"the process itself, two pairs, from a path of four: {len(c)} kinds, after 60000 acts shares {f.min():.4f} to {f.max():.4f} (even: {1 / len(c):.4f})")
# 6. what the premise does
x, z, r = 1, 0, []
for _ in range(9): x, z = 1 + 2 * x * z, 2 * x * x; r.append(round(z / x, 4))
say(r[-1] > 2.3 and r[-2] < .5, f"in rounds, all ready ones at once, from one x and one y, (x + y)/x never settles: {r}")
print("as Lean says" if ok else "NOT as Lean says"); sys.exit(0 if ok else 1)
