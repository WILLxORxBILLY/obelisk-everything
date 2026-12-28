"""Certified observation ranks for Theorem R4 on the 8-cell ring (theory/dynamics/reciprocal-observer.md).

The claim: with G the 8-cell ring Gram matrix (1 on the diagonal, c = 1/4 to each neighbour) and the
coherent-bridge readings Re((S e^{-i s omega S} a)_j), S = sqrt(G), over the 16 real dimensions of
the state a, the observation rank is 10 for sensor {0}, 10 for {0, 4}, 14 for {0, 2} and 16 for
{0, 1}. Until now this rested on a hand proof plus a floating-point SVD with a tolerance
(engine/coherent_bridge/test_reciprocal.py).

This script proves each rank exactly, by two bounds that meet:

  Upper bound (exact arithmetic in Q(sqrt 2), no floating point). Every real eigenvector w of G
  that vanishes on all sensors gives two kernel directions, a = w and a = i w: G w = lambda w
  implies f(G) w = f(lambda) w for every f, so every reading at a sensor is f(lambda) w_j = 0 at
  every stage and every omega. The ring's eigenvectors are cos / sin harmonics with entries in
  Q(sqrt 2); the script finds those vanishing on the sensors, checks G w = lambda w exactly, and
  checks the eigenvalues of different harmonics are distinct (so the vectors are independent).
  Hence rank <= 16 - 2 * (number of such vectors).

  Lower bound (interval arithmetic, python-flint / Arb, 200 bits). The readings at integer stages
  s = 1..T are computed as rigorous enclosures from the exact spectral form
  S e^{-i s omega S} = sum_k sqrt(lambda_k) e^{-i s omega sqrt(lambda_k)} P_k (P_k the DFT
  projectors). For k chosen rows, the Gram determinant det(R R^T) is enclosed in an interval that
  excludes 0, so those rows are linearly independent: rank >= k.

Run: PYTHONPATH=. .venv/bin/python lab/arb_sensor_rank_certificate/run.py
"""
from __future__ import annotations

import json
import sys
from fractions import Fraction as Fr
from pathlib import Path

import numpy as np
from flint import acb, arb, arb_mat, ctx

# Deliberately no engine import: this certifies a theorem, it does not build an Obelisk arm, and the
# lab gate treats any import of engine.coherent_bridge.reciprocal as an arm. The engine's float
# observation_rank was compared on the same stages when this was written (10, 10, 14, 16).

OUT = Path(__file__).resolve().parent / "results.json"
M = 8
C = Fr(1, 4)
OMEGA = 1  # observation_rank's default; the upper bound holds for every omega
STAGES = list(range(1, 13))
PREC = 200
CASES = {"one sensor {0}": [0], "opposite {0, 4}": [0, 4], "cells {0, 2}": [0, 2], "adjacent {0, 1}": [0, 1]}
CLAIMED = {"one sensor {0}": 10, "opposite {0, 4}": 10, "cells {0, 2}": 14, "adjacent {0, 1}": 16}


# ----------------------------------------------------------------------------- exact Q(sqrt 2)


class Q2:
    """a + b sqrt(2) with rational a, b."""

    def __init__(self, a=0, b=0):
        self.a, self.b = Fr(a), Fr(b)

    def __add__(self, o):
        return Q2(self.a + o.a, self.b + o.b)

    def __sub__(self, o):
        return Q2(self.a - o.a, self.b - o.b)

    def __mul__(self, o):
        if not isinstance(o, Q2):
            o = Q2(o)
        return Q2(self.a * o.a + 2 * self.b * o.b, self.a * o.b + self.b * o.a)

    def __neg__(self):
        return Q2(-self.a, -self.b)

    def is_zero(self) -> bool:
        return self.a == 0 and self.b == 0  # sqrt 2 is irrational, so this is exact

    def __eq__(self, o):
        return (self - o).is_zero()

    def __repr__(self):
        return f"{self.a}+{self.b}*sqrt2"


HALF_SQRT2 = Q2(0, Fr(1, 2))
SIN8 = [Q2(0), HALF_SQRT2, Q2(1), HALF_SQRT2, Q2(0), -HALF_SQRT2, Q2(-1), -HALF_SQRT2]  # sin(pi t / 4)
COS8 = [Q2(1), HALF_SQRT2, Q2(0), -HALF_SQRT2, Q2(-1), -HALF_SQRT2, Q2(0), HALF_SQRT2]  # cos(pi t / 4)


def g_times(w):
    """Exact G w for the ring Gram matrix: w_j + c (w_{j-1} + w_{j+1})."""
    return [w[j] + (w[(j - 1) % M] + w[(j + 1) % M]) * Q2(C) for j in range(M)]


def eigenvalue(k: int) -> Q2:
    return Q2(1) + COS8[k % M] * Q2(2 * C)  # 1 + 2c cos(2 pi k / 8)


def harmonic(kind: str, k: int):
    table = COS8 if kind == "cos" else SIN8
    return [table[(k * j) % M] for j in range(M)]


