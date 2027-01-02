"""Process weights against the fair law as the rank grows (Dec 31, open-questions/FAIR-LAW.md; corrected after audit N8).
The full-family answer is the collection's own (charge-observer study, Complete and Infinite Record Theorems); this
check recomputes it and adds the explicit distance and the quadratic and edges cases. A family is a set S of meanings
in a binary space of even dimension d with an alternating comparison B; the weights are equal weight on S. A word of
length k is the readings B(a_1, m), ..., B(a_k, m) of one meaning m by k linearly independent probes. The yardstick
is the uniform law 2^(-k) on words of length k (the finite-law theorem's conclusion, used as a yardstick only).
Checked, exactly, by counting:
 full (all nonzero meanings, N = 2^d): word counts N/2^k, all-silent one fewer; the total variation from the uniform
       law, computed from the counts, equals (1 - 2^-k)/(N - 1) for every k <= d tried;
 quadratic sets (Q = 1, Q hyperbolic or elliptic refining B): single probes read 1 with weight
       1/2 +- 2^(d/2-1)/(2|S|); words of up to 3 probes within 2^(d/2-1)/|S| of 2^-k; but at length d the total
       variation is 1 - |S|/2^d (about 1/2), and the all-silent word already has weight 0 for d/2 probes spanning a
       subspace where Q is 0 (hyperbolic) or for d/2 + 1 probes (elliptic);
 edges on n marks (pairs of marks, overlap parity; odd n, and even n modulo the all-ones vector): a pair-of-marks
       probe reads 1 with weight 4(n-2)/(n(n-1)).
Own code, Python 3."""
import itertools, random
from fractions import Fraction as Fr
random.seed(20261231)
def popc(x): return bin(x).count('1')
def sympl(d): return lambda x, y: popc(((x & 0x5555555555555555) << 1 & y) | ((x >> 1 & 0x5555555555555555) & y)) & 1
def Qhyp(x, d): return sum(((x >> (2 * i)) & 1) * ((x >> (2 * i + 1)) & 1) for i in range(d // 2)) & 1
def Qell(x, d): return (Qhyp(x, d) + (x & 1) + ((x >> 1) & 1)) & 1
def rank(vecs):
    basis = []
    for v in vecs:
        for b in basis: v = min(v, v ^ b)
        if v: basis.append(v)
    return len(basis)
def word_law(S, probes, B):
    cnt = {}
    for m in S:
        w = tuple(B(a, m) for a in probes); cnt[w] = cnt.get(w, 0) + 1
    return cnt
def tv(law, size, k):
    return sum(abs(Fr(law.get(w, 0), size) - Fr(1, 1 << k)) for w in itertools.product((0, 1), repeat=k)) / 2
def rand_indep(space, k):
    while True:
        ps = random.sample(space, k)
        if rank(ps) == k: return ps
ok = True
print('FULL FAMILY (all nonzero meanings), N = 2^d:')
for d in (2, 4, 6, 8, 10):
    B = sympl(d); N = 1 << d; S = list(range(1, N)); exact = True; tvs = {}
    for k in range(1, min(d, 4) + 1):
        for _ in range(60):
            ps = rand_indep(S, k); law = word_law(S, ps, B)
            exact &= all(law.get(w, 0) == N // (1 << k) - (0 if any(w) else 1) for w in itertools.product((0, 1), repeat=k))
            t = tv(law, len(S), k); tvs.setdefault(k, set()).add(t)
            exact &= t == Fr((1 << k) - 1, (1 << k) * (N - 1))
    ps = rand_indep(S, d); allsilent = word_law(S, ps, B).get(tuple([0] * d), 0)
    print('  d = %2d, N = %5d: counts N/2^k, all-silent one fewer, and distance (from counts) = (1 - 2^-k)/(N - 1): %s; distances %s; all-silent word of length d: count %d' % (d, N, exact, ', '.join('k=%d %s' % (k, sorted(v)[0]) for k, v in sorted(tvs.items())), allsilent))
    ok &= exact and allsilent == 0
print('QUADRATIC SETS (Q = 1):')
for d in (4, 6, 8, 10):
    B = sympl(d); N = 1 << d; space = list(range(1, N))
    for name, Q in (('hyperbolic', Qhyp), ('elliptic', Qell)):
        S = [x for x in range(1, N) if Q(x, d)]; size = len(S)
        singles = {Fr(sum(B(a, m) for m in S), size) for a in space}
        pred = {Fr(1, 2) + Fr(1 << (d // 2 - 1), 2 * size), Fr(1, 2) - Fr(1 << (d // 2 - 1), 2 * size)}
        maxdev = Fr(0)
        for k in (1, 2, 3):
            for _ in range(80):
                law = word_law(S, rand_indep(space, k), B)
                maxdev = max(maxdev, max(abs(Fr(law.get(w, 0), size) - Fr(1, 1 << k)) for w in itertools.product((0, 1), repeat=k)))
        bound = Fr(1 << (d // 2 - 1), size)
        full_tv = tv(word_law(S, rand_indep(space, d), B), size, d)
        # explicit zero-weight word: probes x_0, x_2, ..., x_{d-2} (hyperbolic, k = d/2) or x_0, x_1, x_2, x_4, ... (elliptic, k = d/2 + 1)
        probes = [1 << (2 * i) for i in range(d // 2)] if name == 'hyperbolic' else [1, 2] + [1 << (2 * i) for i in range(1, d // 2)]
        zero = word_law(S, probes, B).get(tuple([0] * len(probes)), 0)
        print('  d = %2d %-10s |S| = %4d: single-probe weights %s (predicted %s); largest word deviation, k <= 3: %.5f (bound %.5f); distance at k = d: %s (1 - |S|/2^d = %s); all-silent word for %d probes: count %d' % (
            d, name, size, sorted(str(x) for x in singles), sorted(str(x) for x in pred), float(maxdev), float(bound), full_tv, Fr(N - size, N), len(probes), zero))
        ok &= singles <= pred and maxdev <= bound and full_tv == Fr(N - size, N) and zero == 0
print('EDGES ON n MARKS (pairs of marks, overlap parity; even n taken modulo the all-ones vector):')
for nm in (5, 6, 7, 8, 9, 10, 11, 12, 15, 21, 31):
    full = (1 << nm) - 1
    canon = (lambda v: min(v, v ^ full)) if nm % 2 == 0 else (lambda v: v)
    pairs = sorted({canon((1 << i) | (1 << j)) for i, j in itertools.combinations(range(nm), 2)})
    B = lambda x, y: popc(x & y) & 1
    p1 = Fr(sum(B(0b11, m) for m in pairs), len(pairs)); pred = Fr(4 * (nm - 2), nm * (nm - 1))
    print('  n = %2d marks (rank %2d), %3d meanings: a pair-of-marks probe reads 1 with weight %s (predicted %s)' % (nm, nm - 1 if nm % 2 else nm - 2, len(pairs), p1, pred))
    ok &= p1 == pred and len(pairs) == nm * (nm - 1) // 2
print(('PASS' if ok else 'FAIL') + ' full family: uniform law conditioned on a nonzero meaning, distance (1 - 2^-k)/(N - 1) from the counts; quadratic: near uniform at fixed short lengths, about 1/2 away at length d, zero-weight words from length d/2 or d/2 + 1; edges: pair probes read 1 with weight 4(n-2)/(n(n-1))')
