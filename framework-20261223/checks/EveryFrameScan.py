"""If none is favoured, do all kinds end up equally common in every frame? A second road to related/Balance.md and checks/NoneLeftOut.lean, with no Lean.
Agent-written, Dec 30, 2026 (Maldacena session). Step 140. At each act, every ready comparison is as likely as any other.
1. The facts about outsiders, on every kind of joined frame found on up to three pairs.
2. The process, act by act, from even and from very uneven starts. After 2,000 acts it goes on in lots of 0.5% of what is there, with the chances held
   fixed inside a lot. That is an approximation, and it is what lets the runs go to 10^12 acts. From there each run follows the mean, with no chance,
   until all kinds are within 3% of even.
3. How fast a left-out part catches up: its share grows like the number of acts to the power (2 t - d)/d, where an insider sees d kinds of the shut
   set and an outsider sees t."""
import math, sys
import numpy as np
ok = True
def say(good, text):
    global ok; ok &= bool(good); print(("" if good else "NOT AS PROVED: ") + text)
def frame(p):
    N = 4 ** p; f = lambda m, n: sum((m >> 2 * i & 1) * (n >> 2 * i + 1 & 1) + (m >> 2 * i + 1 & 1) * (n >> 2 * i & 1) for i in range(p)) % 2
    return N, np.array([[f(m, n) for n in range(N)] for m in range(N)])
def closure(st, B):
    c = set(st)
    while (n := {u ^ v for u in c for v in c if B[u, v]} - c): c |= n
    return sorted(c)
def joined(c, B):
    t = [c[0]]; seen = {c[0]}
    while t: m = t.pop(); new = [n for n in c if B[m, n] and n not in seen]; seen.update(new); t += new
    return len(seen) == len(c)
g = np.random.default_rng(2); tests = 0; good = True; pairs = set()
for p in (2, 3):
    N, B = frame(p)
    for _ in range(300):
        U = closure(g.choice(np.arange(1, N), g.integers(2, 2 * p + 1), replace=False), B)
        if len(U) < 3 or not joined(U, B): continue
        d = {int(B[a, U].sum()) for a in U}; good &= len(d) == 1; d = d.pop()
        for w in set(range(1, N)) - set(U):
            t = int(B[w, U].sum())
            if t: good &= 2 * t >= d + 2; tests += 1; pairs.add((len(U), d, t))
say(good, f"an outsider linked to a shut set sees more than half of what an insider sees: {tests} cases; (kinds in the set, seen by an insider, seen by an outsider): {sorted(pairs)}")
def runs(st, p, many, seed):
    N, B = frame(p); c = closure([m for m, _ in st], B); assert joined(c, B); ix = {m: i for i, m in enumerate(c)}; n = len(c); s = np.zeros(n)
    for m, k in st: s[ix[m]] += k
    L = np.array([(ix[a], ix[b], ix[a ^ b]) for a in c for b in c if a < b and B[a, b] and b < (a ^ b)]); P = np.concatenate([L[:, [1, 2, 0]], L[:, [2, 0, 1]], L]); I = np.zeros((len(P), n)); I[np.arange(len(P)), P[:, 2]] = 1
    A = np.array([[B[a, b] for b in c] for a in c]); k = np.tile(s, (many, 1)); g = np.random.default_rng(seed); out = []; acts = 0; marks = [10 ** 4, 10 ** 6, 10 ** 9, 10 ** 12]; low = True
    while marks:
        r = 2 * (k[:, P[:, 0]] * k[:, P[:, 1]]) @ I - (k - s); Y = np.einsum("ij,jk,ik->i", k, A, k); low &= bool((Y >= 2 + 4 * acts).all() and np.allclose(r.sum(1), Y - acts))
        lot = 1 if acts < 2000 else int(.005 * (acts + s.sum())) + 1
        k = k + (np.array([g.multinomial(lot, q / q.sum()) for q in r]) if lot > 1 else np.eye(n)[(g.random(many)[:, None] * r.sum(1, keepdims=True) >= r.cumsum(1)).sum(1).clip(max=n - 1)]); acts += lot
        if acts >= marks[0]: v = k / k.sum(1, keepdims=True) * n; out.append((f"10^{len(str(marks.pop(0))) - 1}", round(float(v.min()), 3), round(float(v.max()), 3)))
    start12 = k.copy(); need = np.zeros(many); f = lambda k: (lambda r: r / r.sum(1, keepdims=True))(2 * (k[:, P[:, 0]] * k[:, P[:, 1]]) @ I)
    for _ in range(60000):
        v = k / k.sum(1, keepdims=True) * n; new = (abs(v - 1).max(1) < .03) & (need == 0); need[new] = np.log10(k.sum(1))[new]
        if (need > 0).all(): break
        h = .005 * k.sum(1, keepdims=True); k = k + h * f(k + h / 2 * f(k))
    return n, out, low, need, start12, c, f
for st, p in (([(1, 1), (2, 1), (5, 1), (8, 1)], 2), ([(1, 200), (2, 200), (3, 200), (5, 1), (8, 1)], 2), ([(1, 300), (5, 1), (2, 1)], 2), ([(1, 1), (2, 1), (5, 1), (10, 1), (8, 1)], 2), ([(1, 100), (2, 100), (5, 100), (21, 1), (17, 1)], 3)):
    n, o, low, need, *_ = runs(st, p, 40, 1)
    say(low and (need > 0).all(), f"start {st}, {n} kinds, 40 runs: least and greatest share of all runs (1 = even) {o}; all 40 come within 3% of even, the middle one by 10^{np.median(need):.0f} acts (12 also stands for sooner), the last by 10^{need.max():.0f}")
# 3. the rate: put a shut set at even, one outsider at one part in 10^12, and follow the mean
N, B = frame(2)
for U, w in (([1, 2, 3], 5), (closure([1, 2, 5], B), 8), (closure([1, 2, 5, 8], B), None)):
    c = [m for m in range(1, N)]; w = w or next(w for w in c if w not in U and B[w, U].any()); d = int(B[U[0], U].sum()); t = int(B[w, U].sum())
    c = closure(list(U) + [w], B); A = np.array([[B[a, b] for b in c] for a in c]); X = np.array([[c.index(a ^ b) if a ^ b in c else 0 for b in c] for a in c]); k = np.array([1. if m in U else 1e-12 if m == w else 0. for m in c]); pts = []
    for s in range(3001):
        if s in (1500, 3000): pts.append((math.log(k.sum()), math.log(sum(k[i] for i, m in enumerate(c) if m not in U) / k.sum())))
        h = .005 * k.sum(); q = (A * k[None, :] * k[X]).sum(1); k = k + h * q / q.sum()
    got = (pts[1][1] - pts[0][1]) / (pts[1][0] - pts[0][0]); want = (2 * t - d) / d; say(abs(got - want) < .01, f"{len(U)} kinds inside, an insider sees {d}, an outsider {t}: the left-out share grows like acts to the power {got:.3f}; (2 t - d)/d = {want:.3f}")
print("as proved" if ok else "NOT as proved"); sys.exit(0 if ok else 1)
