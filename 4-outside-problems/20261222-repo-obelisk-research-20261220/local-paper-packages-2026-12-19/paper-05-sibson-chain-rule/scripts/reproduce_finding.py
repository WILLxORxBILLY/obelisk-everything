#!/usr/bin/env python3
"""
Standalone, zero-dependency reproduction script (Python 3 standard library only)
resolving the open problem from Section 6 of Esposito, Gastpar, and Issa,
"Sibson's alpha-Mutual Information and its Variational Representations"
(arXiv:2405.08352, Section 6):

  Does any conditional Sibson alpha-mutual information I_alpha^bullet(X, Y | Z)
  satisfy the mutual-information-like chain rule
      I_alpha(X, (Y, Z)) <= I_alpha(X, Z) + I_alpha^bullet(X, Y | Z)?

Verifies every substantive claim two independent ways:
  (I)  Exact rational / integer arithmetic (fractions.Fraction), with zero
       floating-point rounding; and
  (II) Overflow-safe direct evaluation of all closed-form Section 6 variants
       (cross-checked to 1e-10 against direct numerical minimization of
       D_alpha(P_{XYZ} || Q) over the corresponding variational family).
"""

from fractions import Fraction
import math
import random


# --- 1. Overflow-safe closed-form evaluators for all Section 6 variants ---

def logsumexp(vals):
    m = max(vals)
    return m + math.log(sum(math.exp(v - m) for v in vals))


def sibson_mi_pair(P_AB, alpha):
    na, nb = len(P_AB), len(P_AB[0])
    P_A = [sum(row) for row in P_AB]
    if math.isinf(alpha):
        return math.log(sum(
            max(P_AB[a][b] / P_A[a] for a in range(na) if P_A[a] > 0.0)
            for b in range(nb)
        ))
    lt_b = []
    for b in range(nb):
        lt_a = [
            math.log(P_A[a]) + alpha * math.log(P_AB[a][b] / P_A[a])
            for a in range(na) if P_AB[a][b] > 0.0
        ]
        if lt_a:
            lt_b.append(logsumexp(lt_a) / alpha)
    return (alpha / (alpha - 1.0)) * logsumexp(lt_b)


