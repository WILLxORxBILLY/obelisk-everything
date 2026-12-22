"""Checks for the bridge question: can the cone-to-hemisphere fold be read as a map on 2x2
positive matrices, and what would that take?

tracker #225 (continuation). Agent-written, 2026-11-14. Checked numbers show the arithmetic is
right; they do not show that any model here is the theory.

Same convention as the four stage modules: every claimed formula is an entry of the `Formulas`
object; a check computes the same thing by a route that does not use the claimed formula; a
planted error overwrites one entry and must make a named check fail.

Units: the cone has base radius 1 and height 1. A place in it is (q, theta, w): q the distance
from the centre line, w the height within the vertical column over (q, theta), whose length is
1 - q; w = 1 is the slanted side, w = 0 the base. Its depth below the top point is
D = 1 - (1 - q) w. "Last week's encoding" reads a place as the real 2x2 table with total D and
arrow q (cos theta, sin theta) in the (S1, S3) plane.
"""
from __future__ import annotations

import itertools
import math
import random
from fractions import Fraction as Fr

import numpy as np
from scipy.integrate import quad
from scipy.linalg import expm

import vb_stage3
from vb_common import SIG, gauss_legendre, h2, rank_exact, vn_entropy_bits
from vb_stage1 import pauli_J
from vb_stage4 import nullspace_exact

SUPPORTS_ONLY = True
GOLD = (math.sqrt(5) - 1) / 2


# --------------------------------------------------------------------------------------------
# independent ground truth (never uses the claimed formulas)
# --------------------------------------------------------------------------------------------
def stokes4(M):
    return np.array([np.trace(M @ SIG[k]).real for k in range(4)])


def bloch_map(Lam, t=(0.0, 0.0, 0.0)):
    """The linear map on 2x2 matrices that sends total S0 and arrow s to S0 and Lam s + S0 t."""
    Lam = np.asarray(Lam, dtype=float)
    t = np.asarray(t, dtype=float)

    def phi(A):
        a = np.array([np.trace(A @ SIG[k]) / 2 for k in range(4)])
        v = Lam @ a[1:] + t * a[0]
        return a[0] * SIG[0] + sum(v[i] * SIG[i + 1] for i in range(3))
    return phi


def two_copy_matrix(phi):
    """The map applied to each block of the block matrix sum_ij E_ij (x) E_ij, which has no
    negative value. If the result has one, the map is not completely positive."""
    C = np.zeros((4, 4), dtype=complex)
    for i in range(2):
        for j in range(2):
            E = np.zeros((2, 2), dtype=complex)
            E[i, j] = 1
            C += np.kron(E, phi(E))
    return C


def two_copy_eigs(phi):
    C = two_copy_matrix(phi)
    return np.linalg.eigvalsh((C + C.conj().T) / 2)


def two_copy_matrix_q(l1, l2, l3):
    """The same block matrix for the map that scales the arrow by (l1, l2, l3), in exact
    arithmetic. Index order 00, 01, 10, 11; the matrix is real and symmetric."""
    def phi(A):
        (p, x), (y, t) = A
        return (((p + t) / 2 + l3 * (p - t) / 2, l1 * (x + y) / 2 + l2 * (x - y) / 2),
                (l1 * (x + y) / 2 - l2 * (x - y) / 2, (p + t) / 2 - l3 * (p - t) / 2))
    C = [[Fr(0)] * 4 for _ in range(4)]
    for i in range(2):
        for j in range(2):
            B = phi([[Fr(int((a, b) == (i, j))) for b in range(2)] for a in range(2)])
            for a in range(2):
                for b in range(2):
                    C[2 * i + a][2 * j + b] = B[a][b]
    return C


def det_q(M):
    if len(M) == 1:
        return M[0][0]
    return sum(((-1) ** c * M[0][c] * det_q([row[:c] + row[c + 1:] for row in M[1:]]) for c in range(len(M))), Fr(0))


def no_negative_value_q(C):
    """Exact: a real symmetric matrix has no negative value iff every principal minor is >= 0."""
    n = len(C)
    assert all(C[a][b] == C[b][a] for a in range(n) for b in range(n))
    return all(det_q([[C[a][b] for b in idx] for a in idx]) >= 0
               for r in range(1, n + 1) for idx in itertools.combinations(range(n), r))


def partial_transpose(C):
    """Transpose the first half of a four-by-four table indexed (i, a), (j, b)."""
    return C.reshape(2, 2, 2, 2).transpose(2, 1, 0, 3).reshape(4, 4)


def rot3(axis, ang):
    a = np.asarray(axis, dtype=float)
    a = a / np.linalg.norm(a)
    K = np.array([[0, -a[2], a[1]], [a[2], 0, -a[0]], [-a[1], a[0], 0]])
    return np.eye(3) + math.sin(ang) * K + (1 - math.cos(ang)) * (K @ K)


def fib_sphere(n):
    i = np.arange(n) + 0.5
    z = 1 - 2 * i / n
    ph = i * math.pi * (3 - math.sqrt(5))
    r = np.sqrt(1 - z * z)
    return np.stack([r * np.cos(ph), r * np.sin(ph), z], axis=1)


def state(s):
    """The trace-one table with arrow s = (S1, S2, S3)."""
    return pauli_J(np.array([1.0, s[0], s[1], s[2]]))


def psd_q(S):
    """Exact: a rational table (S0, S1, S2, S3) has no negative value."""
    return S[0] >= 0 and S[1] ** 2 + S[2] ** 2 + S[3] ** 2 <= S[0] ** 2


def frv(rng, lo, hi, den=12):
    return Fr(rng.randint(lo * den, hi * den), den)


def lin_q(coeffs, vecs):
    return tuple(sum((c * v[k] for c, v in zip(coeffs, vecs)), Fr(0)) for k in range(4))


def shannon_bits(p):
    p = np.asarray(p, dtype=float).ravel()
    p = p[p > 0]
    return float(-(p * np.log2(p)).sum())


# --------------------------------------------------------------------------------------------
# the claimed formulas
# --------------------------------------------------------------------------------------------
def install(F):
    vb_stage3.install(F)                       # F.Phi: the stored work of the column law at rest

    # A. the constructions and their reference measures
    F.vol_el = lambda q: q * (1 - q)                                   # per dq dtheta dw
    F.lat_el = lambda q, half=math.pi / 4: q / math.sin(half)          # slanted side, per dq dtheta
    F.base_el = lambda q: q
    F.volumes = lambda: (math.pi / 3, 2 * math.pi / 3, math.pi)        # cone, half ball, cylinder
    F.col_head = lambda J: J - np.linalg.eigvalsh(J)[0] * np.eye(2)    # the column's end on the slanted side
    F.col_foot = lambda J: J + 0.5 * (1 - np.trace(J).real) * np.eye(2)  # its end on the base
    F.cdf_fold = lambda a: 3 * a ** 2 - 2 * a ** 3                     # level cone, columns onto the base
    F.cdf_norm = lambda a: a ** 2                                      # level cone, rays from the top point
    F.arch = lambda D, r: (D, math.sqrt(r * r - D * D))                # outside place -> (height, radius) in the half ball
    F.arch_radius_from_det = lambda det: 2 * math.sqrt(-det)

    # B. readings of a density as a table
    F.reading_positive = lambda Ks: all(psd_q(K) for K in Ks)
    F.factors = lambda fibres, Ks: all(Ks[x] == Ks[fib[0]] for fib in fibres for x in fib)
    F.rot_winding = lambda k, phi: k * phi
    F.mirror_is_transpose = lambda: True
    F.same_place_three_readings = lambda: (0.5, math.sin(math.pi / 4), math.sqrt(1 - 0.5 ** 2))

    def natural_average(Ks, cols):
        size = {x: len(c) for c in cols for x in c}
        out = []
        for x in range(len(Ks)):
            same = [y for y in range(len(Ks)) if size[y] == size[x]]
            out.append(np.mean([Ks[y] for y in same], axis=0))
        return out
    F.natural_average = natural_average
    F.twirl = lambda K: 0.5 * np.trace(K) * np.eye(2)
    # three ways of laying the hemisphere on the sphere of pure tables (angle al from the pole
    # goes to angle beta from the pole of the table sphere), and the arrow length each gives a
    # level hemisphere
    F.layings = lambda: {"half": lambda al: al,
                         "doubled": lambda al: 2 * al,
                         "equal-area": lambda al: math.acos(2 * math.cos(al) - 1)}
    F.level_hemisphere_arrow = lambda: {"half": 0.5, "doubled": 1.0 / 3.0, "equal-area": 0.0}
    # with a twist that varies from place to place, turning still acts by a turn, but the mirror
    # of the density is no map on tables at all
    F.twist_breaks_mirror = lambda twisted: bool(twisted)

    # C. coherence
    F.coh_linear_allowed = lambda c1, c2: c1 == (0, 0) and c2 == (0, 0)
    # if each sheet's amount leaks a share eps into the other's diagonal entry, an off-diagonal
    # part gamma (a + b) is allowed exactly for gamma^2 <= eps (1 - eps)
    F.leak_bound = lambda eps: eps * (1 - eps)
    F.ext_positive = lambda lam: lam[0] ** 2 + lam[1] ** 2 <= 1
    F.ext_conserves = lambda lam: lam == (0, 0)

    def gram(rL, rB):
        b = float(np.sum(np.sqrt(rL * rB)))
        return np.array([[rL.sum(), b], [b, rB.sum()]])
    F.gram = gram
    F.bc_direction = lambda: +1                                        # mixing does not lower the overlap
    F.holevo_cap = lambda p: h2(p)
    # the fold of tables: the folded table is the sum along the column; its arrow-to-total ratio
    # is at most the amount-weighted mean of the ratios along the column
    F.fold_tables = lambda tabs: sum(tabs)
    F.fold_ratio_bound = lambda tabs: (sum(np.linalg.norm(stokes4(T)[1:]) for T in tabs)
                                       / sum(stokes4(T)[0] for T in tabs))

    # D. the bit
    F.sheet_share = lambda half: 1 / (1 + math.sin(half))              # slanted side's share of a level closed surface
    F.level_bits = lambda half: h2(F.sheet_share(half))

    def cond_bits(rL, rB):
        s = rL + rB
        m = s.sum()
        return float(sum(s[i] * h2(rL[i] / s[i]) for i in range(len(s)) if s[i] > 0) / m)
    F.cond_bits = cond_bits
    F.col_bits_level = lambda N: math.log2(N)
    F.col_rel_bits = lambda P: -F.Phi(P) / math.log(2)
    F.mid_bits = lambda P: h2(1 / (1 + math.exp(-P / 2)))

    # E. folds on the table side
    F.two_copy_min = lambda rank, tnorm=0.0: {3: 0.0, 2: -0.5, 1: 0.0, 0: (1 - tnorm) / 2}[rank]
    F.idem_ok = lambda Pi, t: ((np.allclose(Pi, Pi.T, atol=1e-9) and np.allclose(t, 0, atol=1e-12))
                               or (np.allclose(Pi, 0, atol=1e-12) and np.linalg.norm(t) <= 1 + 1e-12))
    F.cp_diag = lambda l1, l2, l3, tol=0.0: (1 + l3 + tol >= abs(l1 + l2)) and (1 - l3 + tol >= abs(l1 - l2))
    F.blur_ok = lambda l1, l3, tol=0.0: abs(l1) + abs(l3) <= 1 + tol
    F.mirror_fold = lambda J: (J + J.T) / 2
    # a map that loses an arrow direction: its two-copy table and that table's partial transpose
    # have the same least value, so if it passes the two-copy test it is measure-and-prepare
    F.pt_least_when_direction_lost = lambda C: float(np.linalg.eigvalsh((C + C.conj().T) / 2)[0])
    # the map (1/2, 0, 1/2) as a reading followed by a fresh table: (what is read, what is written)
    F.mp_pieces = lambda: [(0.25 * (SIG[0] + sg * SIG[k]), 0.5 * (SIG[0] + sg * SIG[k])) for k in (1, 3) for sg in (1, -1)]
    F.K_mid = lambda r, th: state((r * math.cos(th), 0.0, r * math.sin(th)))
    F.fixed_circle = lambda signs: list(signs).count(-1) == 1

    # F. last week's encoding (a place is a table)
    F.fold_base = lambda m, J: J + 0.5 * (m - np.trace(J).real) * np.eye(2)
    F.side_gap = lambda pts, wts: float(np.dot(wts, [p[1] for p in pts])
                                        - np.linalg.norm(sum(w * p[1] * np.array([math.cos(p[2]), math.sin(p[2])])
                                                             for w, p in zip(wts, pts))))
    F.hemi_least = lambda al: 0.5 * (1 - math.cos(al) - math.sin(al))
    F.hemi_least_min = lambda: (0.5 * (1 - math.sqrt(2)), math.pi / 4)

    # G. dynamics
    def reading_closes(L, W):
        WL = [[sum((W[i][k] * L[k][j] for k in range(len(L))), Fr(0)) for j in range(len(L))] for i in range(len(W))]
        return rank_exact(list(W) + WL) == rank_exact(W)
    F.reading_closes = reading_closes
    F.shear_td = lambda t: 1 - math.exp(-t)
    F.prism_example = lambda: (False, True)          # (the fold closes, the reading of the fold closes)
    F.hemi_reading = lambda al, th: np.array([math.sqrt(3) / 2 * math.sin(al) * math.cos(th),
                                              math.sqrt(3) / 2 * math.sin(al) * math.sin(th),
                                              (3 * math.cos(al) ** 2 - 1) / 2])
    F.hemi_rates = lambda: (2.0, 2.0, 6.0)
    F.hemi_cp_u = lambda: GOLD
    F.reflect_min = lambda c: -(1 - c) / 2
    F.mirror_closed = lambda axis, ang: (abs(abs(axis[1]) - 1) < 1e-12
                                         or (abs(axis[1]) < 1e-12 and abs(math.cos(ang) + 1) < 1e-12)
                                         or abs(math.cos(ang) - 1) < 1e-12)


