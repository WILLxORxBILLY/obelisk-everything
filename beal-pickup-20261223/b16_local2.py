"""B16 range: exact 2-adic test with mixed precision.

Level L = the low L bits of every entry are fixed.  Then sum C(.,k) is known modulo
2^(L - v2(k!)).  Decide by dynamic programming whether lists a (length n) and b (length m),
not all entries of one parity, satisfy  m*sum C(a_i,k) = n*sum C(b_i,k)  for k = 1..K-1
to that precision.  No solution at some level = no collision at all (see b16_local.py).
"""
import numpy as np, sys, time
from math import comb, factorial

def vl(x, l):
    v = 0
    while x % l == 0: x //= l; v += 1
    return v

def run(n, ms, K, L, l=2):
    mods = [l ** max(L - vl(factorial(k), l), 0) for k in range(1, K)]
    shape = tuple(mods)
    vecs = {}
    for x in range(l ** L):
        vecs.setdefault((x % l, tuple(comb(x, k) % mods[k - 1] for k in range(1, K))), None)
    axes = tuple(range(K - 1))
    start = np.zeros(shape, dtype=bool); start[(0,) * (K - 1)] = True
    cur = None; R = {}
    for cnt in range(1, max(ms + [n]) + 1):
        new = [np.zeros(shape, dtype=bool) for _ in range(l + 1)]
        if cnt > 1:
            anyall = cur[l].copy()
            for c2 in range(l): anyall |= cur[c2]
        for (c, v) in vecs:
            if cnt == 1:
                new[c] |= np.roll(start, v, axis=axes)
            else:
                new[c] |= np.roll(cur[c], v, axis=axes)
                other = cur[l].copy()
                for c2 in range(l):
                    if c2 != c: other |= cur[c2]
                new[l] |= np.roll(other, v, axis=axes)
        cur = new
        if cnt == n or cnt in ms: R[cnt] = [a.copy() for a in cur]
    idx = np.indices(shape).reshape(K - 1, -1)
    modarr = np.array(mods).reshape(-1, 1)
    def image(arr, mult):
        img = np.zeros(shape, dtype=bool); sel = arr.reshape(-1)
        if sel.any(): img[tuple((idx[:, sel] * mult) % modarr)] = True
        return img
    out = {}
    for m in ms:
        ok = False
        for fa in range(l + 1):
            A = image(R[n][fa], m)
            if not A.any(): continue
            for fb in range(l + 1):
                if fa == fb and fa < l: continue
                if (A & image(R[m][fb], n)).any(): ok = True
        out[m] = ok
    return out, mods

if __name__ == "__main__":
    n = int(sys.argv[1]); spec = sys.argv[2]; ms = [int(x) for x in sys.argv[3:]]
    parts = [int(v) for v in spec.split(":")] if ":" in spec else [2, int(spec)]
    l, L = parts[0], parts[1]
    K = parts[2] if len(parts) > 2 else n      # use only C(x,1..K-1): still a necessary test
    t0 = time.time()
    out, mods = run(n, ms, K, L, l)
    print(f"n={n}, prime {l}, level {L} (precision {mods}): lengths with NO solution: {[m for m in ms if not out[m]]}; "
          f"lengths with a solution: {[m for m in ms if out[m]]} [{time.time()-t0:.0f}s]")
