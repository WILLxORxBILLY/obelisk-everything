"""p = 7 against m = 23: collision search for the pattern 'b has every residue mod 23 once'
(the analogue of the m = 13 collision for p = 5).  Other residue patterns mod 23 are NOT
searched here.  Frame: a = 7u, b integers in a window.  Exact; every hit is rechecked."""
from itertools import combinations_with_replacement as cwr, product
import sys, time
from b16_decoder import record
p, m, K, q = 7, 23, 6, 23
ps = lambda z: tuple(sum(x**j for x in z) for j in range(1, K + 1))

def search(U, pad):
    lo, hi = -pad, p * U + pad
    vals = [[x for x in range(lo, hi + 1) if x % q == r] for r in range(q)]
    if any(not v for v in vals): return 0, [], 0
    order = sorted(range(q), key=lambda r: -len(vals[r]))
    left, right = order[0::2], order[1::2]
    tab = {}
    for combo in product(*[vals[r] for r in right]):
        tab.setdefault(ps(combo), combo)
    lefts = [(ps(c), c) for c in product(*[vals[r] for r in left])]
    hits = []; na = 0
    for u in cwr(range(U + 1), p):
        if u[0] != 0 or u[-1] != U or len({x % p for x in u}) == 1: continue
        Ea = sum(1 if x % 2 == 0 else -1 for x in u)
        if abs(Ea) != 1: continue                      # parity test: only E_a = 1 or -1 can work
        na += 1
        T = tuple(m * p**(j - 1) * sum(x**j for x in u) for j in range(1, K + 1))
        for s_, c in lefts:
            got = tab.get(tuple(t - x for t, x in zip(T, s_)))
            if got is not None:
                a = [p * x for x in u]; b = sorted(c + got)
                assert record(a, p) == record(b, p)
                hits.append((a, b))
    return na, hits, len(lefts)

if __name__ == "__main__":
    for job in sys.argv[1:]:
        U, pad = (int(x) for x in job.split(","))
        t0 = time.time()
        na, hits, nl = search(U, pad)
        print(f"p=7 m=23, b = one entry in each class mod 23: a=7u, largest u={U} ({na} lists that pass the parity test), "
              f"b in [{-pad},{7*U+pad}]: {len(hits)} collisions [{time.time()-t0:.0f}s]", flush=True)
        for a, b in hits[:3]: print(f"    a={a} b={b}", flush=True)
