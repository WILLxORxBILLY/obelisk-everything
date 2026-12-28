"""Track 1 final verification script (agent-written, 2026-11-14; revised after independent review).
Candidate mathematics only; adopts nothing. Checked numbers show the arithmetic is right, not that
any model here is Will's theory.

Piece T1: what the Shadow landing cannot see, the Hodge split, the round trip and mixing.
Exact rational arithmetic (fractions.Fraction) for every rank and kernel claim; floats (numpy)
only for the angle-even profile, the entropy projections, eigenvalues and the continuum quadrature.
Run from anywhere:  /Users/will/Developer/obelisk/package/.venv/bin/python -B track1_verify.py
Self-contained: imports no module from outside its own folder except the standard library and numpy.
"""
import os
import sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import time
import math
import itertools
from fractions import Fraction as Fr
import numpy as np

T0 = time.time()
RESULTS = []


def check(cid, desc, ok, nums, tol="exact"):
    print(f"[{cid}] {desc}: {'PASS' if ok else 'FAIL'} ({nums}, tol={tol})", flush=True)
    RESULTS.append(bool(ok))


def neg(cid, desc, confirmed, nums):
    print(f"[{cid}-NEG] {desc}: {'CONFIRMED' if confirmed else 'FAIL'} ({nums})", flush=True)
    RESULTS.append(bool(confirmed))


# ------------------------------------------------------------------ lattice and exact algebra
def places(n):
    """C-057's places (i, j), j <= i < n: i the down cell, j the across cell."""
    return [(i, j) for i in range(n) for j in range(i + 1)]


def pidx(n):
    return {z: k for k, z in enumerate(places(n))}


def arrow_place(x, y):
    """S1: the arrow x -> y (cut points, x < y) is the place (i, j) = (y - 1, x)."""
    return (y - 1, x)


class Echelon:
    """Incrementally maintained row echelon basis over the rationals."""

    def __init__(self, ncols):
        self.ncols = ncols
        self.rows = []  # (pivot, row)

    def reduce(self, v):
        v = list(v)
        for p, r in self.rows:
            c = v[p]
            if c != 0:
                v = [a - c * b for a, b in zip(v, r)]
        return v

    def add(self, v):
        v = self.reduce([Fr(x) for x in v])
        for p, c in enumerate(v):
            if c != 0:
                inv = 1 / c
                self.rows.append((p, [x * inv for x in v]))
                return True
        return False

    def contains(self, v):
        return all(x == 0 for x in self.reduce([Fr(x) for x in v]))

    @property
    def rank(self):
        return len(self.rows)


def rank(rows, ncols):
    E = Echelon(ncols)
    for r in rows:
        E.add(r)
    return E.rank


def rref(rows, ncols):
    M = [[Fr(x) for x in r] for r in rows]
    piv = []
    r = 0
    for c in range(ncols):
        p = next((k for k in range(r, len(M)) if M[k][c] != 0), None)
        if p is None:
            continue
        M[r], M[p] = M[p], M[r]
        inv = 1 / M[r][c]
        M[r] = [x * inv for x in M[r]]
        for k in range(len(M)):
            if k != r and M[k][c] != 0:
                f = M[k][c]
                M[k] = [a - f * b for a, b in zip(M[k], M[r])]
        piv.append(c)
        r += 1
        if r == len(M):
            break
    return M[:r], piv


def nullspace(rows, ncols):
    R, piv = rref(rows, ncols)
    pivset = set(piv)
    basis = []
    for f in range(ncols):
        if f in pivset:
            continue
        v = [Fr(0)] * ncols
        v[f] = Fr(1)
        for k, pc in enumerate(piv):
            v[pc] = -R[k][f]
        basis.append(v)
    return basis


def matvec(M, v):
    return [sum((a * b for a, b in zip(row, v)), Fr(0)) for row in M]


def matmul(A, B):
    Bt = list(zip(*B))
    return [[sum((a * b for a, b in zip(row, col)), Fr(0)) for col in Bt] for row in A]


def same_span(U, V, ncols):
    ru, rv = rank(U, ncols), rank(V, ncols)
    return ru == rv == rank(list(U) + list(V), ncols), ru, rv


# ------------------------------------------------------------------ the landings (n x P)
def K_tp(n):
    """Two points, even split, arrivals added; a surface place lands whole (1/2 + 1/2)."""
    return [[Fr(1, 2) * ((i == k) + (j == k)) for (i, j) in places(n)] for k in range(n)]


def K_shadow(n):
    """Flat Shadow (S1): weight 1 on every band of the stretch j..i."""
    return [[Fr(1) if j <= k <= i else Fr(0) for (i, j) in places(n)] for k in range(n)]


def K_cons(n, c):
    """Conserving Shadow (S6): c_k / N over the stretch, N = sum of c over the stretch."""
    rows = []
    for k in range(n):
        row = []
        for (i, j) in places(n):
            if j <= k <= i:
                N = sum(c[j:i + 1], Fr(0))
                row.append(Fr(c[k]) / N)
            else:
                row.append(Fr(0))
        rows.append(row)
    return rows


def K_read(n):
    """The records' readings with headings told apart (LandingKernel.readings): 2n rows."""
    P = places(n)
    return [[Fr(int(i == k)) for (i, j) in P] for k in range(n)] + \
           [[Fr(int(j == k)) for (i, j) in P] for k in range(n)]


def squares(n):
    """LandingKernel.sq: +1,-1,+1,-1 on (a+1,b+1),(a+2,b+1),(a+2,b),(a+1,b); wall iff b == a."""
    ix = pidx(n)
    out = []
    for a in range(n - 2):
        for b in range(a + 1):
            v = [Fr(0)] * len(ix)
            for (z, s) in (((a + 1, b + 1), 1), ((a + 2, b + 1), -1), ((a + 2, b), 1), ((a + 1, b), -1)):
                v[ix[z]] += s
            out.append(((a, b), v))
    return out


def unit(n, entries):
    ix = pidx(n)
    v = [Fr(0)] * len(ix)
    for z, s in entries:
        v[ix[z]] += Fr(s)
    return v


rng = np.random.default_rng(20261114)


def rand_int_vec(m, lo=-9, hi=10):
    return [Fr(int(x)) for x in rng.integers(lo, hi, size=m)]


# ================================================================== S1
print("== S1: flat Shadow on the lattice", flush=True)
ok_id, worst = True, 0
for n in range(2, 11):
    P = places(n)
    for _ in range(5):
        e = rand_int_vec(len(P))
        arr = matvec(K_shadow(n), e)  # direct: sum over places whose stretch covers band k
        # independent: divergence (out minus in) at each cut point 0..n, then running totals
        div = [Fr(0)] * (n + 1)
        for val, (i, j) in zip(e, P):
            a, b = j, i + 1
            div[a] += val
            div[b] -= val
        run = [sum(div[:k + 1], Fr(0)) for k in range(n)]
        if run != arr or div[n] != -sum(div[:n], Fr(0)):
            ok_id = False
check("S1-a", "arrival at band k = running total to cut point k of the divergence (n=2..10, 5 random integer patterns each)",
      ok_id, "45 patterns compared exactly")