# --------------------------------------------------------------------------------------------
# A. the constructions
# --------------------------------------------------------------------------------------------
def br01(F, rec):
    """Reference measures, from the embedding in space (not from the claimed elements)."""
    rng = np.random.default_rng(101)
    worst = 0.0
    for _ in range(40):
        q, th, w = rng.uniform(0.05, 0.95), rng.uniform(0, 2 * math.pi), rng.uniform(0.05, 0.95)
        Xq = np.array([math.cos(th), math.sin(th), -w])
        Xt = np.array([-q * math.sin(th), q * math.cos(th), 0.0])
        Xw = np.array([0.0, 0.0, 1 - q])
        worst = max(worst, abs(abs(np.linalg.det(np.stack([Xq, Xt, Xw]))) - F.vol_el(q)))
        for half in (math.pi / 6, math.pi / 4, math.pi / 3):
            Sq = np.array([math.cos(th), math.sin(th), -1 / math.tan(half)])
            worst = max(worst, abs(np.linalg.norm(np.cross(Sq, Xt)) - F.lat_el(q, half)))
        Bq = np.array([math.cos(th), math.sin(th), 0.0])
        worst = max(worst, abs(np.linalg.norm(np.cross(Bq, Xt)) - F.base_el(q)))
    cone = 2 * math.pi * quad(lambda z: 0.5 * (1 - z) ** 2, 0, 1)[0]            # discs of radius 1 - z
    ball = 2 * math.pi * quad(lambda z: 0.5 * (1 - z * z), 0, 1)[0]
    cyl = math.pi
    worst = max(worst, float(np.max(np.abs(np.array([cone, ball, cyl]) - np.array(F.volumes())))))
    rec.close("BR-01", worst, 0.0, 1e-9, "volume and area elements; cone : half ball : cylinder = 1 : 2 : 3;")


def br02(F, rec):
    """In last week's encoding a vertical column is 'add a multiple of the even table': its end
    on the slanted side is J minus its least value, its end on the base is J topped up to total 1."""
    rng = np.random.default_rng(102)
    worst = 0.0
    for _ in range(60):
        q, th, w = rng.uniform(0, 1), rng.uniform(0, 2 * math.pi), rng.uniform(0, 1)
        D = 1 - (1 - q) * w
        arrow = (q * math.cos(th), 0.0, q * math.sin(th))
        J = pauli_J(np.array([D, *arrow]))
        head = pauli_J(np.array([q, *arrow]))                  # the place on the slanted side over (q, theta)
        foot = pauli_J(np.array([1.0, *arrow]))                # the place on the base
        worst = max(worst, np.max(np.abs(F.col_head(J) - head)), np.max(np.abs(F.col_foot(J) - foot)))
    rec.close("BR-02", worst, 0.0, 1e-12, "a column's two ends, as tables;")


def br03(F, rec):
    """The fold (columns) and normalising (rays from the top point) are different maps of the
    solid cone onto its base: a level cone goes to different densities."""
    worst = 0.0
    for a in (0.2, 0.5, 0.8):
        fold = 3 / math.pi * 2 * math.pi * quad(lambda D: 0.5 * min(a, D) ** 2, 0, 1, points=[a])[0]
        norm = 3 / math.pi * 2 * math.pi * quad(lambda D: 0.5 * (a * D) ** 2, 0, 1)[0]
        worst = max(worst, abs(fold - F.cdf_fold(a)), abs(norm - F.cdf_norm(a)))
    differ = abs(F.cdf_fold(0.5) - F.cdf_norm(0.5))
    rec.check("BR-03", worst < 1e-10 and differ > 0.2,
              f"share of a level cone within half the radius: {F.cdf_fold(0.5):.3f} by columns, {F.cdf_norm(0.5):.3f} by rays; max|diff|={worst:.1e}")


def br04(F, rec):
    """Archimedes: the outside of the cone inside the cylinder goes onto the half ball, one to
    one, keeping volume; the radius in the ball is 2 sqrt(-det) of the place's table."""
    rng = np.random.default_rng(104)
    worst, inside = 0.0, True
    for _ in range(60):
        D = rng.uniform(0.02, 0.9)
        r = rng.uniform(D + 0.02, 1.0)
        th = rng.uniform(0, 2 * math.pi)

        def G(p):
            x, y, z = p
            rr = math.hypot(x, y)
            zz, rho = F.arch(z, rr)
            return np.array([x * rho / rr, y * rho / rr, zz])
        p0 = np.array([r * math.cos(th), r * math.sin(th), D])
        h = 1e-6
        Jac = np.stack([(G(p0 + h * e) - G(p0 - h * e)) / (2 * h) for e in np.eye(3)], axis=1)
        worst = max(worst, abs(np.linalg.det(Jac) - 1))
        z, rho = F.arch(D, r)
        inside = inside and (z * z + rho * rho <= 1 + 1e-12) and abs(z * z + rho * rho - r * r) < 1e-12
        det = np.linalg.det(pauli_J(np.array([D, r * math.cos(th), 0.0, r * math.sin(th)]))).real
        worst = max(worst, abs(F.arch_radius_from_det(det) - rho))
    ext = 2 * math.pi * quad(lambda D: 0.5 * (1 - D * D), 0, 1)[0]              # rings D < r <= 1
    rec.check("BR-04", worst < 1e-6 and inside and abs(ext - F.volumes()[1]) < 1e-12,
              f"volume ratio 1 everywhere, image inside the half ball, volumes equal; max|diff|={worst:.1e}")


