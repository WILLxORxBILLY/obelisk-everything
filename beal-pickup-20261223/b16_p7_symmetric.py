"""p = 7, six means: search for a collision among lists that are symmetric about their mean.
For symmetric lists the odd moments agree for free, so only the means of powers 2, 4, 6
must match.  Short list: 0, +-7x1, +-7x2, +-7x3.  Long list: pairs +-y (and one 0 if m is odd).
Section 1 of NEW-RESULTS applies with the second pattern: every nonzero class modulo 7 of
the long list holds a multiple of 7 entries, in at least 4 classes.  So the pairs split as
7k pairs with y = +-rho (mod 7) for rho in {1, 2, 3} and the rest with y = 0 (mod 7).
Exact integers; every hit is rechecked with the general record function.
"""
from itertools import combinations_with_replacement as cwr
from math import gcd
import sys, time
from b16_decoder import record
p = 7
pw = lambda q: (sum(y**2 for y in q), sum(y**4 for y in q), sum(y**6 for y in q))

def search(m, Ymax, Xmax):
    P = m // 2
    cls = {r: [y for y in range(1, Ymax + 1) if y % 7 in (r, 7 - r)] for r in (1, 2, 3)}
    cls[0] = [y for y in range(0, Ymax + 1) if y % 7 == 0]
    hits = []; work = 0
    configs = [(k1, k2, k3) for k1 in range(P // 7 + 1) for k2 in range(P // 7 + 1) for k3 in range(P // 7 + 1)
               if 7 * (k1 + k2 + k3) <= P and sum(1 for k in (k1, k2, k3) if k) >= 2]
    for ks in configs:
        z = P - 7 * sum(ks)
        groups = [(r, 7 * k) for r, k in zip((1, 2, 3), ks) if k] + ([(0, z)] if z else [])
        sizes = [len(list(cwr(cls[r], c))) if c <= 8 else 10**9 for r, c in groups]
        if max(sizes) > 3 * 10**6 or any(c > 8 for r, c in groups): continue
        groups = [g for _, g in sorted(zip(sizes, groups), reverse=True)]
        left, right = groups[0], groups[1:]
        tab = {}
        def build(i, acc, qs):
            if i == len(right): tab.setdefault(acc, qs); return
            r, c = right[i]
            for q in cwr(cls[r], c):
                s = pw(q); build(i + 1, (acc[0] + s[0], acc[1] + s[1], acc[2] + s[2]), qs + q)
        build(0, (0, 0, 0), ())
        lefts = [(pw(q), q) for q in cwr(cls[left[0]], left[1])]
        work += len(lefts)
        for xs in cwr(range(0, Xmax + 1), 3):
            if xs[2] == 0 or gcd(gcd(xs[0], xs[1]), xs[2]) != 1 or len(set(xs)) < 2: continue
            T = tuple(m * 7**(2 * j - 1) * sum(x**(2 * j) for x in xs) for j in (1, 2, 3))
            for s, q in lefts:
                got = tab.get((T[0] - s[0], T[1] - s[1], T[2] - s[2]))
                if got is not None:
                    a = sorted([0] + [7 * x for x in xs] + [-7 * x for x in xs])
                    ys = q + got
                    b = sorted(list(ys) + [-y for y in ys] + ([0] if m % 2 else []))
                    assert len(b) == m and record(a, p) == record(b, p)
                    hits.append((a, b))
    return hits, len(configs), work

if __name__ == "__main__":
    for job in sys.argv[1:]:
        m, Ymax, Xmax = (int(v) for v in job.split(","))
        t0 = time.time()
        hits, nc, work = search(m, Ymax, Xmax)
        print(f"p=7 m={m}, symmetric lists, y up to {Ymax}, x up to {Xmax}: {len(hits)} collisions "
              f"({nc} class patterns) [{time.time()-t0:.0f}s]", flush=True)
        for a, b in hits[:2]: print(f"    a={a}\n    b={b}", flush=True)
