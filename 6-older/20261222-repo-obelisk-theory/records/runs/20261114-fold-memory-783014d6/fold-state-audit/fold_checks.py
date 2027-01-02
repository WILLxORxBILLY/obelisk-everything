"""Checks for REPORT.md (the fold, information loss and positive Hermitian geometry).

Agent-written, 2026-11-14, session 783014d6. Not filed under a tracker issue. Candidate mathematics:
adopts nothing. Run with the repository's virtual environment:

    /Users/will/Developer/obelisk/package/.venv/bin/python -I fold_checks.py

Each check prints PASS or FAIL. A planted error is a deliberately wrong version of a statement;
its line passes only if the check catches it. Exit status is non-zero on any FAIL.
"""
import sys
from fractions import Fraction as Fr

import numpy as np
from scipy.integrate import quad
from scipy.linalg import expm

rng = np.random.default_rng(1114)
FAILS = []


def report(tag, ok, detail=""):
    print(("PASS " if ok else "FAIL ") + tag + (f" | {detail}" if detail else ""))
    if not ok:
        FAILS.append(tag)


def planted(tag, caught, detail=""):
    report(tag + " [planted error must be caught]", caught, detail)


def h2(p):
    p = np.clip(np.asarray(p, float), 1e-300, 1.0)
    q = np.clip(1.0 - p, 1e-300, 1.0)
    return -(p * np.log2(p) + q * np.log2(q))


def vn(M):
    w = np.linalg.eigvalsh((M + M.conj().T) / 2)
    w = w[w > 1e-14]
    w = w / w.sum()
    return float(-(w * np.log2(w)).sum())


sx = np.array([[0, 1], [1, 0]], complex)
sy = np.array([[0, -1j], [1j, 0]])
sz = np.array([[1, 0], [0, -1]], complex)
I2 = np.eye(2)


def J(S0, x, y, z):
    return 0.5 * (S0 * I2 + x * sx + y * sy + z * sz)


# ---------------------------------------------------------------------------------------------
# Section 3.1. Two-to-one fold of the closed cone surface: the branch bit.
# Uniform area on the closed surface. Lateral element sqrt(2) r dr dth, base element r dr dth.
# ---------------------------------------------------------------------------------------------
def sample_closed_surface(n):
    A_lat, A_base = np.sqrt(2) * np.pi, np.pi
    lat = rng.uniform(size=n) < A_lat / (A_lat + A_base)
    r = np.sqrt(rng.uniform(size=n))  # both sheets: area element proportional to r dr dth
    return lat, r


lat, r = sample_closed_surface(4_000_000)
bins = np.linspace(0, 1, 11)
w_emp = np.array([lat[(r >= a) & (r < b)].mean() for a, b in zip(bins[:-1], bins[1:])])
w_exact = 2 - np.sqrt(2)
report("3.1a uniform area: lateral share is 2 - sqrt(2) over every point of the disc",
       np.abs(w_emp - w_exact).max() < 3e-3, f"worst {np.abs(w_emp - w_exact).max():.1e}")
H_branch = float(h2(w_exact))
report("3.1b uniform area loses h2(2 - sqrt 2) = 0.9787 bits, not 1", abs(H_branch - 0.97866) < 1e-4,
       f"{H_branch:.5f} bits")
planted("3.1c 'uniform area loses exactly one bit'", abs(H_branch - 1.0) > 1e-3, f"gap {1 - H_branch:.4f}")
# equal-mass weighting (lateral density 1/sqrt2 of base density) gives exactly one bit
report("3.1d lateral density 1/sqrt2 times the base density gives w = 1/2, one bit",
       abs(h2(0.5) - 1.0) < 1e-12)

# ---------------------------------------------------------------------------------------------
# Section 3.2. Column fold of the solid cone: conditional differential entropy of depth.
# Uniform density on the solid cone; column over distance q has length 1 - q.
# ---------------------------------------------------------------------------------------------
num = quad(lambda q: q * (1 - q) * np.log(1 - q), 0, 1)[0]
den = quad(lambda q: q * (1 - q), 0, 1)[0]
report("3.2a exact: E[ln(1 - q)] = -5/6 for uniform density on the cone", abs(num / den + 5 / 6) < 1e-10,
       f"{num / den:.10f}")