# --------------------------------------------------------------------------------------------
# B. readings
# --------------------------------------------------------------------------------------------
def br10(F, rec):
    """A mixture-respecting reading with total = amount is a table at each place; it gives no
    negative value for every density exactly when every one of those tables has none."""
    rng = random.Random(110)
    ok, n_bad_good_mean = True, 0
    for trial in range(60):
        Ks = []
        for x in range(5):
            Ks.append((Fr(1), frv(rng, -1, 1, 4) / 3, frv(rng, -1, 1, 4) / 3, frv(rng, -1, 1, 4) / 3))
        if trial % 2:
            Ks[rng.randrange(5)] = (Fr(1), Fr(11, 10), Fr(0), Fr(0))           # one table just outside
        mean = lin_q([Fr(1, 5)] * 5, Ks)
        if psd_q(mean) and not all(psd_q(K) for K in Ks):
            n_bad_good_mean += 1
        violated = False
        dens = [[Fr(int(i == x)) for i in range(5)] for x in range(5)]
        dens += [[Fr(rng.randint(0, 6)) for _ in range(5)] for _ in range(40)]
        for rho in dens:
            if not psd_q(lin_q(rho, Ks)):
                violated = True
        ok = ok and (F.reading_positive(Ks) == (not violated))
    rec.check("BR-10", ok and n_bad_good_mean >= 5,
              f"positive exactly when each place's table is; {n_bad_good_mean} cases with a valid average and an invalid place")


def br11(F, rec):
    """The reading is a function of the folded density exactly when the table is the same along
    every column."""
    rng = random.Random(111)
    fibres = [[0, 1, 2], [3, 4], [5]]
    P = [[Fr(int(x in fib)) for x in range(6)] for fib in fibres]
    ker = nullspace_exact(P)
    ok, seen = True, set()
    for trial in range(80):
        base = [(Fr(1), frv(rng, -1, 1, 6) / 2, frv(rng, -1, 1, 6) / 2, frv(rng, -1, 1, 6) / 2) for _ in fibres]
        Ks = [base[i] for i, fib in enumerate(fibres) for _ in fib]
        kind = trial % 4
        if kind == 1:
            Ks[1] = (Fr(1), Ks[1][1] + Fr(1, 7), Ks[1][2], Ks[1][3])
        if kind == 2:
            Ks[2] = (Fr(1), Ks[2][1], Ks[2][2] - Fr(1, 5), Ks[2][3])          # only the third cell of the long column
        if kind == 3:
            Ks[4] = (Fr(1), Ks[4][1], Ks[4][2], Ks[4][3] + Fr(1, 9))
        kills = all(all(c == 0 for c in lin_q(k, Ks)) for k in ker)
        ok = ok and (F.factors(fibres, Ks) == kills)
        seen.add(kills)
    rec.check("BR-11", ok and seen == {True, False} and len(ker) == 3,
              "reading depends only on the fold exactly when the table is constant on columns (exact, 80 cases)")


def _cloud(rng, n=40):
    return [(rng.uniform(0, 1), rng.uniform(0, 2 * math.pi), rng.uniform(0, 1)) for _ in range(n)], rng.uniform(0.2, 1, n)


def _arrow_k(k, q, th, w):
    g = 0.8 * q * (1 - 0.3 * w)
    return np.array([g * math.cos(k * th), g * math.sin(k * th), 0.5 * q * (1 - 2 * w)])


def br12(F, rec):
    """Turning the density about the centre line turns the table's arrow by k times the angle,
    for every whole number k; a mirror through the centre line is the transpose."""
    rng = np.random.default_rng(112)
    worst, mirror_ok = 0.0, True
    for k in (1, 2, 3):
        pts, wts = _cloud(rng)
        s0 = sum(w_ * _arrow_k(k, *p) for w_, p in zip(wts, pts))
        for phi in (0.3, 1.1, 2.5):
            s1 = sum(w_ * _arrow_k(k, p[0], p[1] + phi, p[2]) for w_, p in zip(wts, pts))
            want = rot3((0, 0, 1), F.rot_winding(k, phi)) @ s0
            worst = max(worst, float(np.max(np.abs(s1 - want))))
        sm = sum(w_ * _arrow_k(k, p[0], -p[1], p[2]) for w_, p in zip(wts, pts))
        Jm, J0 = state(sm / wts.sum()), state(s0 / wts.sum())
        mirror_ok = mirror_ok and (np.allclose(Jm, J0.T, atol=1e-12) == F.mirror_is_transpose()) \
            and not np.allclose(Jm, J0, atol=1e-6)
    rec.check("BR-12", worst < 1e-12 and mirror_ok, f"winding k = 1, 2, 3 all consistent; mirror = transpose; max|diff|={worst:.1e}")


def br13(F, rec):
    """One folded place, three natural-looking readings, three different tables. The level-to-
    level laying is found here from its defining property (equal amounts of a level cone go to
    equal areas of the hemisphere), not from the formula of stage 3."""
    q = 0.5
    flat = q                                                    # arrow length = distance from the centre line
    hemi_even = math.sin(math.pi * q / 2)                       # by definition: distance goes evenly to angle from the pole
    inside = quad(lambda x: x * (1 - x), 0, q)[0] / quad(lambda x: x * (1 - x), 0, 1)[0]   # share of a level cone within q
    cos_level = 1 - inside                                      # share of the hemisphere's area within the angle = 1 - cos
    hemi_level = math.sqrt(1 - cos_level ** 2)
    agrees_with_stage3 = abs(cos_level - F.ea_cos(q)) < 1e-12
    got = np.array([flat, hemi_even, hemi_level])
    worst = float(np.max(np.abs(got - np.array(F.same_place_three_readings()))))
    rec.check("BR-13", worst < 1e-12 and agrees_with_stage3,
              f"arrow length read at half the radius: {flat:.3f}, {hemi_even:.3f}, {hemi_level:.3f}; max|diff|={worst:.1e}")


def br14(F, rec):
    """A reading that does not depend on how places are named, beyond the fold, has one table
    per kind of column; one that prefers no basis either has the even table."""
    rng = np.random.default_rng(114)
    ok = True
    for cols in ([[0, 1, 2], [3, 4, 5]], [[0, 1], [2, 3, 4]]):
        n = sum(len(c) for c in cols)
        Ks = [state(rng.uniform(-0.5, 0.5, 3)) for _ in range(n)]
        col_of = {x: i for i, c in enumerate(cols) for x in c}
        group = []
        for perm in itertools.permutations(range(n)):
            image = {}
            good = True
            for x in range(n):
                c, d = col_of[x], col_of[perm[x]]
                if image.setdefault(c, d) != d:
                    good = False
                    break
            if good and len(set(image.values())) == len(cols):
                group.append(perm)
        avg = [np.mean([Ks[g[x]] for g in group], axis=0) for x in range(n)]
        want = F.natural_average(Ks, cols)
        ok = ok and len(group) == (72 if len(cols[0]) == 3 else 12)
        ok = ok and all(np.allclose(a, b, atol=1e-12) for a, b in zip(avg, want))
        ok = ok and not np.allclose(Ks[0], avg[0], atol=1e-3)
    K = state(rng.uniform(-0.5, 0.5, 3))
    tw = sum(SIG[k] @ K @ SIG[k] for k in range(4)) / 4
    ok = ok and np.allclose(tw, F.twirl(K), atol=1e-12)
    rec.check("BR-14", ok, "average over every fold-keeping renaming: one table per kind of column; over the four basis flips: the even table")


def br15(F, rec):
    """Three natural-looking ways of laying the hemisphere on the sphere of pure tables read one
    level hemisphere as three different tables, and one point as three different tables."""
    x, wq = gauss_legendre(60, 0.0, math.pi / 2)
    got, at60 = {}, {}
    for name, beta in F.layings().items():
        arrow = np.zeros(3)
        for al, wt in zip(x, wq):                               # level: equal amounts on equal areas; the angle round the axis averages out
            arrow += wt * math.sin(al) * np.array([0.0, 0.0, math.cos(beta(al))])
        got[name] = float(np.linalg.norm(arrow))                # total amount is 1 in these units
        at60[name] = math.degrees(beta(math.pi / 3))
    want = F.level_hemisphere_arrow()
    worst = max(abs(got[k] - want[k]) for k in want)
    area_ok = all(abs((math.cos(F.layings()["equal-area"](a)) - math.cos(F.layings()["equal-area"](a + 1e-5))) / 1e-5
                      - 2 * math.sin(a)) < 1e-4 for a in (0.3, 0.8, 1.3))  # equal areas go to equal areas (twice over)
    rec.check("BR-15", worst < 1e-10 and area_ok and np.allclose([at60["half"], at60["doubled"], at60["equal-area"]], [60, 120, 90], atol=1e-9),
              f"level hemisphere read as arrow length {got['half']:.3f}, {got['doubled']:.3f}, {got['equal-area']:.3f}; the point 60 degrees from the pole goes to 60, 120, 90 degrees; max|diff|={worst:.1e}")


def br16(F, rec):
    """Turns alone leave a third function free, a twist added to k theta. With a twist that
    varies with q, turning the density still turns the arrow, but there are densities with one
    table whose mirror images have different tables: the mirror is then no map on tables."""
    places = [(0.15 + 0.08 * i, 0.9 * i + 0.4, 0.1 * i) for i in range(10)]

    def view(twist, mirror=False, turn=0.0):
        rows = []
        for q, th, _w in places:
            ang = (-th if mirror else th) + turn + twist(q)
            rows.append([1.0, 0.8 * q * math.cos(ang), 0.8 * q * math.sin(ang), 0.3 * q])
        return np.array(rows).T                                 # 4 x (number of places)

    ok, seen = True, {}
    for twisted, twist in ((False, lambda q: 0.0), (True, lambda q: 2.0 * q)):
        W = view(twist)
        null = np.linalg.svd(W)[2][4:].T                        # densities (signed) the reading cannot see
        miss = float(np.linalg.svd(view(twist, mirror=True) @ null, compute_uv=False)[0])
        turned = view(twist, turn=0.6)
        R = np.eye(4)
        R[1:, 1:] = rot3((0, 0, 1), 0.6)
        turn_ok = np.allclose(turned, R @ W, atol=1e-12)        # turning acts by a turn, twist or not
        seen[twisted] = miss
        ok = ok and turn_ok and (F.twist_breaks_mirror(twisted) == (miss > 1e-6))
    rec.check("BR-16", ok and seen[False] < 1e-12 and seen[True] > 0.05,
              f"mirror image's table determined by the table: yes without a twist (miss {seen[False]:.1e}), no with one (miss {seen[True]:.2f}); turning acts by a turn in both")


