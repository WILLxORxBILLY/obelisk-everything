"""Stage 1 checks: the 2x2 Hermitian matrix, the 45 degree cone, and the shadow-entropy gap.

tracker #225. Agent-written, 2026-11-14.
"""
from __future__ import annotations

import math
import random
from fractions import Fraction as Fr

import numpy as np

from vb_common import (Q2, QI, SIG, h2, qdet2, qmat_dag, qmat_eq, qmat_mul, qtrace, rand_fr,
                       stokes_of, vn_entropy_bits)


# --------------------------------------------------------------------------------------------
# independent ground truth (never uses the claimed formulas)
# --------------------------------------------------------------------------------------------
def pauli_J(S):
    """J = (S0 I + S1 sigma1 + S2 sigma2 + S3 sigma3)/2, built from the Pauli matrices."""
    return 0.5 * sum(S[k] * SIG[k] for k in range(4))


def proj(n, sign=1):
    return 0.5 * (SIG[0] + sign * sum(n[k] * SIG[k + 1] for k in range(3)))


def relent_bits(rho, sig):
    """Tr rho (log rho - log sig) in bits; rho may be rank deficient, sig must be full rank."""
    ev, U = np.linalg.eigh(sig)
    logsig = U @ np.diag(np.log2(ev)) @ U.conj().T
    return -vn_entropy_bits(rho) - float(np.trace(rho @ logsig).real)


def unit3(rng):
    v = rng.normal(size=3)
    return v / np.linalg.norm(v)


# exact points with rational length: (1,2,2) has length 3, (2,3,6) has length 7, (1,4,8) length 9
PYTH = [((1, 2, 2), 3), ((2, 3, 6), 7), ((1, 4, 8), 9), ((2, 6, 9), 11), ((0, 3, 4), 5), ((0, 0, 1), 1)]


# --------------------------------------------------------------------------------------------
# the claimed formulas of stage 1
# --------------------------------------------------------------------------------------------
def install(F):
    F.J = lambda S: 0.5 * np.array([[S[0] + S[3], S[1] - 1j * S[2]],
                                    [S[1] + 1j * S[2], S[0] - S[3]]], dtype=complex)
    F.Jq = lambda S: [[Q2(S[0] + S[3]) * Fr(1, 2), Q2(S[1], -S[2]) * Fr(1, 2)],
                      [Q2(S[1], S[2]) * Fr(1, 2), Q2(S[0] - S[3]) * Fr(1, 2)]]
    F.det = lambda S: (S[0] ** 2 - (S[1] ** 2 + S[2] ** 2 + S[3] ** 2)) / 4
    F.trace = lambda S: S[0]
    F.eigs = lambda S: ((S[0] - math.sqrt(S[1] ** 2 + S[2] ** 2 + S[3] ** 2)) / 2,
                        (S[0] + math.sqrt(S[1] ** 2 + S[2] ** 2 + S[3] ** 2)) / 2)
    # the cone: no negative value exactly when r <= S0 (decided without square roots)
    F.psd = lambda S: S[0] >= 0 and S[1] ** 2 + S[2] ** 2 + S[3] ** 2 <= S[0] ** 2

    def region(S):
        r2, s0 = S[1] ** 2 + S[2] ** 2 + S[3] ** 2, S[0]
        if s0 == 0 and r2 == 0:
            return "apex"
        if s0 > 0 and r2 == 0:
            return "axis"
        if s0 > 0 and 0 < r2 < s0 * s0:
            return "interior"
        if s0 > 0 and r2 == s0 * s0:
            return "boundary"
        return "exterior"

    F.region = region
    F.least_value_outside = lambda h, r: -(r - (1 - h)) / 2          # minus half the departure
    F.hopf = lambda u0, u1: (2 * (u0.conj() * u1).re, 2 * (u0.conj() * u1).im,
                             u0.normsq() - u1.normsq())
    F.jones_stokes = lambda a, b: (abs(a) ** 2 + abs(b) ** 2, 2 * (np.conj(a) * b).real,
                                   2 * (np.conj(a) * b).imag, abs(a) ** 2 - abs(b) ** 2)
    F.jones_angle = lambda th: (1.0, math.sin(2 * th), 0.0, math.cos(2 * th))
    F.shadowH = lambda c: h2((1 + c) / 2)
    F.readout = lambda S, n: (S[0] + float(np.dot(S[1:], n))) / 2
    F.dephase = lambda S, n: np.concatenate([[S[0]], float(np.dot(S[1:], n)) * np.asarray(n)])
    F.gap_zero = lambda s, n: abs(abs(float(np.dot(s, n))) - float(np.linalg.norm(s))) < 1e-12
    F.gap_one = lambda s, n: abs(float(np.linalg.norm(s)) - 1) < 1e-12 and abs(float(np.dot(s, n))) < 1e-12
    F.coherence_measure = lambda rho, deph: relent_bits(rho, deph)   # gap = D(rho || dephased rho)


