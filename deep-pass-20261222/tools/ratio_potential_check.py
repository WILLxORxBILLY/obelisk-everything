"""Checks of the comparison-ratio argument for convergence (entropy lane, Report 37, `process/Contraction.md`, read in
BACKFILL-20261231.md section 8), on the deep pass's own families and processes. Own code, Python 3, exact integers.

The argument. On a family S of meanings (closed under positive sums, B alternating), the share map is
Q_w(x) = sum over unordered positive pairs {u, v} with u + v = w of x_u x_v. Let K(x) be the largest ratio x_w / x_z over
positively compared meanings w, z. Fix such an edge and put a = w + z, H = {y : B(y, a) = 1}, f(y) = y + a. Then every
pair producing w has exactly one member y in H, and y -> f(y) carries the pair {y, w + y} to the pair {f(y), w + y} producing
z, a bijection, with B(y, f(y)) = 1. So Q_w / Q_z <= max x_y / x_{f(y)} <= K(x): K never rises under the share map.

(1) The pairing lemma, exactly, for every positive edge of every family: the nine named families of basin_check.py and the
    reach of every census start of CONVERGENCE.md (connected start graphs up to 6 items).
(2) K(Q(x)) <= K(x) on 3,000 random positive integer vectors per named family (exact cross-multiplication), and K(Q(Q(x)))
    < K(x) whenever K(x) > 1 there (all named families have more than 3 meanings); on the triangle (3 meanings) the two-step
    drop fails for some vectors, as Report 37 says; on hyp4, which is two separate triangles (the proofs require a connected
    family), it fails too.
(3) The deep pass's two processes on every census start whose reach hangs together and has more than 3 meanings: the round
    process (the counts of whole_fibre_check.py's run(), equal to D' = Q(D) + Bil(C, D) by basin_check.py (3a); in
    cumulative counts X' = X_0 + Q(X)) and repeat rounds (c' = c + Q(c), equal to enlistment_check.py's repeat_rounds() by
    basin_check.py (4a)). For repeat rounds K never rises once every count is positive; for the round process K never rises
    from the round where every count is positive, up to the start term X_0, which this check bounds; both are lower at
    round 12 than at their first round with every count positive, or were 1 there (largest K - 1 at round 12: 0.040 for
    the round process, 0.025 for repeat rounds); convergence itself is the proofs' and CONVERGENCE.md's certificates'.
Reads only; runs no collected file."""
import ast, itertools, os, random
from fractions import Fraction as Fr
here = os.path.dirname(os.path.abspath(__file__))
def popc(x): return bin(x).count('1')
ns = {'itertools': itertools, 'Fr': Fr, 'popc': popc}
src = open(os.path.join(here, 'basin_check.py')).read()
for node in ast.parse(src).body:
    if isinstance(node, ast.FunctionDef) and node.name in {'named_family', 'graphs', 'graph_connected', 'setup', 'reach', 'expanded_counts'}:
        exec(compile(ast.Module([node], []), 'basin_check.py', 'exec'), ns)
named_family, graphs, reach, expanded_counts = ns['named_family'], ns['graphs'], ns['reach'], ns['expanded_counts']
ok = True
def structure(M, pairs):
    """terms[w]: list of (u, v) with u < v, u + v = w, positive; pos: set of positive ordered edges; add: (u, v) -> w."""
    terms = [[] for _ in range(M)]; add = {}; pos = set()
    for i, j, w in pairs:
        terms[w].append((i, j)); add[(i, j)] = add[(j, i)] = w; pos |= {(i, j), (j, i)}
    return terms, add, pos
def lemma(M, pairs):
    terms, add, pos = structure(M, pairs); bad = 0; edges = 0
    for (w, z) in pos:
        if (w, z) not in add: bad += 1; continue                         # a = w + z must be a meaning (closure)
        a = add[(w, z)]; edges += 1
        H = {y for y in range(M) if (y, a) in pos}
        f = {y: add[(y, a)] for y in H}
        image = set()
        for u, v in terms[w]:
            inH = [y for y in (u, v) if y in H]
            if len(inH) != 1: bad += 1; continue
            y = inH[0]; other = v if y == u else u
            if (f[y], other) not in pos or add.get((f[y], other)) != z or (y, f[y]) not in pos: bad += 1; continue
            image.add(tuple(sorted((f[y], other))))
        if image != {tuple(sorted(t)) for t in terms[z]}: bad += 1
    return edges, bad
def Q(M, pairs, x):
    out = [0] * M
    for i, j, w in pairs: out[w] += x[i] * x[j]
    return out
def ratio_le(x, y, pos):          # K(x) <= K(y) for positive vectors: max over edges of x_w/x_z <= max of y_w/y_z, exactly
    kx = max((Fr(x[w], x[z]) for w, z in pos), default=Fr(1)); ky = max((Fr(y[w], y[z]) for w, z in pos), default=Fr(1))
    return kx <= ky, kx, ky
names = ['edges5', 'edges6', 'edges7', 'full4', 'hyp4', 'ell4', 'full6', 'hyp6', 'ell6']
print('(1) the pairing lemma (y -> y + a, a = w + z) for every positive edge:')
tot_e = tot_b = 0
for nm in names:
    M, pairs = named_family(nm); e, b = lemma(M, pairs); tot_e += e; tot_b += b
    print('    %-7s %3d meanings, %5d positive edges, failures %d' % (nm, M, e, b))
cen_e = cen_b = cen_f = 0
for n in range(2, 7):
    for es in graphs(n):
        F, pairs, start, hangs = reach(n, es)
        if not hangs or len(F) <= 1: continue
        e, b = lemma(len(F), pairs); cen_e += e; cen_b += b; cen_f += 1