# --------------------------------------------------------------------------------------------
# C. coherence
# --------------------------------------------------------------------------------------------
def br20(F, rec):
    """A mixture-respecting rule that puts the two sheets' amounts (a, b) on the diagonal can
    carry no off-diagonal part at all."""
    rng = random.Random(120)
    ok, seen = True, set()
    for trial in range(60):
        c1 = (frv(rng, -1, 1, 4), frv(rng, -1, 1, 4)) if trial % 3 else (Fr(0), Fr(0))
        c2 = (frv(rng, -1, 1, 4), frv(rng, -1, 1, 4)) if trial % 5 else (Fr(0), Fr(0))
        negative = False
        for a in range(4):
            for b in range(4):
                re, im = a * c1[0] + b * c2[0], a * c1[1] + b * c2[1]
                if a * b - (re * re + im * im) < 0:
                    negative = True
        ok = ok and (F.coh_linear_allowed(c1, c2) == (not negative))
        seen.add(negative)
    # sharpness: with a leak eps on the diagonal, ((1-eps) a + eps b, eps a + (1-eps) b), an
    # off-diagonal part gamma (a + b) is valid for all amounts exactly when gamma^2 <= eps (1 - eps)
    leak_ok, leak_seen = True, set()
    for eps in (Fr(1, 10), Fr(1, 5), Fr(1, 2)):
        for g2 in (eps * (1 - eps), eps * (1 - eps) * Fr(49, 50), eps * (1 - eps) * Fr(51, 50), Fr(0)):
            negative = any(((1 - eps) * a + eps * b) * (eps * a + (1 - eps) * b) - g2 * (a + b) ** 2 < 0
                           for a in range(6) for b in range(6))
            leak_ok = leak_ok and ((g2 <= F.leak_bound(eps)) == (not negative))
            leak_seen.add(negative)
    rec.check("BR-20", ok and seen == {True, False} and leak_ok and leak_seen == {True, False},
              "off-diagonal part linear in the amounts: allowed only when it is zero (exact, 60 cases); with a leak eps on the diagonal, up to gamma^2 = eps (1 - eps)")


def br21(F, rec):
    """Extending the fold from amounts to sheet-indexed tables: tr(M Lam) with Lam = [[1, l*],[l, 1]]
    keeps 'no negative value' exactly for |l| <= 1 and keeps the total exactly for l = 0."""
    rng = random.Random(121)
    grid = [(Fr(a, 2), Fr(b, 2)) for a in range(-4, 5) for b in range(-4, 5)]
    ok, seen = True, set()
    for trial in range(60):
        lam = (frv(rng, -2, 2, 4), frv(rng, -2, 2, 4)) if trial % 6 else (Fr(0), Fr(0))
        negative, moved = False, False
        for z in grid + [(-lam[0], -lam[1])]:
            val = 1 + z[0] ** 2 + z[1] ** 2 + 2 * (z[0] * lam[0] + z[1] * lam[1])    # v = (1, z): v* Lam v
            negative = negative or val < 0
            moved = moved or val != 1 + z[0] ** 2 + z[1] ** 2
        ok = ok and (F.ext_positive(lam) == (not negative)) and (F.ext_conserves(lam) == (not moved))
        seen.add((negative, moved))
    rec.check("BR-21", ok and len(seen) == 3, "sheet-interference weight l: positive for |l| <= 1, total kept only for l = 0 (exact, 60 cases)")


def br22(F, rec):
    """The square-root reading: [[m_L, B],[B, m_B]] with B the overlap of the two sheets' folded
    densities. Valid, pure exactly when the sheets are proportional, not additive, and its
    off-diagonal part does not fall under mixing."""
    rng = np.random.default_rng(122)
    ok, strict = True, False
    for _ in range(100):
        rL, rB = rng.uniform(0, 1, 8), rng.uniform(0, 1, 8)
        G = F.gram(rL, rB)
        direct = sum(np.outer(v, v) for v in zip(np.sqrt(rL), np.sqrt(rB)))
        ok = ok and np.allclose(G, direct, atol=1e-12) and np.linalg.eigvalsh(G)[0] > -1e-12
        prop = F.gram(rL, 0.37 * rL)
        ok = ok and abs(np.linalg.det(prop)) < 1e-12 and np.linalg.det(G) > 1e-6
        ph = rng.uniform(0, 2 * math.pi, 8)
        ok = ok and abs(np.sum(np.sqrt(rL * rB) * np.exp(1j * ph))) <= G[0, 1] + 1e-12
        T = rng.uniform(0, 1, (8, 8))
        T = T / T.sum(axis=0)
        change = F.gram(T @ rL, T @ rB)[0, 1] - G[0, 1]
        ok = ok and F.bc_direction() * change >= -1e-12
        strict = strict or F.bc_direction() * change > 1e-6
    add = F.gram(np.array([1.0, 0]), np.array([0.0, 0])) + F.gram(np.array([0.0, 0]), np.array([1.0, 0]))
    whole = F.gram(np.array([1.0, 0]), np.array([1.0, 0]))
    rec.check("BR-22", ok and strict and abs(whole[0, 1] - 1) < 1e-12 and abs(add[0, 1]) < 1e-12,
              "overlap reading: valid, pure iff proportional, bounded by the plain overlap for any phases, rises under mixing, not additive (1 against 0)")


def br23(F, rec):
    """If each sheet carried a table of its own, the folded table keeps at most h2(p) <= 1 bit
    about the sheet (Holevo), all of it exactly when the two tables are opposite pure ones."""
    rng = np.random.default_rng(123)
    ok = True
    for p in (0.5, 0.3, 0.1):
        cap = F.holevo_cap(p)
        for _ in range(300):
            a, b = rng.normal(size=3), rng.normal(size=3)
            a, b = a / np.linalg.norm(a) * rng.uniform(0, 1), b / np.linalg.norm(b) * rng.uniform(0, 1)
            A, B = state(a), state(b)
            chi = vn_entropy_bits(p * A + (1 - p) * B) - p * vn_entropy_bits(A) - (1 - p) * vn_entropy_bits(B)
            ok = ok and chi <= cap + 1e-9
        n = rng.normal(size=3)
        n = n / np.linalg.norm(n)
        A, B = state(n), state(-n)
        chi = vn_entropy_bits(p * A + (1 - p) * B) - p * vn_entropy_bits(A) - (1 - p) * vn_entropy_bits(B)
        ok = ok and abs(chi - cap) < 1e-9
        same = vn_entropy_bits(p * A + (1 - p) * A) - vn_entropy_bits(A)
        ok = ok and abs(same) < 1e-9
    rec.check("BR-23", ok, "kept share of the sheet bit: at most h2(p), all of it for opposite pure tables, none for equal ones")


def br24(F, rec):
    """If what is spread is already a table at every place, the fold of tables is the sum along
    each column: four amounts folded alike. It keeps 'no negative value', and the folded arrow is
    never longer, against its total, than the amount-weighted mean along the column."""
    rng = np.random.default_rng(124)
    ok, strict, worst = True, False, 0.0
    for _ in range(200):
        tabs = []
        for _i in range(rng.integers(2, 6)):
            s = rng.normal(size=3)
            s = s / np.linalg.norm(s) * rng.uniform(0, 1)
            tabs.append(rng.uniform(0.1, 1) * state(s))
        folded = F.fold_tables(tabs)
        four = sum(stokes4(T) for T in tabs)                    # the four amounts, each folded as an amount
        worst = max(worst, float(np.max(np.abs(stokes4(folded) - four))))
        ratio = np.linalg.norm(four[1:]) / four[0]
        ok = ok and np.linalg.eigvalsh(folded)[0] > -1e-12 and ratio <= F.fold_ratio_bound(tabs) + 1e-12
        strict = strict or ratio < F.fold_ratio_bound(tabs) - 1e-3
    n = np.array([0.6, 0.0, 0.8])
    aligned = [0.3 * state(0.5 * n), 0.7 * state(0.9 * n)]
    al = stokes4(F.fold_tables(aligned))
    ok = ok and abs(np.linalg.norm(al[1:]) / al[0] - F.fold_ratio_bound(aligned)) < 1e-12
    opposite = [0.5 * state(0.8 * n), 0.5 * state(-0.8 * n)]     # same line, opposite ways: strictly below the mean
    op = stokes4(F.fold_tables(opposite))
    ok = ok and np.linalg.norm(op[1:]) / op[0] < F.fold_ratio_bound(opposite) - 0.5
    rec.check("BR-24", ok and strict and worst < 1e-12,
              f"fold of tables = sum along the column; valid; arrow-to-total ratio never above the weighted mean, equal for arrows pointing the same way; max|diff|={worst:.1e}")


# --------------------------------------------------------------------------------------------
# D. the bit
# --------------------------------------------------------------------------------------------
def br30(F, rec):
    """A level closed cone surface: the slanted side holds 1/(1 + sin(half angle)) of what folds
    onto each point, so the fold loses h2 of that, which is below one bit."""
    out = []
    worst = 0.0
    for half in (math.pi / 6, math.pi / 4, math.pi / 3):
        x, wq = gauss_legendre(24)
        lat = 0.0
        for q, wt in zip(x, wq):
            Sq = np.array([1.0, 0.0, -1 / math.tan(half)])
            St = np.array([0.0, q, 0.0])
            lat += wt * np.linalg.norm(np.cross(Sq, St)) * 2 * math.pi
        base = math.pi
        share = lat / (lat + base)
        worst = max(worst, abs(share - F.sheet_share(half)), abs(h2(share) - F.level_bits(half)))
        out.append(h2(share))
    rec.check("BR-30", worst < 1e-12 and abs(out[1] - 0.9787) < 5e-5 and out[1] < 1,
              f"level closed surface loses {out[0]:.4f}, {out[1]:.4f}, {out[2]:.4f} bits at half angles 30, 45, 60 degrees; max|diff|={worst:.1e}")


