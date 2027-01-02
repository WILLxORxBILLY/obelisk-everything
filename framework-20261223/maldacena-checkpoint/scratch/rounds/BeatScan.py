"""Step 168, by numbers. Agent-written, Dec 30, 2026 (Maldacena session).
A beat: each ready comparison (ordered pair of others, not done yet) goes now with one and the same chance c, whatever the others do.
Drawn runs, from starts with one to three of each start item: drawn thing by thing up to 10^7 things, then by the bell curve.
Frames: one pair (3 kinds) and its copies, and larger ones. Printed: greatest over least number of any two kinds in the end."""
import numpy as np
g = np.random.default_rng(168)
def frame(p):
    N = 4 ** p; b = (np.arange(N)[:, None] >> np.arange(2 * p)) & 1
    return N, sum(np.outer(b[:, 2 * i], b[:, 2 * i + 1]) + np.outer(b[:, 2 * i + 1], b[:, 2 * i]) for i in range(p)) % 2
def closure(c, B):
    c = set(int(m) for m in c); todo = list(c)
    while todo:
        a = todo.pop()
        for b in list(c):
            if B[a, b] and a ^ b not in c: c.add(a ^ b); todo.append(a ^ b)
    return np.array(sorted(c))
def joined(A):
    s = {0}; t = [0]
    while t:
        for b in np.flatnonzero(A[t.pop()]):
            if b not in s: s.add(int(b)); t.append(int(b))
    return len(s) == len(A)
def run(A, X, s, c, beats=300):
    """numbers are v e^size. While they are small the draw is binomial; from 10^7 on it is the bell curve, and at last too narrow to matter."""
    v = s.copy(); size = 0.; worst = []; made = np.zeros(len(s))      # made = things of each kind that are no start items, on the same scale
    for t in range(4000):
        q = (A * v[None, :] * v[X]).sum(1); ready = q - made * np.exp(-size)                 # on the scale e^(2 size)
        if size == 0: new = g.binomial(np.round(ready).astype(np.int64), c).astype(float)
        else: new = c * ready * (1 + g.normal(size=len(s)) * np.sqrt((1 - c) / (c * np.maximum(ready, 1e-300))) * np.exp(-size))
        w = v * np.exp(-size) + new; made = made * np.exp(-size) + new; k = w.sum()
        if size == 0 and k < 1e7: v = w; k = 1.
        else: size = min(2 * size + np.log(k), 300.); v = w / k; made = made / k; worst.append(v.max() / v.min() if v.min() > 0 else np.inf)
        if len(worst) >= beats: break
    return worst
out = {}; done = 0
for p, many in ((1, 12), (2, 60), (3, 40)):
    N, B = frame(p)
    for _ in range(many):
        st = g.choice(np.arange(1, N), int(g.integers(2, min(2 * p + 2, N))), replace=False); k = closure(st, B); A = B[np.ix_(k, k)]
        if len(k) < 3 or not joined(A): continue
        X = np.array([[int(np.searchsorted(k, a ^ b)) if B[a, b] else 0 for b in k] for a in k]); s = np.zeros(len(k)); s[np.searchsorted(k, st)] = g.integers(1, 4, len(st))
        S = (1 - A) @ (1 - A) > 0; breaks = bool((S & (A > 0)).any())
        for c in (.02, .3, .9, 1.):
            r = run(A, X, s, c); out.setdefault((breaks, c), []).append((max(r[-2:]), next((i for i, a in enumerate(r) if a < 1.01), 999)))
ok = True
for (br, c), v in sorted(out.items()):
    a = np.array([x for x, _ in v]); ok &= bool((a < 1 + 1e-6).all()) if br else bool(np.median(a) > 1.01)
    print(("silence breaks        " if br else "one pair or its copies"), f"c = {c}: {len(v)} runs; greatest over least number after 300 more beats: middle {np.median(a):.6f}, most {a.max():.6f}" + (f"; within 1% after at most {max(b for _, b in v)} beats from 10^7 things on" if br else ""))
print("as argued" if ok else "NOT as argued")
