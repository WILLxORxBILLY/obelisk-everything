"""C6. Two-qubit realization, lift uniqueness, robustness of magic, (4,1) POM
(claims Thm 3, main.tex:63; manuscript abstract main.tex:22).

Own code, exact arithmetic (sympy Gaussian rationals for matrices, own Fraction
simplex for LPs). Checks:
  * e = (XX, YX, ZX, IY): anticommuting Hermitian involutions (Hance Eq. (3));
    their products span all 16 Paulis, so their commutant is the scalars;
  * rho_v(lam) = (I + lam v.e)/4 is a state and reproduces all 288 statistics;
  * lift uniqueness: TRUE at lam = 1 (own proof; linear-algebra cross-check of the
    55 unknowns), FALSE at every fixed lam < 1 (explicit countermodel);
  * the 60 pure two-qubit stabilizer states, generated from scratch; their
    projection onto the 4 questions is conv(A);
  * robustness of magic by exact LP over the 60 states, for all 24 states and
    several lam, with exact dual witnesses;
  * (4,1) parity-oblivious multiplexing: success (2+lam)/4, exact parity
    obliviousness, and the classical prep-NC ceiling 5/8 recomputed by exact LP.
Run: python3 c6_two_qubit.py
"""
import itertools, json, os, sys, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from c24_common import *
import sympy as sp

log = Log()
log("C6 two-qubit realization")
I2 = sp.eye(2); X = sp.Matrix([[0, 1], [1, 0]]); Y = sp.Matrix([[0, -sp.I], [sp.I, 0]]); Z = sp.Matrix([[1, 0], [0, -1]])
P1 = {"I": I2, "X": X, "Y": Y, "Z": Z}
kron = sp.kronecker_product
PAULI = {a + b: kron(P1[a], P1[b]) for a in "IXYZ" for b in "IXYZ"}
I4 = sp.eye(4)
e = [PAULI["XX"], PAULI["YX"], PAULI["ZX"], PAULI["IY"]]
def S(x):  # Fraction -> sympy Rational
    return sp.Rational(x.numerator, x.denominator)
def dotE(v):
    return sum((S(v[i]) * e[i] for i in range(4)), sp.zeros(4))
def tr(M):
    return sp.nsimplify(sp.expand(M.trace()))
def coeffs(M):  # real Pauli coefficients (Fractions), M = sum c_P P
    out = []
    for k in sorted(PAULI):
        c = sp.expand((M * PAULI[k]).trace() / 4)
        assert sp.im(c) == 0
        r = sp.Rational(sp.re(c))
        out.append(F(int(r.p), int(r.q)))
    return out
def is_psd(M):
    t = sp.symbols("t")
    cp = sp.Poly(sp.expand((t * I4 - M).det()), t).all_coeffs()
    cp = [sp.nsimplify(c) for c in cp]
    return all(sp.im(c) == 0 for c in cp) and all(((-1) ** k) * sp.re(c) >= 0 for k, c in enumerate(cp))

# --- algebra ---------------------------------------------------------------
log.check("e_i are Hermitian involutions", all(m.H == m and m * m == I4 for m in e))
log.check("e_i pairwise anticommute", all((e[i] * e[j] + e[j] * e[i]) == sp.zeros(4) for i in range(4) for j in range(4) if i != j))
log.check("e1 e2 e3 e4 = -IZ (Hance: fifth question e5 = IZ)", e[0] * e[1] * e[2] * e[3] == -PAULI["IZ"])
prods = []
for r in range(5):
    for sub in itertools.combinations(range(4), r):
        M = I4
        for i in sub:
            M = M * e[i]
        prods.append(M)
vecs = [[sp.re(c) for c in M] + [sp.im(c) for c in M] for M in prods]
log.check("the 16 products of the e_i span all of M_4(C) (commutant = scalars)", sp.Matrix(vecs).rank() == 16)
obs = [dotE(n) for n in AX12]
ncomm = sum(1 for j, k in itertools.combinations(range(12), 2) if obs[j] * obs[k] != obs[k] * obs[j])
log.check("0 of the 66 pairs of question observables n_j.e commute", ncomm == 66)

# --- the lift ----------------------------------------------------------------
def rho(v, lam):
    return (I4 + S(lam) * dotE(v)) / 4
stats_ok = True; psd_ok = True
for lam in (F(1, 3), F(1, 2), F(1)):
    for a, v in enumerate(V24):
        R = rho(v, lam)
        psd_ok &= is_psd(R)
        for j, n in enumerate(AX12):
            p = sp.expand((R * (I4 + obs[j]) / 2).trace())
            stats_ok &= (p == (1 + S(lam) * S(dot(n, v))) / 2)
log.check("rho_v(lam) is PSD for all 24 v at lam in {1/3,1/2,1}", psd_ok)
log.check("rho_v(lam) reproduces all 288 statistics (1 + lam n.v)/2", stats_ok)