ok_dim, info = True, []
for n in range(2, 11):
    P = places(n)
    K = K_shadow(n)
    r = rank(K, len(P))
    ker = nullspace(K, len(P))
    tris = []
    for a, b, c in itertools.combinations(range(n + 1), 3):
        tris.append(unit(n, [(arrow_place(a, b), 1), (arrow_place(b, c), 1), (arrow_place(a, c), -1)]))
    in_ker = all(all(x == 0 for x in matvec(K, t)) for t in tris)
    span_ok, rt, rk = same_span(tris, ker, len(P))
    # cycle space of the complete graph on the n+1 cut points: kernel of the incidence map
    inc = [[Fr(int(j == c)) - Fr(int(i + 1 == c)) for (i, j) in P] for c in range(n + 1)]
    cyc_ok, _, _ = same_span(nullspace(inc, len(P)), ker, len(P))
    good = (r == n and len(ker) == n * (n - 1) // 2 and in_ker and span_ok and cyc_ok)
    ok_dim &= good
    info.append(f"n={n}:rank {r},ker {len(ker)}")
check("S1-b", "flat Shadow: rank n, kernel dim n(n-1)/2, kernel = span of triangle relations = cycle space of K_(n+1)",
      ok_dim, "; ".join(info[::3]) + " ... all n=2..10")

# ================================================================== S2
print("== S2: Two points", flush=True)
ok2, info = True, []
for n in range(2, 11):
    P = places(n)
    K = K_tp(n)
    r = rank(K, len(P))
    # independent description: half the unsigned incidence of the complete graph with loops on the n bands
    inc = [[Fr(1, 2) * ((i == k) + (j == k)) for (i, j) in P] for k in range(n)]
    ok2 &= (r == n and len(P) - r == n * (n - 1) // 2)
    info.append((n, r))
check("S2", "Two points: rank n and kernel dim n(n-1)/2 (n=2..10; the Lean landing_finrank proves it for all n)",
      ok2, f"ranks {[r for _, r in info]}")

# ================================================================== S3
print("== S3: the two kernels", flush=True)
ok3, info = True, []
for n in range(2, 10):
    P = places(n)
    Np = len(P)
    A, B = K_tp(n), K_shadow(n)
    inter_dim = Np - rank(A + B, Np)
    sq = [v for _, v in squares(n)]
    sq_in = all(all(x == 0 for x in matvec(A, v)) and all(x == 0 for x in matvec(B, v)) for v in sq)
    sq_rank = rank(sq, Np)
    want = (n - 1) * (n - 2) // 2
    # explicit complements
    Tsh = [unit(n, [((m, m), 1), ((m + 1, m + 1), 1), ((m + 1, m), -1)]) for m in range(n - 1)]
    Utp = [unit(n, [((m, m), 1), ((m + 1, m + 1), 1), ((m + 1, m), -2)]) for m in range(n - 1)]
    Tin = all(all(x == 0 for x in matvec(B, v)) for v in Tsh)
    Uin = all(all(x == 0 for x in matvec(A, v)) for v in Utp)
    full_sh = rank(sq + Tsh, Np) == n * (n - 1) // 2
    full_tp = rank(sq + Utp, Np) == n * (n - 1) // 2
    kerA, kerB = nullspace(A, Np), nullspace(B, Np)
    sum_dim = rank(kerA + kerB, Np)
    stag = [Fr((-1) ** i + (-1) ** j) for (i, j) in P]
    stag_ann = all(sum(s * x for s, x in zip(stag, v)) == 0 for v in kerA + kerB)
    good = (inter_dim == want == sq_rank and sq_in and Tin and Uin and full_sh and full_tp
            and sum_dim == Np - 1 and stag_ann and any(s != 0 for s in stag))
    ok3 &= good
    info.append(f"n={n}:cap {inter_dim},sum {sum_dim}/{Np}")
check("S3-a", "kernels meet in span of squares, dim (n-1)(n-2)/2; squares+surface triangles span the Shadow kernel; squares+(m,m)+(m+1,m+1)-2(m+1,m) span the Two-points kernel; sum = hyperplane annihilated by (-1)^i+(-1)^j (n=2..9)",
      ok3, "; ".join(info[::2]))

# continuum counterpart of the staggered functional: its pairing with a smooth pattern vanishes like 1/n
vals = []
for n in (10, 20, 40, 80, 160):
    s = 0.0
    for i in range(n):
        for j in range(i + 1):
            r_, D_ = (i + 0.5) / n, (j + 0.5) / n
            s += ((-1) ** i + (-1) ** j) * (math.exp(r_) * math.cos(D_) + r_ * D_) / n ** 2
    vals.append(abs(s))
ratios = [vals[k] / vals[k + 1] for k in range(len(vals) - 1)]
check("S3-b", "staggered functional paired with a smooth pattern (per unit area) tends to zero, order 1/n",
      all(1.8 < q < 2.2 for q in ratios) and vals[-1] < 5e-3,
      f"|pairing| n=10..160: {[f'{v:.2e}' for v in vals]}, successive ratios {[f'{q:.3f}' for q in ratios]}", tol="ratio in (1.8,2.2)")

# ================================================================== S4
print("== S4: what each landing sees", flush=True)
ok4, info = True, []
for n in range(2, 10):
    P = places(n)
    Np = len(P)
    A, B, R = K_tp(n), K_shadow(n), K_read(n)
    ra, rb, rr = rank(A, Np), rank(B, Np), rank(R, Np)
    sub_a = rank(A + R, Np) == rr
    sub_b = rank(B + R, Np) == rr
    sum_ab = rank(A + B, Np)
    # B rows are B(i+1)-B(j) with B(m) = [m > k]
    form_b = all(B[k][t] == (Fr(int(i + 1 > k)) - Fr(int(j > k))) for k in range(n) for t, (i, j) in enumerate(P))
    # squares pair to zero with every split field; their span is the full annihilator
    sq = [v for _, v in squares(n)]
    orth = all(sum(a * b for a, b in zip(row, v)) == 0 for row in R for v in sq)
    ann = rank(sq, Np) == Np - rr
    good = ra == n and rb == n and rr == 2 * n - 1 and sub_a and sub_b and sum_ab == 2 * n - 1 and form_b and orth and ann
    ok4 &= good
    info.append(f"n={n}:{ra},{rb},{sum_ab}")
check("S4", "visible sectors: Two points = {a(i)+a(j)} (dim n), flat Shadow = {B(i+1)-B(j)} (dim n), both inside the split fields F(i)+G(j) (dim 2n-1), together all split fields, meeting in one dimension; squares = annihilator of split fields (n=2..9)",
      ok4, "; ".join(info[::2]))

# ================================================================== S5
print("== S5: discrete d'Alembert", flush=True)
ok5a = True
for n in range(2, 13):
    F = rand_int_vec(n, -50, 51)
    G = rand_int_vec(n, -50, 51)
    phi = {(i, j): F[i] + G[j] for (i, j) in places(n)}
    u = [phi[(k, k)] for k in range(n)]
    v = [phi[(k + 1, k)] for k in range(n - 1)]
    p = [2 * v[k] - u[k] - u[k + 1] for k in range(n - 1)]
    for (i, j) in places(n):
        rhs = (u[i] + u[j]) / 2 + Fr(1, 2) * sum(p[j:i], Fr(0))
        ok5a &= (rhs == phi[(i, j)])
check("S5-a", "phi(i,j) = (u_i+u_j)/2 + (1/2) sum_{k=j}^{i-1} p_k for every split field (n=2..12, random integer F, G)", ok5a,
      "all places of 11 lattices exact")

ok5b, info = True, []
S5_MCOLS = {}
for n in range(2, 10):
    P = places(n)
    Np = len(P)
    # M: data (u in R^n, p in R^(n-1)) -> field on places; columns = data coordinates
    Mcols = []
    for k in range(n):  # u_k
        Mcols.append([Fr(1, 2) * ((i == k) + (j == k)) for (i, j) in P])
    for k in range(n - 1):  # p_k
        Mcols.append([Fr(1, 2) * int(j <= k <= i - 1) for (i, j) in P])
    Mt = Mcols  # rows of M^T
    rM = rank(Mt, Np)
    R = K_read(n)
    same, _, _ = same_span(Mt, R, Np)  # image of M = split fields
    # converse: data from the formula's field reproduces the data
    u0 = rand_int_vec(n)
    p0 = rand_int_vec(n - 1)
    phi = [sum((c * d for c, d in zip(col, u0 + p0)), Fr(0)) for col in zip(*Mcols)]
    ix = pidx(n)
    u1 = [phi[ix[(k, k)]] for k in range(n)]
    p1 = [2 * phi[ix[(k + 1, k)]] - u1[k] - u1[k + 1] for k in range(n - 1)]
    back = (u1 == u0 and p1 == p0)
    # transpose channels: u-part equals the Two-points landing; p-part is half the flat Shadow of the
    # (n-1)-band lattice applied to the place (i-1, j), zero on surface places
    tp_ok = all(Mcols[k] == K_tp(n)[k] for k in range(n))
    # independent description of the p-channel (review finding 5): half of S1's flat Shadow on the
    # lattice of n-1 bands, applied to the place (i-1, j), and zero on surface places
    ixm = pidx(n - 1) if n > 1 else {}
    Ksm = K_shadow(n - 1)
    dual_ok = True
    for k in range(n - 1):
        for t, (i, j) in enumerate(P):
            want = Fr(1, 2) * Ksm[k][ixm[(i - 1, j)]] if i > j else Fr(0)
            dual_ok &= (Mcols[n + k][t] == want)
    S5_MCOLS[n] = Mcols
    kerMt = nullspace(Mt, Np)
    sq = [v for _, v in squares(n)]
    ksq, _, _ = same_span(kerMt, sq, Np) if sq else (len(kerMt) == 0, 0, 0)
    good = rM == 2 * n - 1 and same and back and tp_ok and dual_ok and ksq
    ok5b &= good
    info.append(n)
check("S5-b", "data (u, p) <-> split fields is a bijection (rank 2n-1); dual of the reconstruction map: u-channel = Two points' matrix, p-channel = half of S1's flat Shadow on the n-1 interior cut points applied to (i-1, j); kernel of the dual = span of squares (n=2..9)",
      ok5b, f"n={info[0]}..{info[-1]}")
# the p-channel is not S1's flat Shadow on bands j..i: read the supports off the matrix M actually built
# above (review finding 5: the old check compared a constant with itself)
off_ok, offinfo = True, []
for n in range(2, 10):
    Mc = S5_MCOLS[n]
    P = places(n)
    Ks = K_shadow(n)
    for t, (i, j) in enumerate(P):
        supp_p = sum(1 for k in range(n - 1) if Mc[n + k][t] != 0)
        tot_p = sum((Mc[n + k][t] for k in range(n - 1)), Fr(0))
        supp_s = sum(1 for k in range(n) if Ks[k][t] != 0)
        tot_s = sum((Ks[k][t] for k in range(n)), Fr(0))
        off_ok &= (supp_p == i - j and supp_s == i - j + 1 and tot_p == Fr(i - j, 2) and tot_s == i - j + 1)
    z = P.index((n - 1, n - 1))
    if n in (4, 9):
        offinfo.append(f"n={n} surface place ({n-1},{n-1}): p-channel total {sum((Mc[n + k][z] for k in range(n - 1)), Fr(0))}, S1 total {sum((Ks[k][z] for k in range(n)), Fr(0))}")
neg("S5-c", "the claim that the step-off channel is S1's flat Shadow on the bands j..i is false (off by one cell): in the matrix built, every place (i,j) touches i-j interior cut points (weight 1/2 each), S1 touches i-j+1 bands (weight 1 each); a surface place puts 0 in the p-channel and 1 under S1 (n=2..9)",
    off_ok, "; ".join(offinfo))
# uniqueness only within the chosen data: one-sided data q_k = phi(k+1,k) - phi(k,k) also reconstructs every
# split field, phi(i,j) = u_j + sum_{k=j}^{i-1} q_k, and its dual puts the whole surface value at the across
# landing j, not an even split (review finding 5, last point)
os_ok = True
rng_new = np.random.default_rng(1114)  # separate stream, so the original checks' random draws are unchanged
for n in range(2, 10):
    F = [Fr(int(x)) for x in rng_new.integers(-50, 51, size=n)]
    G = [Fr(int(x)) for x in rng_new.integers(-50, 51, size=n)]
    phi = {(i, j): F[i] + G[j] for (i, j) in places(n)}
    u = [phi[(k, k)] for k in range(n)]
    q = [phi[(k + 1, k)] - phi[(k, k)] for k in range(n - 1)]
    os_ok &= all(phi[(i, j)] == u[j] + sum(q[j:i], Fr(0)) for (i, j) in places(n))
    P = places(n)
    ucols_os = [[Fr(int(j == k)) for (i, j) in P] for k in range(n)]
    allc = ucols_os + [[Fr(int(j <= k <= i - 1)) for (i, j) in P] for k in range(n - 1)]
    os_ok &= rank(allc, len(P)) == 2 * n - 1 and same_span(allc, K_read(n), len(P))[0]
    os_ok &= ucols_os != K_tp(n)
check("S5-e", "one-sided data (u, q) is another bijection onto the split fields, whose dual sends the surface channel wholly to the across landing point: the even split is unique only within the symmetric representation (n=2..9)",
      os_ok, "exact")

# continuum d'Alembert along the surface line, trapezoid rule, order 2
Ff = lambda r: math.sin(3 * r) + r * r
Gf = lambda d: math.exp(d) * math.cos(2 * d)
dF = lambda r: 3 * math.cos(3 * r) + 2 * r
dG = lambda d: math.exp(d) * math.cos(2 * d) - 2 * math.exp(d) * math.sin(2 * d)
uf = lambda s: Ff(s) + Gf(s)
pf = lambda s: dF(s) - dG(s)  # rate of phi off the surface along (+r, -D)
pts = []
while len(pts) < 50:
    r_, d_ = rng.random(), rng.random()
    if d_ < r_:
        pts.append((r_, d_))
errs = []
for m in (10, 20, 40, 80):
    e_max = 0.0
    for (r_, d_) in pts:
        xs = np.linspace(d_, r_, m + 1)
        ys = np.array([pf(x) for x in xs])
        integ = (xs[1] - xs[0]) * (ys.sum() - 0.5 * (ys[0] + ys[-1]))
        val = 0.5 * (uf(r_) + uf(d_)) + 0.5 * integ
        e_max = max(e_max, abs(val - (Ff(r_) + Gf(d_))))
    errs.append(e_max)
orders = [math.log2(errs[k] / errs[k + 1]) for k in range(3)]
check("S5-d", "continuum: phi(r,D) = (u(r)+u(D))/2 + (1/2) int_D^r p(s) ds, p = phi_r - phi_D on the surface; trapezoid error falls at order 2",
      all(1.9 < o < 2.1 for o in orders) and errs[-1] < 1e-4,
      f"max error over 50 places m=10..80: {[f'{x:.2e}' for x in errs]}, observed orders {[f'{o:.3f}' for o in orders]}", tol="order in (1.9,2.1), err<1e-4")

# ================================================================== S6
print("== S6: conserving and angle-even Shadow profiles", flush=True)
ok6, info = True, []
for n in range(2, 9):
    P = places(n)
    Np = len(P)
    for name, c in (("flat", [Fr(1)] * n), ("area", [Fr(2 * k + 1) for k in range(n)])):
        K = K_cons(n, c)
        ker = nullspace(K, Np)
        Nab = lambda a, b: sum(c[a:b], Fr(0))
        gens = [unit(n, [(arrow_place(a, b), Nab(a, b)), (arrow_place(b, cc), Nab(b, cc)), (arrow_place(a, cc), -Nab(a, cc))])
                for a, b, cc in itertools.combinations(range(n + 1), 3)]
        in_ker = all(all(x == 0 for x in matvec(K, g)) for g in gens)
        zero_tot = all(sum(g) == 0 for g in gens)
        sp, _, _ = same_span(gens, ker, Np)
        hidden_sq = sum(1 for _, v in squares(n) if all(x == 0 for x in matvec(K, v)))
        ok6 &= (len(ker) == n * (n - 1) // 2 and in_ker and zero_tot and sp and hidden_sq == 0)
        if n == 6:
            info.append(f"n=6 {name}: ker {len(ker)}, squares hidden {hidden_sq} of {len(squares(n))}")
check("S6-a", "conserving profiles c_k/N (c=1 and c=band area 2k+1): kernel = N-weighted circulations, generators carry zero total, no unit square is hidden (n=2..8)",
      ok6, "; ".join(info))


def K_cons_safe(n, c):
    """Conserving profile allowing some c_k = 0 (a place with N = 0 lands nothing)."""
    rows = []
    for k in range(n):
        row = []
        for (i, j) in places(n):
            N = sum(c[j:i + 1], Fr(0))
            row.append(Fr(c[k]) / N if (j <= k <= i and N != 0) else Fr(0))
        rows.append(row)
    return rows


# the count n(n-1)/2 needs the hypothesis that each surface place lands, wholly, on its own band (review finding 6)
n = 4
Np = len(places(n))
dal = [[Fr(1, 2) * int(j <= k <= i - 1) for (i, j) in places(n)] for k in range(n - 1)]
c0 = K_cons_safe(n, [Fr(1), Fr(0), Fr(1), Fr(1)])
r_dal, r_c0 = rank(dal, Np), rank(c0, Np)
neg("S6-d", "the claim that every landing has kernel n(n-1)/2 is false without the hypothesis: the d'Alembert second channel (surface places land nothing) and a conserving profile with c_1 = 0 have rank 3 at n = 4, kernel 7 > 6",
    r_dal == 3 and r_c0 == 3 and Np - r_dal == 7, f"ranks {r_dal}, {r_c0}; kernels {Np - r_dal}, {Np - r_c0}; n(n-1)/2 = 6")


def K_angle(n):
    """Angle-even profile: density 1/(s^2+(1-s)^2) in the stretch fraction s (s=0 at the across end)."""
    P = places(n)
    K = np.zeros((n, len(P)))
    for t, (i, j) in enumerate(P):
        L = i - j + 1
        for k in range(j, i + 1):
            s0, s1 = (k - j) / L, (k - j + 1) / L
            K[k, t] = (math.atan(2 * s1 - 1) - math.atan(2 * s0 - 1)) / (math.pi / 2)
    return K


def fl(M):
    return np.array([[float(x) for x in r] for r in M])


ok6b, info = True, []
surv_tri_all, surv_sq_all, capinfo = [], [], []
for n in range(2, 13):
    P = places(n)
    Np = len(P)
    K = K_angle(n)
    sv = np.linalg.svd(K, compute_uv=False)
    rk = int((sv > 1e-9).sum())
    colsum_ok = np.allclose(K.sum(axis=0), 1.0, atol=1e-13)
    # universal basis: each off-surface place minus its footprint on the surface places
    ix = pidx(n)
    univ_ok = True
    for t, (i, j) in enumerate(P):
        if i == j:
            continue
        v = np.zeros(Np)
        v[t] = 1.0
        for k in range(n):
            v[ix[(k, k)]] -= K[k, t]
        univ_ok &= np.linalg.norm(K @ v) < 1e-12
    # squares and triangle relations that survive
    sq_hidden = sum(1 for _, v in squares(n) if np.linalg.norm(K @ fl([v])[0]) < 1e-10)
    surv = []
    for a, b, c in itertools.combinations(range(n + 1), 3):
        A2 = np.stack([K[:, ix[arrow_place(a, b)]], K[:, ix[arrow_place(b, c)]]], axis=1)
        y = K[:, ix[arrow_place(a, c)]]
        coef, *_ = np.linalg.lstsq(A2, y, rcond=None)
        if np.linalg.norm(A2 @ coef - y) < 1e-10:
            surv.append((a, b, c))
    only_unit = all(b - a == 1 and c - b == 1 for a, b, c in surv) and len(surv) == n - 1
    # smallest support: no two columns are parallel
    Kn = K / np.linalg.norm(K, axis=0)
    G = Kn.T @ Kn
    np.fill_diagonal(G, 0)
    no_pair = G.max() < 1 - 1e-9
    # intersections with the other kernels
    capTP = Np - np.linalg.matrix_rank(np.vstack([K, fl(K_tp(n))]), tol=1e-9)
    capSH = Np - np.linalg.matrix_rank(np.vstack([K, fl(K_shadow(n))]), tol=1e-9)
    capTP2 = Np - np.linalg.matrix_rank(np.vstack([K, fl(K_tp(n))]), tol=1e-6)
    capSH2 = Np - np.linalg.matrix_rank(np.vstack([K, fl(K_shadow(n))]), tol=1e-6)
    stable_caps = (capTP == capTP2 and capSH == capSH2)
    good = rk == n and colsum_ok and univ_ok and sq_hidden == 0 and only_unit and no_pair and sv[rk - 1] > 1e-6
    ok6b &= good
    surv_tri_all.append(len(surv))
    surv_sq_all.append(sq_hidden)
    capinfo.append((n, capTP, capSH, stable_caps))
check("S6-b", "angle-even profile (n=2..12): rank n so kernel dim n(n-1)/2; place-minus-footprint basis invisible; no unit square hidden; the only triangle relations that survive are the n-1 surface triangles (b-a = c-b = 1); no two places are invisible together",
      ok6b, f"surviving triangles {surv_tri_all}, hidden squares {surv_sq_all}, smallest sv>1e-6", tol="1e-10 residual, sv gap 1e-9")
capinfo = [(int(n), int(ct), int(cs), st) for n, ct, cs, st in capinfo]
check("S6-c", "angle-even kernel's intersections with the Two-points and flat-Shadow kernels: dimensions stable between rank tolerances 1e-9 and 1e-6, and equal to (n-1)(n-2)/2 + 1 (Two points) and (n-1)(n-2)/2 - 1 for n >= 3, 0 at n = 2 (flat Shadow), n = 2..12 (checked, not proved)",
      all(st and ct == (n - 1) * (n - 2) // 2 + 1 and cs == (max((n - 1) * (n - 2) // 2 - 1, 0)) for n, ct, cs, st in capinfo),
      f"(n, dim cap TP, dim cap flat) {[(n, ct, cs) for n, ct, cs, st in capinfo]}", tol="rank tol 1e-9 vs 1e-6")

# ================================================================== S7
print("== S7: a candidate number H_K for any landing (a plain quantity outside the model)", flush=True)


def tri_w(n):
    return np.array([0.5 if i == j else 1.0 for (i, j) in places(n)])


def iproj(e, a, Kpl, tol=1e-13, t0=None):
    """I-projection of e onto {a exp(Kpl t)}: Kpl is places x functionals. Newton on the convex dual."""
    y = Kpl.T @ e
    t = np.zeros(Kpl.shape[1]) if t0 is None else t0.copy()

    def phi(t):
        return float(np.sum(a * np.exp(Kpl @ t)) - t @ y)

    for _ in range(200):
        m = a * np.exp(Kpl @ t)
        g = Kpl.T @ m - y
        if np.linalg.norm(g) < tol * max(1.0, np.linalg.norm(y)):
            break
        Hs = Kpl.T @ (m[:, None] * Kpl)
        step = np.linalg.lstsq(Hs, -g, rcond=None)[0]
        lam, f0 = 1.0, phi(t)
        while phi(t + lam * step) > f0 + 1e-4 * lam * (g @ step) and lam > 1e-12:
            lam *= 0.5
        t = t + lam * step
    m = a * np.exp(Kpl @ t)
    return m, t


def genKL(p, q):
    return float(np.sum(p * np.log(p / q)) - p.sum() + q.sum())


def shared_fold(e, n):
    """Records' hidden information: shared information of the unfolding (TheWall.fold)."""
    Pm = np.zeros((n, n))
    for val, (i, j) in zip(e, places(n)):
        if i == j:
            Pm[i, i] = val
        else:
            Pm[i, j] = val / 2
            Pm[j, i] = val / 2
    R, C, T = Pm.sum(1), Pm.sum(0), Pm.sum()
    Q = np.outer(R, C) / T
    return float(np.sum(Pm * np.log(Pm / Q)))


def outback_records(e, n):
    """C-074 out-and-back by the records' own construction (OutAndBack.fitA, fitB, Bh, cutP, cutQ)."""
    P = places(n)
    u = np.array([sum(v for v, (i, j) in zip(e, P) if i == k) for k in range(n)])
    v = np.array([sum(x for x, (i, j) in zip(e, P) if j == k) for k in range(n)])
    Dt = lambda w, i: w[i:].sum() if i < n else 0.0
    cutP = lambda i: Dt(u, i) - Dt(v, i + 1)
    cutQ = lambda i: Dt(u, i) - Dt(v, i)
    Bh = lambda i: math.prod(cutQ(m) / cutP(m) for m in range(i + 1, n))
    fa = [u[k] / Bh(k) for k in range(n)]
    fb = [Bh(k) * v[k] / cutP(k) for k in range(n)]
    return np.array([fa[i] * fb[j] for (i, j) in P])


Fl_tp = {n: fl(K_tp(n)).T for n in range(2, 9)}
Fl_sh = {n: fl(K_shadow(n)).T for n in range(2, 9)}
Fl_rd = {n: fl(K_read(n)).T for n in range(2, 9)}

d_a, d_b, d_neg1, d_neg2 = [], [], [], []
for n in range(3, 8):
    for _ in range(6):
        e = rng.uniform(0.2, 2.0, size=len(places(n)))
        m, _ = iproj(e, tri_w(n), Fl_tp[n])
        d_a.append(abs(genKL(e, m) - shared_fold(e, n)))
        m1, _ = iproj(e, np.ones(len(e)), Fl_tp[n])
        d_neg1.append(abs(genKL(e, m1) - shared_fold(e, n)))
        mr, _ = iproj(e, np.ones(len(e)), Fl_rd[n])
        ob = outback_records(e, n)
        d_b.append(max(abs(genKL(e, mr) - float(np.sum(e * np.log(e / ob)))), np.abs(mr - ob).max()))
        d_neg2.append(abs(genKL(e, m) - float(np.sum(e * np.log(e / ob)))))
check("S7-a", "H_K for Two points with half-place weights a = tri equals the records' hidden information sharedInfo(fold e) (C-081), random positive e, n=3..7",
      max(d_a) < 1e-10, f"max |difference| {max(d_a):.1e} over {len(d_a)} patterns", tol="1e-10")
check("S7-b", "H_K for the told-apart readings with unit weights equals relEnt(e, outBack e), outBack built by the records' own formulas (C-074)",
      max(d_b) < 1e-9, f"max |difference| {max(d_b):.1e}", tol="1e-9")
neg("S7-c", "with unit weights (no half places) Two-points H_K is not the records' number; and the records' hidden information is not C-074's divergence",
    min(d_neg1) > 1e-3 and min(d_neg2) > 1e-3, f"min gaps {min(d_neg1):.3f} and {min(d_neg2):.3f}")

# properties of H_K for the flat Shadow, family a * u(i+1)/u(j)
okp, worst_py, worst_arr, worst_uni, minH, maxzero = True, 0.0, 0.0, 0.0, 1e9, 0.0
for n in range(3, 7):
    Kp = Fl_sh[n]
    a = tri_w(n)
    P = places(n)
    for _ in range(6):
        e = rng.uniform(0.2, 2.0, size=len(P))
        m, t = iproj(e, a, Kp)
        H = genKL(e, m)
        minH = min(minH, H)
        worst_arr = max(worst_arr, np.abs(Kp.T @ m - Kp.T @ e).max())
        # membership: m = a * u(i+1)/u(j) with u(x) = exp(sum_{k<x} t_k)
        U = np.concatenate([[0.0], np.cumsum(t)])
        mm = a * np.exp(np.array([U[i + 1] - U[j] for (i, j) in P]))
        worst_arr = max(worst_arr, np.abs(mm - m).max())
        # Pythagoras with random members
        for _ in range(3):
            tt = rng.normal(0, 0.7, size=n)
            q = a * np.exp(Kp @ tt)
            worst_py = max(worst_py, abs(genKL(e, q) - genKL(e, m) - genKL(m, q)))
        # uniqueness: a different start gives the same minimiser
        m2, _ = iproj(e, a, Kp, t0=rng.normal(0, 1, size=n))
        worst_uni = max(worst_uni, np.abs(m2 - m).max())
        # zero exactly on members
        q = a * np.exp(Kp @ rng.normal(0, 0.7, size=n))
        mq, _ = iproj(q, a, Kp)
        maxzero = max(maxzero, genKL(q, mq))
check("S7-d", "flat-Shadow H_K: non-negative; minimiser has e's arrivals and is of the form a u(i+1)/u(j); Pythagorean identity; unique minimiser; zero on members",
      minH > 0 and worst_arr < 1e-9 and worst_py < 1e-9 and worst_uni < 1e-8 and maxzero < 1e-12,
      f"min H {minH:.3e}, arrivals/membership err {worst_arr:.1e}, Pythagoras err {worst_py:.1e}, start-independence {worst_uni:.1e}, H on members {maxzero:.1e}",
      tol="1e-9")


def half_rate_L(n, pD, qD, pA, qA, half=True, exact=False):
    """Generator of netFlow(wallRate ...) [/coneA if half]: L[z][y] = rate(y -> z), L[z][z] = -out(z)."""
    P = places(n)
    ix = pidx(n)
    Z = Fr(0) if exact else 0.0
    L = [[Z] * len(P) for _ in P]
    for x in P:
        d, a = x
        outs = []
        if d + 1 < n:
            outs.append(((d + 1, a), pD[d]))
        if d - 1 >= a:
            outs.append(((d - 1, a), qD[d - 1]))
        if a + 1 <= d:
            outs.append(((d, a + 1), pA[a]))
        if a - 1 >= 0:
            outs.append(((d, a - 1), qA[a - 1]))
        w = (Fr(1, 2) if exact else 0.5) if (half and d == a) else (Fr(1) if exact else 1.0)
        for y, r in outs:
            rr = r / w
            L[ix[y]][ix[x]] += rr
            L[ix[x]][ix[x]] -= rr
    return L


def dH(e, a, Kp, Lm):
    m, _ = iproj(e, a, Kp)
    return float(np.log(e / m) @ (Lm @ e))


# item 6 sanity (records' theorem, Two points with half places) and the same medium under Shadow
max_tp, rises, best = -1e9, 0, None
fd_err = None
for n in (3, 4, 5):
    for trial in range(40):
        p = rng.uniform(0.0, 2.0, size=n)
        q = rng.uniform(0.0, 2.0, size=n)
        Lm = np.array(half_rate_L(n, p, q, p, q))
        e = rng.uniform(0.1, 2.0, size=len(places(n)))
        v_tp = dH(e, tri_w(n), Fl_tp[n], Lm)
        max_tp = max(max_tp, v_tp)
        v_sh = dH(e, tri_w(n), Fl_sh[n], Lm)
        if v_sh > 1e-8:
            rises += 1
            if best is None or v_sh > best[0]:
                best = (v_sh, n, e.copy(), Lm.copy())
        if fd_err is None and n == 4:
            hs = [1e-2, 5e-3, 2.5e-3]
            errs_fd = []
            for h in hs:
                ep, em = e + h * (Lm @ e), e - h * (Lm @ e)
                Hp = genKL(ep, iproj(ep, tri_w(n), Fl_sh[n])[0])
                Hm = genKL(em, iproj(em, tri_w(n), Fl_sh[n])[0])
                errs_fd.append(abs((Hp - Hm) / (2 * h) - v_sh))
            fd_err = errs_fd
fd_ord = [math.log2(fd_err[k] / fd_err[k + 1]) for k in range(2)]
check("S7-e", "derivative formula dH/dt = sum log(e/m*) * de/dt agrees with central differences at order 2",
      all(1.7 < o < 2.3 for o in fd_ord), f"errors {[f'{x:.1e}' for x in fd_err]}, orders {[f'{o:.2f}' for o in fd_ord]}", tol="order in (1.7,2.3)")
check("S7-f", "records' item 6 reproduced: under half cells and one non-negative rate profile on both kinds of link, Two-points H never rises (120 random positive patterns and rate profiles, n=3..5)",
      max_tp <= 1e-10, f"max dH/dt = {max_tp:.2e}", tol="1e-10")
# integrate the best case forward with small explicit steps to confirm a rise in H itself
v0, nb, e0, Lb = best
h, Hs = 1e-4, []
e_t = e0.copy()
for s in range(201):
    if s % 50 == 0:
        Hs.append(genKL(e_t, iproj(e_t, tri_w(nb), Fl_sh[nb])[0]))
    e_t = e_t + h * (Lb @ e_t)
neg("S7-g", "the claim that under half cells with one non-negative rate profile on both kinds of link (item 6's condition) H_K under Shadow cannot rise is false (item 6 itself concerns C-081's number under Two points and is untouched)",
    rises > 0 and Hs[-1] > Hs[0] + 1e-9,
    f"{rises} of 120 random cases have dH/dt > 0; largest {v0:.3e} at n={nb}; along that run H = {[f'{x:.8f}' for x in Hs]} at t=0,0.005,...,0.02")

# ================================================================== S8
print("== S8: the round trip and mixing", flush=True)
ok8a, info = True, []
for n in range(3, 8):
    P = places(n)
    Np = len(P)
    D = [Fr(int(x), 7) for x in rng.integers(1, 30, size=n)]  # w * rho, positive
    for name, K in (("TP", K_tp(n)), ("Shadow", K_shadow(n)), ("cons-area", K_cons(n, [Fr(2 * k + 1) for k in range(n)]))):
        KT = [list(c) for c in zip(*K)]  # P x n
        T = [[sum((KT[x][s] * D[s] * KT[y][s] for s in range(n)), Fr(0)) for y in range(Np)] for x in range(Np)]
        kT = nullspace(T, Np)
        kK = nullspace(K, Np)
        same_k, _, _ = same_span(kT, kK, Np)
        same_im, _, _ = same_span(T, K, Np)  # row space of T (symmetric) = row space of K
        ok8a &= same_k and same_im
check("S8-a", "T = K diag(w rho) K^T (C-044 loopM, all w rho > 0): kernel of T = kernel of the landing, image of T = the landing's visible sector (n=3..7; Two points, flat and area-conserving Shadow)",
      ok8a, "exact")
n = 4
Np = len(places(n))
K = K_tp(n)
D0 = [Fr(0)] + [Fr(1)] * (n - 1)
T0m = [[sum((K[s][x] * D0[s] * K[s][y] for s in range(n)), Fr(0)) for y in range(Np)] for x in range(Np)]
kT0, kK0 = len(nullspace(T0m, Np)), len(nullspace(K, Np))
neg("S8-a2", "the claim 'kernel of T = kernel of the landing' without the hypothesis w rho > 0 is false: with one band sending nothing back the kernel of T is larger",
    kT0 > kK0, f"n=4, Two points, rho = (0,1,1,1): dim ker T = {kT0}, dim ker K = {kK0}")

# the loop e -> g(T e + f) forgets a hidden pattern after one round trip (exact arithmetic)
n = 4
P = places(n)
Np = len(P)
K = K_tp(n)
KT = [list(c) for c in zip(*K)]
D = [Fr(3, 2), Fr(1), Fr(2, 3), Fr(1, 2)]
T = [[sum((KT[x][s] * D[s] * KT[y][s] for s in range(n)), Fr(0)) for y in range(Np)] for x in range(Np)]
gam = Fr(3)
g = lambda y: gam * y / (1 + y)
f = [Fr(1, 10)] * Np
e0 = [Fr(2)] * Np
h = unit(n, [((1, 1), 1), ((2, 2), 1), ((2, 1), -2)])  # in the Two-points kernel
e0h = [a + b for a, b in zip(e0, h)]
assert min(e0h) >= 0
traj1, traj2 = [e0], [e0h]
for _ in range(4):
    traj1.append([g(v + fv) for v, fv in zip(matvec(T, traj1[-1]), f)])
    traj2.append([g(v + fv) for v, fv in zip(matvec(T, traj2[-1]), f)])
check("S8-b", "loop e -> g(T e + f), g(y) = 3y/(1+y): adding a hidden pattern to the start changes no later state (exact, 4 round trips, n=4)",
      traj1[0] != traj2[0] and all(traj1[t] == traj2[t] for t in range(1, 5)), "states 1..4 identical as fractions")

# switch: threshold set by the n x n Gram matrix; same ratio of dimensions, different thresholds
# Landings compared: Two points; the equal-share conserving Shadow (c_k = 1: each band of the stretch gets
# 1/(i-j+1)); the area-conserving Shadow (c_k = 2k+1). Band weights D_k = (2k+1)/n^2 are ring areas, a hybrid
# of slice places and round-the-axis band weights (premise finding 12).
lam = {}
for n in (2, 3, 4, 6):
    Dn = np.array([(2 * k + 1) / n ** 2 for k in range(n)])  # band area weights
    for name, K in (("TP", fl(K_tp(n))), ("cons-equal", fl(K_cons(n, [Fr(1)] * n))),
                    ("cons-area", fl(K_cons(n, [Fr(2 * k + 1) for k in range(n)])))):
        T = K.T @ np.diag(Dn) @ K
        l1 = np.linalg.eigvalsh(T).max()
        l2 = np.linalg.eigvalsh(np.diag(np.sqrt(Dn)) @ K @ K.T @ np.diag(np.sqrt(Dn))).max()
        lam[(n, name)] = (l1, l2)
gram_ok = all(abs(l1 - l2) < 1e-12 for l1, l2 in lam.values())
check("S8-c", "top value of T (places x places) equals top value of the n x n matrix D^(1/2) K K^T D^(1/2)",
      gram_ok, "; ".join(f"n={k[0]} {k[1]}: {v[0]:.6f}" for k, v in lam.items()), tol="1e-12")
# pin the quoted gains 1/lambda to four decimals (review findings 1 and 4; the area-conserving row is the
# reviewer's independent value)
PIN = {(2, "TP"): 1.0463, (2, "cons-equal"): 1.0463, (2, "cons-area"): 0.8481,
       (3, "TP"): 1.1459, (3, "cons-equal"): 1.1885, (3, "cons-area"): 0.9773,
       (4, "TP"): 1.2199, (4, "cons-equal"): 1.2734, (4, "cons-area"): 1.0647,
       (6, "TP"): 1.3153, (6, "cons-equal"): 1.3516, (6, "cons-area"): 1.1522}
pin_err = max(abs(1 / lam[k][0] - v) for k, v in PIN.items())
check("S8-c1", "switching gains 1/lambda of C-044's linear loop pinned: Two points 1.0463, 1.1459, 1.2199, 1.3153; equal-share conserving Shadow 1.0463, 1.1885, 1.2734, 1.3516; area-conserving Shadow 0.8481, 0.9773, 1.0647, 1.1522 (n = 2, 3, 4, 6; band weights (2k+1)/n^2)",
      pin_err < 6e-5, "; ".join(f"n={k[0]} {k[1]}: {1 / v[0]:.4f}" for k, v in lam.items()), tol="|diff| < 6e-5 (4 decimals)")
check("S8-c2a", "at n=2 Two points and the equal-share conserving Shadow are the same map (place (1,0) lands 1/2, 1/2 in both), so their switches coincide; the area-conserving Shadow is a different map at n=2 (place (1,0) lands 1/4, 3/4)",
      K_tp(2) == K_cons(2, [Fr(1)] * 2) and abs(lam[(2, 'TP')][0] - lam[(2, 'cons-equal')][0]) < 1e-12
      and K_cons(2, [Fr(1), Fr(3)]) != K_tp(2) and abs(lam[(2, 'TP')][0] - lam[(2, 'cons-area')][0]) > 1e-3,
      f"1/lam {1 / lam[(2, 'TP')][0]:.4f} both; area-conserving {1 / lam[(2, 'cons-area')][0]:.4f}")
neg("S8-c2", "the claim that the ratio of surviving to killed dimension counts governs the switch of C-044's linear loop is false: all three landings have rank n and kernel n(n-1)/2 at every n, yet for n = 3, 4, 6 their switching gains 1/lambda differ",
    all(abs(lam[(n, 'TP')][0] - lam[(n, nm)][0]) > 1e-3 for n in (3, 4, 6) for nm in ('cons-equal', 'cons-area'))
    and all(rank(K_cons(n, c), len(places(n))) == n for n in (3, 4, 6) for c in ([Fr(1)] * n, [Fr(2 * k + 1) for k in range(n)])),
    "; ".join(f"n={n}: 1/lam TP {1 / lam[(n, 'TP')][0]:.4f}, equal-share Shadow {1 / lam[(n, 'cons-equal')][0]:.4f}, area Shadow {1 / lam[(n, 'cons-area')][0]:.4f}" for n in (3, 4, 6)))


def hidden_profile(K, Lrows, Np, maxt=60):
    """dim of patterns h with K L^s h = 0 for s = 0..t, t = 0,1,2,... until it stops changing."""
    E = Echelon(Np)
    cur = [list(r) for r in K]
    Lt = [list(c) for c in zip(*Lrows)]
    dims = []
    for t in range(maxt):
        for r in cur:
            E.add(r)
        dims.append(Np - E.rank)
        if t >= 1 and dims[-1] == dims[-2]:
            # kernel of the stacked map is L-invariant once two consecutive stages agree
            break
        cur = [matvec(Lt, r) for r in cur]  # r -> r L  (row times L)
    return dims


one = lambda n: [Fr(1)] * n
media = {
    "(i) half cells, all rates 1": lambda n: half_rate_L(n, one(n), one(n), one(n), one(n), half=True, exact=True),
    "(ii-a) half cells, down 1 across 2": lambda n: half_rate_L(n, one(n), one(n), [Fr(2)] * n, [Fr(2)] * n, half=True, exact=True),
    "(ii-b) whole cells, all rates 1": lambda n: half_rate_L(n, one(n), one(n), one(n), one(n), half=False, exact=True),
}
prof = {}
for n in (3, 4, 5, 6, 7):
    Np = len(places(n))
    for mname, mk in media.items():
        L = mk(n)
        for lname, K in (("TP", K_tp(n)), ("Shadow", K_shadow(n)), ("told-apart", K_read(n))):
            prof[(n, mname, lname)] = hidden_profile(K, L, Np)
for key, v in prof.items():
    print(f"    hidden dims after 0,1,2,... ticks  n={key[0]}  {key[1]:36s} {key[2]:10s}: {v}")

# lumpability: under (i), Two-points arrivals follow the one-line law (C-072 item 6), so ker is invariant
okl = True
for n in (3, 4, 5, 6, 7):
    L = media["(i) half cells, all rates 1"](n)
    K = K_tp(n)
    L1 = [[Fr(0)] * n for _ in range(n)]
    for i in range(n - 1):
        L1[i + 1][i] += 1
        L1[i][i] -= 1
        L1[i][i + 1] += 1
        L1[i + 1][i + 1] -= 1
    okl &= matmul(K, L) == matmul(L1, K)
check("S8-d", "under medium (i) the Two-points arrivals obey the one-line law exactly (K L = L1 K), so nothing hidden ever becomes visible (n=3..7)",
      okl and all(len(set(prof[(n, '(i) half cells, all rates 1', 'TP')])) == 1 for n in (4, 5, 6)),
      f"hidden dims TP under (i): {[prof[(n, '(i) half cells, all rates 1', 'TP')] for n in (4, 5, 6)]}")
okl2 = True
for n in (3, 4, 5, 6):
    p = [Fr(int(x), 4) for x in rng.integers(0, 9, size=n)]
    q = [Fr(int(x), 4) for x in rng.integers(0, 9, size=n)]
    L = half_rate_L(n, p, q, p, q, half=True, exact=True)
    L1 = [[Fr(0)] * n for _ in range(n)]
    for i in range(n - 1):
        L1[i + 1][i] += p[i]
        L1[i][i] -= p[i]
        L1[i][i + 1] += q[i]
        L1[i + 1][i + 1] -= q[i]
    okl2 &= matmul(K_tp(n), L) == matmul(L1, K_tp(n)) and len(set(hidden_profile(K_tp(n), L, len(places(n))))) == 1
check("S8-d2", "the same for random non-negative rate profiles p, q used on both kinds of link with half cells (C-072 item 6's conditions): K L = L1(p,q) K and the Two-points hidden dimension never drops (n=3..6)",
      okl2, "exact")
mix_sh = all(prof[(n, '(i) half cells, all rates 1', 'Shadow')][-1] < n * (n - 1) // 2 for n in (4, 5, 6))
mix_ii = all(prof[(n, '(ii-a) half cells, down 1 across 2', 'TP')][-1] < n * (n - 1) // 2 and
             prof[(n, '(ii-b) whole cells, all rates 1', 'TP')][-1] < n * (n - 1) // 2 for n in (4, 5, 6))
check("S8-e", "under medium (i) the flat Shadow's hidden patterns do mix back; under (ii-a) and (ii-b) the Two-points ones do",
      mix_sh and mix_ii,
      f"final hidden dims Shadow(i) {[prof[(n, '(i) half cells, all rates 1', 'Shadow')][-1] for n in (4, 5, 6)]}, TP(ii-a) {[prof[(n, '(ii-a) half cells, down 1 across 2', 'TP')][-1] for n in (4, 5, 6)]}, TP(ii-b) {[prof[(n, '(ii-b) whole cells, all rates 1', 'TP')][-1] for n in (4, 5, 6)]}")
# review finding 3: assert the tabled profiles and that every hidden pattern becomes visible (final dimension 0,
# reached within n ticks) in every case except Two points under the symmetric medium (i). Each profile is listed up
# to the tick at which it stops changing (the stacked kernel is then invariant). n = 3 and 7 are the reviewer's
# independently computed profiles.
MI, MA, MB = "(i) half cells, all rates 1", "(ii-a) half cells, down 1 across 2", "(ii-b) whole cells, all rates 1"
TABLE = {
    (3, MI): ([3, 3], [3, 0], [1, 0]), (3, MA): ([3, 1, 0], [3, 0], [1, 0]), (3, MB): ([3, 1, 0], [3, 0], [1, 0]),
    (4, MI): ([6, 6], [6, 2, 0], [3, 1, 0]), (4, MA): ([6, 3, 1, 0], [6, 2, 0], [3, 1, 0]),
    (4, MB): ([6, 3, 2, 1, 0], [6, 2, 0], [3, 1, 0]),
    (5, MI): ([10, 10], [10, 5, 1, 0], [6, 3, 1, 0]), (5, MA): ([10, 6, 3, 1, 0], [10, 5, 1, 0], [6, 3, 1, 0]),
    (5, MB): ([10, 6, 2, 0], [10, 5, 1, 0], [6, 3, 1, 0]),
    (6, MI): ([15, 15], [15, 9, 4, 1, 0], [10, 6, 3, 1, 0]), (6, MA): ([15, 10, 6, 3, 1, 0], [15, 9, 3, 1, 0], [10, 6, 3, 1, 0]),
    (6, MB): ([15, 10, 6, 3, 1, 0], [15, 9, 4, 1, 0], [10, 6, 3, 1, 0]),
    (7, MI): ([21, 21], [21, 14, 8, 3, 1, 0], [15, 10, 6, 3, 1, 0]),
    (7, MA): ([21, 15, 10, 6, 3, 1, 0], [21, 14, 7, 3, 1, 0], [15, 10, 6, 3, 1, 0]),
    (7, MB): ([21, 15, 9, 4, 1, 0], [21, 14, 8, 3, 1, 0], [15, 10, 6, 3, 1, 0]),
}


def settled(v):
    """the profile with its final repeated value dropped; None if it never repeated (cut off before settling).
    A constant profile [N, N] gives [N, N] (nothing ever becomes visible)."""
    if len(v) < 2 or v[-1] != v[-2]:
        return None
    return v[:-1] if len(v) > 2 else list(v)


tab_ok, zero_ok, bad_rows = True, True, []
for (n, m), lists in TABLE.items():
    for lname, want in zip(("TP", "Shadow", "told-apart"), lists):
        got = prof[(n, m, lname)]
        s = settled(got)
        # a profile cut off before it settles (e.g. too few ticks) has no repeated last value and fails here
        if s is None or s != want:
            tab_ok = False
            bad_rows.append((n, m[:6], lname, got))
        if not (lname == "TP" and m == MI):
            zero_ok &= (s is not None and s[-1] == 0 and len(s) - 1 <= n)
        else:
            zero_ok &= (s is not None and s == [n * (n - 1) // 2] * 2)
check("S8-e2", "hidden-dimension profiles match the table exactly for n = 3..7 (three media, three readings), each settles, and every hidden pattern becomes visible (final dimension 0, within n ticks) except Two points under medium (i), which stays at n(n-1)/2",
      tab_ok and zero_ok, f"{len(TABLE) * 3} profiles compared; mismatches {bad_rows}")
# review finding 8: one more unequal-rate medium, random distinct rational profiles on the two kinds of link
rng_e3 = np.random.default_rng(31415)
e3_ok, e3info = True, []
for n in (4, 5):
    pD, qD, pA, qA = ([Fr(int(x), 4) for x in rng_e3.integers(1, 9, size=n)] for _ in range(4))
    if pD == pA and qD == qA:
        pA = [x + 1 for x in pA]
    L = half_rate_L(n, pD, qD, pA, qA, half=True, exact=True)
    v = hidden_profile(K_tp(n), L, len(places(n)))
    e3_ok &= (v[-1] == 0)
    e3info.append((n, v))
check("S8-e3", "Two points under one more unequal-rate medium (random rational down and across profiles, half cells): every hidden pattern becomes visible (one draw each, n = 4, 5; supports, does not prove, the general statement)",
      e3_ok, f"profiles {e3info}")

# where the mixing starts: squares (told-apart kernel) leave at the first tick exactly at wall squares
okw, winfo = True, []
for n in (4, 5, 6, 7):
    for mname, mk in media.items():
        L = mk(n)
        R = K_read(n)
        leaving = []
        for (a, b), v in squares(n):
            Lv = matvec(L, v)
            if any(x != 0 for x in matvec(R, Lv)):
                leaving.append((a, b))
        okw &= all(a == b for a, b in leaving) and len(leaving) == n - 2
        if n == 6:
            winfo.append(f"{mname[:5]}: {leaving}")
check("S8-f", "first tick: a unit square becomes visible to the told-apart readings exactly when it has a corner on the surface (all three media, n=4..7)",
      okw, "n=6 leaving squares " + "; ".join(winfo))

# for the flat Shadow: does a hidden pattern with nothing on the surface places stay hidden at the first tick?
def leak_from_zero_surface(n, L):
    Np = len(places(n))
    ix = pidx(n)
    K = K_shadow(n)
    surfrows = []
    for k in range(n):
        r = [Fr(0)] * Np
        r[ix[(k, k)]] = Fr(1)
        surfrows.append(r)
    Z = nullspace(K + surfrows, Np)  # hidden and zero on the surface
    leak = rank([matvec(K, matvec(L, z)) for z in Z], n) if Z else 0
    full = rank([matvec(K, matvec(L, z)) for z in nullspace(K, Np)], n)
    return len(Z), leak, full


oks, sinfo = True, []
for n in (4, 5, 6, 7):
    # shifted profiles: the rate for moving a cut point c -> c+1 is the same whichever end of the stretch moves:
    # pA(c) = pD(c-1), qA(c) = qD(c-1); random rational profiles otherwise
    pD = [Fr(int(x), 3) for x in rng.integers(1, 9, size=n)]
    qD = [Fr(int(x), 3) for x in rng.integers(1, 9, size=n)]
    pA = [Fr(int(rng.integers(1, 9)), 3)] + pD[:-1]
    qA = [Fr(int(rng.integers(1, 9)), 3)] + qD[:-1]
    cases = [("(i)", media["(i) half cells, all rates 1"](n)), ("(ii-b)", media["(ii-b) whole cells, all rates 1"](n)),
             ("shifted half", half_rate_L(n, pD, qD, pA, qA, half=True, exact=True)),
             ("shifted whole", half_rate_L(n, pD, qD, pA, qA, half=False, exact=True))]
    for nm, L in cases:
        zdim, leak, full = leak_from_zero_surface(n, L)
        oks &= (leak == 0) and full > 0
        if n in (4, 7):
            sinfo.append((n, nm, zdim, leak, full))
check("S8-g", "flat Shadow: when moving a cut point costs the same whichever end of the stretch moves (pA(c)=pD(c-1), qA(c)=qD(c-1); includes all rates equal), a hidden pattern that is zero on every surface place is still hidden after the first tick, while the whole hidden space leaks (n=4..7)",
      oks, f"(n, medium, dim hidden-and-zero-on-surface, rank leaked from it, rank leaked from whole kernel) {sinfo}")
bad, binfo = 0, []
for n in (4, 5, 6):
    pD = [Fr(int(x), 3) for x in rng.integers(1, 9, size=n)]
    qD = [Fr(int(x), 3) for x in rng.integers(1, 9, size=n)]
    for nm, L in (("(ii-a) down 1 across 2", media["(ii-a) half cells, down 1 across 2"](n)),
                  ("same profile, same index (item 6's condition)", half_rate_L(n, pD, qD, pD, qD, half=True, exact=True))):
        zdim, leak, full = leak_from_zero_surface(n, L)
        bad += int(leak > 0)
        binfo.append((n, nm, leak))
neg("S8-g2", "the claim that, under every medium, flat-Shadow mixing starts only at surface places is false",
    bad == 6, f"(n, medium, rank leaked from hidden patterns zero on the surface) {binfo}")


# (iii) a four-heading persistent walk on the places (candidate encoding), observed through the landing
def walk4(n, a):
    """Headings 0:+down 1:-down 2:+across 3:-across. Turn: keep w.p. 1-a, else each other heading a/3.
    Move one link in the heading; a blocked move stays put and reverses the heading (FieldWave's ends)."""
    P = places(n)
    ix = pidx(n)
    S = len(P) * 4
    W = [[Fr(0)] * S for _ in range(S)]
    rev = {0: 1, 1: 0, 2: 3, 3: 2}
    for z in P:
        d, c = z
        for h0 in range(4):
            for h1 in range(4):
                pr = (1 - a) if h0 == h1 else a / 3
                if pr == 0:
                    continue
                tgt = {0: (d + 1, c), 1: (d - 1, c), 2: (d, c + 1), 3: (d, c - 1)}[h1]
                if tgt in ix:
                    dst, hh = tgt, h1
                else:
                    dst, hh = z, rev[h1]
                W[4 * ix[dst] + hh][4 * ix[z] + h0] += pr
    return W


okw4, w4info = True, []
walk_prof = {}
for n in (3, 4, 5):
    P = places(n)
    Np = len(P)
    for a in (Fr(0), Fr(1, 4), Fr(3, 4)):
        W = walk4(n, a)
        colsum = all(sum(W[r][c] for r in range(len(W))) == 1 for c in range(len(W)))
        Wt = [list(c) for c in zip(*W)]
        for lname, K in (("TP", K_tp(n)), ("Shadow", K_shadow(n))):
            # observation of the state: K applied to total occupancy; start: even split over headings
            O = [[K[k][s // 4] for s in range(4 * Np)] for k in range(n)]
            E = Echelon(Np)
            Efull = Echelon(4 * Np)
            cur = O
            dims, fulls = [], []
            for t in range(4 * Np + 2):
                for r in cur:
                    E.add([sum(r[4 * z + hh] for hh in range(4)) / 4 for z in range(Np)])
                    Efull.add(r)
                dims.append(Np - E.rank)
                fulls.append(Efull.rank)
                # once the full-state stack stops growing, its kernel is W-invariant: nothing changes later
                if len(fulls) >= 2 and fulls[-1] == fulls[-2]:
                    break
                cur = [matvec(Wt, r) for r in cur]
            walk_prof[(n, a, lname)] = list(dims)
            dims.append(f"full-state unobservable dim {4 * Np - fulls[-1]}")
            okw4 &= colsum
            w4info.append(f"n={n} a={a} {lname}: {dims}")
for s in w4info:
    print("    four-heading walk, hidden dims after 0,1,2,... ticks: " + s)
check("S8-h", "four-heading walk (candidate encoding) is conserving; hidden-dimension profiles computed for both landings and three turning chances",
      okw4, f"{len(w4info)} profiles, see lines above")


def compress(v):
    """drop the trailing repeats of the last value"""
    k = len(v)
    while k > 1 and v[k - 2] == v[-1]:
        k -= 1
    return v[:k]


WALK = {}
for a in (Fr(0), Fr(1, 4), Fr(3, 4)):
    WALK[(3, a, "TP")], WALK[(3, a, "Shadow")] = [3, 1, 0], [3, 0]
    WALK[(4, a, "TP")], WALK[(4, a, "Shadow")] = ([6, 3, 2, 1] if a == 0 else [6, 3, 2, 1, 0]), [6, 2, 0]
    WALK[(5, a, "TP")], WALK[(5, a, "Shadow")] = [10, 6, 2, 0], [10, 5, 1, 0]
walk_ok = all(compress(walk_prof[k]) == v for k, v in WALK.items()) and len(walk_prof) == len(WALK) \
    and all(len(walk_prof[k]) >= len(v) + 1 for k, v in WALK.items())
check("S8-h2", "four-heading walk profiles pinned (n = 3..5, a = 0, 1/4, 3/4): every hidden pattern becomes visible except one Two-points pattern at n = 4 with no turning (a = 0), which stays hidden; with a = 1/4 or 3/4 it becomes visible",
      walk_ok, f"compressed profiles {[(k[0], str(k[1]), k[2], compress(v)) for k, v in walk_prof.items()]}")

# ================================================================== S8-i: Will's question, second reading
# A medium W = I + tau L acts s times on the sending pattern between round trips of C-044's linear loop:
# e -> gamma T W^s e. The onset of a linear loop is set by the top value (spectral radius) of the composed
# operator T W^s, not by the starting pattern. How does the medium's coupling of hidden to visible patterns
# enter that operator?
print("== S8-i: a medium between round trips (Will's question read as the hidden share of a pattern)", flush=True)


def inv_exact(A):
    m = len(A)
    M = [list(map(Fr, r)) + [Fr(int(i == j)) for j in range(m)] for i, r in enumerate(A)]
    for c in range(m):
        p = next(k for k in range(c, m) if M[k][c] != 0)
        M[c], M[p] = M[p], M[c]
        iv = 1 / M[c][c]
        M[c] = [x * iv for x in M[c]]
        for k in range(m):
            if k != c and M[k][c] != 0:
                f = M[k][c]
                M[k] = [a - f * b for a, b in zip(M[k], M[c])]
    return [r[m:] for r in M]


def transpose(A):
    return [list(c) for c in zip(*A)]


n = 4
P = places(n)
Np = len(P)
K = K_tp(n)
KT = transpose(K)
PV = matmul(matmul(KT, inv_exact(matmul(K, KT))), K)  # orthogonal projection onto the visible sector
Iden = [[Fr(int(a == b)) for b in range(Np)] for a in range(Np)]
PH = [[Iden[a][b] - PV[a][b] for b in range(Np)] for a in range(Np)]
tau = Fr(1, 16)
Wm = {}
for mname in (MI, MA):
    L = media[mname](n)
    Wm[mname] = [[Iden[a][b] + tau * L[a][b] for b in range(Np)] for a in range(Np)]
w_nonneg = all(x >= 0 for W in Wm.values() for r in W for x in r)
# (1) one medium tick: K W K^T = K (P_V W P_V) K^T exactly, for any W (the hidden part made by W is killed by
# the next landing); and the nonzero spectrum of T W is that of D^(1/2) K W K^T D^(1/2)
one_ok = True
for W in Wm.values():
    WV = matmul(matmul(PV, W), PV)
    one_ok &= matmul(matmul(K, W), KT) == matmul(matmul(K, WV), KT)
Dv = np.array([1.5, 1.0, 2 / 3, 0.5])
spec_ok = True
for W in Wm.values():
    Tf = fl(KT) @ np.diag(Dv) @ fl(K)
    ev1 = np.linalg.eigvals(Tf @ fl(W))
    ev1 = np.sort_complex(ev1[np.abs(ev1) > 1e-10])
    ev2 = np.sort_complex(np.linalg.eigvals(np.diag(np.sqrt(Dv)) @ fl(K) @ fl(W) @ fl(KT) @ np.diag(np.sqrt(Dv))))
    spec_ok &= len(ev1) == len(ev2) and np.abs(ev1 - ev2).max() < 1e-10
check("S8-i1", "one medium tick between round trips: K W K^T = K (P_V W P_V) K^T exactly (only the visible-to-visible block of the medium enters), and T W has the nonzero spectrum of D^(1/2) K W K^T D^(1/2) (n=4, Two points, media (i) and (ii-a), tau = 1/16)",
      w_nonneg and one_ok and spec_ok, "W >= 0 checked; identity exact; spectra agree", tol="exact / 1e-10")
# (2) two medium ticks: K W^2 K^T = K (P_V W P_V)^2 K^T + K (P_V W P_H W P_V) K^T; the second term is the route
# visible -> hidden -> visible. It vanishes when the hidden space is invariant (Two points, medium (i), S8d) and
# not otherwise.
route, rho = {}, {}
for mname, W in Wm.items():
    W2 = matmul(W, W)
    WV = matmul(matmul(PV, W), PV)
    full = matmul(matmul(K, W2), KT)
    nohid = matmul(matmul(K, matmul(WV, WV)), KT)
    via = matmul(matmul(K, matmul(matmul(matmul(PV, W), PH), matmul(W, PV))), KT)
    route[mname] = (full == [[a + b for a, b in zip(r1, r2)] for r1, r2 in zip(nohid, via)],
                    any(x != 0 for r in via for x in r))
    sD = np.diag(np.sqrt(Dv))
    rho[mname] = (max(abs(np.linalg.eigvals(sD @ fl(full) @ sD))), max(abs(np.linalg.eigvals(sD @ fl(nohid) @ sD))),
                  max(abs(np.linalg.eigvals(fl(full)))), max(abs(np.linalg.eigvals(fl(nohid)))))
check("S8-i2", "two medium ticks: K W^2 K^T = K (P_V W P_V)^2 K^T + K P_V W P_H W P_V K^T exactly; the route through hidden patterns is zero for Two points under the symmetric medium (i) and nonzero under (ii-a)",
      all(r[0] for r in route.values()) and not route[MI][1] and route[MA][1],
      f"route nonzero: (i) {route[MI][1]}, (ii-a) {route[MA][1]}")
# (a) equal band weights D = 1: for Two points every place's sending lands in full (K^T 1 = 1) and every band
# receives (n+1)/2 from the level pattern (K 1 = (n+1)/2 . 1), so for any conserving medium (1^T W = 1^T) the
# row of ones is a positive left eigenvector of K W^s K^T with value (n+1)/2: the top value is (n+1)/2 whatever
# the medium and whatever the route through hidden patterns.
ones_n, ones_P = [Fr(1)] * n, [Fr(1)] * Np
lev_ok = matvec(KT, ones_n) == ones_P and matvec(K, ones_P) == [Fr(n + 1, 2)] * n
cons_ok = all(matvec(transpose(W), ones_P) == ones_P for W in Wm.values())
left_ok = True
n_cases = 0   # counted after the recheck, so that "s = 1, 2, 3 for every medium" is itself asserted
for W in Wm.values():
    for s in (1, 2, 3):
        n_cases += 1
        Ws = Iden
        for _ in range(s):
            Ws = matmul(Ws, W)
        Ms = matmul(matmul(K, Ws), KT)
        left_ok &= matvec(transpose(Ms), ones_n) == [Fr(n + 1, 2)] * n
        # after the recheck: the top value itself, computed numerically for every s, not only through the left vector
        left_ok &= abs(float(np.max(np.abs(np.linalg.eigvals(fl(Ms))))) - (n + 1) / 2) < 1e-11
check("S8-i3a", "equal band weights: with Two points and any conserving medium, the top value of K W^s K^T is exactly (n+1)/2 for s = 1, 2, 3 (row of ones is a positive left eigenvector), so the hidden route cannot move the onset (n=4, media (i) and (ii-a))",
      lev_ok and cons_ok and left_ok and n_cases == 3 * len(Wm) and all(abs(rho[m][2] - (n + 1) / 2) < 1e-12 and abs(rho[m][3] - (n + 1) / 2) < 1e-12 for m in Wm),
      f"top values with/without the route: (i) {rho[MI][2]:.12f}/{rho[MI][3]:.12f}, (ii-a) {rho[MA][2]:.12f}/{rho[MA][3]:.12f}; (n+1)/2 = {(n + 1) / 2}", tol="identities exact; eigenvalues 1e-12")
g_full, g_nohid = 1 / rho[MA][0], 1 / rho[MA][1]
check("S8-i3b", "worked instance (n=4, Two points, band weights D = (3/2, 1, 2/3, 1/2), medium (ii-a), tau = 1/16, two ticks between trips): the route through hidden patterns changes the onset gain of the linear loop; under (i) the route is zero and the two agree",
      abs(g_full - g_nohid) > 1e-6 and abs(1 / rho[MI][0] - 1 / rho[MI][1]) < 1e-12
      and abs(g_full - 0.370305) < 5e-7 and abs(g_nohid - 0.369749) < 5e-7 and abs(1 / rho[MI][0] - 0.367659) < 5e-7,   # quoted numbers pinned after the recheck
      f"(ii-a): onset gain 1/rho with the route {g_full:.6f}, without it {g_nohid:.6f}, difference {g_full - g_nohid:+.3e}; (i): {1 / rho[MI][0]:.6f} both", tol="difference > 1e-6; agreement < 1e-12")
# (3) the onset does not depend on the starting pattern: two starts differing by a hidden pattern grow at the
# same rate (power iteration on T W^2, medium (ii-a), band weights Dv)
Cf = fl(KT) @ np.diag(Dv) @ fl(K) @ fl(Wm[MA]) @ fl(Wm[MA])
hK = np.array([float(x) for x in nullspace(K, Np)[0]])
e_a = np.ones(Np)
e_b = e_a + 0.5 * hK / np.abs(hK).max()
rates, differ = [], None
for e in (e_a, e_b):
    v = e.copy()
    for t in range(400):
        w = Cf @ v
        r = np.linalg.norm(w) / np.linalg.norm(v)
        if t == 0:
            first = w.copy()
        v = w / np.linalg.norm(w)
    rates.append(r)
    differ = first if differ is None else np.abs(differ - first).max()
check("S8-i4", "the starting pattern's hidden share does not change the growth rate of the linear loop with a medium between trips (two starts differing by a hidden pattern; first states differ, growth rates agree with the top value)",
      differ > 1e-6 and all(abs(r - rho[MA][0]) < 1e-9 for r in rates)
      and np.abs(fl(K) @ (e_b - e_a)).max() < 1e-12 and abs(differ - 0.06592) < 5e-5,   # the two starts differ by a HIDDEN pattern (pinned after the recheck)
      f"first-step difference {differ:.3e}; growth rates {[f'{r:.10f}' for r in rates]}; top value {rho[MA][0]:.10f}", tol="1e-9")

# ------------------------------------------------------------------ summary
runtime = time.time() - T0
passed = sum(RESULTS)
print(f"runtime {runtime:.1f} s")
print(f"SUMMARY T1: {passed}/{len(RESULTS)} checks passed")
sys.exit(0 if passed == len(RESULTS) else 1)