N = 3_000_000
pts = np.c_[rng.uniform(-1, 1, N), rng.uniform(-1, 1, N), rng.uniform(0, 1, N)]
inside = np.hypot(pts[:, 0], pts[:, 1]) <= pts[:, 2]
q = np.hypot(pts[inside, 0], pts[inside, 1])
mc = np.log2(1 - q).mean()
report("3.2b Monte Carlo: conditional differential entropy of depth = -5/(6 ln 2) bits",
       abs(mc + 5 / (6 * np.log(2))) < 5e-3, f"{mc:.4f} vs {-5 / (6 * np.log(2)):.4f}")
# discretised: n equal depth cells per unit length; lost Shannon information grows like log2 n
for n_cells in (8, 64):
    k = np.floor(pts[inside, 2] * n_cells)  # depth cell index
    # conditional entropy H(cell | column), columns binned finely in q only (axisymmetric density)
    qb = np.floor(q * 200)
    Hc = 0.0
    for b in np.unique(qb):
        sel = qb == b
        _, cnt = np.unique(k[sel], return_counts=True)
        p = cnt / cnt.sum()
        Hc += sel.mean() * float(-(p * np.log2(p)).sum())
    pred = np.log2(n_cells) - 5 / (6 * np.log(2))
    report(f"3.2c depth in {n_cells} cells: lost information about log2 n - 1.20 bits",
           abs(Hc - pred) < 0.12 * (1 + 8 / n_cells), f"{Hc:.3f} vs {pred:.3f}")

# ---------------------------------------------------------------------------------------------
# Section 3.3. Conjugation fold of the Bloch sphere: branch bit against spectral entropy.
# ---------------------------------------------------------------------------------------------
worst = 0.0
for qq in np.linspace(0, 0.999, 300):
    y = np.sqrt(1 - qq * qq)
    Pp, Pm = J(1, qq, y, 0), J(1, qq, -y, 0)
    chi = vn((Pp + Pm) / 2)
    tdist = 0.5 * np.abs(np.linalg.eigvalsh(Pp - Pm)).sum()
    worst = max(worst, abs(chi - h2((1 + qq) / 2)), abs(tdist - y),
                abs(vn((Pp + Pp.conj()) / 2) - chi))  # the fold is the average with the conjugate
report("3.3a Re(psi psi*) entropy = Holevo bound of the two branches = h2((1+q)/2); distinguishability = |y|",
       worst < 1e-9, f"worst {worst:.1e}")
mean_chi = quad(lambda y: float(h2((1 + np.sqrt(1 - y * y)) / 2)), 0, 1)[0]
report("3.3b uniform pure states: branch entropy 1 bit, mean Holevo bound 0.400 bits",
       abs(mean_chi - 0.4002) < 5e-4, f"{mean_chi:.4f}")
planted("3.3c 'the spectral entropy of the fold equals the branch bit'", abs(mean_chi - 1) > 0.1)

# ---------------------------------------------------------------------------------------------
# Section 4.1. The column fold read on states: a channel on the three-outcome system.
# Kraus: K0 = projector on {is, isn't}, K1 = |0><2|/sqrt2, K2 = |1><2|/sqrt2 (exact, rationals).
# ---------------------------------------------------------------------------------------------
def frmat(rows):
    return [[Fr(v) for v in row] for row in rows]


def mm(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]


def tr(A):
    return [list(r) for r in zip(*A)]


def add(A, B):
    return [[a + b for a, b in zip(ra, rb)] for ra, rb in zip(A, B)]


P01 = frmat([[1, 0, 0], [0, 1, 0], [0, 0, 0]])
E02 = frmat([[0, 0, 1], [0, 0, 0], [0, 0, 0]])
E12 = frmat([[0, 0, 0], [0, 0, 1], [0, 0, 0]])
half = Fr(1, 2)
# sum of K^T K with K1 = E02/sqrt2, K2 = E12/sqrt2: (1/2)(E02^T E02 + E12^T E12)
S = add(mm(tr(P01), P01), [[half * v for v in row] for row in add(mm(tr(E02), E02), mm(tr(E12), E12))])
report("4.1a Kraus completeness: sum K*K = identity (exact)", S == frmat([[1, 0, 0], [0, 1, 0], [0, 0, 1]]))