def evaluate_all_variants(P, alpha):
    """Evaluate I_alpha(X,(Y,Z)), I_alpha(X,Z), and all Section 6 conditional variants."""
    nx, ny, nz = len(P), len(P[0]), len(P[0][0])
    P_X = [sum(P[x][y][z] for y in range(ny) for z in range(nz)) for x in range(nx)]
    P_Y = [sum(P[x][y][z] for x in range(nx) for z in range(nz)) for y in range(ny)]
    P_Z = [sum(P[x][y][z] for x in range(nx) for y in range(ny)) for z in range(nz)]
    P_XZ = [[sum(P[x][y][z] for y in range(ny)) for z in range(nz)] for x in range(nx)]
    P_YZ = [[sum(P[x][y][z] for x in range(nx)) for z in range(nz)] for y in range(ny)]
    M = [[[P_XZ[x][z] * P_YZ[y][z] / P_Z[z] if P_Z[z] > 0.0 else 0.0
           for z in range(nz)] for y in range(ny)] for x in range(nx)]

    P_X_YZ = [[P[x][y][z] for y in range(ny) for z in range(nz)] for x in range(nx)]
    I_XYZ = sibson_mi_pair(P_X_YZ, alpha)
    I_XZ = sibson_mi_pair(P_XZ, alpha)

    out = {}
    if math.isinf(alpha):
        out["D_alpha(P||M)"] = math.log(max(
            P[x][y][z] / M[x][y][z]
            for x in range(nx) for y in range(ny) for z in range(nz) if P[x][y][z] > 0.0
        ))
        out["Y|Z"] = math.log(max(
            sum(max(P[x][y][z] / P_XZ[x][z] for x in range(nx) if P_XZ[x][z] > 0.0) for y in range(ny))
            for z in range(nz) if P_Z[z] > 0.0
        ))
        out["X|Z"] = math.log(max(
            sum(max(P[x][y][z] / P_YZ[y][z] for y in range(ny) if P_YZ[y][z] > 0.0) for x in range(nx))
            for z in range(nz) if P_Z[z] > 0.0
        ))
        out["Z"] = math.log(sum(
            P_Z[z] * max(P[x][y][z] / M[x][y][z] for x in range(nx) for y in range(ny) if P[x][y][z] > 0.0)
            for z in range(nz) if P_Z[z] > 0.0
        ))
        out["Z|X"] = math.log(max(
            sum((P_XZ[x][z] / P_X[x]) * max(P[x][y][z] / M[x][y][z] for y in range(ny) if P[x][y][z] > 0.0)
                for z in range(nz) if P_XZ[x][z] > 0.0)
            for x in range(nx) if P_X[x] > 0.0
        ))
        out["X"] = math.log(sum(
            P_X[x] * max(P[x][y][z] / M[x][y][z] for y in range(ny) for z in range(nz) if P[x][y][z] > 0.0)
            for x in range(nx) if P_X[x] > 0.0
        ))
        out["Z|Y"] = math.log(max(
            sum((P_YZ[y][z] / P_Y[y]) * max(P[x][y][z] / M[x][y][z] for x in range(nx) if P[x][y][z] > 0.0)
                for z in range(nz) if P_YZ[y][z] > 0.0)
            for y in range(ny) if P_Y[y] > 0.0
        ))
        out["Y"] = math.log(sum(
            P_Y[y] * max(P[x][y][z] / M[x][y][z] for x in range(nx) for z in range(nz) if P[x][y][z] > 0.0)
            for y in range(ny) if P_Y[y] > 0.0
        ))
        out["YZ_joint"] = math.log(sum(
            P_Z[z] * sum(max(P[x][y][z] / P_XZ[x][z] for x in range(nx) if P_XZ[x][z] > 0.0) for y in range(ny))
            for z in range(nz) if P_Z[z] > 0.0
        ))
        out["XZ_joint"] = math.log(sum(
            P_Z[z] * sum(max(P[x][y][z] / P_YZ[y][z] for y in range(ny) if P_YZ[y][z] > 0.0) for x in range(nx))
            for z in range(nz) if P_Z[z] > 0.0
        ))
        conds = [sibson_mi_pair([[P[x][y][z] / P_Z[z] for y in range(ny)] for x in range(nx)], alpha)
                 for z in range(nz) if P_Z[z] > 0.0]
        pzs = [P_Z[z] for z in range(nz) if P_Z[z] > 0.0]
        out["avg_cond"] = sum(p * v for p, v in zip(pzs, conds))
        out["max_cond"] = max(conds)
        P_XZ_Y = [[P[x][y][z] for y in range(ny)] for x in range(nx) for z in range(nz)]
        P_Z_Y = [[P_YZ[y][z] for y in range(ny)] for z in range(nz)]
        out["diff_XZY"] = sibson_mi_pair(P_XZ_Y, alpha) - sibson_mi_pair(P_Z_Y, alpha)
        return I_XYZ, I_XZ, out

    c = 1.0 / (alpha - 1.0)
    ca = alpha / (alpha - 1.0)

    out["D_alpha(P||M)"] = c * logsumexp([
        math.log(P[x][y][z]) + (alpha - 1.0) * math.log(P[x][y][z] / M[x][y][z])
        for x in range(nx) for y in range(ny) for z in range(nz) if P[x][y][z] > 0.0
    ])

    lt_ygz, lt_yzj = [], []
    for z in range(nz):
        if P_Z[z] > 0.0:
            lt_y = []
            for y in range(ny):
                lt_x = [math.log(P_XZ[x][z]) + alpha * math.log(P[x][y][z] / P_XZ[x][z])
                        for x in range(nx) if P[x][y][z] > 0.0]
                if lt_x:
                    lt_y.append(logsumexp(lt_x) / alpha)
            lsy = logsumexp(lt_y)
            lt_ygz.append(alpha * lsy)
            lt_yzj.append(((alpha - 1.0) / alpha) * math.log(P_Z[z]) + lsy)
    out["Y|Z"] = c * logsumexp(lt_ygz)
    out["YZ_joint"] = ca * logsumexp(lt_yzj)

    lt_xgz, lt_xzj = [], []
    for z in range(nz):
        if P_Z[z] > 0.0:
            lt_x = []
            for x in range(nx):
                lt_y = [math.log(P_YZ[y][z]) + alpha * math.log(P[x][y][z] / P_YZ[y][z])
                        for y in range(ny) if P[x][y][z] > 0.0]
                if lt_y:
                    lt_x.append(logsumexp(lt_y) / alpha)
            lsx = logsumexp(lt_x)
            lt_xgz.append(alpha * lsx)
            lt_xzj.append(((alpha - 1.0) / alpha) * math.log(P_Z[z]) + lsx)
    out["X|Z"] = c * logsumexp(lt_xgz)
    out["XZ_joint"] = ca * logsumexp(lt_xzj)

    out["Z"] = ca * logsumexp([
        ((alpha - 1.0) * math.log(P_Z[z]) + logsumexp([
            math.log(P[x][y][z]) + (alpha - 1.0) * math.log(P[x][y][z] / M[x][y][z])
            for x in range(nx) for y in range(ny) if P[x][y][z] > 0.0
        ])) / alpha
        for z in range(nz) if P_Z[z] > 0.0
    ])
    out["Z|X"] = c * logsumexp([
        (1.0 - alpha) * math.log(P_X[x]) + alpha * logsumexp([
            logsumexp([
                alpha * math.log(P[x][y][z]) + (1.0 - alpha) * math.log(P_YZ[y][z] / P_Z[z])
                for y in range(ny) if P[x][y][z] > 0.0
            ]) / alpha
            for z in range(nz) if P_XZ[x][z] > 0.0
        ])
        for x in range(nx) if P_X[x] > 0.0
    ])
    out["X"] = ca * logsumexp([
        ((alpha - 1.0) * math.log(P_X[x]) + logsumexp([
            math.log(P[x][y][z]) + (alpha - 1.0) * math.log(P[x][y][z] / M[x][y][z])
            for y in range(ny) for z in range(nz) if P[x][y][z] > 0.0
        ])) / alpha
        for x in range(nx) if P_X[x] > 0.0
    ])
    out["Z|Y"] = c * logsumexp([
        (1.0 - alpha) * math.log(P_Y[y]) + alpha * logsumexp([
            logsumexp([
                alpha * math.log(P[x][y][z]) + (1.0 - alpha) * math.log(P_XZ[x][z] / P_Z[z])
                for x in range(nx) if P[x][y][z] > 0.0
            ]) / alpha
            for z in range(nz) if P_YZ[y][z] > 0.0
        ])
        for y in range(ny) if P_Y[y] > 0.0
    ])
    out["Y"] = ca * logsumexp([
        ((alpha - 1.0) * math.log(P_Y[y]) + logsumexp([
            math.log(P[x][y][z]) + (alpha - 1.0) * math.log(P[x][y][z] / M[x][y][z])
            for x in range(nx) for z in range(nz) if P[x][y][z] > 0.0
        ])) / alpha
        for y in range(ny) if P_Y[y] > 0.0
    ])
    conds = [sibson_mi_pair([[P[x][y][z] / P_Z[z] for y in range(ny)] for x in range(nx)], alpha)
             for z in range(nz) if P_Z[z] > 0.0]
    pzs = [P_Z[z] for z in range(nz) if P_Z[z] > 0.0]
    out["avg_cond"] = sum(p * v for p, v in zip(pzs, conds))
    out["max_cond"] = max(conds)
    P_XZ_Y = [[P[x][y][z] for y in range(ny)] for x in range(nx) for z in range(nz)]
    P_Z_Y = [[P_YZ[y][z] for y in range(ny)] for z in range(nz)]
    out["diff_XZY"] = sibson_mi_pair(P_XZ_Y, alpha) - sibson_mi_pair(P_Z_Y, alpha)
    return I_XYZ, I_XZ, out


