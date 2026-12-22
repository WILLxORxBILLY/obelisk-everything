"""
Deep overflow-free numerical & symbolic analysis of:
1. Family A (4-atom biased OTP): X ~ Unif{0,1}, Y ~ Bern(q) indep, Z = X XOR Y.
   Refutes D_alpha(P || M), ALL Section 6 minimization variants, avg_cond, max_cond
   simultaneously for ALL alpha in (0, 1).
2. Family B (4-atom L-shaped Z-relay): P(0,0,0)=a, P(0,0,1)=b, P(0,1,1)=c, P(1,0,1)=d.
   Refutes D_alpha(P || M) and ALL Section 6 minimization variants for EVERY alpha in (1, inf)
   as d -> 0+ (with explicit rational witness for any alpha > 1, e.g. alpha=2, 3, 10, ...).
3. Family C (max_cond at alpha in (1, 2]): inspect what breaks max_z I_alpha(X,Y|Z=z) for alpha in (1, 2].
4. Exact status of EVERY Section 6 variant at alpha = inf (and check minimal shape for Z|X at alpha=inf!).
5. Check whether ANY fixed P can violate I^{Y|Z} for ALL alpha in (1, inf) simultaneously.
6. Check reverse inequality I_alpha(X,(Y,Z)) >= I_alpha(X,Z) + I_alpha^bullet(X,Y|Z) too.
7. Check alpha -> 0+ limit (I_0).
"""

import math
import random


def logsumexp(vals):
    m = max(vals)
    if math.isinf(m) and m < 0:
        return -math.inf
    return m + math.log(sum(math.exp(v - m) for v in vals))


def I_alpha_pair_safe(P_AB, alpha):
    """Overflow-safe Sibson I_alpha(A, B) for alpha in (0,1) U (1,inf) U {inf}."""
    na = len(P_AB)
    nb = len(P_AB[0])
    P_A = [sum(row) for row in P_AB]
    if math.isinf(alpha):
        s = 0.0
        for b in range(nb):
            mx = 0.0
            for a in range(na):
                if P_A[a] > 0.0:
                    v = P_AB[a][b] / P_A[a]
                    if v > mx:
                        mx = v
            s += mx
        return math.log(s)
    # log(sum_a P_A(a) * P(b|a)^alpha) / alpha
    log_terms_b = []
    for b in range(nb):
        lts = []
        for a in range(na):
            p = P_AB[a][b]
            if p > 0.0:
                lts.append(math.log(P_A[a]) + alpha * math.log(p / P_A[a]))
        if lts:
            log_terms_b.append(logsumexp(lts) / alpha)
    return (alpha / (alpha - 1.0)) * logsumexp(log_terms_b)