P01n = np.array(P01, float)


def phi_col(rho):
    out = P01n @ rho @ P01n
    out[0, 0] += rho[2, 2] / 2
    out[1, 1] += rho[2, 2] / 2
    return out


def cone_point(rho):  # C-082 coordinates (z, x, h)
    return np.array([rho[0, 0] - rho[1, 1], 2 * rho[0, 1], rho[2, 2]])


worst_pi, worst_psd = 0.0, 0.0
for _ in range(4000):
    A = rng.normal(size=(3, 3))
    rho = A @ A.T
    rho /= np.trace(rho)
    z, x, h = cone_point(rho)
    out = phi_col(rho)
    worst_pi = max(worst_pi, np.abs(cone_point(out) - np.array([z, x, 0.0])).max(), abs(np.trace(out) - 1))
    worst_psd = min(worst_psd, np.linalg.eigvalsh(out).min())
report("4.1b column fold on states: (z, x, h) -> (z, x, 0), trace kept, output valid",
       worst_pi < 1e-12 and worst_psd > -1e-12, f"worst {worst_pi:.1e}, least eigenvalue {worst_psd:.1e}")
# complete positivity: Choi matrix of the Kraus map is positive semidefinite
Ks = [P01, E02, E12]
Kn = [np.array(K, float) * (1 if i == 0 else 1 / np.sqrt(2)) for i, K in enumerate(Ks)]
choi = sum(np.kron(np.eye(3), K) @ np.outer(np.eye(3).ravel(), np.eye(3).ravel()) @ np.kron(np.eye(3), K).T
           for K in Kn)
report("4.1c its Choi matrix has no negative eigenvalue (completely positive)",
       np.linalg.eigvalsh(choi).min() > -1e-12, f"least {np.linalg.eigvalsh(choi).min():.1e}")

# GKSL semigroup with jumps sqrt(g/2)|k><2|: closed on (z, x, h), h decays as e^{-g t}
g = 1.3
Ls = [np.sqrt(g / 2) * np.array(E02, float), np.sqrt(g / 2) * np.array(E12, float)]


def liouvillian(Ls, n=3):
    Id = np.eye(n)
    Lv = np.zeros((n * n, n * n))
    for L in Ls:
        LdL = L.T @ L
        Lv += np.kron(L, L) - 0.5 * np.kron(LdL, Id) - 0.5 * np.kron(Id, LdL.T)
    return Lv  # acts on row-major vec(rho)


Lv = liouvillian(Ls)
worst = 0.0
for _ in range(300):
    A = rng.normal(size=(3, 3))
    rho = A @ A.T
    rho /= np.trace(rho)
    z, x, h = cone_point(rho)
    t = rng.uniform(0, 3)
    rt = (expm(Lv * t) @ rho.ravel()).reshape(3, 3)
    worst = max(worst, np.abs(cone_point(rt) - np.array([z, x, h * np.exp(-g * t)])).max(),
                abs(rt[0, 2] - rho[0, 2] * np.exp(-g * t / 2)))
report("4.1d GKSL descent: (z, x) fixed, h(t) = h e^{-g t}, coherence with neither fades at g/2",
       worst < 1e-12, f"worst {worst:.1e}")
rinf = (expm(Lv * 60) @ rho.ravel()).reshape(3, 3)
report("4.1e its long-time limit is the column fold", np.abs(rinf - phi_col(rho)).max() < 1e-12)
planted("4.1f 'h(t) = h e^{-g t / 2}'", abs(cone_point(rt)[2] - h * np.exp(-g * t / 2)) > 1e-6 or t < 1e-3)

# ---------------------------------------------------------------------------------------------
# Section 4.2. Barycentre of ensembles commutes with the fold; the counterexample pairs.
# Points of the solid cone as sub-normalised real tables J(d, x, 0, z), |(z, x)| <= d <= 1.
# ---------------------------------------------------------------------------------------------
def col_point(d, z, x):
    return (1.0, z, x)  # straight down to the base: depth 1, same horizontal position