def br31(F, rec):
    """Two-sheet fold: the loss is the average of h2(share of one sheet), at most one bit,
    exactly one when the sheets are loaded alike at every folded point."""
    rng = np.random.default_rng(131)
    worst, ok = 0.0, True
    for _ in range(100):
        rL, rB = rng.uniform(0, 1, 12), rng.uniform(0, 1, 12)
        joint = np.concatenate([rL, rB]) / (rL.sum() + rB.sum())
        folded = (rL + rB) / (rL.sum() + rB.sum())
        direct = shannon_bits(joint) - shannon_bits(folded)                    # H(place) - H(folded place)
        worst = max(worst, abs(direct - F.cond_bits(rL, rB)))
        ok = ok and direct < 1 - 1e-6
    even = rng.uniform(0, 1, 12)
    ok = ok and abs(F.cond_bits(even, even) - 1) < 1e-12 and abs(F.cond_bits(even, 0 * even)) < 1e-12
    unevenly_half = F.cond_bits(np.array([1.0, 0.0]), np.array([0.0, 1.0]))    # half the amount on each sheet, never at one point
    rec.check("BR-31", worst < 1e-12 and ok and abs(unevenly_half) < 1e-12,
              f"loss = average of h2(share); one bit only for equal loading at every point; max|diff|={worst:.1e}")


def br32(F, rec):
    """The solid cone: no bit. A level column cut into N cells loses log2 N; against a level
    column the loss is minus the stored work of stage 3; the 'upper or lower half' bit of the
    column law at rest is h2(1/(1 + exp(-P/2)))."""
    worst = 0.0
    for N in (2, 16, 1024):
        worst = max(worst, abs(shannon_bits(np.full(N, 1.0 / N)) - F.col_bits_level(N)))
    for P in (0.5, 2.0, 6.0):
        Z = quad(lambda w: math.exp(P * w), 0, 1)[0]
        kl = quad(lambda w: math.exp(P * w) / Z * (P * w - math.log(Z)), 0, 1)[0] / math.log(2)
        worst = max(worst, abs(-kl - F.col_rel_bits(P)))
        upper = quad(lambda w: math.exp(P * w) / Z, 0.5, 1)[0]
        worst = max(worst, abs(h2(upper) - F.mid_bits(P)))
        N = 4096
        cells = np.exp(P * (np.arange(N) + 0.5) / N)
        cells = cells / cells.sum()
        worst = max(worst, abs(shannon_bits(cells) - (math.log2(N) + F.col_rel_bits(P))) / 100)   # agreement to 1e-4 bit
    pins = [F.mid_bits(0.0), F.mid_bits(2.0), F.mid_bits(6.0)]
    rec.check("BR-32", worst < 1e-6 and np.allclose(pins, [1.0, 0.8399, 0.2754], atol=5e-5),
              f"column cut into N cells: log2 N; upper-or-lower bit at push 0, 2, 6: {pins[0]:.4f}, {pins[1]:.4f}, {pins[2]:.4f}")


# --------------------------------------------------------------------------------------------
# E. folds on the table side
# --------------------------------------------------------------------------------------------
def br40(F, rec):
    """The four kinds of fold a 2x2 state space has (keep everything, keep a disc, keep an axis,
    keep one state): only the disc kind fails the two-copy test, with least value -1/2."""
    rng = np.random.default_rng(140)
    worst = 0.0
    for _ in range(20):
        Q, _r = np.linalg.qr(rng.normal(size=(3, 3)))
        for rank in (3, 2, 1):
            Pi = Q @ np.diag([1.0] * rank + [0.0] * (3 - rank)) @ Q.T
            worst = max(worst, abs(two_copy_eigs(bloch_map(Pi))[0] - F.two_copy_min(rank)))
        t = rng.normal(size=3)
        t = t / np.linalg.norm(t) * rng.uniform(0, 1)
        worst = max(worst, abs(two_copy_eigs(bloch_map(np.zeros((3, 3)), t))[0] - F.two_copy_min(0, np.linalg.norm(t))))
    T = two_copy_eigs(lambda A: (A + A.T) / 2)[0]                              # 'average with the transpose', written directly
    rec.check("BR-40", worst < 1e-12 and abs(T + 0.5) < 1e-12,
              f"least two-copy value: 0, -1/2, 0, >= 0 for the four kinds; transpose-average {T:.3f}; max|diff|={worst:.1e}")