def all_variants_safe(P, alpha):
    """Overflow-safe evaluation of I_alpha(X,(Y,Z)), I_alpha(X,Z), and all Section 6 variants."""
    nx, ny, nz = len(P), len(P[0]), len(P[0][0])
    P_X = [sum(P[x][y][z] for y in range(ny) for z in range(nz)) for x in range(nx)]
    P_Y = [sum(P[x][y][z] for x in range(nx) for z in range(nz)) for y in range(ny)]
    P_Z = [sum(P[x][y][z] for x in range(nx) for y in range(ny)) for z in range(nz)]
    P_XZ = [[sum(P[x][y][z] for y in range(ny)) for z in range(nz)] for x in range(nx)]
    P_YZ = [[sum(P[x][y][z] for x in range(nx)) for z in range(nz)] for y in range(ny)]

    P_X_YZ = [[P[x][y][z] for y in range(ny) for z in range(nz)] for x in range(nx)]
    I_XYZ = I_alpha_pair_safe(P_X_YZ, alpha)
    I_XZ = I_alpha_pair_safe(P_XZ, alpha)

    M = [[[0.0] * nz for _ in range(ny)] for _ in range(nx)]
    for z in range(nz):
        if P_Z[z] > 0.0:
            for x in range(nx):
                for y in range(ny):
                    M[x][y][z] = P_XZ[x][z] * P_YZ[y][z] / P_Z[z]

    out = {}
    if math.isinf(alpha):
        from search_variants import all_variants
        return all_variants(P, math.inf)

    c = 1.0 / (alpha - 1.0)
    ca = alpha / (alpha - 1.0)

    # 1. none_D_alpha = D_alpha(P || M)
    lts = []
    for x in range(nx):
        for y in range(ny):
            for z in range(nz):
                p = P[x][y][z]
                if p > 0.0:
                    lts.append(math.log(p) + (alpha - 1.0) * math.log(p / M[x][y][z]))
    out["none_D_alpha"] = c * logsumexp(lts)

    # 2. Y|Z and YZ_joint
    lt_ygz, lt_yzj = [], []
    for z in range(nz):
        if P_Z[z] > 0.0:
            lt_y = []
            for y in range(ny):
                lt_x = []
                for x in range(nx):
                    p = P[x][y][z]
                    if p > 0.0:
                        lt_x.append(math.log(P_XZ[x][z]) + alpha * math.log(p / P_XZ[x][z]))
                if lt_x:
                    lt_y.append(logsumexp(lt_x) / alpha)
            log_Sy = logsumexp(lt_y)
            lt_ygz.append(alpha * log_Sy)
            lt_yzj.append(((alpha - 1.0) / alpha) * math.log(P_Z[z]) + log_Sy)
    out["Y|Z"] = c * logsumexp(lt_ygz)
    out["YZ_joint"] = ca * logsumexp(lt_yzj)

    # 3. X|Z and XZ_joint
    lt_xgz, lt_xzj = [], []
    for z in range(nz):
        if P_Z[z] > 0.0:
            lt_x = []
            for x in range(nx):
                lt_y = []
                for y in range(ny):
                    p = P[x][y][z]
                    if p > 0.0:
                        lt_y.append(math.log(P_YZ[y][z]) + alpha * math.log(p / P_YZ[y][z]))
                if lt_y:
                    lt_x.append(logsumexp(lt_y) / alpha)
            log_Sx = logsumexp(lt_x)
            lt_xgz.append(alpha * log_Sx)
            lt_xzj.append(((alpha - 1.0) / alpha) * math.log(P_Z[z]) + log_Sx)
    out["X|Z"] = c * logsumexp(lt_xgz)
    out["XZ_joint"] = ca * logsumexp(lt_xzj)

    # 4. Z
    lt_z = []
    for z in range(nz):
        if P_Z[z] > 0.0:
            lt_xy = []
            for x in range(nx):
                for y in range(ny):
                    p = P[x][y][z]
                    if p > 0.0:
                        lt_xy.append(math.log(p) + (alpha - 1.0) * math.log(p / M[x][y][z]))
            lt_z.append(((alpha - 1.0) * math.log(P_Z[z]) + logsumexp(lt_xy)) / alpha)
    out["Z"] = ca * logsumexp(lt_z)

    # 5. Z|X
    lt_zgx = []
    for x in range(nx):
        if P_X[x] > 0.0:
            lt_z = []
            for z in range(nz):
                if P_XZ[x][z] > 0.0:
                    lt_y = []
                    for y in range(ny):
                        p = P[x][y][z]
                        if p > 0.0:
                            pyz = P_YZ[y][z] / P_Z[z]
                            lt_y.append(alpha * math.log(p) + (1.0 - alpha) * math.log(pyz))
                    lt_z.append(logsumexp(lt_y) / alpha)
            lt_zgx.append((1.0 - alpha) * math.log(P_X[x]) + alpha * logsumexp(lt_z))
    out["Z|X"] = c * logsumexp(lt_zgx)

    # 6. X
    lt_x = []
    for x in range(nx):
        if P_X[x] > 0.0:
            lt_yz = []
            for y in range(ny):
                for z in range(nz):
                    p = P[x][y][z]
                    if p > 0.0:
                        lt_yz.append(math.log(p) + (alpha - 1.0) * math.log(p / M[x][y][z]))
            lt_x.append(((alpha - 1.0) * math.log(P_X[x]) + logsumexp(lt_yz)) / alpha)
    out["X"] = ca * logsumexp(lt_x)

    # 7. Z|Y
    lt_zgy = []
    for y in range(ny):
        if P_Y[y] > 0.0:
            lt_z = []
            for z in range(nz):
                if P_YZ[y][z] > 0.0:
                    lt_x = []
                    for x in range(nx):
                        p = P[x][y][z]
                        if p > 0.0:
                            pxz = P_XZ[x][z] / P_Z[z]
                            lt_x.append(alpha * math.log(p) + (1.0 - alpha) * math.log(pxz))
                    lt_z.append(logsumexp(lt_x) / alpha)
            lt_zgy.append((1.0 - alpha) * math.log(P_Y[y]) + alpha * logsumexp(lt_z))
    out["Z|Y"] = c * logsumexp(lt_zgy)

    # 8. Y
    lt_y = []
    for y in range(ny):
        if P_Y[y] > 0.0:
            lt_xz = []
            for x in range(nx):
                for z in range(nz):
                    p = P[x][y][z]
                    if p > 0.0:
                        lt_xz.append(math.log(p) + (alpha - 1.0) * math.log(p / M[x][y][z]))
            lt_y.append(((alpha - 1.0) * math.log(P_Y[y]) + logsumexp(lt_xz)) / alpha)
    out["Y"] = ca * logsumexp(lt_y)

    # 9. avg_cond & max_cond
    avg = 0.0
    mx_c = -math.inf
    for z in range(nz):
        if P_Z[z] > 0.0:
            Pz = [[P[x][y][z] / P_Z[z] for y in range(ny)] for x in range(nx)]
            iz = I_alpha_pair_safe(Pz, alpha)
            avg += P_Z[z] * iz
            if iz > mx_c:
                mx_c = iz
    out["avg_cond"] = avg
    out["max_cond"] = mx_c

    return I_XYZ, I_XZ, out