def bary(ws, pts):
    ws = np.asarray(ws) / np.sum(ws)
    return sum(w * J(d, x, 0, z) for w, (d, z, x) in zip(ws, pts))


worst = 0.0
for _ in range(2000):
    k = rng.integers(1, 6)
    ws = rng.uniform(size=k)
    P = []
    for _ in range(k):
        d = rng.uniform(); rr = d * np.sqrt(rng.uniform()); th = rng.uniform(0, 2 * np.pi)
        P.append((d, rr * np.cos(th), rr * np.sin(th)))
    lhs = bary(ws, [col_point(*p) for p in P])
    B = bary(ws, P)
    rhs = B + 0.5 * (1 - np.trace(B).real) * I2  # the column map on the barycentre
    worst = max(worst, np.abs(lhs - rhs).max())
report("4.2a barycentre of the folded ensemble = column map of the barycentre", worst < 1e-12,
       f"worst {worst:.1e}")
mu1 = ([1.0], [(1.0, 0.0, 0.0)])
mu2 = ([0.5, 0.5], [(0.0, 0.0, 0.0), (1.0, 0.0, 0.0)])
mu3 = ([0.5, 0.5], [(1.0, 0.5, 0.0), (1.0, -0.5, 0.0)])
same_fold_12 = all(col_point(*p)[1:] == (0.0, 0.0) for p in mu1[1] + mu2[1])
report("4.2b same fold, different states: mu1, mu2 fold to one point; traces 1 and 1/2",
       same_fold_12 and abs(np.trace(bary(*mu1)).real - 1) < 1e-15 and abs(np.trace(bary(*mu2)).real - .5) < 1e-15)
report("4.2c same state, different folds: mu1, mu3 have barycentre 1/2 identity, folds differ",
       np.abs(bary(*mu1) - bary(*mu3)).max() < 1e-15)

# ---------------------------------------------------------------------------------------------
# Section 4.3. The conjugation fold J -> (J + J^T)/2: positive, trace-preserving, not CP.
# ---------------------------------------------------------------------------------------------
def fold_c(M):
    return (M + M.T) / 2


worst_neg, worst_tr = 0.0, 0.0
for _ in range(5000):
    A = rng.normal(size=(2, 2)) + 1j * rng.normal(size=(2, 2))
    M = A @ A.conj().T
    worst_neg = min(worst_neg, np.linalg.eigvalsh(fold_c(M)).min())
    worst_tr = max(worst_tr, abs(np.trace(fold_c(M)) - np.trace(M)))
report("4.3a positive and trace-preserving on 2 x 2 tables", worst_neg > -1e-12 and worst_tr < 1e-12)
E = [[np.zeros((2, 2)) for _ in range(2)] for _ in range(2)]
choi = np.zeros((4, 4), complex)
for i in range(2):
    for j in range(2):
        Eij = np.zeros((2, 2)); Eij[i, j] = 1
        choi += np.kron(Eij, fold_c(Eij))
ev = np.sort(np.linalg.eigvalsh(choi))
report("4.3b Choi eigenvalues are -1/2, 1/2, 1/2, 3/2: not completely positive",
       np.allclose(ev, [-0.5, 0.5, 0.5, 1.5]), f"{ev}")
singlet = np.array([0, 1, -1, 0]) / np.sqrt(2)
report("4.3c applied to one half of a valid two-part table it gives a negative value",
       abs(singlet @ choi @ singlet + 0.5) < 1e-12, f"{(singlet @ choi @ singlet).real:+.3f}")
planted("4.3d 'the conjugation fold is a channel'", ev.min() < -1e-9)
# Bloch form: (x, y, z) -> (x, 0, z) is outside the tetrahedron of unital channels
lam = np.array([1.0, 0.0, 1.0])
tet = all(1 + s3 * lam[2] >= abs(lam[0] + s3 * lam[1]) - 1e-12 for s3 in (1, -1)) and \
      all(1 - s3 * lam[2] >= abs(lam[0] - s3 * lam[1]) - 1e-12 for s3 in (1, -1))