# --------------------------------------------------------------------------------------------
# the checks
# --------------------------------------------------------------------------------------------
def run(F, rec):
    rng = np.random.default_rng(225)
    prng = random.Random(225)

    # S1-00 the written-out matrix is the Pauli definition
    worst = 0.0
    for _ in range(200):
        S = rng.normal(size=4)
        worst = max(worst, float(np.max(np.abs(F.J(S) - pauli_J(S)))))
    rec.check("S1-00", worst < 1e-14, f"written-out matrix equals (S0 I + S.sigma)/2; worst {worst:.1e}")

    # S1-01 exact: Hermitian, trace, determinant
    ok = True
    for _ in range(300):
        S = [rand_fr(prng) for _ in range(4)]
        Jq = F.Jq(S)
        ok &= qmat_eq(Jq, qmat_dag(Jq))
        ok &= qtrace(Jq) == Q2(F.trace(S))
        ok &= qdet2(Jq) == Q2(F.det(S))
    rec.check("S1-01", ok, "exact rationals, 300 cases: Hermitian; trace = S0; det = (S0^2 - r^2)/4")

    # S1-02 exact: the form identity u* J u = (S0 |u|^2 + s . eta(u))/2 and |eta(u)| = |u|^2
    ok = True
    for _ in range(300):
        S = [rand_fr(prng) for _ in range(4)]
        u = [Q2(rand_fr(prng), rand_fr(prng)), Q2(rand_fr(prng), rand_fr(prng))]
        Jq = F.Jq(S)
        Ju = qmat_mul(Jq, [[u[0]], [u[1]]])
        form = u[0].conj() * Ju[0][0] + u[1].conj() * Ju[1][0]
        b, c, a = F.hopf(u[0], u[1])
        n = u[0].normsq() + u[1].normsq()
        ok &= form == Q2((S[0] * n + S[1] * b + S[2] * c + S[3] * a) / 2)
        ok &= b * b + c * c + a * a == n * n
    rec.check("S1-02", ok, "exact, 300 cases: u*Ju = (S0|u|^2 + S1 b + S2 c + S3 a)/2 and b^2+c^2+a^2 = |u|^4")

    # S1-03 eigenvalues are (S0 -+ r)/2
    worst = 0.0
    for _ in range(400):
        S = rng.normal(size=4) * rng.uniform(0.1, 3)
        ev = np.linalg.eigvalsh(pauli_J(S))
        worst = max(worst, float(np.max(np.abs(ev - np.array(F.eigs(S))))))
    rec.check("S1-03", worst < 1e-12, f"eigenvalues equal (S0 -+ r)/2; worst {worst:.1e}")

    # S1-04 no negative value exactly when r <= S0 (exact boundary cases included)
    ok, n_in, n_out, n_bd = True, 0, 0, 0
    for _ in range(600):
        (v, ln) = PYTH[prng.randrange(len(PYTH))]
        scale = Fr(prng.randint(1, 9), prng.randint(1, 9))
        signs = [prng.choice([-1, 1]) for _ in range(3)]
        s = [signs[k] * v[k] * scale for k in range(3)]
        r = ln * scale                                    # exact length
        mode = prng.choice(["in", "out", "bd"])
        S0 = r + Fr(prng.randint(1, 30), 10) if mode == "in" else (r - Fr(prng.randint(1, 30), 10) if mode == "out" else r)
        S = [S0] + s
        mineig = float(np.linalg.eigvalsh(pauli_J([float(x) for x in S]))[0])
        truth = (S0 - r) >= 0                             # exact sign of the least eigenvalue (S0 - r)/2
        ok &= (F.psd(S) == truth)
        ok &= abs(mineig - float((S0 - r) / 2)) < 1e-9
        n_in += mode == "in"; n_out += mode == "out"; n_bd += mode == "bd"
    rec.check("S1-04", ok, f"no negative value iff r <= S0: {n_in} inside, {n_bd} exactly on the cone, {n_out} outside")

    # S1-05 the five regions against what the matrix does
    ok = True
    counts = {}
    for _ in range(500):
        (v, ln) = PYTH[prng.randrange(len(PYTH))]
        scale = Fr(prng.randint(1, 9), prng.randint(1, 9))
        kind = prng.choice(["apex", "axis", "interior", "boundary", "exterior"])
        s = [x * scale for x in v]
        r = ln * scale
        if kind == "apex":
            S = [Fr(0)] * 4
        elif kind == "axis":
            S = [Fr(prng.randint(1, 20), 7), Fr(0), Fr(0), Fr(0)]
        elif kind == "interior":
            S = [r + Fr(prng.randint(1, 20), 7)] + s
        elif kind == "boundary":
            S = [r] + s
        else:
            S0 = r - Fr(prng.randint(1, 20), 7)
            S = [S0 if S0 >= 0 else Fr(0)] + s
        M = pauli_J([float(x) for x in S])
        ev = np.linalg.eigvalsh(M)
        scalar = np.max(np.abs(M - M[0, 0] * np.eye(2))) < 1e-12
        if np.max(np.abs(M)) < 1e-14:
            truth = "apex"
        elif scalar:
            truth = "axis"
        elif ev[0] > 1e-9:
            truth = "interior"
        elif abs(ev[0]) <= 1e-9:
            truth = "boundary"                            # positive, rank one
        else:
            truth = "exterior"
        ok &= (truth == kind) and (F.region(S) == truth)
        if truth == "boundary":                           # rank one: J = v v*
            w, U = np.linalg.eigh(M)
            vv = np.outer(U[:, 1], U[:, 1].conj()) * w[1]
            ok &= np.max(np.abs(vv - M)) < 1e-9
        counts[truth] = counts.get(truth, 0) + 1
    rec.check("S1-05", ok, f"five regions agree with the matrix (zero / scalar / positive / rank one / negative value): {counts}")

    # S1-06 outside the cone the least value is minus half the departure
    worst = 0.0
    for _ in range(300):
        h = rng.uniform(0, 1)
        r = (1 - h) + rng.uniform(1e-3, 2.0)
        n = unit3(rng)
        ev = np.linalg.eigvalsh(pauli_J(np.concatenate([[1 - h], r * n])))
        worst = max(worst, abs(ev[0] - F.least_value_outside(h, r)))
    rec.check("S1-06", worst < 1e-12, f"outside: least eigenvalue = -(r - (1-h))/2; worst {worst:.1e}")

    # S1-07 the two 45 degree angles
    worst, slope = 0.0, 0.0
    for _ in range(300):
        a, b = complex(*rng.normal(size=2)), complex(*rng.normal(size=2))
        v = np.array([a, b])
        S = stokes_of(np.outer(v, v.conj()))
        worst = max(worst, float(np.max(np.abs(S - np.array(F.jones_stokes(a, b))))))
        slope = max(slope, abs(np.linalg.norm(S[1:]) / S[0] - 1))
    ang = 0.0
    for th in np.linspace(0, math.pi, 41):
        v = np.array([math.cos(th), math.sin(th)], dtype=complex)
        ang = max(ang, float(np.max(np.abs(stokes_of(np.outer(v, v.conj())) - np.array(F.jones_angle(th))))))
    h_, d_, c_ = (np.array(x, dtype=complex) for x in ([1, 0], [1 / math.sqrt(2)] * 2, [1 / math.sqrt(2), 1j / math.sqrt(2)]))
    Sh, Sd, Sc = (stokes_of(np.outer(v, v.conj())) for v in (h_, d_, c_))
    two = (np.allclose(Sh, [1, 0, 0, 1]) and np.allclose(Sd, [1, 1, 0, 0]) and np.allclose(Sc, [1, 0, 1, 0])
           and abs(float(np.dot(Sd[1:], [0, 0, 1]))) < 1e-15)       # the 45 degree superposition sits at 90 degrees
    perp = 0.0
    for _ in range(100):
        a, b = complex(*rng.normal(size=2)), complex(*rng.normal(size=2))
        S1_ = np.array(F.jones_stokes(a, b))
        S2_ = np.array(F.jones_stokes(-np.conj(b), np.conj(a)))
        perp = max(perp, float(np.max(np.abs(S2_[1:] + S1_[1:]))), abs(S2_[0] - S1_[0]))
    rec.check("S1-07", worst < 1e-12 and slope < 1e-12 and ang < 1e-12 and two and perp < 1e-12,
              f"every Jones vector has r = S0 (worst {slope:.1e}); angle theta becomes 2 theta ({ang:.1e}); "
              f"horizontal, 45 degree and circular all on the cone, only the 45 degree one at 90 degrees to the axis; "
              f"orthogonal vectors give opposite arrows ({perp:.1e})")

    # S1-08 the two entropies, computed from matrices, and the inequality 0 <= S <= H_n <= 1
    worst, order = 0.0, True
    for _ in range(500):
        m = rng.uniform(0, 1) ** 0.5
        s, n = m * unit3(rng), unit3(rng)
        rho = pauli_J(np.concatenate([[1.0], s]))
        S_vn = vn_entropy_bits(rho)
        pplus = float(np.trace(rho @ proj(n)).real)
        H_n = h2(pplus)
        order &= (-1e-12 <= S_vn <= H_n + 1e-12 <= 1 + 2e-12)
        worst = max(worst, abs(S_vn - F.shadowH(m)), abs(H_n - F.shadowH(float(np.dot(s, n)))))
    rec.check("S1-08", order and worst < 1e-10,
              f"500 states: 0 <= own entropy <= entropy seen on the axis <= 1 bit; both equal h2((1+x)/2); worst {worst:.1e}")

    # S1-09 equality cases
    ok = True
    for _ in range(200):
        n = unit3(rng)
        m = rng.uniform(0.05, 1)
        for s in (m * n, -m * n, 0 * n):                  # parallel, antiparallel, zero
            gap = F.shadowH(float(np.dot(s, n))) - F.shadowH(float(np.linalg.norm(s)))
            ok &= abs(gap) < 1e-12 and F.gap_zero(s, n)
        t = unit3(rng); t = t - np.dot(t, n) * n; t /= np.linalg.norm(t)
        s = m * (math.cos(0.7) * n + math.sin(0.7) * t)   # tilted: a strictly positive gap
        gap = F.shadowH(float(np.dot(s, n))) - F.shadowH(m)
        ok &= gap > 1e-6 and not F.gap_zero(s, n)
        gap1 = F.shadowH(float(np.dot(t, n))) - F.shadowH(1.0)      # pure and sideways
        ok &= abs(gap1 - 1) < 1e-12 and F.gap_one(t, n)
        gap2 = F.shadowH(float(np.dot(0.9 * t, n))) - F.shadowH(0.9)  # sideways, not pure
        ok &= gap2 < 1 - 1e-3 and not F.gap_one(0.9 * t, n)
    rec.check("S1-09", ok, "gap is 0 exactly for arrows along the axis (either way) or no arrow; 1 bit exactly for a full-length sideways arrow")

    # S1-10 the mission's pair
    rp = np.array([[0.5, 0.5], [0.5, 0.5]], dtype=complex)
    rm = np.eye(2, dtype=complex) / 2
    e3 = np.array([0, 0, 1.0])
    vals = [(h2(float(np.trace(x @ proj(e3)).real)), vn_entropy_bits(x)) for x in (rp, rm)]
    rec.check("S1-10", np.allclose(vals, [(1, 0), (1, 1)], atol=1e-12)
              and np.allclose(stokes_of(rp), [1, 1, 0, 0]) and np.allclose(stokes_of(rm), [1, 0, 0, 0]),
              f"coherent sideways state and the even mixture: axis entropy 1 and 1, own entropy 0 and 1 {vals}")

    # S1-11 the gap is the relative entropy between the state and what the axis keeps of it
    worst, wd = 0.0, 0.0
    for _ in range(300):
        m = rng.uniform(0.05, 0.98)
        s, n = m * unit3(rng), unit3(rng)
        S = np.concatenate([[1.0], s])
        rho = pauli_J(S)
        deph = proj(n) @ rho @ proj(n) + proj(n, -1) @ rho @ proj(n, -1)
        wd = max(wd, float(np.max(np.abs(stokes_of(deph) - F.dephase(S, n)))))
        gap = h2(float(np.trace(rho @ proj(n)).real)) - vn_entropy_bits(rho)
        worst = max(worst, abs(gap - F.coherence_measure(rho, deph)))
    rec.check("S1-11", worst < 1e-9 and wd < 1e-12,
              f"gap = D(state || state with its sideways part removed); worst {worst:.1e}; removal keeps (S0, (s.n) n) ({wd:.1e})")

    # S1-12 reading along an axis
    worst = 0.0
    for _ in range(300):
        S, n = rng.normal(size=4), unit3(rng)
        worst = max(worst, abs(float(np.trace(pauli_J(S) @ proj(n)).real) - F.readout(S, n)))
    rec.check("S1-12", worst < 1e-12, f"Tr(J P_n) = (S0 + s.n)/2; worst {worst:.1e}")

    # S1-13 the zeros of the shadow V_par = m cos(theta)
    ok = True
    n = np.array([0, 0, 1.0]); t = np.array([1.0, 0, 0])
    prev = -1.0
    for vperp in np.linspace(0, 1, 41):
        s = vperp * t                                     # V_par = 0 for every one of these
        gap = F.shadowH(float(np.dot(s, n))) - F.shadowH(float(np.linalg.norm(s)))
        ok &= abs(F.shadowH(float(np.dot(s, n))) - 1) < 1e-12 and gap > prev - 1e-15
        ok &= abs(gap - (1 - h2((1 + vperp) / 2))) < 1e-12
        prev = gap
    ok &= abs(prev - 1) < 1e-12
    for c in (0.0, 0.3, -0.6):                            # at any fixed shadow the gap rises with the sideways part
        tmax = math.sqrt(1 - c * c)
        gs = [F.shadowH(c) - F.shadowH(math.sqrt(c * c + (x * tmax) ** 2)) for x in np.linspace(0, 1, 60)]
        ok &= all(b > a for a, b in zip(gs, gs[1:])) and abs(gs[0]) < 1e-12 and abs(gs[-1] - F.shadowH(c)) < 1e-12
    rec.check("S1-13", ok, "shadow zero with no arrow has gap 0; shadow zero with a sideways arrow has gap 1 - h2((1+V_perp)/2), rising to 1; "
                           "at any fixed shadow the hidden part runs over [0, axis entropy]")
    return rec


