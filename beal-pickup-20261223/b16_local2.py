"""B16 range: exact 2-adic test with mixed precision.

Level L = the low L bits of every entry are fixed.  Then sum C(.,k) is known modulo
2^(L - v2(k!)).  Decide by dynamic programming whether lists a (length n) and b (length m),
not all entries of one parity, satisfy  m*sum C(a_i,k) = n*sum C(b_i,k)  for k = 1..K-1
to that precision.  No solution at some level = no collision at all (see b16_local.py).
"""
import numpy as np, sys, time
from math import comb, factorial

def v2int(x):
    v = 0
    while x % 2 == 0: x //= 2; v += 1
    return v

def run(n, ms, K, L):
    mods = [1 << max(L - v2int(factorial(k)), 0) for k in range(1, K)]
    shape = tuple(mods)
    vecs = {}
    for x in range(1 << L):
        vecs.setdefault((x & 1, tuple(comb(x, k) % mods[k - 1] for k in range(1, K))), None)
    axes = tuple(range(K - 1))
    start = np.zeros(shape, dtype=bool); start[(0,) * (K - 1)] = True
    cur = None; R = {}
    for cnt in range(1, max(ms + [n]) + 1):
        new = [np.zeros(shape, dtype=bool) for _ in range(3)]
        for (c, v) in vecs:
            if cnt == 1:
                new[c] |= np.roll(start, v, axis=axes)
            else:
                new[c] |= np.roll(cur[c], v, axis=axes)
                new[2] |= np.roll(cur[2] | cur[1 - c], v, axis=axes)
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
        for fa in range(3):
            A = image(R[n][fa], m)
            if not A.any(): continue
            for fb in range(3):
                if fa == fb and fa < 2: continue
                if (A & image(R[m][fb], n)).any(): ok = True
        out[m] = ok
    return out, mods

if __name__ == "__main__":
    n = int(sys.argv[1]); L = int(sys.argv[2]); ms = [int(x) for x in sys.argv[3:]]
    t0 = time.time()
    out, mods = run(n, ms, n, L)
    print(f"n={n}, level {L} (precision {mods}): lengths with NO solution: {[m for m in ms if not out[m]]}; "
          f"lengths with a solution: {[m for m in ms if out[m]]} [{time.time()-t0:.0f}s]")