def blind_vectors(sensors):
    """Real eigenvectors of G vanishing on every sensor, one harmonic k at a time (exact)."""
    found = []
    for k in range(M // 2 + 1):
        basis = [harmonic("cos", k)] + ([harmonic("sin", k)] if 0 < k < M // 2 else [])
        rows = [[b[j] for b in basis] for j in sensors]
        if len(basis) == 1:
            cands = [basis[0]] if all(r[0].is_zero() for r in rows) else []
        elif all(x.is_zero() for r in rows for x in r):
            cands = basis
        else:
            p, q = next(r for r in rows if not (r[0].is_zero() and r[1].is_zero()))
            w = [basis[0][j] * (-q) + basis[1][j] * p for j in range(M)]  # null vector of that row
            cands = [w] if all((r[0] * (-q) + r[1] * p).is_zero() for r in rows) else []
        for w in cands:
            assert not all(x.is_zero() for x in w)
            assert all(w[j].is_zero() for j in sensors)
            lam = eigenvalue(k)
            assert all(gw == x * lam for gw, x in zip(g_times(w), w)), "G w = lambda w must hold exactly"
            found.append({"k": k, "lambda": repr(lam), "w": [repr(x) for x in w]})
    return found


# ----------------------------------------------------------------------------- Arb readings


def reading_rows_arb(sensors):
    """Rows [Re M_s[j, :], -Im M_s[j, :]] for s in STAGES, as Arb enclosures (M_s = S e^{-i s omega S})."""
    lam = [arb(1) + 2 * arb(C.numerator) / C.denominator * (2 * arb.pi() * k / M).cos() for k in range(M)]
    root = [x.sqrt() for x in lam]
    phase = [[acb(0, 2 * arb.pi() * k * d / M).exp() / M for d in range(M)] for k in range(M)]
    rows = []
    for s in STAGES:
        f = [root[k] * acb(0, -s * OMEGA * root[k]).exp() for k in range(M)]
        for j in sensors:
            entries = [sum((f[k] * phase[k][(j - l) % M] for k in range(M)), acb(0)) for l in range(M)]
            rows.append([e.real for e in entries] + [-e.imag for e in entries])
    return rows


def pick_rows(rows, target: int):
    """Choose `target` rows by pivoted Gram-Schmidt on midpoints (a heuristic; Arb certifies the choice)."""
    a = np.array([[float(x.mid()) for x in r] for r in rows])
    chosen, basis = [], []
    for _ in range(target):
        best, best_norm = None, 0.0
        for i, r in enumerate(a):
            if i in chosen:
                continue
            v = r.copy()
            for b in basis:
                v -= (v @ b) * b
            n = np.linalg.norm(v)
            if n > best_norm:
                best, best_norm = i, n
        v = a[best].copy()
        for b in basis:
            v -= (v @ b) * b
        basis.append(v / np.linalg.norm(v))
        chosen.append(best)
    return chosen


def main() -> None:
    ctx.prec = PREC
    lams = [eigenvalue(k) for k in range(M // 2 + 1)]
    distinct = all(not (lams[i] == lams[j]) for i in range(len(lams)) for j in range(i))
    assert distinct, "harmonic eigenvalues must be pairwise distinct"
    res = {"m": M, "c": str(C), "omega": OMEGA, "stages": STAGES, "precision_bits": PREC,
           "eigenvalues_exact": [repr(x) for x in lams], "eigenvalues_distinct": distinct, "cases": {}}
    all_ok = True
    for name, sensors in CASES.items():
        blind = blind_vectors(sensors)
        upper = 2 * M - 2 * len(blind)
        rows = reading_rows_arb(sensors)
        chosen = pick_rows(rows, upper)
        r = arb_mat([rows[i] for i in chosen])
        det = (r * r.transpose()).det()
        lower = upper if det > 0 else None  # det > 0 is True only if the whole enclosure is positive
        ok = lower == upper == CLAIMED[name]
        all_ok &= ok
        res["cases"][name] = {
            "sensors": sensors, "claimed_rank": CLAIMED[name], "blind_eigenvectors": blind,
            "upper_bound_exact": upper, "lower_bound_certified": lower,
            "gram_det_midpoint": det.mid().str(15, radius=False), "gram_det_radius": float(det.rad()),
            "rows_used": len(chosen), "rows_available": len(rows),
            "certified": ok,
        }
        print(f"{name:16s} exact upper {upper:2d} | Arb lower {lower} (det(R R^T) = {det.mid().str(6, radius=False)} "
              f"+/- {float(det.rad()):.1e}) "
              f"| claimed {CLAIMED[name]} -> {'CERTIFIED' if ok else 'NOT CERTIFIED'}")
    res["all_certified"] = all_ok
    OUT.write_text(json.dumps(res, indent=2) + "\n")
    print("ALL CERTIFIED" if all_ok else "SOME NOT CERTIFIED")


if __name__ == "__main__":
    main()
