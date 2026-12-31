"""Do the process weights meet the finite-law fair law 2^(-length) as the rank grows? (Dec 31, open-questions/FAIR-LAW.md)
A family is a set S of meanings in a binary space of even dimension d with an alternating comparison B; the process
weights are equal weight on S (the round process keeps it from one item per member, MEASURE; from other connected
starts it tends there, checked). A word of length k is the readings B(a_1, m), ..., B(a_k, m) of one meaning m drawn
with those weights, by k linearly independent probes a_i. The fair law gives every word 2^(-k) (finite-law theorem,
3-studies/memory-and-records/continuation-readout/finite-law/README.md l.3). Families (the classified ones):
full (all nonzero meanings), quadratic sets (Q = 1 for a hyperbolic or elliptic Q refining B), edges on N marks
(pairs of marks, comparison = parity of the overlap; N = d + 1 or d + 2). Checked, exactly, by counting:
 full: every word of k independent probes has count N/2^k, the all-silent word one fewer, for every probe set tried;
       so the distance from the fair law is (1 - 2^-k)/(N - 1) (N = 2^d), and at k = d the all-silent word has weight 0;
 quadratic: every single probe reads 1 with weight 1/2 +- 2^(d/2-1)/(2|S|) (Walsh sums of Q), and no word of up to 3
       probes deviates from 2^-k by more than 2^(d/2-1)/|S|;
 edges: a pair-of-marks probe reads 1 with weight 4(N-2)/(N(N-1)), which falls to 0 as N grows.
Own code, Python 3."""
import itertools, random
from fractions import Fraction as Fr
random.seed(20261231)
def popc(x): return bin(x).count('1')
def sympl(d):
    B = lambda x, y: popc(((x & 0x5555555555555555) << 1 & y) | ((x >> 1 & 0x5555555555555555) & y)) & 1
    return B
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
def rand_indep(space, k):
    while True:
        ps = random.sample(space, k)
        if rank(ps) == k: return ps
ok = True
print('FULL FAMILY (all nonzero meanings), N = 2^d:')
for d in (2, 4, 6, 8, 10):
    B = sympl(d); N = 1 << d; S = list(range(1, N)); space = S
    exact = True
    for k in range(1, min(d, 4) + 1):
        for _ in range(60):
            ps = rand_indep(space, k); law = word_law(S, ps, B)
            for w in itertools.product((0, 1), repeat=k):
                want = N // (1 << k) - (1 if not any(w) else 0)
                if law.get(w, 0) != want: exact = False
    ps = rand_indep(space, d); law = word_law(S, ps, B)
    allsilent = law.get(tuple([0] * d), 0)
    tv = {k: Fr((1 << k) - 1, (1 << k) * (N - 1)) for k in (1, 2, 3)}
    print('  d = %2d, N = %5d: word counts N/2^k, all-silent one fewer: %s; all-silent word of length d has count %d; distance from fair: k=1 %s, k=2 %s, k=3 %s' % (d, N, exact, allsilent, tv[1], tv[2], tv[3]))
    ok &= exact and allsilent == 0
print('QUADRATIC FAMILIES (Q = 1):')
for d in (4, 6, 8, 10):
    B = sympl(d); N = 1 << d; space = list(range(1, N))
    for name, Q in (('hyperbolic', Qhyp), ('elliptic', Qell)):
        S = [x for x in range(1, N) if Q(x, d)]; size = len(S)
        singles = {Fr(sum(B(a, m) for m in S), size) for a in space}
        pred = {Fr(1, 2) + Fr(1 << (d // 2 - 1), 2 * size), Fr(1, 2) - Fr(1 << (d // 2 - 1), 2 * size)}
        maxdev = Fr(0)
        for k in (1, 2, 3):
            for _ in range(80):
                ps = rand_indep(space, k); law = word_law(S, ps, B)
                for w in itertools.product((0, 1), repeat=k):
                    maxdev = max(maxdev, abs(Fr(law.get(w, 0), size) - Fr(1, 1 << k)))
        bound = Fr(1 << (d // 2 - 1), size)
        print('  d = %2d %-10s |S| = %4d: single-probe weights %s (predicted %s); largest word deviation, k <= 3: %.5f (bound %.5f)' % (d, name, size, sorted(singles), sorted(pred), float(maxdev), float(bound)))
        ok &= singles <= pred and maxdev <= bound
print('EDGES ON N MARKS (pairs of marks, overlap parity):')
for Nm in (5, 7, 9, 11, 15, 21, 31):
    pairs = [(1 << i) | (1 << j) for i, j in itertools.combinations(range(Nm), 2)]
    B = lambda x, y: popc(x & y) & 1
    probe = 0b11
    p1 = Fr(sum(B(probe, m) for m in pairs), len(pairs))
    pred = Fr(4 * (Nm - 2), Nm * (Nm - 1))
    print('  N = %2d marks (d = %2d), %3d meanings: a pair-of-marks probe reads 1 with weight %s = %.4f (predicted %s)' % (Nm, Nm - 1, len(pairs), p1, float(p1), pred))
    ok &= p1 == pred
print(('PASS' if ok else 'FAIL') + ' full family: fair law conditioned on "not nothing", distance (1 - 2^-k)/(N - 1), all-silent word of length d never read; quadratic: within 2^(d/2-1)/|S| of fair; edges: pair probes read 1 with weight 4(N-2)/(N(N-1)) -> 0')