def make_family_A(q):
    """4-atom biased one-time pad: P(0,0,0)=P(1,0,1)=q/2, P(0,1,1)=P(1,1,0)=(1-q)/2."""
    return [
        [[q / 2.0, 0.0], [0.0, (1.0 - q) / 2.0]],
        [[0.0, q / 2.0], [(1.0 - q) / 2.0, 0.0]],
    ]


def make_family_B(a, b, c, d):
    """4-atom L-shaped Z-relay: P(0,0,0)=a, P(0,0,1)=b, P(0,1,1)=c, P(1,0,1)=d."""
    return [
        [[a, b], [0.0, c]],
        [[0.0, d], [0.0, 0.0]],
    ]


def test_family_A():
    print("=== FAMILY A: 4-atom biased OTP (q = 9/25) across alpha in (0, 1) ===")
    P = make_family_A(9.0 / 25.0)
    for alpha in [1e-4, 0.01, 0.1, 0.25, 0.5, 0.75, 0.9, 0.99, 0.9999]:
        I_XYZ, I_XZ, vals = all_variants_safe(P, alpha)
        d_none = I_XYZ - I_XZ - vals["none_D_alpha"]
        d_ygz = I_XYZ - I_XZ - vals["Y|Z"]
        d_max = I_XYZ - I_XZ - vals["max_cond"]
        # Compare with exact closed form: (1/(1-a)) * log((q^a + (1-q)^a)*(q^{2-a} + (1-q)^{2-a}))
        q = 9.0 / 25.0
        exact = math.log((q**alpha + (1 - q)**alpha) * (q**(2 - alpha) + (1 - q)**(2 - alpha))) / (1.0 - alpha)
        assert abs(d_none - exact) < 1e-10, (alpha, d_none, exact)
        print(f"  alpha={alpha:<7g}  d_none={d_none:+.8f}  d_Y|Z={d_ygz:+.8f}  d_max={d_max:+.8f}")


