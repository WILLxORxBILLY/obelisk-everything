"""Does the mix remember its start? A second road to checks/Memory.lean, with no Lean. Agent-written, Dec 30, 2026 (Maldacena session). Step 144.
1. The exponents 2r/d of every kind of joined frame found on up to four pairs, and of the charged sort on up to five.
2. Runs on the kinds that a row of k items makes (the pairs of k + 1 points), 300 each, up to 10^9 acts: how the leaning grows. They start with 3 things
   of each kind, since the law is about what happens near even. From a bare row it takes far longer to come near (step 140).
3. Can one tell two starts apart after a long time? Start A has about 20 more things at point 0, start B at point 1. The number given is the distance between
   the two means, in units of the spread: near 0 means no.
Runs go act by act for 1,500 acts, then in lots of 1% of what is there with the chances held fixed inside a lot. That is an approximation."""
import itertools, math, sys
from concurrent.futures import ProcessPoolExecutor
import numpy as np
def frame(p):
    N = 4 ** p; v = np.arange(N); s = np.zeros((N, N), int)
    for i in range(p): s += np.outer(v >> 2 * i & 1, v >> 2 * i + 1 & 1) + np.outer(v >> 2 * i + 1 & 1, v >> 2 * i & 1)
    return N, s % 2
def closure(st, B):
    c = set(int(m) for m in st)
    while (n := {u ^ v for u in c for v in c if B[u, v]} - c): c |= n
    return sorted(c)
def joined(c, B):
    t = [c[0]]; seen = {c[0]}
    while t: m = t.pop(); new = [n for n in c if B[m, n] and n not in seen]; seen.update(new); t += new
    return len(seen) == len(c)
def runs(k, marks, extra, seed, many=300):
    n = k + 1; P = list(itertools.combinations(range(n), 2)); ix = {e: i for i, e in enumerate(P)}
    L = np.array([(ix[a, b], ix[b, c], ix[a, c]) for a, b, c in itertools.combinations(range(n), 3)]); T = np.concatenate([L[:, [1, 2, 0]], L[:, [2, 0, 1]], L]); I = np.zeros((len(T), len(P))); I[np.arange(len(T)), T[:, 2]] = 1
    s = np.full(len(P), 3.); at = np.array([[float(i in e) for e in P] for i in range(n)]); s += extra * at[0] * (~at[1].astype(bool)) / (n - 2)
    s = np.round(s); X = np.tile(s, (many, 1)); g = np.random.default_rng(seed); t = 0; out = []; marks = list(marks)
    while marks:
        r = 2 * (X[:, T[:, 0]] * X[:, T[:, 1]]) @ I - (X - s); lot = 1 if t < 1500 else int(.01 * (t + s.sum())) + 1
        X = X + (np.eye(len(P))[(g.random(many)[:, None] * r.sum(1, keepdims=True) >= r.cumsum(1)).sum(1).clip(max=len(P) - 1)] if lot == 1 else np.array([g.multinomial(lot, q / q.sum()) for q in r])); t += lot
        if t >= marks[0]: f = X @ (at - at.mean(1, keepdims=True)).T; w = f[:, 0] - f[:, 1]; marks.pop(0); out.append((t, float((f ** 2).mean()), float(2 * abs(w.mean()) / w.std())))
    return out
def job(a): return a, runs(*a)
if __name__ == "__main__":
    ok = True
    def say(good, text):
        global ok; ok &= bool(good); print(("" if good else "NOT AS PROVED: ") + text, flush=True)
    g = np.random.default_rng(0); seen = {}; sorts = {}
    for p, many in ((1, 5), (2, 120), (3, 160), (4, 12)):
        N, B = frame(p)
        for c in [closure(g.choice(np.arange(1, N), g.integers(2, min(2 * p + 3, N)), replace=False), B) for _ in range(many)] + [list(range(1, N))]:
            if len(c) < 3 or not joined(c, B): continue
            e = np.linalg.eigvalsh(B[np.ix_(c, c)].astype(float)); d = round(e[-1]); seen[len(c), d] = round(2 * float(e[-2]) / d, 4) + 0.; one = {tuple(B[m, c]) for m in c}; sorts[len(c), d] = (len(one), len(c) // len(one), seen[len(c), d])
            if len(c) == N - 1: ok &= abs(max(abs(2 * v / d) for v in e[:-1]) - 2 ** (1 - p)) < 1e-9
    say(True, f"(kinds, others of each): exponent {dict(sorted(seen.items()))}"); say(all(abs(max(seen[4 ** p - 1, 4 ** p // 2], 0) - 2 ** (1 - p)) < 1e-3 for p in (2, 3, 4)), "complete frames on 2, 3, 4 pairs: 1/2, 1/4, 1/8")
    rows = {n * (n - 1) // 2 for n in range(7, 20)}
    say(all((v[2] == .5) == (v[0] == 15) and (v[2] > .5) == (v[0] in rows and k[1] // v[1] == 2 * (round((1 + (1 + 8 * v[0]) ** .5) / 2) - 2)) for k, v in sorts.items()),
        f"kinds, others: (different kinds, copies of each, exponent) {dict(sorted(sorts.items()))}. On the border: only copies of the 15 kinds of two pairs. Above it: only rows of six or more")
    for n in (3, 4, 5):
        N, B = frame(n); v = np.arange(N); q0 = sum((v >> 2 * i & 1) * (v >> 2 * i + 1 & 1) for i in range(n)) % 2
        for q in (q0, (q0 + (v & 1) + (v >> 1 & 1)) % 2):
            C = np.flatnonzero(q == 1); t = N - 2 * len(C); A = B[np.ix_(C, C)].astype(float); e = np.linalg.eigvalsh(A); d = round(e[-1])
            say(t * t == N and 4 * d == t * t - 2 * t and set(np.round(e[:-1], 6)) == {t / 2, -t / 4}, f"charged sort, {n} pairs, t = {t}: {len(C)} kinds, each other to {d}, r = {t / 2:g} or {-t / 4:g}, largest exponent {max(t, -t / 2) / d:.4f}")
    marks = [10 ** 3, 10 ** 5, 10 ** 7, 10 ** 9]; jobs = [(k, marks, 0, 1) for k in (3, 4, 5, 6, 8)] + [(k, marks, 20, 2) for k in (3, 4, 5, 6, 8)]
    with ProcessPoolExecutor(4) as ex: res = dict(((a[0], a[2]), r) for a, r in ex.map(job, jobs))
    for k in (3, 4, 5, 6, 8):
        e = (k - 3) / (k - 1); o = res[k, 0]; law = (lambda t: t) if e < .5 else (lambda t: t * math.log(t)) if e == .5 else (lambda t: t ** (2 * e)); q = [v / law(t) for t, v, _ in o]; apart = [round(a, 2) for _, _, a in res[k, 20]]
        say(abs(math.log(q[3] / q[2])) < .25 and (apart[-1] < .6 if e < .5 else apart[-1] > 1 if e > .5 else True), f"row of {k}, exponent {e:.3f}: mean square of the leaning / {'acts' if e < .5 else 'acts log acts' if e == .5 else f'acts^{2 * e:.2f}'} at 10^3, 10^5, 10^7, 10^9 acts: {[f'{c:.3g}' for c in q]}; two starts apart by {apart}")
    print("as proved" if ok else "NOT as proved"); sys.exit(0 if ok else 1)
