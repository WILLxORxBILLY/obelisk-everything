"""tracker #240 (intake under #237). Reviewer (starscream) checks of Theorems 2 and 3 of the cross-lane synthesis.
Agent-written; adopts nothing.  Independent code.

Theorem 2 (binary-delay chain):
  (a) EXACT (Fractions): the bit Gram identity B B^T = 2^(m-2) (I + J) for m = 2..8, so Sigma = (1/4) B B^T has
      eigenvalues 2^(m-4)(m+1) once and 2^(m-4) (m-1 times): checked by exact eigenvector equations.
  (b) FLOAT: at finite s (s cells per slot, rate s per step), the slot-occupation matrix S[i,k] =
      P(particle in slot k at t_i = i + 1/2) from Poisson(s t_i) counts; the finite-s lower bound that the proof
      actually yields is  (1/m) * sum_{i>r} lambda_i(Sigma_s),  Sigma_s = (1/4) (S B)(S B)^T  (B: m x 2^m bits).
      Printed against the sharp-slot value (m - r) 2^(m-4) / m.  Shows how large s must be: the "-delta".
Theorem 3 (sharp front):
  (c) EXACT (Fractions): the integral comparison sum_{k=r+1}^K (k-1/2)^-2 >= 1/(r+1/2) - 1/(K+1/2), K <= 80.
  (d) FLOAT: singular values of the K x K upper-triangular ones matrix against 1/(2 sin((2k-1) pi/(4K+2))).
Run: /Users/will/Developer/obelisk/package/.venv/bin/python3 -I synthesis_thm2_thm3.py
"""
import sys
from fractions import Fraction as F

import numpy as np
from scipy.stats import poisson

FAIL = []


def check(name, ok):
    print(("  ok   " if ok else "  FAIL ") + name)
    if not ok:
        FAIL.append(name)


def bits(m):
    return [[(x >> i) & 1 for x in range(2 ** m)] for i in range(m)]


def part_a():
    print("== (a) exact bit Gram identity and spectrum ==")
    for m in range(2, 9):
        B = bits(m)
        G = [[sum(B[i][x] * B[j][x] for x in range(2 ** m)) for j in range(m)] for i in range(m)]
        target = [[2 ** (m - 2) * (2 if i == j else 1) for j in range(m)] for i in range(m)]
        ok = G == target
        # eigenvectors: all-ones (eigenvalue of I+J is m+1), e_1 - e_k (eigenvalue 1)
        Sig = [[F(g, 4) for g in row] for row in G]
        one = [F(1)] * m
        ok1 = all(sum(Sig[i][j] * one[j] for j in range(m)) == F(2 ** m, 16) * (m + 1) for i in range(m))
        ok2 = True
        for k in range(1, m):
            v = [F(0)] * m; v[0] = F(1); v[k] = F(-1)
            lam = F(2 ** m, 16)
            ok2 &= all(sum(Sig[i][j] * v[j] for j in range(m)) == lam * v[i] for i in range(m))
        check(f"m={m}: B B^T = 2^(m-2)(I+J); Sigma eigenpairs exact", ok and ok1 and ok2)


def part_b():
    print("== (b) finite s: the bound the proof yields, against the sharp-slot value ==")
    for m in (4, 8):
        B = np.array(bits(m), float)
        for s in (5, 20, 100, 1000, 20000):
            S = np.zeros((m, m))
            for i in range(m):
                t = i + 0.5
                mu = s * t
                for k in range(m):
                    S[i, k] = poisson.cdf((k + 1) * s - 1, mu) - (poisson.cdf(k * s - 1, mu) if k > 0 else 0.0)
            Y = S @ B
            Sig = 0.25 * Y @ Y.T
            lam = np.sort(np.linalg.eigvalsh(Sig))[::-1]
            row = []
            for r in (1, m // 2, m - 1):
                fin = lam[r:].sum() / m
                lim = (m - r) * 2 ** (m - 4) / m
                row.append(f"r={r}: {fin / lim:.4f}")
            print(f"   m={m} s={s:6d}: finite-s bound / sharp-slot value  " + "  ".join(row))
    print("   (at small s the finite-chain bound is far below the limit; the theorem's '-delta' is not quantified)")


def part_c():
    print("== (c) exact integral comparison ==")
    ok = True
    for K in range(2, 81):
        for r in range(1, K):
            lhs = sum((F(1) / (F(2 * k - 1, 2) ** 2) for k in range(r + 1, K + 1)), F(0))
            rhs = F(1) / F(2 * r + 1, 2) - F(1) / F(2 * K + 1, 2)
            ok &= lhs >= rhs
    check("sum_{k=r+1}^K (k-1/2)^-2 >= 1/(r+1/2) - 1/(K+1/2) for all 1 <= r < K <= 80", ok)


def part_d():
    print("== (d) singular values of the summation matrix (floats) ==")
    worst = 0.0
    for K in (5, 17, 64, 200):
        U = np.triu(np.ones((K, K)))
        sv = np.sort(np.linalg.svd(U, compute_uv=False))[::-1]
        f = np.array([1 / (2 * np.sin((2 * k - 1) * np.pi / (4 * K + 2))) for k in range(1, K + 1)])
        worst = max(worst, float(np.max(np.abs(sv - f) / f)))
    check(f"sigma_k(U) = 1/(2 sin((2k-1)pi/(4K+2))) to relative {worst:.1e}", worst < 1e-10)


def main():
    part_a(); part_b(); part_c(); part_d()
    print("\nRESULT:", "ALL AS EXPECTED" if not FAIL else f"{len(FAIL)} UNEXPECTED: {FAIL}")
    return 0 if not FAIL else 1


if __name__ == "__main__":
    sys.exit(main())
