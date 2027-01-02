"""Step 160, by another road. Agent-written, Dec 30, 2026 (Maldacena session).
In rounds: numbers after a round = start + one new thing for each ordered pair of others there were before.
Random kind sets on one, two and three pairs that hang together, random starts, from alike to very uneven.
1. silence carries over among the kinds exactly when they are of three sorts (one pair with copies);
2. the worst pair (greatest number over that of a kind other to it) never gets worse in a round, nor in a lot of any size;
3. frames where silence breaks: the mix ends even; one pair with copies: it swings, unless the three sorts start alike in number."""
import numpy as np
g = np.random.default_rng(160)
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
bad = 0; res = {}; slow = 0; mism = 0
for p, many in ((1, 30), (2, 260), (3, 160)):
    N, B = frame(p)
    for _ in range(many):
        st = g.choice(np.arange(1, N), int(g.integers(2, min(2 * p + 3, N))), replace=False); c = closure(st, B)
        A = B[np.ix_(c, c)].astype(bool)
        if len(c) < 3 or not joined(A): continue
        n = len(c); X = np.array([[int(np.searchsorted(c, a ^ b)) if B[a, b] else 0 for b in c] for a in c])
        S = ~A; breaks = bool(((S.astype(int) @ S.astype(int) > 0) & A).any()); sorts = len({tuple(r) for r in A}); mism += breaks == (sorts == 3)
        s = np.zeros(n); s[np.searchsorted(c, st)] = np.floor(10 ** (g.random(len(st)) * g.choice([0, 1, 6]))) ; one = [s[(A == A[i]).all(1)].sum() for i in range(n)]
        Q = lambda x: (A * x[None, :] * x[X]).sum(1)
        worst = lambda x: (np.where(A, x[:, None] / x[None, :], 0)).max()
        # lots of any size on positive numbers
        x = 10 ** (g.random(n) * 4); w = worst(x); q = Q(x); bad += any(worst(a * x + t * q) > w * (1 + 1e-9) for a, t in ((0, 1), (1, 1e-6), (1, 1e-3), (1, 1), (.5, 3)))
        # the real rounds: v = numbers / e^size
        v = s.copy(); size = 0.; seen = []; first = None
        for t in range(400):
            w = Q(v) + s * np.exp(-2 * size); k = w.sum(); size = min(2 * size + np.log(k), 300.); v = w / k
            r = v.max() / v.min() if v.min() > 0 else np.inf; seen.append(r)
            if first is None and r < 1.01: first = t + 1
        alike = len(set(one)) == 1; kind = "silence breaks" if breaks else ("one pair and copies, sorts alike" if alike else "one pair and copies, sorts uneven")
        res.setdefault(kind, []).append((max(seen[-2:]), first or 0, n))
print("kind sets where 'silence breaks' and 'three sorts' disagree:", mism, "| rounds or lots that made the worst pair worse:", bad)
for k, v in sorted(res.items()): print(f"{k}: {len(v)} starts, {min(a[2] for a in v)} to {max(a[2] for a in v)} kinds; greatest over least share after 400 rounds: {min(a[0] for a in v):.6f} to {max(a[0] for a in v):.6f}; within 1% after at most {max(a[1] for a in v)} rounds")
print("as proved" if mism == 0 and bad == 0 and all(abs(a[0] - 1) < 1e-9 for a in res["silence breaks"]) and all(a[0] > 1.0001 for a in res.get("one pair and copies, sorts uneven", [])) else "NOT as proved")
