"""B16 range: do solutions modulo 2^r keep lifting?  (evidence, not proof)

Unknown integer lists a (length n) and b (length m), not all of one parity together, with
m*sum C(a_i,k) = n*sum C(b_i,k) for k = 1..K-1.  Bits are chosen level by level.  With the
low L bits of every entry known, sum C(.,k) is known modulo 2^(L - v2(k!)).
All entries but four get random bits; the last four entries of b are searched (16 choices
per level).  Reported: the deepest level reached over many random trials.
"""
import random, sys
from math import comb, factorial

def v2int(x):
    v = 0
    while x % 2 == 0: x //= 2; v += 1
    return v

def trial(n, m, K, depth, rng, free=4, budget=400):
    A = [0] * n; B = [0] * m
    vk = [v2int(factorial(k)) for k in range(K)]
    best = 0; nodes = [0]
    def ok(L):
        for k in range(1, K):
            prec = L - vk[k]
            if prec <= 0: continue
            mod = 1 << prec
            if (m * sum(comb(x, k) for x in A) - n * sum(comb(x, k) for x in B)) % mod: return False
        return True
    def rec(L):
        nonlocal best
        nodes[0] += 1
        if nodes[0] > budget: return True       # budget: stop this trial
        if L > depth: return True
        bit = 1 << (L - 1)
        for i in range(n): A[i] = (A[i] & (bit - 1)) | (bit if rng.random() < 0.5 else 0)
        for i in range(m - free): B[i] = (B[i] & (bit - 1)) | (bit if rng.random() < 0.5 else 0)
        opts = list(range(1 << free)); rng.shuffle(opts)
        if L == 1:
            # parities: the test at X = -1 fixes the even-minus-odd count of b from that of a
            Ea = sum(1 if x % 2 == 0 else -1 for x in A)
            Ebs = [Eb for Eb in range(-m, m + 1, 2) if (n * Eb - m * Ea) % 2**K == 0 and not (abs(Ea) == n and Eb * n == Ea * m)]
            if not Ebs: return False
            odd = (m - rng.choice(Ebs)) // 2
            par = [1] * odd + [0] * (m - odd); rng.shuffle(par)
            for i in range(m): B[i] = par[i]
            if ok(1):
                best = max(best, 1)
                return rec(2)
            return False
        for o in opts:
            for j in range(free):
                i = m - free + j
                B[i] = (B[i] & (bit - 1)) | (bit if (o >> j) & 1 else 0)
            if ok(L):
                best = max(best, L)
                if rec(L + 1): return True
        return False
    rec(1)
    return best

if __name__ == "__main__":
    n = int(sys.argv[1]); depth = int(sys.argv[2]); trials = int(sys.argv[3])
    rng = random.Random(5)
    for m in [int(x) for x in sys.argv[4:]]:
        hist = {}
        for _ in range(trials):
            d = trial(n, m, n, depth, rng, free=n - 1 if n > 5 else 4, budget=400 if n <= 5 else 120)
            hist[d] = hist.get(d, 0) + 1
        top = max(hist)
        print(f"n={n} m={m}: deepest level reached {top} of {depth} (in {hist[top]} of {trials} trials); "
              f"levels reached: {dict(sorted(hist.items()))}", flush=True)