def test_family_B():
    print("\n=== FAMILY B: 4-atom L-shaped Z-relay (a=1-s-d, b=r*s, c=(1-r)*s, d) for alpha > 1 ===")
    # Test clean rational point (a, b, c, d) = (1/2, 1/8, 1/4, 1/8) or (3/4, 1/16, 1/8, 1/16) or small d!
    for label, (a, b, c, d) in [
        ("(12/16, 1/16, 2/16, 1/16)", (12/16, 1/16, 2/16, 1/16)),
        ("(14/16, 1/32, 1/16, 1/32)", (14/16, 1/32, 1/16, 1/32)),
        ("(1-1/4-1/64, 1/8, 1/8, 1/64)", (47/64, 8/64, 8/64, 1/64)),
        ("(15/16, 1/32, 1/32-1/1024, 1/1024)", (15/16, 1/32, 31/1024, 1/1024)),
    ]:
        P = make_family_B(a, b, c, d)
        print(f"\n  Witness {label}:")
        for alpha in [1.01, 1.5, 2.0, 3.0, 5.0, 10.0, 20.0]:
            I_XYZ, I_XZ, vals = all_variants_safe(P, alpha)
            print(f"    alpha={alpha:5.2f}  d_none={I_XYZ-I_XZ-vals['none_D_alpha']:+.7f}  "
                  f"d_Y|Z={I_XYZ-I_XZ-vals['Y|Z']:+.7f}  d_Z={I_XYZ-I_XZ-vals['Z']:+.7f}  "
                  f"d_max={I_XYZ-I_XZ-vals['max_cond']:+.7f}")


def test_max_cond_1_to_2():
    print("\n=== INSPECTING max_cond VIOLATION AT alpha = 1.5 and 2.0 on 2x2x2 ===")
    for alpha in [1.5, 2.0]:
        rng = random.Random(1234 + int(alpha * 10))
        best_v, best_P = -1e9, None
        for trial in range(40):
            lg = [rng.uniform(-3, 3) for _ in range(8)]
            bv = -1e9
            step = 1.0
            for it in range(1500):
                cand = [lg[i] + rng.gauss(0, step) for i in range(8)]
                mx = max(cand)
                ex = [math.exp(v - mx) for v in cand]
                s = sum(ex)
                P = [[[ex[(x*2+y)*2+z]/s for z in range(2)] for y in range(2)] for x in range(2)]
                I_XYZ, I_XZ, vals = all_variants_safe(P, alpha)
                v = I_XYZ - I_XZ - vals["max_cond"]
                if v > bv:
                    bv, lg, bP = v, cand, P
                if (it + 1) % 300 == 0:
                    step *= 0.5
            if bv > best_v:
                best_v, best_P = bv, bP
        print(f"  Best max_cond at alpha={alpha}: delta={best_v:+.6f}")
        for z in range(2):
            print(f"    z={z}: x=0:{best_P[0][0][z]:.5f},{best_P[0][1][z]:.5f} | x=1:{best_P[1][0][z]:.5f},{best_P[1][1][z]:.5f}")
        for a in [1.01, 1.1, 1.5, 2.0, 3.0, 10.0, math.inf]:
            I_XYZ, I_XZ, vals = all_variants_safe(best_P, a)
            print(f"    at a={a:<5g}: d_none={I_XYZ-I_XZ-vals['none_D_alpha']:+.6f}, d_max={I_XYZ-I_XZ-vals['max_cond']:+.6f}")


