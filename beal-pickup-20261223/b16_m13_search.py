"""p = 5 against m = 13: collision search that uses the residue patterns mod 13 (209 of
them, from b16_m13.py) and the parity count.  Classes = residue mod 26.  Exact; every hit
is rechecked.  Frame: a = 5u, b integers."""
from itertools import combinations_with_replacement as cwr
from math import comb
import sys, time, pickle
from b16_decoder import record
from b16_structured2 import splits, psums
p, m, K, q = 5, 13, 4, 13
pats = pickle.load(open('/tmp/claude-0/s/538813324337/scratchpad/m13_patterns.pkl', 'rb'))

def search(U, pad, limit=3 * 10**6):
    lo, hi = -pad, p * U + pad
    vals = {(r, e): [x for x in range(lo, hi + 1) if x % q == r and x % 2 == e] for r in range(q) for e in (0, 1)}
    cache = {}
    def parts(cls, c):
        if (cls, c) not in cache: cache[(cls, c)] = [(psums(z, K), z) for z in cwr(vals[cls], c)]
        return cache[(cls, c)]
    tables = {}; hits = []; na = 0; skipped = 0
    for u in cwr(range(U + 1), p):
        if u[0] != 0 or u[-1] != U or len({x % p for x in u}) == 1: continue
        na += 1
        Ea = sum(1 if x % 2 == 0 else -1 for x in u)
        Ebs = [Eb for Eb in range(-m, m + 1, 2) if (p * Eb - m * Ea) % 32 == 0]
        T = tuple(m * p**(j - 1) * sum(x**j for x in u) for j in range(1, K + 1))
        for pat in pats:
            if sum(c * r for r, c in enumerate(pat)) % q != T[0] % q: continue      # sum of b mod 13
            for Eb in Ebs:
                for sp in splits(pat, (m + Eb) // 2):
                    classes = [((r, 0), sp[r]) for r in range(q) if sp[r]] + [((r, 1), pat[r] - sp[r]) for r in range(q) if pat[r] - sp[r]]
                    cnt = lambda c: comb(len(vals[c[0]]) + c[1] - 1, c[1])
                    if any(cnt(c) == 0 for c in classes): continue
                    classes.sort(key=cnt, reverse=True)
                    left, right, pl, pr = [], [], 1, 1
                    for c in classes:
                        if pl <= pr: left.append(c); pl *= cnt(c)
                        else: right.append(c); pr *= cnt(c)
                    if pr > limit or pl > 10 * limit: skipped += 1; continue
                    key = tuple(sorted(right))
                    if key not in tables:
                        tab = {}
                        def build(i, acc, qs):
                            if i == len(right): tab.setdefault(acc, qs); return
                            for ps_, z in parts(*right[i]):
                                build(i + 1, tuple(x + y for x, y in zip(acc, ps_)), qs + z)
                        build(0, (0,) * K, ())
                        if len(tables) > 3000: tables.clear()
                        tables[key] = tab
                    tab = tables[key]
                    def scan(i, acc, qs):
                        if i == len(left):
                            got = tab.get(tuple(t - x for t, x in zip(T, acc)))
                            if got is not None:
                                a = [p * x for x in u]; b = sorted(qs + got)
                                assert record(a, p) == record(b, p)
                                hits.append((a, b))
                            return
                        for ps_, z in parts(*left[i]):
                            scan(i + 1, tuple(x + y for x, y in zip(acc, ps_)), qs + z)
                    scan(0, (0,) * K, ())
    return na, hits, skipped

if __name__ == "__main__":
    for job in sys.argv[1:]:
        U, pad = (int(x) for x in job.split(","))
        t0 = time.time()
        na, hits, skipped = search(U, pad)
        print(f"p=5 m=13: a=5u, largest u={U} ({na} lists), b in [{-pad},{5*U+pad}], residue patterns mod 13 and parity: "
              f"{len(hits)} collisions, {skipped} patterns skipped [{time.time()-t0:.0f}s]", flush=True)
        for a, b in hits[:3]: print(f"    a={a} b={b}", flush=True)
