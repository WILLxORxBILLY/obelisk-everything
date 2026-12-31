"""Convergence to equal weight near equal weight (an explicit basin, proved), and the two session-built processes
proved to converge from every start of their censuses by a computer-checked argument (Dec 31; open-questions/
CONVERGENCE.md sections 5 and 6). Own code, Python 3: exact integers and Fractions; mpmath interval arithmetic
(outward rounding) for square roots, logarithms and exponentials and for counts too large to keep exact.

Notation. F is a connected closed family (a reach that "hangs together"). Every meaning w of F is the sum of N positive
pairs {u, u + w} inside F, and the 2N members of those pairs are exactly the neighbours of w in the comparison graph A
on F. Shares x > 0 on F; centred log-shares e = log x - mean(log x); |e| is the Euclidean norm. Q(x)_w is the sum, over
the N pairs {u, v} of w, of x_u x_v, and the share map is x -> Q(x)/|Q(x)|; G is the same map on centred log-shares.
rho = (largest |eigenvalue| of A off the all-ones vector)/N.

Lemma (proof in CONVERGENCE.md section 5): |G(e)| <= rho |e| + sqrt(N/2) |e|^2. So the map contracts on the ball
|e| < r* = sqrt(2)(1 - rho)/sqrt(N), and every share vector in that ball tends to equal weight.

(1) The census families (10, 15, 21 and 36 meanings) and the families of CONVERGENCE.md: the comparison graph is
    strongly regular (checked exactly: A^2 - (lam - mu)A - (k - mu)I = mu J), the eigenvalues off the all-ones vector
    are integers, and every meaning's pairs have its neighbours as members; N, rho and r* follow exactly.
(2) A numerical test of the Lemma's inequality at random points, inside and outside the ball (the proof is on paper;
    the test guards against a slip in it).
(3) The round process (S0 to S5 with readings W and I and premise P2; the recursion of whole_fibre_check.py's run(),
    one trace per performed pair): every start up to 6 items whose reach hangs together and has more than 3 meanings.
    Exactly, D' = Q(D) + Bil(C, D), where D are the newest items, C all older ones, and Bil(C, D)_w sums
    C_u D_v + C_v D_u over the pairs {u, v} of w. (3a) checks this against whole_fibre_check.py's own run(), taken
    from that file with ast (its module code is not executed), for 8 rounds on every start of the census. At some round T three conditions hold (checked in interval
    arithmetic); by the perturbed Lemma (CONVERGENCE.md section 6) they imply that the newest items' shares tend to
    equal weight at every later round.
(4) Repeat rounds (ENLISTMENT.md section 5; enlistment_check.py's repeat_rounds): every connected start up to 6 items
    with more than 3 meanings. Exactly, c' = c + Q(c) for all items; the same kind of certificate for their shares.
    (4a) checks this against enlistment_check.py's own repeat_rounds(), taken from that file with ast, for 8 rounds.
(5) Starts with twins: an item with the same neighbours as another, not compared with it, has the same meaning, and
    the reach is unchanged. So any multiplicities on a census start's meanings are a start. 600 draws (each census start
    of (3) in turn, each item repeated 1 to 10^k times, k = 1 to 6 at random, fixed seed; a draw with no repeated item is
    drawn again), counted once per distinct count vector: both certificates (for repeat rounds, items of the zero
    meaning, which never pair and are never made, are left out). This proves convergence for those starts, and shows
    how the round of certification grows with lopsidedness. The last comparisons of every certificate are made in
    interval arithmetic too (corrected after audit N11)."""