print('    census reaches (start graphs up to 6 items, reach connected): %d families, %d positive edges, failures %d' % (cen_f, cen_e, cen_b))
ok &= tot_b == 0 and cen_b == 0
random.seed(20261231)
print('(2) random positive integer vectors, exact:')
rises = drops_missing = 0; twin_fams = []
def separated(M, pos):
    """connected comparison graph, and distinct meanings have distinct neighbourhoods (told apart by comparison)"""
    nb = [frozenset(z for (w, z) in pos if w == u) for u in range(M)]
    seen = {0}; st = [0]
    while st:
        a = st.pop()
        for b in nb[a] - seen: seen.add(b); st.append(b)
    return len(set(nb)) == M and len(seen) == M
for nm in names:
    M, pairs = named_family(nm); terms, add, pos = structure(M, pairs); r1 = r2 = 0; sep = separated(M, pos)
    for _ in range(3000):
        x = [random.randint(1, 50) for _ in range(M)]
        q1 = Q(M, pairs, x); q2 = Q(M, pairs, q1)
        le, kx, kq = ratio_le(q1, x, pos)
        r1 += not le
        if kx := max(Fr(x[w], x[z]) for w, z in pos):
            k2 = max(Fr(q2[w], q2[z]) for w, z in pos)
            if kx > 1 and not k2 < kx: r2 += 1
    rises += r1
    if sep: drops_missing += r2
    else: twin_fams.append((nm, r2))
    print('    %-7s %s K(Q(x)) > K(x): %d of 3000; K(Q(Q(x))) not below K(x) > 1: %d' % (nm, 'connected, separated' if sep else 'NOT CONNECTED       ', r1, r2))
print('    families outside the proofs\' hypothesis (not connected): %s; hyp4 is two separate triangles, each of 3 meanings' % ', '.join('%s (no two-step drop in %d of 3000)' % f for f in twin_fams))
ok &= rises == 0 and drops_missing == 0 and [f for f, _ in twin_fams] == ['hyp4']
T = [(0, 1, 2), (0, 2, 1), (1, 2, 0)]; posT = {(a, b) for a in range(3) for b in range(3) if a != b}; tri_fail = 0
for _ in range(3000):
    x = [random.randint(1, 50) for _ in range(3)]; q2 = Q(3, T, Q(3, T, x))
    kx = max(Fr(x[a], x[b]) for a, b in posT); k2 = max(Fr(q2[a], q2[b]) for a, b in posT)
    tri_fail += kx > 1 and not k2 < kx
print('    triangle (3 meanings): K(Q(Q(x))) not below K(x) > 1 in %d of 3000 (the two-step drop needs more than 3 meanings)' % tri_fail)
ok &= tri_fail > 0
print('(3) the deep pass\'s two processes on every census start whose reach hangs together and has more than 3 meanings, 12 rounds:')
n_round = n_rep = bad_round = bad_rep = end_round = end_rep = 0; worst_start_term = Fr(0); last_round = []; last_rep = []
for n in range(2, 7):
    for es in graphs(n):
        F, pairs, start, hangs = reach(n, es)
        if not hangs or len(F) <= 3: continue
        M = len(F); terms, add, pos = structure(M, pairs)
        X = expanded_counts(pairs, start, 12); n_round += 1; prevK = None; fine = True
        for r in range(13):
            if min(X[r]) <= 0: continue
            K = max(Fr(X[r][w], X[r][z]) for w, z in pos)
            if prevK is not None and K > prevK:
                # the start term: X = X_0 + Q(X_prev), so K(X) <= max(K(Q(X_prev)), ...) <= K(X_prev) + max_w X_0[w] / min_z Q_z(X_prev)
                qprev = Q(M, pairs, X[r - 1]); term = Fr(max(start), min(qprev))
                worst_start_term = max(worst_start_term, K - prevK)
                if K - prevK > term: fine = False
            if prevK is None: firstK = K
            prevK = K
        bad_round += not fine; last_round.append(float(prevK) - 1); end_round += prevK < firstK or firstK == 1
        if not ns['graph_connected'](n, es): continue
        c = list(start); n_rep += 1; prevK = None; fine = True
        for r in range(12):
            c = [a + b for a, b in zip(c, Q(M, pairs, c))]
            if min(c) <= 0: continue
            K = max(Fr(c[w], c[z]) for w, z in pos)
            if prevK is not None and K > prevK: fine = False
            if prevK is None: firstK = K
            prevK = K
        bad_rep += not fine; last_rep.append(float(prevK) - 1); end_rep += prevK < firstK or firstK == 1
print('    round process: %d starts; K rose beyond the start-term bound in %d; largest rise seen %.3e; K at round 12 below its first value (or already 1): %d; largest K - 1 at round 12: %.3e' % (n_round, bad_round, float(worst_start_term), end_round, max(last_round)))
print('    repeat rounds (connected start graph): %d starts; K rose in %d; K at round 12 below its first value (or already 1): %d; largest K - 1 at round 12: %.3e' % (n_rep, bad_rep, end_rep, max(last_rep)))
ok &= n_round == 149 and bad_round == 0 and n_rep == 126 and bad_rep == 0 and end_round == 149 and end_rep == 126
print(('PASS' if ok else 'FAIL') + ' the pairing lemma holds on every family checked; the comparison ratio never rises under the share map and drops over two steps on the eight connected, separated named families above 3 meanings (hyp4, two separate triangles, is outside that); on the deep pass\'s processes it never rises (repeat rounds) or rises only within the start term (round process), and at round 12 it is below its first value or that value was 1')
