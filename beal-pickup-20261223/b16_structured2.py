"""B16 range, third search: residue pattern mod p AND parity counts.

Frame as in b16_structured.py (a = p*u, b integers).  New: the parity test fixes the number
of even entries of b from the number of even entries of a:  p*E_b = m*E_a (mod 2^p).
So b splits into 2p classes (residue mod p, parity) of known sizes, and the search can go
much wider.  Meet in the middle over those classes; exact integers; every hit is rechecked.
"""
from itertools import combinations_with_replacement as cwr
from math import comb
import sys, time
from b16_decoder import record
from b16_structured import class_patterns

def psums(q, K):
    return tuple(sum(x**j for x in q) for j in range(1, K + 1))

def splits(pat, evens):
    out = []
    def rec(i, left, cur):
        if i == len(pat):
            if left == 0: out.append(tuple(cur))
            return
        for e in range(max(0, left - sum(pat[i+1:])), min(pat[i], left) + 1):
            rec(i + 1, left - e, cur + [e])
    rec(0, evens, [])
    return out

def search(p, m, U, pad, limit=10**7):
    K = p - 1
    lo, hi = -pad, p * U + pad
    vals = {(r, q): [x for x in range(lo, hi + 1) if x % p == r and x % 2 == q] for r in range(p) for q in (0, 1)}
    parts_cache = {}
    def parts(cls, c):
        if (cls, c) not in parts_cache:
            parts_cache[(cls, c)] = [(psums(q, K), q) for q in cwr(vals[cls], c)]
        return parts_cache[(cls, c)]
    tables = {}
    hits = []; na = 0; skipped = 0
    for u in cwr(range(U + 1), p):
        if u[0] != 0 or u[-1] != U or len({x % p for x in u}) == 1: continue
        na += 1; s = sum(u)
        Ea = sum(1 if x % 2 == 0 else -1 for x in u)
        Ebs = [Eb for Eb in range(-m, m + 1, 2) if (p * Eb - m * Ea) % 2**p == 0]
        T = tuple(m * p**(j - 1) * sum(x**j for x in u) for j in range(1, K + 1))
        for pat in class_patterns(p, m, s):
            for Eb in Ebs:
                for sp in splits(pat, (m + Eb) // 2):
                    classes = [((r, 0), sp[r]) for r in range(p) if sp[r]] + [((r, 1), pat[r] - sp[r]) for r in range(p) if pat[r] - sp[r]]
                    cnt = lambda c: comb(len(vals[c[0]]) + c[1] - 1, c[1])
                    classes.sort(key=cnt, reverse=True)
                    left, right, pl, pr = [], [], 1, 1
                    for c in classes:
                        if pl <= pr: left.append(c); pl *= cnt(c)
                        else: right.append(c); pr *= cnt(c)
                    if pr > limit or pl > 20 * limit: skipped += 1; continue
                    key = tuple(sorted(right))
                    if key not in tables:
                        tab = {}
                        def build(i, acc, qs):
                            if i == len(right): tab.setdefault(acc, qs); return
                            for ps, q in parts(*right[i]):
                                build(i + 1, tuple(x + y for x, y in zip(acc, ps)), qs + q)
                        build(0, (0,) * K, ())
                        if len(tables) > 40: tables.clear()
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
                        for ps, q in parts(*left[i]):
                            scan(i + 1, tuple(x + y for x, y in zip(acc, ps)), qs + q)
                    scan(0, (0,) * K, ())
    return na, hits, skipped

if __name__ == "__main__":
    p = int(sys.argv[1])
    for job in sys.argv[2:]:
        m, U, pad = (int(x) for x in job.split(","))
        t0 = time.time()
        na, hits, skipped = search(p, m, U, pad)
        print(f"p={p} m={m}: a={p}u, largest u={U} ({na} lists), b in [{-pad},{p*U+pad}], forced class and parity sizes: "
              f"{len(hits)} collisions, {skipped} size patterns skipped as too large [{time.time()-t0:.0f}s]", flush=True)
        for a, b in hits[:3]:
            print(f"    a={a} b={b}", flush=True)
