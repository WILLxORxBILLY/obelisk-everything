"""Section 53, failed route 2: the small nodes are exactly symmetric about c = 2^-(m+1).  With z = x - c,
det[mu | x^S] = sum_K c^(sum S - sum K) det[C(t_j, k_i)] G(K), G(K) = det[mu | z^K]; the binomial minors are
>= 0.  Test: do all non-zero terms of one S share a sign?  Answer: almost never.  Usage: MMAX"""
# det[mu | x^S] = sum_K c^(sum S - sum K) * det[C(t_j, k_i)] * G(K),  G(K) = det[mu | z^K],  z = x - c, c = 2^-(m+1).
# Test: for each S, do all non-zero terms have one sign?
import itertools, sys, math, collections
from fractions import Fraction as Fr
def det(M):
    M = [[Fr(x) for x in r] for r in M]; n = len(M); d = Fr(1)
    for c in range(n):
        p = next((r for r in range(c, n) if M[r][c] != 0), None)
        if p is None: return Fr(0)
        if p != c: M[c], M[p] = M[p], M[c]; d = -d
        d *= M[c][c]
        for r in range(c + 1, n):
            f = M[r][c] / M[c][c]
            if f: M[r] = [a - f * b for a, b in zip(M[r], M[c])]
    return d
def run(m):
    L = [Fr(1, 2**s) - Fr(2**s - 1, 2**(m + 1)) for s in range(m + 1)]
    c = Fr(1, 2**(m + 1)); z = [l - c for l in L]
    # symmetry check
    assert all(z[s] == -z[m + 1 - s] for s in range(1, m + 1))
    def A(xv):
        tot = Fr(0)
        for i in range(m + 1):
            pr = Fr(1)
            for s in range(i): pr *= (xv - L[m - s])
            tot += 2**(i * (i + 3) // 2) * pr
        return tot
    A1 = A(Fr(1)); mu = [A(l) / A1 for l in L]
    Gc = {}
    def G(K):
        if K not in Gc: Gc[K] = det([[mu[s]] + [z[s]**k for k in K] for s in range(m + 1)])
        return Gc[K]
    stats = collections.Counter(); bad = []
    for S in itertools.combinations(range(2 * m + 1), m):
        pos = neg = Fr(0); npos = nneg = 0
        # K: increasing m-tuples with k_i <= t_i (only those can give non-zero binomial minors)
        def gen(i, lo, cur):
            if i == m: yield tuple(cur); return
            for k in range(lo, S[i] + 1):
                cur.append(k); yield from gen(i + 1, k + 1, cur); cur.pop()
        for K in gen(0, 0, []):
            g = G(K)
            if g == 0: continue
            D = det([[math.comb(t, k) for t in S] for k in K])
            if D == 0: continue
            term = c**(sum(S) - sum(K)) * D * g
            if term > 0: npos += 1; pos += term
            else: nneg += 1; neg += term
        coherent = (npos == 0) or (nneg == 0)
        stats['coherent' if coherent else 'mixed'] += 1
        if not coherent and len(bad) < 3: bad.append((S, npos, nneg, float(pos), float(neg)))
    return stats, bad
if __name__ == '__main__':
  for m in range(2, int(sys.argv[1]) + 1):
    st, bad = run(m)
    print(f"m={m}: {dict(st)}; mixed examples (S, #pos, #neg, sum pos, sum neg): {bad}", flush=True)