# uniqueness at lam = 1, own argument: (1) commutant trivial (above); (2) for H traceless and
# orthogonal to all e_k, Tr(P_-(v) H) = 0, so positivity forces the compression to vanish.
Kbasis = [PAULI[k] for k in sorted(PAULI) if k not in ("II", "XX", "YX", "ZX", "IY")]
log.check("K = {traceless H orthogonal to e_1..e_4} is 11-dimensional (Pauli basis)", len(Kbasis) == 11)
log.check("Tr(P_+-(v) H) = 0 for all v in V24 and H in K", all(sp.expand(((I4 + s * dotE(v)) / 2 * H).trace()) == 0 for v in V24 for s in (1, -1) for H in Kbasis))
# cross-check: linear system X_v := H0 + sum v_i H_i must satisfy X_v = P_+(v) X_v P_+(v) for all 24 v -> only 0
def to_frac(z):
    z = sp.nsimplify(z)
    return F(int(sp.Rational(z).p), int(sp.Rational(z).q))
cols = []
Pps = [(I4 + dotE(v)) / 2 for v in V24]
for m in range(5):
    for k in range(11):
        col = []
        for a, v in enumerate(V24):
            Xv = Kbasis[k] * (1 if m == 0 else S(v[m - 1]))
            D = Xv - Pps[a] * Xv * Pps[a]
            for entry in D:
                col.append(to_frac(sp.re(entry))); col.append(to_frac(sp.im(entry)))
        cols.append(col)
A = transpose(cols)
log.check("cross-check: the 55 real unknowns (H0, H1..H4 in K) are forced to zero at lam = 1 (exact rank 55 of the 768x55 system)", rank(A) == 55)
# countermodel at lam < 1
for lam, eps in ((F(1, 2), F(1, 8)), (F(9, 10), F(1, 40)), (F(1, 4), F(3, 16))):
    Rp = [rho(v, lam) + S(eps) * PAULI["ZI"] for v in V24]
    ok = all(is_psd(R) for R in Rp)
    ok &= all(sp.expand((Rp[a] * (I4 + obs[j]) / 2).trace()) == (1 + S(lam) * S(dot(AX12[j], V24[a]))) / 2 for a in range(24) for j in range(12))
    ok &= all(Rp[a] != rho(V24[a], lam) for a in range(24))
    log.check(f"COUNTERMODEL to uniqueness at lam = {lam}: rho_v + {eps} ZI is an affine (equivalence-preserving) PSD lift with identical statistics", ok)
Rbad = [rho(v, F(1)) + S(F(1, 8)) * PAULI["ZI"] for v in V24]
log.expect_fail("the same shift at lam = 1 keeps every lifted state PSD", all(is_psd(R) for R in Rbad))

# --- stabilizer states -------------------------------------------------------
nonid = [k for k in sorted(PAULI) if k != "II"]
stab = {}
for p, q in itertools.combinations(nonid, 2):
    Pm, Qm = PAULI[p], PAULI[q]
    if Pm * Qm != Qm * Pm:
        continue
    for sp_, sq in itertools.product((1, -1), repeat=2):
        R = (I4 + sp_ * Pm) * (I4 + sq * Qm) / 4
        if R.trace() != 1:
            continue
        c = tuple(coeffs(R))
        stab[c] = R
log.check("exactly 60 pure two-qubit stabilizer states generated", len(stab) == 60, str(len(stab)))
log.check("each is a rank-one projector", all(R * R == R and R.trace() == 1 for R in stab.values()))
proj = {}
for c, R in stab.items():
    pv = tuple(F(int(sp.Rational(tr(R * m)).p), int(sp.Rational(tr(R * m)).q)) for m in e)
    proj[pv] = proj.get(pv, 0) + 1
allowed = {zero()} | {scale(s, AX12[i]) for i in range(4) for s in (1, -1)}
log.check("projections of the 60 stabilizer states lie in {0, +-e_i}, all 9 occur: pi(STAB_2) = conv(A)", set(proj) == allowed, str({tuple(map(str, k)): n for k, n in proj.items()}))

# --- robustness of magic (exact LP) -----------------------------------------
SL = list(stab.keys())
def robustness(Mc):
    # min sum (x+ + x-) s.t. sum (x+ - x-) c_s = Mc  ->  max -sum(...)
    A = [[SL[s][r] for s in range(60)] + [-SL[s][r] for s in range(60)] for r in range(16)]
    res = simplex_max(A, Mc, [F(-1)] * 120)
    assert res["status"] == "OPTIMAL", res["status"]
    prim, dual, gap = check_lp_certificate(A, Mc, [F(-1)] * 120, res["x"], res["y"])
    assert prim and dual and gap == 0
    return -res["value"]
