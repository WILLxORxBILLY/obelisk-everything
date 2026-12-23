"""B16 range, second search: use the residue pattern that the proof forces.

Frame: a = p*u (length p, u integers, not all congruent mod p), b integers of length m,
equal power means 1..p-1.  Then sum b^j = m p^(j-1) sum u^j.
With s = sum u:
  type 1 (p does not divide s): the number of b_i in class rho != 0 is congruent to
          -m s / rho mod p, and the number in class 0 is congruent to m.
  type 2 (p divides s): every nonzero class of b holds a multiple of p entries.
For m just past p(p-1)/2 this fixes the class sizes, so the search can go much wider.
Meet in the middle over classes; exact integers.
"""
from itertools import combinations_with_replacement as cwr, product
import sys, time
from b16_decoder import record

def psums(q, K):
    return tuple(sum(x**j for x in q) for j in range(1, K + 1))

def class_patterns(p, m, s):
    """all class-size vectors (c_0..c_{p-1}) allowed for this s."""
    if s % p:
        base = [m % p] + [(-m * s * pow(r, -1, p)) % p for r in range(1, p)]
    else:
        base = [m % p] + [0] * (p - 1)
    rest = m - sum(base)
    if rest < 0 or rest % p: return []
    out = []
    def rec(i, left, cur):
        if i == p:
            if left == 0: out.append(tuple(cur))
            return
        for k in range(left + 1):
            rec(i + 1, left - k, cur + [base[i] + p * k])
    rec(0, rest // p, [])
    return out

def search(p, m, U, pad, verbose=True):
    K = p - 1
    lo, hi = -pad, p * U + pad
    vals = {r: [x for x in range(lo, hi + 1) if x % p == r] for r in range(p)}
    cache = {}
    def parts(r, c):
        key = (r, c)
        if key not in cache:
            cache[key] = [(psums(q, K), q) for q in cwr(vals[r], c)]
        return cache[key]
    hits = []; na = 0; tables = {}
    for u in cwr(range(U + 1), p):
        if u[0] != 0 or u[-1] != U or len({x % p for x in u}) == 1: continue
        s = sum(u); na += 1
        T = tuple(m * p**(j - 1) * sum(x**j for x in u) for j in range(1, K + 1))
        for pat in class_patterns(p, m, s):
            # split classes into two halves of balanced size
            order = sorted(range(p), key=lambda r: -pat[r])
            left, right = order[0::2], order[1::2]
            keyR = (pat, tuple(right))
            if keyR not in tables:
                tab = {}
                def build(i, acc, qs):
                    if i == len(right):
                        tab.setdefault(acc, qs); return
                    r = right[i]
                    for ps, q in parts(r, pat[r]):
                        build(i + 1, tuple(x + y for x, y in zip(acc, ps)), qs + q)
                build(0, (0,) * K, ())
                tables[keyR] = tab
                if len(tables) > 6: tables.pop(next(iter(tables)))
            tab = tables[keyR]
            def scan(i, acc, qs):
                if i == len(left):
                    rem = tuple(t - x for t, x in zip(T, acc))
                    got = tab.get(rem)
                    if got is not None:
                        a = [p * x for x in u]; b = sorted(qs + got)
                        assert record(a, p) == record(b, p)
                        hits.append((a, b, pat))
                    return
                r = left[i]
                for ps, q in parts(r, pat[r]):
                    scan(i + 1, tuple(x + y for x, y in zip(acc, ps)), qs + q)
            scan(0, (0,) * K, ())
    return na, hits

if __name__ == "__main__":
    p = int(sys.argv[1]); jobs = [tuple(int(x) for x in j.split(",")) for j in sys.argv[2:]]
    for m, U, pad in jobs:
        t0 = time.time()
        na, hits = search(p, m, U, pad)
        prim = [h for h in hits]
        print(f"p={p} m={m}: a={p}u with largest u={U} ({na} lists), b in [{-pad},{p*U+pad}] with the forced class sizes: "
              f"{len(hits)} collisions [{time.time()-t0:.0f}s]", flush=True)
        for a, b, pat in hits[:6]:
            print(f"    a={a} b={b} class sizes={pat}", flush=True)