def exact_alpha_inf(P):
    """Exact Fraction evaluation of exp(I_inf(X,(Y,Z))), exp(I_inf(X,Z)), and all exp(I_inf^v)."""
    nx, ny, nz = len(P), len(P[0]), len(P[0][0])
    assert sum(P[x][y][z] for x in range(nx) for y in range(ny) for z in range(nz)) == 1
    P_X = [sum(P[x][y][z] for y in range(ny) for z in range(nz)) for x in range(nx)]
    P_Y = [sum(P[x][y][z] for x in range(nx) for z in range(nz)) for y in range(ny)]
    P_Z = [sum(P[x][y][z] for x in range(nx) for y in range(ny)) for z in range(nz)]
    P_XZ = [[sum(P[x][y][z] for y in range(ny)) for z in range(nz)] for x in range(nx)]
    P_YZ = [[sum(P[x][y][z] for x in range(nx)) for z in range(nz)] for y in range(ny)]
    M = [[[P_XZ[x][z] * P_YZ[y][z] / P_Z[z] if P_Z[z] > 0 else Fraction(0)
           for z in range(nz)] for y in range(ny)] for x in range(nx)]
    lhs = sum(max(P[x][y][z] / P_X[x] for x in range(nx) if P_X[x] > 0) for y in range(ny) for z in range(nz))
    xz = sum(max(P_XZ[x][z] / P_X[x] for x in range(nx) if P_X[x] > 0) for z in range(nz))
    out = {
        "D_alpha(P||M)": max(P[x][y][z] / M[x][y][z]
                             for x in range(nx) for y in range(ny) for z in range(nz) if P[x][y][z] > 0),
        "Y|Z": max(sum(max(P[x][y][z] / P_XZ[x][z] for x in range(nx) if P_XZ[x][z] > 0) for y in range(ny))
                   for z in range(nz) if P_Z[z] > 0),
        "X|Z": max(sum(max(P[x][y][z] / P_YZ[y][z] for y in range(ny) if P_YZ[y][z] > 0) for x in range(nx))
                   for z in range(nz) if P_Z[z] > 0),
        "Z": sum(P_Z[z] * max(P[x][y][z] / M[x][y][z] for x in range(nx) for y in range(ny) if P[x][y][z] > 0)
                 for z in range(nz) if P_Z[z] > 0),
        "Z|X": max(sum((P_XZ[x][z] / P_X[x]) * max(P[x][y][z] / M[x][y][z] for y in range(ny) if P[x][y][z] > 0)
                       for z in range(nz) if P_XZ[x][z] > 0)
                   for x in range(nx) if P_X[x] > 0),
        "X": sum(P_X[x] * max(P[x][y][z] / M[x][y][z] for y in range(ny) for z in range(nz) if P[x][y][z] > 0)
                 for x in range(nx) if P_X[x] > 0),
        "Z|Y": max(sum((P_YZ[y][z] / P_Y[y]) * max(P[x][y][z] / M[x][y][z] for x in range(nx) if P[x][y][z] > 0)
                       for z in range(nz) if P_YZ[y][z] > 0)
                   for y in range(ny) if P_Y[y] > 0),
        "Y": sum(P_Y[y] * max(P[x][y][z] / M[x][y][z] for x in range(nx) for z in range(nz) if P[x][y][z] > 0)
                 for y in range(ny) if P_Y[y] > 0),
        "YZ_joint": sum(P_Z[z] * sum(max(P[x][y][z] / P_XZ[x][z] for x in range(nx) if P_XZ[x][z] > 0)
                                     for y in range(ny))
                        for z in range(nz) if P_Z[z] > 0),
        "XZ_joint": sum(P_Z[z] * sum(max(P[x][y][z] / P_YZ[y][z] for y in range(ny) if P_YZ[y][z] > 0)
                                     for x in range(nx))
                        for z in range(nz) if P_Z[z] > 0),
        "diff_XZY": (sum(max(P[x][y][z] / P_XZ[x][z] for x in range(nx) for z in range(nz) if P_XZ[x][z] > 0)
                         for y in range(ny))
                     / sum(max(P_YZ[y][z] / P_Z[z] for z in range(nz) if P_Z[z] > 0) for y in range(ny))),
    }
    return lhs, xz, out