t0 = time.time()
rob = {}
all_ok = True
for lam in (F(0), F(1, 4), F(1, 2), F(3, 4), F(1)):
    for a, v in enumerate(V24):
        if lam not in (F(1, 2), F(1)) and a % 4 != 0:
            continue
        r = robustness(coeffs(rho(v, lam)))
        want = F(1) if FRAME_OF_VERTEX[a] == "A" else max(F(1), 2 * lam)
        all_ok &= (r == want)
        rob[(str(lam), a)] = str(r)
log.check("exact LP: R(rho_v(lam)) = 1 on frame A and max(1, 2 lam) on B u C (all tested v, lam), with verified dual certificates", all_ok, f"{len(rob)} LPs, {time.time()-t0:.1f}s")
# own analytic witness for B u C: Y = s.e with v = s/2
wit_ok = True
for v in frame_vertices("B") + frame_vertices("C"):
    Ym = dotE(scale(2, v))
    wit_ok &= all(abs(tr(Rs * Ym)) <= 1 for Rs in stab.values())
    wit_ok &= tr(rho(v, F(3, 4)) * Ym) == sp.Rational(3, 2)
log.check("witness Y = s.e: |Tr(sigma Y)| <= 1 on all 60 stabilizer states and Tr(rho_v(3/4) Y) = 3/2 = 2 lam", wit_ok)

# --- (4,1) parity-oblivious multiplexing ------------------------------------
xs = list(itertools.product((0, 1), repeat=4))
vx = {x: tuple(F((-1) ** xi, 2) for xi in x) for x in xs}
log.check("the 16 encodings v_x = ((-1)^x_i)/2 are exactly the tesseract B u C", set(vx.values()) == set(frame_vertices("B") + frame_vertices("C")))
lam_s = sp.symbols("lam")
def rho_sym(v):
    return (I4 + lam_s * dotE(v)) / 4
psucc = sp.simplify(sum((rho_sym(vx[x]) * (I4 + (-1) ** x[y] * e[y]) / 2).trace() for x in xs for y in range(4)) / 64)
log.check("POM success probability = (2 + lam)/4", sp.simplify(psucc - (2 + lam_s) / 4) == 0, str(psucc))
po = True
for s in xs:
    if sum(s) >= 2:
        M0 = sum((rho_sym(vx[x]) for x in xs if sum(a * b for a, b in zip(s, x)) % 2 == 0), sp.zeros(4))
        M1 = sum((rho_sym(vx[x]) for x in xs if sum(a * b for a, b in zip(s, x)) % 2 == 1), sp.zeros(4))
        po &= sp.simplify(M0 - M1) == sp.zeros(4)
log.check("parity-oblivious: equal mixtures for every parity s with |s| >= 2 (exact, all lam)", po)
s1 = (1, 0, 0, 0)
M0 = sum((rho_sym(vx[x]) for x in xs if x[0] == 0), sp.zeros(4)); M1 = sum((rho_sym(vx[x]) for x in xs if x[0] == 1), sp.zeros(4))
log.expect_fail("the encoding is also oblivious to a single bit (|s| = 1)", sp.simplify(M0 - M1) == sp.zeros(4))
# classical prep-NC ceiling by exact LP: p(d|x), d in {0,1}^4 decodings, parity-oblivious at the ontic level
ds = xs
A = []; b = []
for x in xs:
    A.append([F(1) if xx == x else F(0) for xx in xs for d in ds]); b.append(F(1))
for s in xs:
    if sum(s) >= 2:
        for d0 in ds:
            row = []
            for xx in xs:
                for d in ds:
                    if d != d0:
                        row.append(F(0))
                    else:
                        row.append(F(1) if sum(a * c for a, c in zip(s, xx)) % 2 == 0 else F(-1))
            A.append(row); b.append(F(0))
c = [F(sum(1 for y in range(4) if d[y] == xx[y]), 64) for xx in xs for d in ds]
t0 = time.time()
res = simplex_max(A, b, c)
prim, dual, gap = check_lp_certificate(A, b, c, res["x"], res["y"])
log.check("exact LP: best parity-oblivious classical (prep-NC) success for n = 4 is 5/8 (Spekkens et al. 2009 bound)",
          res["status"] == "OPTIMAL" and res["value"] == F(5, 8) and prim and dual and gap == 0, f"{res.get('value')} ({time.time()-t0:.1f}s)")
log.check("(2 + lam)/4 > 5/8 exactly when lam > 1/2", (2 + F(1, 2)) / 4 == F(5, 8) and (2 + F(51, 100)) / 4 > F(5, 8))
log.check("at lam = 1 the POM value 3/4 equals the optimal quantum value (1 + 1/sqrt n)/2 for n = 4 (Chailloux et al.)", (2 + 1) / F(4) == (1 + F(1, 2)) / 2)

ok = log.summary()
json.dump({"robustness": {f"lam={k[0]},v={k[1]}": r for k, r in rob.items()}, "stabilizer_projection_counts": {",".join(map(str, k)): n for k, n in proj.items()}},
          open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "c6_two_qubit.json"), "w"), indent=1)
sys.exit(0 if ok else 1)