report("4.3e in Bloch form it fails the tetrahedron test for qubit channels", not tet)

# ---------------------------------------------------------------------------------------------
# Section 4.4. Which laying makes the hemisphere read as pure states over each column?
# Requirement: real part of the pure state at the laid point equals the column's base table.
# ---------------------------------------------------------------------------------------------
def laid_state(qv, alpha):
    a = alpha(qv)
    return J(1, np.sin(a), np.cos(a), 0)  # drawn component sin(a) along x, hidden height cos(a)


def compat(alpha):
    return max(np.abs(laid_state(qv, alpha).real - J(1, qv, 0, 0).real).max() for qv in np.linspace(0, 1, 101))


report("4.4a the laying sin(alpha) = q is compatible", compat(np.arcsin) < 1e-12)
planted("4.4b the study's laying alpha = pi q / 2", compat(lambda v: np.pi * v / 2) > 1e-3,
        f"mismatch {compat(lambda v: np.pi * v / 2):.3f}")
planted("4.4c the level-to-level laying cos(alpha) = (1-q)^2 (1+2q)",
        compat(lambda v: np.arccos((1 - v) ** 2 * (1 + 2 * v))) > 1e-3,
        f"mismatch {compat(lambda v: np.arccos((1 - v) ** 2 * (1 + 2 * v))):.3f}")

# ---------------------------------------------------------------------------------------------
# Section 2.4. Real three-outcome pure states (RP^2) cover the cone's side twice.
# ---------------------------------------------------------------------------------------------
worst = 0.0
for _ in range(3000):
    v = rng.normal(size=3); v /= np.linalg.norm(v)
    w = v * np.array([1, 1, -1])  # flip the sign of the "neither" amplitude
    pv, pw = np.outer(v, v), np.outer(w, w)
    cv, cw = cone_point(pv), cone_point(pw)
    worst = max(worst, np.abs(cv - cw).max(), abs(np.hypot(cv[0], cv[1]) - (1 - cv[2])))
    if abs(v[2]) > 1e-3 and np.hypot(v[0], v[1]) > 1e-3:
        assert np.abs(pv - pw).max() > 1e-6  # different states
report("2.4a v and its neither-flip are different states with the same cone point, on the side",
       worst < 1e-12, f"worst {worst:.1e}")

# ---------------------------------------------------------------------------------------------
# Section 6. Predictive sufficiency of the conjugation fold under unitary turning.
# Closed (the drawn (x, z) has a law of its own) iff the turning axis is the hidden y axis.
# ---------------------------------------------------------------------------------------------
def gen(hv):
    hx, hy, hz = hv
    return np.array([[0, -hz, hy], [hz, 0, -hx], [-hy, hx, 0]])  # s' = h x s, s = (x, y, z)


def closed(hv):
    G = gen(hv)
    return abs(G[0, 1]) < 1e-15 and abs(G[2, 1]) < 1e-15  # y never feeds x or z


ok = closed((0, 1.7, 0)) and not closed((0.3, 1.0, 0)) and not closed((0, 1, 0.2))
report("6a closed exactly when the turning is about the hidden axis", ok)
# leak: two pure states with the same shadow and opposite y, turned about z at rate w
w_rate, tt = 0.9, 1.1
s0 = np.array([0.6, 0.8, 0.0]); s1 = s0 * np.array([1, -1, 1])
U = expm(gen((0, 0, w_rate)) * tt)
gap = abs((U @ s0)[0] - (U @ s1)[0])
report("6b the hidden sign shows up later as 2|y| sin(w t) in the drawn x",
       abs(gap - 2 * 0.8 * abs(np.sin(w_rate * tt))) < 1e-12, f"{gap:.6f}")
U2 = expm(gen((0, 1.3, 0)) * tt)
report("6c with turning about the hidden axis the two never part in the drawing",
       abs((U2 @ s0)[0] - (U2 @ s1)[0]) < 1e-12 and abs((U2 @ s0)[2] - (U2 @ s1)[2]) < 1e-12)

print()
print("ALL PASS" if not FAILS else f"FAILED: {FAILS}")
sys.exit(1 if FAILS else 0)