def br41(F, rec):
    """A fold of the state space (applied twice = applied once, keeps totals, keeps 'no negative
    value') is a perpendicular projection through the centre, or a collapse to one state."""
    rng = np.random.default_rng(141)
    sph = fib_sphere(6000)
    ok, kinds = True, set()
    for trial in range(120):
        rank = 1 + trial % 2
        kind = trial % 6
        if kind in (0, 1):                                     # perpendicular, no shift
            Q, _r = np.linalg.qr(rng.normal(size=(3, 3)))
            t = np.zeros(3)
        else:                                                  # slanted, or shifted, or both
            Q = np.linalg.qr(rng.normal(size=(3, 3)))[0]
            if kind in (2, 3):
                Q = Q @ (np.eye(3) + 0.35 * np.outer(np.eye(3)[0], np.eye(3)[2]))    # tilt the kept part toward the lost one
            t = np.zeros(3)
        Pi = Q @ np.diag([1.0] * rank + [0.0] * (3 - rank)) @ np.linalg.inv(Q)
        if kind in (4, 5):
            null = np.linalg.svd(Pi)[2][-1]
            t = 0.2 * (null - Pi @ null) / max(np.linalg.norm(null - Pi @ null), 1e-12)
        assert np.allclose(Pi @ Pi, Pi, atol=1e-9) and np.allclose(Pi @ t, 0, atol=1e-9)
        reach = float(np.max(np.linalg.norm(sph @ Pi.T + t, axis=1)))
        ok = ok and (F.idem_ok(Pi, t) == (reach <= 1 + 1e-9))
        kinds.add((kind // 2, reach <= 1 + 1e-9))
    for tn in (0.4, 1.0, 1.3):
        t = np.array([0.0, tn, 0.0])
        ok = ok and (F.idem_ok(np.zeros((3, 3)), t) == (tn <= 1))
    rec.check("BR-41", ok and kinds == {(0, True), (1, False), (2, False)},
              "of 120 folds tried, exactly the perpendicular unshifted ones stay inside the ball")


def br42(F, rec):
    """The two-copy test for a map that scales the three arrow directions by l1, l2, l3, in exact
    arithmetic: a grid in steps of 1/10, and points on and just beyond each face of the allowed
    region."""
    vals = [Fr(k, 10) for k in range(-10, 11)]
    ok, n_true, n_cases = True, 0, 0
    for l1 in vals:
        for l2 in vals:
            for l3 in vals:
                truth = no_negative_value_q(two_copy_matrix_q(l1, l2, l3))
                ok = ok and (F.cp_diag(l1, l2, l3, Fr(0)) == truth)
                n_true += truth
                n_cases += 1
                if l2 == 0:
                    ok = ok and (F.blur_ok(l1, l3, Fr(0)) == truth)
    rng = random.Random(142)
    step = Fr(1, 1000)
    n_probe = 0
    for _ in range(150):
        l1, l2 = Fr(rng.randint(-60, 60), 60), Fr(rng.randint(-60, 60), 60)
        lo, hi = abs(l1 + l2) - 1, 1 - abs(l1 - l2)                 # the two faces in l3
        if lo > hi:
            continue
        for l3, want in ((lo, True), (lo - step, False), (hi, True), (hi + step, False)):
            truth = no_negative_value_q(two_copy_matrix_q(l1, l2, l3))
            ok = ok and truth == want and (F.cp_diag(l1, l2, l3, Fr(0)) == truth)
            n_probe += 1
        edge = 1 - abs(l1)                                           # the blur bound with l2 = 0
        for l3, want in ((edge, True), (edge + step, False), (-edge, True), (-edge - step, False)):
            truth = no_negative_value_q(two_copy_matrix_q(l1, Fr(0), l3))
            ok = ok and truth == want and (F.blur_ok(l1, l3, Fr(0)) == truth)
            n_probe += 1
    pauli = [math.sqrt(0.5) * SIG[0], 0.5 * SIG[1], 0.5 * SIG[3]]              # the best the two-copy test allows
    best = lambda A: sum(K @ A @ K.conj().T for K in pauli)
    Lam = np.array([[np.trace(SIG[i + 1] @ best(SIG[j + 1])).real / 2 for j in range(3)] for i in range(3)])
    rec.check("BR-42", ok and np.allclose(Lam, np.diag([0.5, 0.0, 0.5]), atol=1e-12),
              f"{n_cases} grid cases ({n_true} pass the two-copy test) and {n_probe} points on and just beyond the faces, all exact; dropping one direction caps the other two at |l1| + |l3| <= 1, reached by (1/2, 0, 1/2)")


def br43(F, rec):
    """The same bounds are necessary with a shift, and for every map built from Kraus pieces."""
    rng = np.random.default_rng(143)
    ok, n_cp = True, 0
    for _ in range(4000):
        lam = rng.uniform(-1, 1, 3)
        t = rng.uniform(-0.6, 0.6, 3)
        if two_copy_eigs(bloch_map(np.diag(lam), t))[0] >= 1e-9:
            n_cp += 1
            ok = ok and F.cp_diag(lam[0], lam[1], lam[2], 1e-9)
    n_kraus = 0
    for _ in range(600):
        A = [rng.normal(size=(2, 2)) + 1j * rng.normal(size=(2, 2)) for _ in range(rng.integers(1, 4))]
        S = sum(a.conj().T @ a for a in A)
        ev, U = np.linalg.eigh(S)
        Sm = U @ np.diag(ev ** -0.5) @ U.conj().T
        Ks = [a @ Sm for a in A]
        ch = lambda M, Ks=Ks: sum(K @ M @ K.conj().T for K in Ks)
        Lam = np.array([[np.trace(SIG[i + 1] @ ch(SIG[j + 1])).real / 2 for j in range(3)] for i in range(3)])
        U3, s, Vt = np.linalg.svd(Lam)
        d = s.copy()
        if np.linalg.det(U3) * np.linalg.det(Vt) < 0:
            d[2] = -d[2]
        ok = ok and F.cp_diag(d[0], d[1], d[2], 1e-9)
        n_kraus += 1
    rec.check("BR-43", ok and n_cp > 100, f"{n_cp} shifted maps passing the two-copy test and {n_kraus} Kraus maps all obey the bounds")


def br44(F, rec):
    """A map on tables that loses an arrow direction: its two-copy table has the same values as
    that table's partial transpose, shift or no shift. So if it passes the two-copy test, the
    partial transpose has no negative value either, which for two-by-two pairs means the map is
    measure-and-prepare. The map (1/2, 0, 1/2) is written out as such."""
    rng = np.random.default_rng(144)
    worst, n_pass = 0.0, 0
    for _ in range(400):
        e = rng.normal(size=3)
        e = e / np.linalg.norm(e)
        Lam = rng.uniform(-0.45, 0.45, (3, 3)) @ (np.eye(3) - np.outer(e, e))     # loses the direction e
        t = rng.uniform(-0.25, 0.25, 3)
        C = two_copy_matrix(bloch_map(Lam, t))
        PT = partial_transpose(C)
        ev, evt = np.linalg.eigvalsh((C + C.conj().T) / 2), np.linalg.eigvalsh((PT + PT.conj().T) / 2)
        worst = max(worst, float(np.max(np.abs(ev - evt))), abs(evt[0] - F.pt_least_when_direction_lost(C)))
        n_pass += ev[0] >= 0
    keep_all = two_copy_matrix(bloch_map(0.9 * np.eye(3)))                        # loses nothing: passes, and is not of this kind
    kp = np.linalg.eigvalsh(partial_transpose(keep_all))[0]
    pieces = F.mp_pieces()
    target = bloch_map(np.diag([0.5, 0.0, 0.5]))
    mp_ok = np.allclose(sum(M for M, _P in pieces), np.eye(2), atol=1e-12)
    mp_ok = mp_ok and all(np.linalg.eigvalsh(M)[0] > -1e-12 and np.linalg.eigvalsh(P)[0] > -1e-12
                          and abs(np.trace(P) - 1) < 1e-12 for M, P in pieces)
    for _ in range(40):
        s_ = rng.normal(size=3)
        J = rng.uniform(0.2, 1.0) * state(s_ / np.linalg.norm(s_) * rng.uniform(0, 1))
        mp_ok = mp_ok and np.allclose(sum(np.trace(J @ M) * P for M, P in pieces), target(J), atol=1e-12)
    rec.check("BR-44", worst < 1e-10 and n_pass > 100 and np.linalg.eigvalsh(keep_all)[0] > 0 and abs(kp + 0.85) < 1e-12 and mp_ok,
              f"400 maps that lose a direction: table and partial transpose have the same values ({n_pass} pass the two-copy test); 0.9 x identity passes and its partial transpose has {kp:.2f}; (1/2, 0, 1/2) = read along one of two axes, write what was read; max|diff|={worst:.1e}")


def _closed_surface_cells(rng, n=30):
    q = rng.uniform(0.05, 0.95, n)
    th = rng.uniform(0, 2 * math.pi, n)
    return q, th, rng.uniform(0, 1, n), rng.uniform(0, 1, n)


def br45(F, rec):
    """If the closed surface is laid on the sphere of pure tables so that the sheet swap is a
    mirror, 'average with the transpose' of the unfolded reading is a reading of the folded
    density, for any profile; the lost number is the weighted difference of the sheets."""
    rng = np.random.default_rng(145)
    worst = 0.0
    for prof in (lambda q: q, lambda q: q * math.sqrt(2 - q * q), lambda q: math.sin(math.pi * q / 2)):
        q, th, rL, rB = _closed_surface_cells(rng)
        E = np.zeros((2, 2), dtype=complex)
        Et = np.zeros((2, 2), dtype=complex)
        s2 = 0.0
        for i in range(len(q)):
            r = prof(q[i])
            up = math.sqrt(1 - r * r)
            E += rL[i] * state((r * math.cos(th[i]), up, r * math.sin(th[i])))
            E += rB[i] * state((r * math.cos(th[i]), -up, r * math.sin(th[i])))
            Et += (rL[i] + rB[i]) * F.K_mid(r, th[i])
            s2 += up * (rL[i] - rB[i])
        worst = max(worst, float(np.max(np.abs(F.mirror_fold(E) - Et))), abs(stokes4(E)[2] - s2),
                    abs(stokes4(F.mirror_fold(E))[2]))
    rec.close("BR-45", worst, 0.0, 1e-12, "transpose-average of the unfolded reading = reading of the folded density, three profiles;")


def br46(F, rec):
    """Among the symmetries of the ball that undo themselves, only a mirror fixes a circle of
    pure states, and a mirror turns the ball inside out (determinant -1)."""
    ok = True
    for signs in itertools.product((1, -1), repeat=3):
        g = np.diag(signs).astype(float)
        fixed_dim = 3 - np.linalg.matrix_rank(g - np.eye(3))
        circle = fixed_dim == 2                                 # fixed set on the sphere: empty, 2 points, a circle, everything
        ok = ok and (F.fixed_circle(signs) == circle) and (not circle or abs(np.linalg.det(g) + 1) < 1e-12)
    J = state((0.3, 0.4, -0.5))
    ok = ok and np.allclose(stokes4(J.T), [1, 0.3, -0.4, -0.5], atol=1e-12)
    rec.check("BR-46", ok, "the only self-undoing symmetry with a fixed circle is a mirror; the transpose is the mirror across S2 = 0")


# --------------------------------------------------------------------------------------------
# F. last week's encoding: a place is a table
# --------------------------------------------------------------------------------------------
def _place_cloud(rng, n=25):
    pts = []
    for _ in range(n):
        q, th, w = rng.uniform(0, 1), rng.uniform(0, 2 * math.pi), rng.uniform(0, 1)
        pts.append((1 - (1 - q) * w, q, th))                    # (depth D, distance q, angle)
    return pts, rng.uniform(0.2, 1, n)


def _table(D, r, th):
    return pauli_J(np.array([D, r * math.cos(th), 0.0, r * math.sin(th)]))


def br50(F, rec):
    """Folding columns onto the base: the average table of the folded density is the average
    table of the unfolded one, topped up with the even table to total = amount."""
    rng = np.random.default_rng(150)
    worst = 0.0
    for _ in range(30):
        pts, wts = _place_cloud(rng)
        before = sum(w * _table(*p) for w, p in zip(wts, pts))
        after = sum(w * _table(1.0, p[1], p[2]) for w, p in zip(wts, pts))
        worst = max(worst, float(np.max(np.abs(F.fold_base(wts.sum(), before) - after))))
    rec.close("BR-50", worst, 0.0, 1e-12, "fold onto the base commutes with taking the average table;")


def br51(F, rec):
    """Folding columns onto the slanted side: 'subtract the least value' on tables is not
    additive, and the two orders differ in total by (mean distance) - |mean arrow|."""
    rng = np.random.default_rng(151)
    worst, positive = 0.0, True
    for _ in range(30):
        pts, wts = _place_cloud(rng)
        before = sum(w * _table(*p) for w, p in zip(wts, pts))
        fold_then_table = sum(w * _table(p[1], p[1], p[2]) for w, p in zip(wts, pts))
        table_then_fold = before - np.linalg.eigvalsh(before)[0] * np.eye(2)
        gap = (np.trace(fold_then_table) - np.trace(table_then_fold)).real
        worst = max(worst, abs(gap - F.side_gap(pts, wts)))
        positive = positive and gap > 1e-6
    two = [(1.0, 1.0, 0.0), (1.0, 1.0, math.pi)]               # two equal amounts at opposite rim points
    g2 = F.side_gap(two, np.array([0.5, 0.5]))
    rec.check("BR-51", worst < 1e-12 and positive and abs(g2 - 1) < 1e-12,
              f"gap = mean distance - |mean arrow| > 0; two opposite rim amounts: {g2:.1f}; max|diff|={worst:.1e}")


def br52(F, rec):
    """The hemisphere of the stage 3 fold stands on the base and encloses the cone, so in last
    week's encoding its points are tables with a negative value (except the top and the rim)."""
    worst, least, at = 0.0, 0.0, 0.0
    for al in np.linspace(0, math.pi / 2, 181):
        D, r = 1 - math.cos(al), math.sin(al)                   # depth below the top point, distance from the centre line
        lo = np.linalg.eigvalsh(_table(D, r, 0.7))[0]
        worst = max(worst, abs(lo - F.hemi_least(al)))
        if lo < least:
            least, at = lo, al
    lm, am = F.hemi_least_min()
    ends = abs(F.hemi_least(0.0)) < 1e-15 and abs(F.hemi_least(math.pi / 2)) < 1e-15
    rec.check("BR-52", worst < 1e-12 and abs(least - lm) < 1e-9 and abs(at - am) < 1e-9 and ends and least < -0.2,
              f"least value on the hemisphere {least:.4f} at 45 degrees, zero only at the top and the rim; max|diff|={worst:.1e}")


# --------------------------------------------------------------------------------------------
# G. dynamics
# --------------------------------------------------------------------------------------------
def _rates(rng, n, pairs=None):
    L = [[Fr(0)] * n for _ in range(n)]
    for j in range(n):
        for i in range(n):
            if i != j and (pairs is None or (i, j) in pairs):
                L[i][j] = Fr(rng.randint(0, 5), 3)
        L[j][j] = -sum(L[i][j] for i in range(n) if i != j)
    return L


def br60(F, rec):
    """A reading has a law of its own exactly when the four functions (1 and the three arrow
    components) are carried among themselves by the law run backwards."""
    rng = random.Random(160)
    blocks = [[0, 1], [2, 3], [4, 5]]
    ok, seen = True, set()
    for trial in range(60):
        Wt = [[Fr(1)] * 3] + [[frv(rng, -1, 1, 6) / 2 for _ in range(3)] for _ in range(3)]
        W = [[Wt[i][b] for b, blk in enumerate(blocks) for _ in blk] for i in range(4)]
        if trial % 3 == 0:                                      # lumpable: each cell sends the same total to each block
            Lb = _rates(rng, 3)
            L = [[Fr(0)] * 6 for _ in range(6)]
            for b, blk in enumerate(blocks):
                for x in blk:
                    for b2, blk2 in enumerate(blocks):
                        if b2 != b:
                            share = Fr(rng.randint(0, 4), 4)
                            L[blk2[0]][x] += Lb[b2][b] * share
                            L[blk2[1]][x] += Lb[b2][b] * (1 - share)
                    other = blk[1] if x == blk[0] else blk[0]
                    L[other][x] += Fr(rng.randint(0, 3), 2)
            for x in range(6):
                L[x][x] = -sum(L[i][x] for i in range(6) if i != x)
        else:
            L = _rates(rng, 6)
            if trial % 3 == 2:                                  # a reading that sees inside the blocks
                W[1][0] += Fr(1, 3)
        ker = nullspace_exact(W)
        closes = True
        for k in ker:
            Lk = [sum((L[i][j] * k[j] for j in range(6)), Fr(0)) for i in range(6)]
            if any(sum((W[i][j] * Lk[j] for j in range(6)), Fr(0)) != 0 for i in range(4)):
                closes = False
        ok = ok and (F.reading_closes(L, W) == closes) and (trial % 3 != 0 or closes)
        seen.add(closes)
    rec.check("BR-60", ok and seen == {True, False}, "the reading closes exactly when its kernel is kept (exact, 60 cases; every lumpable case closes)")


def _read_cols(v, tables):
    return sum(x * K for x, K in zip(v, tables))


def br61(F, rec):
    """Same fold today, different table later. Two columns, two depths; the top layer carries
    from column A to column B at rate 1, the bottom layer does not move."""
    L = np.zeros((4, 4))                                        # cells: A-top, A-bottom, B-top, B-bottom
    L[0, 0], L[2, 0] = -1.0, 1.0
    P = np.array([[1.0, 1, 0, 0], [0, 0, 1, 1]])
    tables = [state((0, 0, 1)), state((0, 0, -1))]
    worst = 0.0
    for t in (0.2, math.log(2), 3.0):
        U = expm(t * L)
        top, bottom = U @ np.array([1.0, 0, 0, 0]), U @ np.array([0.0, 1, 0, 0])
        diff = _read_cols(P @ top, tables) - _read_cols(P @ bottom, tables)
        td = 0.5 * np.abs(np.linalg.eigvalsh(diff)).sum()
        worst = max(worst, abs(td - F.shear_td(t)))
    same_now = np.allclose(P @ np.array([1.0, 0, 0, 0]), P @ np.array([0.0, 1, 0, 0]))
    rec.check("BR-61", worst < 1e-12 and same_now and abs(F.shear_td(math.log(2)) - 0.5) < 1e-12,
              f"two densities with one fold: their tables are apart by 1 - exp(-t), 0.5 at t = ln 2; max|diff|={worst:.1e}")


def br62(F, rec):
    """The reading of the fold can close when the fold itself does not: three columns, the top
    layer carries B to C, and the reading gives B and C the same table."""
    L = [[Fr(0)] * 6 for _ in range(6)]                         # cells: A-top, A-bottom, B-top, B-bottom, C-top, C-bottom
    L[2][2], L[4][2] = Fr(-1), Fr(1)
    P = [[Fr(int(x // 2 == c)) for x in range(6)] for c in range(3)]
    Wt = [[Fr(1), Fr(1), Fr(1)], [Fr(1, 2), Fr(-1, 3), Fr(-1, 3)], [Fr(0), Fr(1, 4), Fr(1, 4)], [Fr(1, 5), Fr(0), Fr(0)]]
    W = [[Wt[i][x // 2] for x in range(6)] for i in range(4)]

    def keeps(view):
        for k in nullspace_exact(view):
            Lk = [sum((L[i][j] * k[j] for j in range(6)), Fr(0)) for i in range(6)]
            if any(sum((row[j] * Lk[j] for j in range(6)), Fr(0)) != 0 for row in view):
                return False
        return True
    rec.check("BR-62", (keeps(P), keeps(W)) == F.prism_example(), "fold not closed, its reading closed (exact)")


def br63(F, rec):
    """Plain spreading on the hemisphere with nothing crossing the rim, read through its three
    slowest patterns: a valid reading whose table evolves positively but fails the two-copy test
    until exp(-2Dt) falls to the golden ratio's inverse, 0.618."""
    rng = np.random.default_rng(163)
    h = 1e-4
    worst = 0.0
    rates = F.hemi_rates()
    for _ in range(40):
        al, th = rng.uniform(0.2, 1.4), rng.uniform(0, 2 * math.pi)
        f = lambda a, t: F.hemi_reading(a, t)
        lap = ((f(al + h, th) - 2 * f(al, th) + f(al - h, th)) / h ** 2
               + (f(al + h, th) - f(al - h, th)) / (2 * h) / math.tan(al)
               + (f(al, th + h) - 2 * f(al, th) + f(al, th - h)) / h ** 2 / math.sin(al) ** 2)
        worst = max(worst, float(np.max(np.abs(lap + np.array(rates) * f(al, th)))))
    rim = max(float(np.max(np.abs((F.hemi_reading(math.pi / 2, t) - F.hemi_reading(math.pi / 2 - 2 * h, t)) / (2 * h))))
              for t in (0.3, 1.9, 4.0))
    lengths = [np.linalg.norm(F.hemi_reading(a, 0.4)) for a in np.linspace(0, math.pi / 2, 91)]
    x, wq = gauss_legendre(40, 0.0, math.pi / 2)
    mean3 = sum(wt * F.hemi_reading(a, 0.0)[2] * math.sin(a) for a, wt in zip(x, wq))
    lo, hi = 0.3, 0.9
    for _ in range(60):
        u = 0.5 * (lo + hi)
        if two_copy_eigs(bloch_map(np.diag([u, u, u ** 3])))[0] >= 0:
            lo = u
        else:
            hi = u
    early = two_copy_eigs(bloch_map(np.diag([0.9, 0.9, 0.9 ** 3])))[0]
    rec.check("BR-63", worst < 2e-5 and rim < 1e-3 and max(lengths) <= 1 + 1e-12 and abs(lengths[0] - 1) < 1e-12
              and abs(lengths[-1] - 1) < 1e-12 and abs(mean3) < 1e-12 and abs(lo - F.hemi_cp_u()) < 1e-9 and early < -0.01,
              f"patterns fade at rates 2, 2, 6; reading valid (length <= 1); two-copy test fails while exp(-2Dt) > {lo:.4f}")


def br64(F, rec):
    """A density on eight points of the sphere, each jumping to its mirror image at rate 1:
    the average table has its own law, which keeps 'no negative value' and fails the two-copy
    test at every positive time."""
    a, b, c = Fr(3, 13), Fr(4, 13), Fr(12, 13)
    pts = [(sa * a, sb * b, sc * c) for sa in (1, -1) for sb in (1, -1) for sc in (1, -1)]
    idx = {p: i for i, p in enumerate(pts)}
    L = [[Fr(0)] * 8 for _ in range(8)]
    for p in pts:
        m = (p[0], p[1], -p[2])
        L[idx[m]][idx[p]] += 1
        L[idx[p]][idx[p]] -= 1
    W = [[Fr(1)] * 8] + [[p[k] for p in pts] for k in range(3)]
    WL = [[sum((W[i][k] * L[k][j] for k in range(8)), Fr(0)) for j in range(8)] for i in range(4)]
    G = [[0, 0, 0, 0], [0, 0, 0, 0], [0, 0, 0, 0], [0, 0, 0, -2]]
    GW = [[sum((G[i][k] * W[k][j] for k in range(4)), Fr(0)) for j in range(8)] for i in range(4)]
    worst = 0.0
    for t in (0.1, 0.7, 3.0):
        cc = math.exp(-2 * t)
        worst = max(worst, abs(two_copy_eigs(bloch_map(np.diag([1.0, 1.0, cc])))[0] - F.reflect_min(cc)))
    rec.check("BR-64", WL == GW and worst < 1e-12 and F.reflect_min(math.exp(-2 * 0.1)) < 0,
              f"mirror jumps: closed (exact), least two-copy value -(1 - exp(-2t))/2; max|diff|={worst:.1e}")


def br65(F, rec):
    """The mirror fold keeps a law of its own under a turn of the ball exactly when the turn
    sends the mirror's normal to itself or its opposite."""
    rng = np.random.default_rng(165)
    e = np.array([0.0, 1.0, 0.0])
    drop = lambda s: s - np.dot(s, e) * e
    sph = fib_sphere(200)
    ok, seen = True, set()
    cases = [(e, 0.9), (e, 2.4), ((1.0, 0, 0), math.pi), ((0.6, 0, 0.8), math.pi), ((1.0, 0, 0), 0.7),
             ((0.6, 0, 0.8), 2.0), ((0.5, 0.5, 0.7), 1.0), ((0.2, 0.9, 0.1), math.pi), ((0.3, 0.2, 0.9), 0.0)]
    for axis, ang in cases:
        axis = np.asarray(axis, dtype=float)
        axis = axis / np.linalg.norm(axis)
        R = rot3(axis, ang)
        gap = max(float(np.linalg.norm(drop(R @ s) - drop(R @ (s - 2 * np.dot(s, e) * e)))) for s in sph)
        ok = ok and (F.mirror_closed(axis, ang) == (gap < 1e-9))
        seen.add(gap < 1e-9)
    rec.check("BR-65", ok and seen == {True, False}, "mirror fold closed under a turn exactly when the turn keeps the mirror (9 cases)")


CHECKS = [("BR-01", br01), ("BR-02", br02), ("BR-03", br03), ("BR-04", br04),
          ("BR-10", br10), ("BR-11", br11), ("BR-12", br12), ("BR-13", br13), ("BR-14", br14), ("BR-15", br15), ("BR-16", br16),
          ("BR-20", br20), ("BR-21", br21), ("BR-22", br22), ("BR-23", br23), ("BR-24", br24),
          ("BR-30", br30), ("BR-31", br31), ("BR-32", br32),
          ("BR-40", br40), ("BR-41", br41), ("BR-42", br42), ("BR-43", br43), ("BR-44", br44), ("BR-45", br45), ("BR-46", br46),
          ("BR-50", br50), ("BR-51", br51), ("BR-52", br52),
          ("BR-60", br60), ("BR-61", br61), ("BR-62", br62), ("BR-63", br63), ("BR-64", br64), ("BR-65", br65)]


def run(F, rec, only=None):
    for cid, fn in CHECKS:
        if only is None or cid in only:
            fn(F, rec)
    return rec


# --------------------------------------------------------------------------------------------
# planted errors
# --------------------------------------------------------------------------------------------
def _set(name, value):
    def mutate(G):
        setattr(G, name, value)
    return mutate


def _m_factors(G):
    G.factors = lambda fibres, Ks: all(Ks[fib[1]] == Ks[fib[0]] for fib in fibres if len(fib) > 1)


def _m_natural(G):
    G.natural_average = lambda Ks, cols: list(Ks)


def _m_cond(G):
    def cond_bits(rL, rB):
        return h2(rL.sum() / (rL.sum() + rB.sum()))
    G.cond_bits = cond_bits


def _m_idem(G):
    G.idem_ok = lambda Pi, t: bool(np.allclose(t, 0, atol=1e-12))


def _m_closes(G):
    def reading_closes(L, W):
        n = len(L)
        WLt = [[sum((W[i][k] * L[j][k] for k in range(n)), Fr(0)) for j in range(n)] for i in range(len(W))]
        return rank_exact(list(W) + WLt) == rank_exact(W)
    G.reading_closes = reading_closes


MUTANTS = [
    ("MB-a", "volume element of the cone without the factor (1 - q)", _set("vol_el", lambda q: q), {"BR-01"}),
    ("MB-b", "cone : half ball : cylinder taken as 1 : 1 : 3", _set("volumes", lambda: (math.pi / 3, math.pi / 3, math.pi)), {"BR-01", "BR-04"}),
    ("MB-c", "a column's end on the slanted side taken as the table scaled to total 1", _set("col_head", lambda J: J / np.trace(J).real), {"BR-02"}),
    ("MB-d", "the fold taken to be normalising (rays in place of columns)", _set("cdf_fold", lambda a: a ** 2), {"BR-03"}),
    ("MB-e", "Archimedes' radius taken as the departure r - D", _set("arch", lambda D, r: (D, r - D)), {"BR-04"}),
    ("MB-f", "reading called positive when only the average table is valid", _set("reading_positive", lambda Ks: psd_q(lin_q([Fr(1, len(Ks))] * len(Ks), Ks))), {"BR-10"}),
    ("MB-g", "factoring through the fold tested on two cells of each column only", _m_factors, {"BR-11"}),
    ("MB-h", "winding taken as 1 whatever k is", _set("rot_winding", lambda k, phi: phi), {"BR-12"}),
    ("MB-i", "a mirror of the density claimed to leave the table unchanged", _set("mirror_is_transpose", lambda: False), {"BR-12"}),
    ("MB-j", "the three readings of one place claimed equal", _set("same_place_three_readings", lambda: (0.5, 0.5, 0.5)), {"BR-13"}),
    ("MB-k", "naming-free reading claimed unconstrained", _m_natural, {"BR-14"}),
    ("MB-l", "averaging over the basis flips claimed to leave the diagonal part", _set("twirl", lambda K: np.diag(np.diag(K))), {"BR-14"}),
    ("MB-M", "the doubled-angle laying claimed to read a level hemisphere as the even table", _set("level_hemisphere_arrow", lambda: {"half": 0.5, "doubled": 0.0, "equal-area": 0.0}), {"BR-15"}),
    ("MB-N", "a twist claimed to leave the mirror a map on tables", _set("twist_breaks_mirror", lambda twisted: False), {"BR-16"}),
    ("MB-O", "leak bound taken as eps, not eps (1 - eps)", _set("leak_bound", lambda eps: eps), {"BR-20"}),
    ("MB-m", "small linear off-diagonal parts claimed allowed", _set("coh_linear_allowed", lambda c1, c2: max(abs(c1[0]), abs(c1[1]), abs(c2[0]), abs(c2[1])) <= Fr(1, 2)), {"BR-20"}),
    ("MB-n", "interference weight claimed positive up to |l| = 2", _set("ext_positive", lambda lam: lam[0] ** 2 + lam[1] ** 2 <= 4), {"BR-21"}),
    ("MB-o", "every positive interference weight claimed to keep the total", _set("ext_conserves", lambda lam: lam[0] ** 2 + lam[1] ** 2 <= 1), {"BR-21"}),
    ("MB-p", "the overlap claimed to fall under mixing", _set("bc_direction", lambda: -1), {"BR-22"}),
    ("MB-q", "kept share of the sheet bit capped at twice h2(p)", _set("holevo_cap", lambda p: 2 * h2(p)), {"BR-23"}),
    ("MB-K", "folded table's arrow-to-total ratio capped at half the largest ratio in the column", _set("fold_ratio_bound", lambda tabs: max(np.linalg.norm(stokes4(T)[1:]) / stokes4(T)[0] for T in tabs) * 0.5), {"BR-24"}),
    ("MB-L", "fold of tables taken as the sum of their diagonal parts only", _set("fold_tables", lambda tabs: sum(np.diag(np.diag(T)) for T in tabs)), {"BR-24"}),
    ("MB-r", "the two sheets of a level cone claimed equally loaded (one bit)", _set("sheet_share", lambda half: 0.5), {"BR-30"}),
    ("MB-s", "loss computed from the sheets' overall shares, not point by point", _m_cond, {"BR-31"}),
    ("MB-t", "upper-or-lower bit with the push not halved", _set("mid_bits", lambda P: h2(1 / (1 + math.exp(-P)))), {"BR-32"}),
    ("MB-u", "the disc-keeping fold claimed to pass the two-copy test", _set("two_copy_min", lambda rank, tnorm=0.0: {3: 0.0, 2: 0.0, 1: 0.0, 0: (1 - tnorm) / 2}[rank]), {"BR-40"}),
    ("MB-v", "slanted projections claimed to stay inside the ball", _m_idem, {"BR-41"}),
    ("MB-w", "two-copy bounds paired the wrong way", _set("cp_diag", lambda l1, l2, l3, tol=0.0: (1 + l3 + tol >= abs(l1 - l2)) and (1 - l3 + tol >= abs(l1 + l2))), {"BR-42", "BR-43"}),
    ("MB-x", "dropping one direction claimed to leave the other two free", _set("blur_ok", lambda l1, l3, tol=0.0: max(abs(l1), abs(l3)) <= 1 + tol), {"BR-42"}),
    ("MB-P", "two-copy bounds loosened by 1/20", _set("cp_diag", lambda l1, l2, l3, tol=0.0: (1 + l3 + tol + 0.05 >= abs(l1 + l2)) and (1 - l3 + tol + 0.05 >= abs(l1 - l2))), {"BR-42"}),
    ("MB-Q", "two-copy bounds with strict inequalities", _set("cp_diag", lambda l1, l2, l3, tol=0.0: (1 + l3 + tol > abs(l1 + l2)) and (1 - l3 + tol > abs(l1 - l2))), {"BR-42"}),
    ("MB-R", "blur bound loosened to 1.01", _set("blur_ok", lambda l1, l3, tol=0.0: abs(l1) + abs(l3) <= 1.01 + tol), {"BR-42"}),
    ("MB-S", "the partial transpose's least value taken a tenth lower than the table's", _set("pt_least_when_direction_lost", lambda C: float(np.linalg.eigvalsh((C + C.conj().T) / 2)[0]) - 0.1), {"BR-44"}),
    ("MB-T", "the four readings weighted 1/2 each, which is not a reading", _set("mp_pieces", lambda: [(0.5 * (SIG[0] + sg * SIG[k]), 0.5 * (SIG[0] + sg * SIG[k])) for k in (1, 3) for sg in (1, -1)]), {"BR-44"}),
    ("MB-y", "the matrix fold taken as the average with the conjugate transpose", _set("mirror_fold", lambda J: (J + J.conj().T) / 2), {"BR-45"}),
    ("MB-z", "a half turn claimed to fix a circle", _set("fixed_circle", lambda signs: list(signs).count(-1) == 2), {"BR-46"}),
    ("MB-A", "folding onto the base taken as rescaling to total = amount", _set("fold_base", lambda m, J: J * m / np.trace(J).real), {"BR-50"}),
    ("MB-B", "the two orders of folding onto the slanted side claimed equal", _set("side_gap", lambda pts, wts: 0.0), {"BR-51"}),
    ("MB-C", "hemisphere points claimed valid tables", _set("hemi_least", lambda al: 0.5 * (1 - math.cos(al) + math.sin(al))), {"BR-52"}),
    ("MB-D", "closure tested with the law run forwards on the reading", _m_closes, {"BR-60"}),
    ("MB-E", "distance between the two futures halved", _set("shear_td", lambda t: (1 - math.exp(-t)) / 2), {"BR-61"}),
    ("MB-F", "reading of the fold claimed to need the fold to close", _set("prism_example", lambda: (False, False)), {"BR-62"}),
    ("MB-G", "third pattern's rate taken as 4 (which would pass the two-copy test)", _set("hemi_rates", lambda: (2.0, 2.0, 4.0)), {"BR-63"}),
    ("MB-H", "two-copy threshold taken as 1/2", _set("hemi_cp_u", lambda: 0.5), {"BR-63"}),
    ("MB-I", "mirror jumps claimed to pass the two-copy test", _set("reflect_min", lambda c: 0.0), {"BR-64"}),
    ("MB-J", "mirror fold claimed closed for turns about any axis in the mirror", _set("mirror_closed", lambda axis, ang: abs(axis[1]) < 1e-12 or abs(abs(axis[1]) - 1) < 1e-12), {"BR-65"}),
]