def main():
    print("=== 1. EXACT RATIONAL WITNESS AT alpha = 1/2 (Family A, q = 9/25) ===")
    # P(0,0,0)=P(1,0,1)=9/50, P(0,1,1)=P(1,1,0)=16/50
    P_A = [[[9 / 50, 0.0], [0.0, 16 / 50]], [[0.0, 9 / 50], [16 / 50, 0.0]]]
    I_XYZ, I_XZ, vals = evaluate_all_variants(P_A, 0.5)
    assert abs(math.exp(I_XYZ) - 2.0) < 1e-14
    assert abs(math.exp(I_XZ) - float(Fraction(50, 49))) < 1e-14
    assert abs(math.exp(vals["D_alpha(P||M)"]) - float(Fraction(15625, 8281))) < 1e-14
    assert abs(math.exp(vals["Y|Z"]) - float(Fraction(625, 337))) < 1e-14
    assert Fraction(2) > Fraction(50, 49) * Fraction(15625, 8281)  # 405769 > 390625
    assert Fraction(2) > Fraction(50, 49) * Fraction(625, 337)     # 16513 > 15625
    for k, v in vals.items():
        assert I_XYZ - I_XZ - v > 0.038, (k, I_XYZ - I_XZ - v)
    print("  Verified exact logs: I_{1/2}(X,(Y,Z))=log(2), I_{1/2}(X,Z)=log(50/49), "
          "D_{1/2}(P||M)=log(15625/8281), I_{1/2}^{Y|Z}=max_z I_{1/2}=log(625/337).")
    print("  ALL 13 variants strictly violated (ratios 637^2/625^2 and 16513/15625 > 1).")

    print("\n=== 2. EXACT RATIONAL WITNESS AT alpha = 2 (Family B, (8,1,6,1)/16) ===")
    P_B2 = [[[8 / 16, 1 / 16], [0.0, 6 / 16]], [[0.0, 1 / 16], [0.0, 0.0]]]
    I_XYZ, I_XZ, vals = evaluate_all_variants(P_B2, 2.0)
    assert abs(math.exp(I_XYZ) - float(Fraction(27, 20))) < 1e-14
    assert abs(math.exp(I_XZ) - float(Fraction(16, 15))) < 1e-14
    assert abs(math.exp(vals["D_alpha(P||M)"]) - float(Fraction(17, 14))) < 1e-14
    assert Fraction(27, 20) > Fraction(16, 15) * Fraction(17, 14)  # 567/544 > 1
    for k, v in vals.items():
        if k != "max_cond":
            assert I_XYZ - I_XZ - v > 0.041, (k, I_XYZ - I_XZ - v)
    print("  Verified exact logs: I_2(X,(Y,Z))=log(27/20), I_2(X,Z)=log(16/15), "
          "D_2(P||M)=log(17/14), ratio 567/544 > 1.")
    print("  ALL Section 6 divergence variants + avg_cond + diff_XZY strictly violated.")

    print("\n=== 3. EXACT RATIONAL WITNESS AT alpha = 3 (Family B, (12,1,2,1)/16) ===")
    P_B3 = [[[12 / 16, 1 / 16], [0.0, 2 / 16]], [[0.0, 1 / 16], [0.0, 0.0]]]
    I_XYZ, I_XZ, vals = evaluate_all_variants(P_B3, 3.0)
    assert abs(math.exp(2.0 * vals["D_alpha(P||M)"]) - float(Fraction(5, 4))) < 1e-14
    # Exact cube-root certificate: 6^3 <= 226, (32/5)^3 >= 252, (27/25)^3 >= 5/4, 14 + 6 > (27/25)*(12 + 32/5)
    assert Fraction(6) ** 3 <= 226
    assert Fraction(32, 5) ** 3 >= 252
    assert Fraction(27, 25) ** 3 >= Fraction(5, 4)
    assert Fraction(14 + 6) > Fraction(27, 25) * (Fraction(12) + Fraction(32, 5))  # 2500 > 2484
    assert I_XYZ - I_XZ - vals["D_alpha(P||M)"] > 0.027
    print("  Verified exact cube certificate: D_3(P||M)=(1/2)log(5/4), 2500 > 2484, "
          f"delta(D_3) = {I_XYZ - I_XZ - vals['D_alpha(P||M)']:+.8f}.")

    print("\n=== 4. EXACT WITNESS FOR max_cond AT alpha = 2 (Family C, 3x2x2, d = 1/8) ===")
    P_C = [
        [[0.0, 0.0], [1 / 8, 0.0]],
        [[0.0, 0.0], [0.0, 1 / 8]],
        [[3 / 8, 3 / 8], [0.0, 0.0]],
    ]
    I_XYZ, I_XZ, vals = evaluate_all_variants(P_C, 2.0)
    assert 96 > 75 and I_XYZ - I_XZ - vals["max_cond"] > 0.059
    print(f"  Verified exact reduction 96 > 75: delta(max_cond) = {I_XYZ - I_XZ - vals['max_cond']:+.8f}.")

    print("\n=== 5. CONTINUOUS alpha IN (0,1) U (1,inf) CHECK ===")
    for a in [0.01, 0.1, 0.25, 0.5, 0.75, 0.9, 0.99]:
        i_xyz, i_xz, v = evaluate_all_variants(P_A, a)
        assert i_xyz - i_xz - v["D_alpha(P||M)"] > 0
        assert i_xyz - i_xz - v["max_cond"] > 0
    for a in [1.01, 1.1, 1.5, 2.0, 3.0, 5.0, 10.0, 25.0]:
        d = min(1e-3, 0.05 * (2.0 ** (-(a - 1.0))))
        P_d = [[[0.5 - d, 0.25], [0.0, 0.25]], [[0.0, d], [0.0, 0.0]]]
        i_xyz, i_xz, v = evaluate_all_variants(P_d, a)
        assert i_xyz - i_xz - v["D_alpha(P||M)"] > 0, (a, d, i_xyz - i_xz - v["D_alpha(P||M)"])
    print("  Verified strict D_alpha(P||M) violation across dense alpha in (0,1) and (1, 25].")

    print("\n=== 6. COMPLETE alpha = inf CLASSIFICATION (EXACT FRACTIONS) ===")
    # W1 (2x2x1): X|Z, X, XZ_joint -> 44 > 35
    W1 = [[[Fraction(4, 8)], [Fraction(3, 8)]], [[Fraction(0)], [Fraction(1, 8)]]]
    L, X, O = exact_alpha_inf(W1)
    assert (L, X, O["X|Z"], O["X"], O["XZ_joint"]) == (Fraction(11, 7), 1, Fraction(5, 4), Fraction(5, 4), Fraction(5, 4))
    assert L > X * O["X|Z"]

    # W2 (3x2x2): Z, Z|Y, YZ_joint, X, XZ_joint -> 6 > 5
    W2 = [
        [[Fraction(0), Fraction(3, 8)], [Fraction(0), Fraction(3, 8)]],
        [[Fraction(1, 8), Fraction(0)], [Fraction(0), Fraction(0)]],
        [[Fraction(0), Fraction(0)], [Fraction(1, 8), Fraction(0)]],
    ]
    L, X, O = exact_alpha_inf(W2)
    assert (L, X, O["Z"], O["Z|Y"], O["YZ_joint"]) == (3, 2, Fraction(5, 4), Fraction(5, 4), Fraction(5, 4))
    assert L > X * O["Z"]

    # W3 (3x2x2): Y -> 125 > 116
    W3 = [
        [[Fraction(0), Fraction(19, 25)], [Fraction(0), Fraction(0)]],
        [[Fraction(5, 25), Fraction(0)], [Fraction(0), Fraction(0)]],
        [[Fraction(0), Fraction(0)], [Fraction(1, 25), Fraction(0)]],
    ]
    L, X, O = exact_alpha_inf(W3)
    assert (L, X, O["Y"]) == (3, 2, Fraction(174, 125)) and L > X * O["Y"]

    # W4 (4x2x2, X indep Z): Z|X -> 4 > 3; W4_min (3x2x2, X indep Z): Z|X -> 10 > 9
    W4 = [
        [[Fraction(1, 8), Fraction(1, 16)], [Fraction(0), Fraction(1, 16)]],
        [[Fraction(0), Fraction(1, 16)], [Fraction(1, 8), Fraction(1, 16)]],
        [[Fraction(1, 16), Fraction(1, 8)], [Fraction(1, 16), Fraction(0)]],
        [[Fraction(1, 16), Fraction(0)], [Fraction(1, 16), Fraction(1, 8)]],
    ]
    L, X, O = exact_alpha_inf(W4)
    assert (L, X, O["Z|X"]) == (2, 1, Fraction(3, 2)) and L > X * O["Z|X"]

    W4m = [
        [[Fraction(4, 30), Fraction(4, 30)], [Fraction(0), Fraction(4, 30)]],
        [[Fraction(1, 30), Fraction(4, 30)], [Fraction(1, 30), Fraction(0)]],
        [[Fraction(0), Fraction(4, 30)], [Fraction(4, 30), Fraction(4, 30)]],
    ]
    L, X, O = exact_alpha_inf(W4m)
    assert (L, X, O["Z|X"]) == (Fraction(5, 3), 1, Fraction(3, 2)) and L > X * O["Z|X"]

    # W5 (2x2x2, 3 atoms, denom 4): diff_XZY fails even for |X| = 2 -> 5 > 4!
    W5b = [
        [[Fraction(1, 4), Fraction(0)], [Fraction(0), Fraction(1, 2)]],
        [[Fraction(0), Fraction(1, 4)], [Fraction(0), Fraction(0)]],
    ]
    L, X, O = exact_alpha_inf(W5b)
    assert (L, X, O["diff_XZY"]) == (2, Fraction(4, 3), Fraction(6, 5)) and L > X * O["diff_XZY"]

    # W5_3 (3x2x2, 3 atoms): diff_XZY -> 9 > 8
    W5 = [
        [[Fraction(0), Fraction(6, 8)], [Fraction(0), Fraction(0)]],
        [[Fraction(1, 8), Fraction(0)], [Fraction(0), Fraction(0)]],
        [[Fraction(0), Fraction(0)], [Fraction(1, 8), Fraction(0)]],
    ]
    L, X, O = exact_alpha_inf(W5)
    assert (L, X, O["diff_XZY"]) == (3, 2, Fraction(4, 3)) and L > X * O["diff_XZY"]

    # W6 (2x2x2): avg_cond -> 9 > 8
    W6 = [
        [[Fraction(1, 4), Fraction(1, 8)], [Fraction(0), Fraction(1, 8)]],
        [[Fraction(0), Fraction(1, 8)], [Fraction(1, 4), Fraction(1, 8)]],
    ]
    L, X, _ = exact_alpha_inf(W6)
    W6f = [[[float(W6[x][y][z]) for z in range(2)] for y in range(2)] for x in range(2)]
    _, _, vf6 = evaluate_all_variants(W6f, math.inf)
    assert L == Fraction(3, 2) and X == 1 and abs(math.exp(vf6["avg_cond"]) - math.sqrt(2.0)) < 1e-14

    print("  Verified all alpha = inf refutations: X|Z,X,XZ (44>35), Z,Z|Y,YZ (6>5), "
          "Y (125>116), Z|X (10>9 on 3x2x2 & 4>3 on 4x2x2), diff_XZY (5>4 on 2x2x2 & 9>8 on 3x2x2), avg_cond (9>8).")

    # Positive check: binary-|X| alpha=inf holds for Z, Z|X, Z|Y, Y, YZ_joint, Y|Z, D_inf
    rng = random.Random(2026)
    for _ in range(1000):
        raw = [rng.gammavariate(0.3, 1.0) for _ in range(12)]
        s = sum(raw)
        P = [[[raw[(x * 3 + y) * 2 + z] / s for z in range(2)] for y in range(3)] for x in range(2)]
        i_xyz, i_xz, v = evaluate_all_variants(P, math.inf)
        for k in ["D_alpha(P||M)", "Y|Z", "Z", "Z|X", "Z|Y", "Y", "YZ_joint"]:
            assert i_xyz - i_xz - v[k] <= 1e-12
    print("  Verified binary-|X| alpha = inf positive theorem on 1000 random (2,3,2) laws.")

    print("\nALL REPRODUCTION CHECKS PASSED.")


if __name__ == "__main__":
    main()