# --------------------------------------------------------------------------------------------
# planted errors: (name, what is wrong, mutate(F), ids that must fail)
# --------------------------------------------------------------------------------------------
def _m_sign_s2(F):
    F.J = lambda S: 0.5 * np.array([[S[0] + S[3], S[1] + 1j * S[2]], [S[1] - 1j * S[2], S[0] - S[3]]], dtype=complex)


def _m_det(F):
    F.det = lambda S: (S[0] ** 2 - (S[1] ** 2 + S[2] ** 2 + S[3] ** 2)) / 2


def _m_eigs(F):
    F.eigs = lambda S: (S[0] - math.sqrt(S[1] ** 2 + S[2] ** 2 + S[3] ** 2), S[0] + math.sqrt(S[1] ** 2 + S[2] ** 2 + S[3] ** 2))


def _m_psd(F):
    F.psd = lambda S: S[1] ** 2 + S[2] ** 2 + S[3] ** 2 >= S[0] ** 2


def _m_region(F):
    old = F.region
    F.region = lambda S: "interior" if old(S) == "boundary" else old(S)


def _m_departure(F):
    F.least_value_outside = lambda h, r: -(r - (1 - h))


def _m_angle(F):
    F.jones_angle = lambda th: (1.0, math.sin(th), 0.0, math.cos(th))


