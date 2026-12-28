"""B16: is the range 0 < m < p(p-1)/2 sharp?  Exhaustive search, in a window, for a real
collision at lengths just past the triangular number, p = 5 (triangular number 10).
A collision = a nonconstant list a of length 5 and a list b of length m with equal power
means 1..4.  If b is an integer list then 5 | sum a^j for j=1..4, so all a_i are congruent
mod 5; after a shift a = 5u.  We scan every u in [0,U] and every integer b in a window
by meet in the middle (b = left part + right part, keyed by the four power sums).
"""
from fractions import Fraction as Fr
from itertools import combinations_with_replacement as cwr
import sys, time
from b16_decoder import record, decode

p = 5
def scan(m, U, pad):
    lo, hi = -pad, 5 * U + pad
    vals = range(lo, hi + 1)
    k1 = m // 2; k2 = m - k1
    table = {}
    for part in cwr(vals, k2):
        key = (sum(part), sum(x*x for x in part), sum(x**3 for x in part), sum(x**4 for x in part))
        table.setdefault(key, part)
    lefts = [(sum(q), sum(x*x for x in q), sum(x**3 for x in q), sum(x**4 for x in q), q) for q in cwr(vals, k1)]
    hits = []; na = 0
    for u in cwr(range(U + 1), p):
        if u[0] != 0 or u[-1] != U or len({x % p for x in u}) == 1: continue
        a = [p * x for x in u]
        S = [sum(x**j for x in a) for j in range(1, 5)]
        if any((m * s) % p for s in S): continue
        T = [m * s // p for s in S]; na += 1
        for s1, s2, s3, s4, q in lefts:
            r = table.get((T[0] - s1, T[1] - s2, T[2] - s3, T[3] - s4))
            if r is not None and (not q or q[-1] <= r[0]):
                b = list(q) + list(r)
                assert record(a, p) == record(b, p)
                hits.append((a, b))
    return na, hits

if __name__ == "__main__":
    jobs = [(m, U, pad) for U, pad in ((2, 3), (3, 3), (4, 2)) for m in (11, 12, 13, 14)]
    jobs += [(11, 5, 2), (12, 5, 1)]
    for m, U, pad in jobs:
        t0 = time.time()
        na, hits = scan(m, U, pad)
        print(f"p=5 m={m}: lists a=5u with max u={U} ({na} of them), b in [{-pad},{5*U+pad}]: "
              f"{len(hits)} collisions [{time.time()-t0:.0f}s]", flush=True)
        for a, b in hits[:4]:
            ra = record(a, p)
            print(f"    a={a}  b={b}  means={[str(x) for x in ra]}  decoder says: {decode(ra, p)}", flush=True)