import itertools, random
from fractions import Fraction as Fr
from math import isqrt
import numpy as np
from mpmath import iv, mp, mpf
iv.dps = 80; mp.dps = 80
rng = np.random.default_rng(20261231)
ok = True
def popc(x): return bin(x).count('1')
# ---------------------------------------------------------------- (1) families and exact constants
def named_family(name):
    if name.startswith('edges'):
        n = int(name[5:]); S = [(1 << i) | (1 << j) for i, j in itertools.combinations(range(n), 2)]; B = lambda a, b: popc(a & b) & 1
    else:
        d = int(''.join(ch for ch in name if ch.isdigit())); Bs = lambda a, b: popc(((a & 0x5555) << 1 & b) | ((a >> 1 & 0x5555) & b)) & 1
        Qh = lambda x: sum(((x >> (2 * i)) & 1) * ((x >> (2 * i + 1)) & 1) for i in range(d // 2)) & 1
        if name.startswith('full'): S = list(range(1, 1 << d))
        elif name.startswith('hyp'): S = [x for x in range(1, 1 << d) if Qh(x)]
        else: S = [x for x in range(1, 1 << d) if (Qh(x) + (x & 1) + ((x >> 1) & 1)) & 1]
        B = Bs
    idx = {s: i for i, s in enumerate(S)}
    pairs = [(idx[a], idx[b], idx[a ^ b]) for a in S for b in S if a < b and B(a, b) and (a ^ b) in idx]
    return len(S), pairs
def constants(M, pairs):
    A = np.zeros((M, M), dtype=np.int64); Np = [0] * M; mem = [set() for _ in range(M)]
    for i, j, w in pairs:
        A[i, j] = A[j, i] = 1; Np[w] += 1; mem[w] |= {i, j}
    k = int(A[0].sum()); N = k // 2
    good = k % 2 == 0 and all(int(A[u].sum()) == k for u in range(M)) and all(c == N for c in Np) \
        and all(mem[w] == set(np.nonzero(A[w])[0].tolist()) for w in range(M))
    A2 = A @ A
    lam = {int(A2[u, v]) for u in range(M) for v in range(M) if u != v and A[u, v]}
    mu = {int(A2[u, v]) for u in range(M) for v in range(M) if u != v and not A[u, v]}
    if not (len(lam) == 1 and len(mu) == 1): return False, None
    lam, mu = lam.pop(), mu.pop()
    good &= bool(np.array_equal(A2 - (lam - mu) * A - (k - mu) * np.eye(M, dtype=np.int64), mu * np.ones((M, M), dtype=np.int64)))
    disc = (lam - mu) ** 2 + 4 * (k - mu); s = isqrt(disc)
    good &= s * s == disc and (lam - mu + s) % 2 == 0
    th = ((lam - mu + s) // 2, (lam - mu - s) // 2)
    return good, dict(M=M, N=N, k=k, lam=lam, mu=mu, th=th, rho=Fr(max(abs(th[0]), abs(th[1])), N))
def ivq(f): return iv.mpf(f.numerator) / f.denominator
def lemma(c):
    """The constants of the perturbed Lemma at r1 = 0.9 r* (a binary number below it): q(r1) = rho + sqrt(N/2) r1,
    kappa(r1) = (M/N) e^(2 sqrt2 r1), lambda(r1) = (N/M) e^(-2 sqrt2 r1), and the largest allowed perturbation
    ebar = (1 - q) r1 / (sqrt(M) kappa); upper bounds for q and kappa, lower bounds for lambda and ebar."""
    M, N, rho = c['M'], c['N'], c['rho']
    rs = iv.sqrt(2) * (1 - ivq(rho)) / iv.sqrt(N)
    r1 = mpf(rs.a) * 9 / 10; R1 = iv.mpf(r1)
    q = ivq(rho) + iv.sqrt(iv.mpf(N) / 2) * R1
    kap = iv.mpf(M) / N * iv.exp(2 * iv.sqrt(2) * R1)
    lmb = iv.mpf(N) / M * iv.exp(-2 * iv.sqrt(2) * R1)
    eb = (1 - q) * R1 / (iv.sqrt(M) * kap)
    return dict(rstar=rs, r1=r1, R1sq=mpf((R1 * R1).a), q=mpf(q.b), kap=mpf(kap.b), lam=mpf(lmb.a), ebar=mpf(eb.a))
print('(1) families: comparison graph strongly regular, pairs per meaning N, ratio rho, basin radius r* = sqrt(2)(1 - rho)/sqrt(N)')
fam_c = {}
for name in ('edges5', 'edges6', 'full4', 'edges7', 'edges8', 'hyp6', 'ell6', 'full6', 'edges9'):
    M, pairs = named_family(name); good, c = constants(M, pairs)
    ok &= good; lc = lemma(c); fam_c[name] = (M, pairs, c)
    print('    %-7s %2d meanings: SRG(%d, %d, %d, %d), eigenvalues off all-ones %d and %d, N = %d, rho = %s, r* = %s (exact check %s)'
          % (name, M, M, c['k'], c['lam'], c['mu'], c['th'][0], c['th'][1], c['N'], c['rho'], mp.nstr(mpf(lc['rstar'].a), 6), good))
# ---------------------------------------------------------------- (2) numerical test of the Lemma's inequality
def Gmap(M, pairs):
    nb = [[] for _ in range(M)]
    for i, j, w in pairs: nb[w].append((i, j))
    I = np.array([[u for u, v in nb[w]] for w in range(M)]); J = np.array([[v for u, v in nb[w]] for w in range(M)])
    def G(e):
        s = e[I] + e[J]; mx = s.max(axis=1); g = mx + np.log(np.exp(s - mx[:, None]).sum(axis=1)); return g - g.mean()
    return G
worst = -np.inf
for name in ('edges5', 'full4', 'edges7', 'ell6', 'full6'):
    M, pairs, c = fam_c[name]; G = Gmap(M, pairs); rho = float(c['rho']); N = c['N']; rs = float(mpf(lemma(c)['rstar'].a))
    for trial in range(6000):
        if trial % 3 == 0: e = rng.normal(size=M)
        elif trial % 3 == 1: e = np.zeros(M); e[rng.integers(M)] = 1.0; e += 0.05 * rng.normal(size=M)
        else: e = rng.standard_cauchy(size=M)
        e -= e.mean(); r = rs * 3 * rng.uniform() ** 0.5; e *= r / np.linalg.norm(e)
        worst = max(worst, np.linalg.norm(G(e)) - (rho * r + np.sqrt(N / 2) * r * r))
print('(2) |G(e)| - (rho|e| + sqrt(N/2)|e|^2) over 30000 random points with |e| up to 3 r*, five families: largest %.3e (must be <= 0)' % worst)
ok &= worst <= 1e-12
# ---------------------------------------------------------------- the censuses
def graphs(n):
    E = list(itertools.combinations(range(n), 2)); seen = set(); perms = list(itertools.permutations(range(n)))
    for m in range(1, 1 << len(E)):
        es = [E[k] for k in range(len(E)) if m >> k & 1]
        key = min(tuple(sorted(tuple(sorted((p[a], p[b]))) for a, b in es)) for p in perms)
        if key not in seen: seen.add(key); yield es
def graph_connected(n, es):
    seen = {0}; st = [0]
    while st:
        a = st.pop()
        for x, y in es:
            for u, v in ((x, y), (y, x)):
                if u == a and v not in seen: seen.add(v); st.append(v)
    return len(seen) == n
def setup(n, es):
    adj = [0] * n
    for a, b in es: adj[a] |= 1 << b; adj[b] |= 1 << a
    row = lambda c: sum(1 << j for j in range(n) if bin(adj[j] & c).count('1') & 1)    # meaning: D c
    B = lambda c, d: bin(row(c) & d).count('1') & 1                                    # c^T D d
    return row, B
def reach(n, es):
    row, B = setup(n, es); rep = {}
    for i in range(n): rep.setdefault(row(1 << i), 1 << i)
    fam = {m for m in rep if m}; grew = True
    while grew:
        grew = False
        for u in sorted(fam):
            for v in sorted(fam):
                if u < v and B(rep[u], rep[v]) and (u ^ v) not in fam: rep[u ^ v] = rep[u] ^ rep[v]; fam.add(u ^ v); grew = True
    F = sorted(fam); idx = {m: i for i, m in enumerate(F)}
    pairs = [(idx[u], idx[v], idx[u ^ v]) for a, u in enumerate(F) for v in F[a + 1:] if B(rep[u], rep[v])]
    nbr = {i: set() for i in range(len(F))}
    for i, j, w in pairs: nbr[i].add(j); nbr[j].add(i)
    seen = {0}; st = [0]
    while st:
        a = st.pop()
        for b in nbr[a] - seen: seen.add(b); st.append(b)
    start = [0] * len(F)
    for i in range(n):
        if row(1 << i): start[idx[row(1 << i)]] += 1        # items of the zero meaning never pair and are never made
    return F, pairs, start, len(seen) == len(F)
def expanded_counts(pairs, start, rounds):
    # the same process written as D' = Q(D) + Bil(C, D): cumulative counts after each round
    M = len(start); Cp = [0] * M; D = list(start); out = [list(start)]
    for r in range(rounds):
        nD = [0] * M
        for i, j, w in pairs: nD[w] += D[i] * D[j] + Cp[i] * D[j] + Cp[j] * D[i]
        Cp = [a + b for a, b in zip(Cp, D)]; D = nD; out.append([a + b for a, b in zip(Cp, D)])
    return out
def big(v): return v if not isinstance(v, int) else iv.mpf(v)
def norm2_upper(Y):
    L = [iv.log(big(y)) for y in Y]; m = sum(L, iv.mpf(0)) / len(L)
    return mpf(sum(((l - m) ** 2 for l in L), iv.mpf(0)).b)
def positive(Y): return all((y > 0) if isinstance(y, int) else (mpf(y.a) > 0) for y in Y)
def certify_round_process(pairs, start, lc, maxr=200):
    M = len(start); Cp = [0] * M; D = list(start); exact = True; r1sq = lc['R1sq']; e1 = min(lc['ebar'], mpf(1))
    for t in range(1, maxr + 1):
        nD = [0] * M if exact else [iv.mpf(0)] * M
        for i, j, w in pairs: nD[w] = nD[w] + D[i] * D[j] + Cp[i] * D[j] + Cp[j] * D[i]
        Cp = [a + b for a, b in zip(Cp, D)]; D = nD
        if exact and max(D).bit_length() > 2000: Cp = [iv.mpf(x) for x in Cp]; D = [iv.mpf(x) for x in D]; exact = False
        if not positive(D): continue
        sC = big(sum(Cp, 0 if exact else iv.mpf(0))); sD = big(sum(D, 0 if exact else iv.mpf(0)))
        n2 = norm2_upper(D); eps = mpf((sC / sD).b)
        if n2 <= r1sq and eps <= e1 and mpf((iv.mpf(lc['lam']) * sD).a) >= mpf((2 / iv.mpf(e1)).b): return t, n2 ** 0.5, eps
    return None
def certify_repeat_rounds(pairs, start, lc, maxr=200):
    M = len(start); c = list(start); exact = True; r1sq = lc['R1sq']; e1 = min(lc['ebar'], lc['lam'])
    for t in range(1, maxr + 1):
        add = [0] * M if exact else [iv.mpf(0)] * M
        for i, j, w in pairs: add[w] = add[w] + c[i] * c[j]
        c = [a + b for a, b in zip(c, add)]
        if exact and max(c).bit_length() > 2000: c = [iv.mpf(x) for x in c]; exact = False
        if not positive(c): continue
        n2 = norm2_upper(c); eps = mpf((1 / big(sum(c, 0 if exact else iv.mpf(0)))).b)
        if n2 <= r1sq and eps <= e1: return t, n2 ** 0.5, eps
    return None
by_size = {}
for M, pairs, c in fam_c.values(): by_size.setdefault(M, (pairs, c))
res_round = {}; res_rep = {}; nstarts = 0; lcache = {}
for n in range(2, 7):
    for es in graphs(n):
        nstarts += 1
        F, pairs, start, hangs = reach(n, es); M = len(F)
        if not hangs or M <= 3: continue
        good, c = constants(M, pairs); ok &= good
        key = (M, c['N'], c['rho']); lc = lcache.setdefault(key, lemma(c))
        cert = certify_round_process(pairs, start, lc)
        res_round.setdefault(key, []).append(cert)
        if graph_connected(n, es):
            res_rep.setdefault(key, []).append(certify_repeat_rounds(pairs, start, lc))
def report(title, res, epsname):
    global ok
    tot = sum(len(v) for v in res.values()); cert = sum(1 for v in res.values() for x in v if x)
    print(title % (tot, cert))
    for (M, N, rho), v in sorted(res.items()):
        xs = [x for x in v if x]; lc = lcache[(M, N, rho)]
        print('    %2d meanings, N = %2d, rho = %-4s r* = %s, r1 = 0.9 r*: %3d starts, %3d certified, at round %d to %d (there |e| <= %s; %s <= %s)'
              % (M, N, rho, mp.nstr(mpf(lc['rstar'].a), 4), len(v), len(xs), min(x[0] for x in xs), max(x[0] for x in xs),
                 mp.nstr(max(x[1] for x in xs), 3), epsname, mp.nstr(max(x[2] for x in xs), 3)))
    ok &= cert == tot
    return tot
print('(3)+(4) censuses: every graph with an edge on 2 to 6 items, up to relabelling: %d starts' % nstarts)
import ast, os
def original(path, names):
    # the named top-level functions of one of the deep pass's own tools, without running its module code
    src = open(path).read(); ns = {'np': np, 'itertools': itertools, 'Fr': Fr}
    for node in ast.parse(src).body:
        if isinstance(node, ast.FunctionDef) and node.name in names: exec(compile(ast.Module([node], []), path, 'exec'), ns)
    return ns
here = os.path.dirname(os.path.abspath(__file__))
wf = original(os.path.join(here, 'whole_fibre_check.py'), {'setup', 'run'})
en = original(os.path.join(here, 'enlistment_check.py'), {'form', 'closure', 'repeat_rounds'})
same = 0; tested = 0; same4 = 0; tested4 = 0
for n in range(2, 7):
    for es in graphs(n):
        F, pairs, start, hangs = reach(n, es)
        if not hangs or len(F) <= 3: continue
        tested += 1; h = wf['run'](n, es, 8)[0]; x = expanded_counts(pairs, start, 8)
        same += all(all(h[r].get(m, 0) == x[r][k] for k, m in enumerate(F)) and all(m == 0 or m in F for m in h[r]) for r in range(9))
        if graph_connected(n, es):
            tested4 += 1; K, mper, ratio, sh = en['repeat_rounds'](n, es, 8); c = list(start); good = K == len(F)
            for r in range(8):
                add = [0] * len(F)
                for i, j, w in pairs: add[w] += c[i] * c[j]
                c = [a + b for a, b in zip(c, add)]; tot = sum(c)
                good &= max(abs(c[k] / tot - sh[r][k]) for k in range(len(F))) < 1e-12
            same4 += good
print('(3a) for all %d starts of (3), D\' = Q(D) + Bil(C, D) gives exactly the counts of whole_fibre_check.py\'s own run() (taken with ast) for 8 rounds: %d of %d' % (tested, same, tested))
print('(4a) for all %d starts of (4), c\' = c + Q(c) gives the shares of enlistment_check.py\'s own repeat_rounds() (taken with ast) for 8 rounds, to 1e-12: %d of %d' % (tested4, same4, tested4))
ok &= same == tested == 149 and same4 == tested4 == 126
t3 = report('(3) round process, reach hangs together and has more than 3 meanings: %d starts, %d certified to converge to equal weight', res_round, 'older items / newest items')
t4 = report('(4) repeat rounds, connected start graph and more than 3 meanings: %d starts, %d certified to converge to equal weight', res_rep, '1 / number of items')
ok &= t3 == 149 and t4 == 126
# ---------------------------------------------------------------- (5) starts with twins
random.seed(20261231); census = []
for n in range(2, 7):
    for es in graphs(n):
        F, pairs, start, hangs = reach(n, es)
        if hangs and len(F) > 3: census.append((n, es, F, pairs))
agree = 0
for n, es, F, pairs in census:
    row, B = setup(n, es); i0 = min(i for i in range(n) if row(1 << i))
    es2 = es + [(j, n) for a, b in es for j in ((b,) if a == i0 else (a,) if b == i0 else ())]   # item n: same neighbours as i0
    lift = lambda m: m | (((m >> i0) & 1) << n)                      # the twin's coordinate repeats item i0's
    idx = {m: k for k, m in enumerate(F)}; mult = [0] * len(F)
    for i in range(n):
        if row(1 << i): mult[idx[row(1 << i)]] += 1
    mult[idx[row(1 << i0)]] += 1
    h = wf['run'](n + 1, es2, 6)[0]; x = expanded_counts(pairs, mult, 6)
    agree += all(all(h[r].get(lift(m), 0) == x[r][k] for k, m in enumerate(F)) and all(m == 0 or m in {lift(f) for f in F} for m in h[r]) for r in range(7))
print('(5a) for all %d starts of (3), a twin of the first item with a nonzero meaning, built as a graph on one more item: whole_fibre_check.py\'s own run() on it for 6 rounds equals the run with that meaning counted twice, exactly: %d of %d'
      % (len(census), agree, len(census)))
ok &= agree == len(census) == 149
tw = {}; nfail = 0; seen = set(); sizes = []
for trial in range(600):
    n, es, F, pairs = census[trial % len(census)]; row, B = setup(n, es); idx = {m: i for i, m in enumerate(F)}
    while True:
        k = random.randint(1, 6); per = [random.randint(1, 10 ** k) for i in range(n)]
        if any(p > 1 for i, p in enumerate(per) if row(1 << i)): break
    mult = [0] * len(F)
    for i in range(n):
        if row(1 << i): mult[idx[row(1 << i)]] += per[i]
    key = (trial % len(census), tuple(mult))
    if key in seen: continue
    seen.add(key); sizes.append(sum(per))
    good, c = constants(len(F), pairs); lc = lcache.setdefault((len(F), c['N'], c['rho']), lemma(c))
    a = certify_round_process(pairs, mult, lc); b = certify_repeat_rounds(pairs, mult, lc)
    nfail += not (good and a and b)
    if a and b: tw.setdefault(k, []).append(max(a[0], b[0]))
ntw = len(seen)
print('(5) %d distinct starts with twins (600 draws; each has a repeated item; %d to %d items, %d of them with more than 6): %d certified for both processes; latest round of certification by k: %s'
      % (ntw, min(sizes), max(sizes), sum(s > 6 for s in sizes), ntw - nfail, ', '.join('k=%d: %d' % (k, max(v)) for k, v in sorted(tw.items()))))
ok &= nfail == 0
print(('PASS' if ok else 'FAIL') + ' the Lemma\'s constants are exact and its inequality held at every tested point; every start of both censuses'
      ' (149 for the round process, 126 for repeat rounds) and %d starts with twins reach the basin with the perturbation' % ntw +
      ' small enough, so by the perturbed Lemma their shares tend to equal weight (a proof for these starts, given the'
      ' processes; no use of S6)')