def _m_nats(F):
    F.shadowH = lambda c: h2((1 + c) / 2) * math.log(2)


def _m_gapzero(F):
    F.gap_zero = lambda s, n: abs(float(np.dot(s, n)) - float(np.linalg.norm(s))) < 1e-12


def _m_coh(F):
    def rev(rho, deph):
        try:
            return relent_bits(deph, rho)
        except Exception:
            return float("nan")
    F.coherence_measure = rev


def _m_readout(F):
    F.readout = lambda S, n: S[0] + float(np.dot(S[1:], n))


def _m_hopf(F):
    F.hopf = lambda u0, u1: (2 * (u0.conj() * u1).re, -2 * (u0.conj() * u1).im, u0.normsq() - u1.normsq())


MUTANTS = [
    ("M1-a", "sign of S2 flipped in the matrix", _m_sign_s2, {"S1-00"}),
    ("M1-b", "determinant with 1/2 in place of 1/4", _m_det, {"S1-01"}),
    ("M1-c", "eigenvalues without the factor 1/2", _m_eigs, {"S1-03"}),
    ("M1-d", "cone condition turned round (r >= S0)", _m_psd, {"S1-04"}),
    ("M1-e", "the cone's surface counted as its inside", _m_region, {"S1-05"}),
    ("M1-f", "least value outside taken as minus the departure, not minus half", _m_departure, {"S1-06"}),
    ("M1-g", "Jones angle not doubled", _m_angle, {"S1-07"}),
    ("M1-h", "entropy in nats called bits", _m_nats, {"S1-08", "S1-09"}),
    ("M1-i", "zero gap claimed only for arrows pointing the same way as the axis", _m_gapzero, {"S1-09"}),
    ("M1-j", "relative entropy taken the wrong way round", _m_coh, {"S1-11"}),
    ("M1-k", "reading along an axis without the factor 1/2", _m_readout, {"S1-12"}),
    ("M1-l", "sign of the second Hopf coordinate flipped", _m_hopf, {"S1-02"}),
]