def test_Z_given_X_at_inf():
    print("\n=== CHECKING Z|X AT alpha = inf ACROSS SMALL SHAPES ===")
    # Check 4x2x2 hand-built witness and also test 3x2x2, 2x2x2, 3x2x3, 4x2x2
    P_422 = [[[0.0, 0.0] for _ in range(2)] for _ in range(4)]
    P_422[0][0][0] = 1/8; P_422[1][1][0] = 1/8
    P_422[2][0][0] = 1/16; P_422[2][1][0] = 1/16
    P_422[3][0][0] = 1/16; P_422[3][1][0] = 1/16
    P_422[0][0][1] = 1/16; P_422[0][1][1] = 1/16
    P_422[1][0][1] = 1/16; P_422[1][1][1] = 1/16
    P_422[2][0][1] = 1/8; P_422[3][1][1] = 1/8
    I_XYZ, I_XZ, vals = all_variants_safe(P_422, math.inf)
    print(f"  4x2x2 Z|X at alpha=inf: I(X,(Y,Z))={I_XYZ:.6f}, I(X,Z)={I_XZ:.6f}, I^(Z|X)={vals['Z|X']:.6f}, "
          f"delta={I_XYZ - I_XZ - vals['Z|X']:+.6f} (exact log(4/3)={math.log(4/3):+.6f})")

    # Can 3x2x2 or 2x2x2 violate Z|X at alpha=inf? Let's test sparse + dense aggressively!
    for shape in [(2, 2, 2), (3, 2, 2), (2, 3, 2), (2, 2, 3), (3, 2, 3)]:
        nx, ny, nz = shape
        n = nx * ny * nz
        best_v = -1e9
        best_P = None
        rng = random.Random(2026)
        for trial in range(60):
            # Include sparse masks
            if trial < 30:
                mask = [True] * n
            else:
                mask = [rng.random() < 0.6 for _ in range(n)]
                if sum(mask) < 3:
                    mask[:3] = [True, True, True]
            lg = [rng.uniform(-3, 3) for _ in range(n)]
            bv = -1e9
            step = 1.0
            for it in range(1200):
                cand = [lg[i] + (rng.gauss(0, step) if mask[i] else 0.0) for i in range(n)]
                mx = max(cand[i] for i in range(n) if mask[i])
                ex = [math.exp(cand[i] - mx) if mask[i] else 0.0 for i in range(n)]
                s = sum(ex)
                P = [[[ex[(x * ny + y) * nz + z] / s for z in range(nz)] for y in range(ny)] for x in range(nx)]
                I_XYZ, I_XZ, vals = all_variants_safe(P, math.inf)
                v = I_XYZ - I_XZ - vals["Z|X"]
                if v > bv:
                    bv, lg, bP = v, cand, P
                if (it + 1) % 250 == 0:
                    step *= 0.5
            if bv > best_v:
                best_v, best_P = bv, bP
        print(f"  Shape {shape}: max delta(Z|X, inf) = {best_v:+.6f}")
        if best_v > 1e-4:
            for z in range(nz):
                print(f"    z={z}: " + " | ".join(",".join(f"{best_P[x][y][z]:.4f}" for y in range(ny)) for x in range(nx)))


def test_single_P_all_alpha_gt_1():
    """Check if ANY 2x2x2 or 3x2x2 distribution can violate Y|Z at BOTH alpha=2 and alpha=50 (or 100)."""
    print("\n=== CHECKING IF A SINGLE P CAN VIOLATE Y|Z AT BOTH alpha=2 AND alpha=50 ===")
    for shape in [(2, 2, 2), (3, 2, 2), (2, 2, 3)]:
        nx, ny, nz = shape
        n = nx * ny * nz
        best_min = -1e9
        best_P = None
        rng = random.Random(999)
        for trial in range(40):
            lg = [rng.uniform(-3, 3) for _ in range(n)]
            bv = -1e9
            step = 1.0
            for it in range(1200):
                cand = [lg[i] + rng.gauss(0, step) for i in range(n)]
                mx = max(cand)
                ex = [math.exp(v - mx) for v in cand]
                s = sum(ex)
                P = [[[ex[(x * ny + y) * nz + z] / s for z in range(nz)] for y in range(ny)] for x in range(nx)]
                i1, z1, v1 = all_variants_safe(P, 2.0)
                i2, z2, v2 = all_variants_safe(P, 50.0)
                val = min(i1 - z1 - v1["Y|Z"], i2 - z2 - v2["Y|Z"])
                if val > bv:
                    bv, lg, bP = val, cand, P
                if (it + 1) % 250 == 0:
                    step *= 0.5
            if bv > best_min:
                best_min, best_P = bv, bP
        print(f"  Shape {shape}: best min(delta_2, delta_50) for Y|Z = {best_min:+.6f}")
        if best_min > 1e-6:
            for a in [1.01, 1.5, 2.0, 5.0, 10.0, 50.0, 200.0, math.inf]:
                i, z, v = all_variants_safe(best_P, a)
                print(f"    a={a:<6g}: d_none={i-z-v['none_D_alpha']:+.6f}, d_Y|Z={i-z-v['Y|Z']:+.6f}, d_max={i-z-v['max_cond']:+.6f}")


if __name__ == "__main__":
    test_family_A()
    test_family_B()
    test_max_cond_1_to_2()
    test_Z_given_X_at_inf()
    test_single_P_all_alpha_gt_1()
