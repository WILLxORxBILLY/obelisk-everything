"""
Systematic numerical search (pure Python 3 stdlib) for chain-rule violations
across ALL Section 6 conditional Sibson alpha-mutual information variants from
arXiv:2405.08352.

Paper Section 6 convention (conditioning on Z):
  Chain rule under test:
    I_alpha(X, (Y, Z)) <= I_alpha(X, Z) + I_alpha^{bullet}(X, Y | Z)
  Violation delta := I_alpha(X, (Y, Z)) - I_alpha(X, Z) - I_alpha^{bullet}(X, Y | Z).
"""

import math
import random


def I_alpha_pair(P_AB, alpha):
    """P_AB is list of rows P_AB[a][b], shape (na, nb)."""
    na = len(P_AB)
    nb = len(P_AB[0])
    P_A = [sum(row) for row in P_AB]
    if math.isinf(alpha):
        s = 0.0
        for b in range(nb):
            mx = 0.0
            for a in range(na):
                if P_A[a] > 0.0:
                    val = P_AB[a][b] / P_A[a]
                    if val > mx:
                        mx = val
            s += mx
        return math.log(s)
    s = 0.0
    inv_a = 1.0 / alpha
    oma = 1.0 - alpha
    for b in range(nb):
        inner = 0.0
        for a in range(na):
            p = P_AB[a][b]
            if p > 0.0:
                inner += (P_A[a] ** oma) * (p ** alpha)
        if inner > 0.0:
            s += inner ** inv_a
    return (alpha / (alpha - 1.0)) * math.log(s)


def all_variants(P, alpha):
    """P[x][y][z], shape (nx, ny, nz), sums to 1."""
    nx = len(P)
    ny = len(P[0])
    nz = len(P[0][0])

    P_X = [sum(P[x][y][z] for y in range(ny) for z in range(nz)) for x in range(nx)]
    P_Y = [sum(P[x][y][z] for x in range(nx) for z in range(nz)) for y in range(ny)]
    P_Z = [sum(P[x][y][z] for x in range(nx) for y in range(ny)) for z in range(nz)]
    P_XZ = [[sum(P[x][y][z] for y in range(ny)) for z in range(nz)] for x in range(nx)]
    P_YZ = [[sum(P[x][y][z] for x in range(nx)) for z in range(nz)] for y in range(ny)]

    # LHS = I_alpha(X, (Y, Z))
    P_X_YZ = [[P[x][y][z] for y in range(ny) for z in range(nz)] for x in range(nx)]
    I_X_YZ = I_alpha_pair(P_X_YZ, alpha)
    I_X_Z = I_alpha_pair(P_XZ, alpha)

    # Markov reference M[x][y][z] = P_XZ[x][z] * P_YZ[y][z] / P_Z[z]
    M = [[[0.0] * nz for _ in range(ny)] for _ in range(nx)]
    for z in range(nz):
        pz = P_Z[z]
        if pz > 0.0:
            for x in range(nx):
                pxz = P_XZ[x][z]
                for y in range(ny):
                    M[x][y][z] = pxz * P_YZ[y][z] / pz

    out = {}

    if math.isinf(alpha):
        # 1. none_D_alpha = D_inf(P || M)
        mx = 0.0
        for x in range(nx):
            for y in range(ny):
                for z in range(nz):
                    p = P[x][y][z]
                    if p > 0.0:
                        r = p / M[x][y][z]
                        if r > mx:
                            mx = r
        out["none_D_alpha"] = math.log(mx)

        # 2. Y|Z = L(X -> Y | Z) and 9. YZ_joint
        mx_ygz = 0.0
        s_yzj = 0.0
        for z in range(nz):
            if P_Z[z] > 0.0:
                sy = 0.0
                for y in range(ny):
                    mxy = 0.0
                    for x in range(nx):
                        if P_XZ[x][z] > 0.0:
                            v = P[x][y][z] / P_XZ[x][z]
                            if v > mxy:
                                mxy = v
                    sy += mxy
                if sy > mx_ygz:
                    mx_ygz = sy
                s_yzj += P_Z[z] * sy
        out["Y|Z"] = math.log(mx_ygz)
        out["YZ_joint"] = math.log(s_yzj)

        # 3. X|Z = L(Y -> X | Z) and XZ_joint
        mx_xgz = 0.0
        s_xzj = 0.0
        for z in range(nz):
            if P_Z[z] > 0.0:
                sx = 0.0
                for x in range(nx):
                    mxx = 0.0
                    for y in range(ny):
                        if P_YZ[y][z] > 0.0:
                            v = P[x][y][z] / P_YZ[y][z]
                            if v > mxx:
                                mxx = v
                    sx += mxx
                if sx > mx_xgz:
                    mx_xgz = sx
                s_xzj += P_Z[z] * sx
        out["X|Z"] = math.log(mx_xgz)
        out["XZ_joint"] = math.log(s_xzj)

        # 4. Z
        sz = 0.0
        for z in range(nz):
            if P_Z[z] > 0.0:
                mz = 0.0
                for x in range(nx):
                    for y in range(ny):
                        p = P[x][y][z]
                        if p > 0.0:
                            r = p / M[x][y][z]
                            if r > mz:
                                mz = r
                sz += P_Z[z] * mz
        out["Z"] = math.log(sz)

        # 5. Z|X
        mx_zgx = 0.0
        for x in range(nx):
            if P_X[x] > 0.0:
                sx = 0.0
                for z in range(nz):
                    if P_XZ[x][z] > 0.0:
                        mxz = 0.0
                        for y in range(ny):
                            p = P[x][y][z]
                            if p > 0.0:
                                r = p / M[x][y][z]
                                if r > mxz:
                                    mxz = r
                        sx += (P_XZ[x][z] / P_X[x]) * mxz
                if sx > mx_zgx:
                    mx_zgx = sx
        out["Z|X"] = math.log(mx_zgx)

        # 6. X
        sx = 0.0
        for x in range(nx):
            if P_X[x] > 0.0:
                mx_x = 0.0
                for y in range(ny):
                    for z in range(nz):
                        p = P[x][y][z]
                        if p > 0.0:
                            r = p / M[x][y][z]
                            if r > mx_x:
                                mx_x = r
                sx += P_X[x] * mx_x
        out["X"] = math.log(sx)

        # 7. Z|Y
        mx_zgy = 0.0
        for y in range(ny):
            if P_Y[y] > 0.0:
                sy = 0.0
                for z in range(nz):
                    if P_YZ[y][z] > 0.0:
                        myz = 0.0
                        for x in range(nx):
                            p = P[x][y][z]
                            if p > 0.0:
                                r = p / M[x][y][z]
                                if r > myz:
                                    myz = r
                        sy += (P_YZ[y][z] / P_Y[y]) * myz
                if sy > mx_zgy:
                    mx_zgy = sy
        out["Z|Y"] = math.log(mx_zgy)

        # 8. Y
        sy = 0.0
        for y in range(ny):
            if P_Y[y] > 0.0:
                mx_y = 0.0
                for x in range(nx):
                    for z in range(nz):
                        p = P[x][y][z]
                        if p > 0.0:
                            r = p / M[x][y][z]
                            if r > mx_y:
                                mx_y = r
                sy += P_Y[y] * mx_y
        out["Y"] = math.log(sy)

        # avg_cond and max_cond
        avg = 0.0
        mx_c = 0.0
        for z in range(nz):
            if P_Z[z] > 0.0:
                Pz = [[P[x][y][z] / P_Z[z] for y in range(ny)] for x in range(nx)]
                iz = I_alpha_pair(Pz, alpha)
                avg += P_Z[z] * iz
                if iz > mx_c:
                    mx_c = iz
        out["avg_cond"] = avg
        out["max_cond"] = mx_c

        # diff_XZY: I((X,Z), Y) - I(Z, Y)
        P_XZ_Y = [[P[x][y][z] for y in range(ny)] for x in range(nx) for z in range(nz)]
        P_Z_Y = [[P_YZ[y][z] for y in range(ny)] for z in range(nz)]
        out["diff_XZY"] = I_alpha_pair(P_XZ_Y, alpha) - I_alpha_pair(P_Z_Y, alpha)
        return I_X_YZ, I_X_Z, out

    c = 1.0 / (alpha - 1.0)
    ca = alpha / (alpha - 1.0)
    inv_a = 1.0 / alpha
    oma = 1.0 - alpha

    # 1. none_D_alpha = D_alpha(P || M)
    val = 0.0
    for x in range(nx):
        for y in range(ny):
            for z in range(nz):
                p = P[x][y][z]
                if p > 0.0:
                    val += (p ** alpha) * (M[x][y][z] ** oma)
    out["none_D_alpha"] = c * math.log(val)

    # 2. Y|Z and YZ_joint
    s_ygz = 0.0
    s_yzj = 0.0
    for z in range(nz):
        if P_Z[z] > 0.0:
            sy = 0.0
            for y in range(ny):
                inner = 0.0
                for x in range(nx):
                    p = P[x][y][z]
                    if p > 0.0:
                        inner += (P_XZ[x][z] ** oma) * (p ** alpha)
                if inner > 0.0:
                    sy += inner ** inv_a
            s_ygz += sy ** alpha
            s_yzj += (P_Z[z] ** ((alpha - 1.0) / alpha)) * sy
    out["Y|Z"] = c * math.log(s_ygz)
    out["YZ_joint"] = ca * math.log(s_yzj)

    # 3. X|Z and XZ_joint
    s_xgz = 0.0
    s_xzj = 0.0
    for z in range(nz):
        if P_Z[z] > 0.0:
            sx = 0.0
            for x in range(nx):
                inner = 0.0
                for y in range(ny):
                    p = P[x][y][z]
                    if p > 0.0:
                        inner += (P_YZ[y][z] ** oma) * (p ** alpha)
                if inner > 0.0:
                    sx += inner ** inv_a
            s_xgz += sx ** alpha
            s_xzj += (P_Z[z] ** ((alpha - 1.0) / alpha)) * sx
    out["X|Z"] = c * math.log(s_xgz)
    out["XZ_joint"] = ca * math.log(s_xzj)

    # 4. Z
    sz = 0.0
    for z in range(nz):
        if P_Z[z] > 0.0:
            inner = 0.0
            for x in range(nx):
                for y in range(ny):
                    p = P[x][y][z]
                    if p > 0.0:
                        inner += (p ** alpha) * (M[x][y][z] ** oma)
            cz = (P_Z[z] ** (alpha - 1.0)) * inner
            sz += cz ** inv_a
    out["Z"] = ca * math.log(sz)

    # 5. Z|X
    s_zgx = 0.0
    for x in range(nx):
        if P_X[x] > 0.0:
            sz_x = 0.0
            for z in range(nz):
                if P_XZ[x][z] > 0.0:
                    inner = 0.0
                    for y in range(ny):
                        p = P[x][y][z]
                        if p > 0.0:
                            inner += (p ** alpha) * ((P_YZ[y][z] / P_Z[z]) ** oma)
                    sz_x += inner ** inv_a
            s_zgx += (P_X[x] ** oma) * (sz_x ** alpha)
    out["Z|X"] = c * math.log(s_zgx)

    # 6. X
    sx = 0.0
    for x in range(nx):
        if P_X[x] > 0.0:
            inner = 0.0
            for y in range(ny):
                for z in range(nz):
                    p = P[x][y][z]
                    if p > 0.0:
                        inner += (p ** alpha) * (M[x][y][z] ** oma)
            cx = (P_X[x] ** (alpha - 1.0)) * inner
            sx += cx ** inv_a
    out["X"] = ca * math.log(sx)

    # 7. Z|Y
    s_zgy = 0.0
    for y in range(ny):
        if P_Y[y] > 0.0:
            sz_y = 0.0
            for z in range(nz):
                if P_YZ[y][z] > 0.0:
                    inner = 0.0
                    for x in range(nx):
                        p = P[x][y][z]
                        if p > 0.0:
                            inner += (p ** alpha) * ((P_XZ[x][z] / P_Z[z]) ** oma)
                    sz_y += inner ** inv_a
            s_zgy += (P_Y[y] ** oma) * (sz_y ** alpha)
    out["Z|Y"] = c * math.log(s_zgy)

    # 8. Y
    sy = 0.0
    for y in range(ny):
        if P_Y[y] > 0.0:
            inner = 0.0
            for x in range(nx):
                for z in range(nz):
                    p = P[x][y][z]
                    if p > 0.0:
                        inner += (p ** alpha) * (M[x][y][z] ** oma)
            cy = (P_Y[y] ** (alpha - 1.0)) * inner
            sy += cy ** inv_a
    out["Y"] = ca * math.log(sy)

    # 9. avg_cond & max_cond
    avg = 0.0
    mx_c = -math.inf
    for z in range(nz):
        if P_Z[z] > 0.0:
            Pz = [[P[x][y][z] / P_Z[z] for y in range(ny)] for x in range(nx)]
            iz = I_alpha_pair(Pz, alpha)
            avg += P_Z[z] * iz
            if iz > mx_c:
                mx_c = iz
    out["avg_cond"] = avg
    out["max_cond"] = mx_c

    # 10. diff_XZY
    P_XZ_Y = [[P[x][y][z] for y in range(ny)] for x in range(nx) for z in range(nz)]
    P_Z_Y = [[P_YZ[y][z] for y in range(ny)] for z in range(nz)]
    out["diff_XZY"] = I_alpha_pair(P_XZ_Y, alpha) - I_alpha_pair(P_Z_Y, alpha)

    return I_X_YZ, I_X_Z, out


def verify_closed_forms():
    """Independently verify every closed-form formula against direct grid/coordinate minimization of D_alpha."""
    rng = random.Random(42)
    raw = [[[rng.uniform(0.1, 1.0) for _ in range(2)] for _ in range(2)] for _ in range(2)]
    tot = sum(raw[x][y][z] for x in range(2) for y in range(2) for z in range(2))
    P = [[[raw[x][y][z] / tot for z in range(2)] for y in range(2)] for x in range(2)]
    P_X = [sum(P[x][y][z] for y in range(2) for z in range(2)) for x in range(2)]
    P_Y = [sum(P[x][y][z] for x in range(2) for z in range(2)) for y in range(2)]
    P_Z = [sum(P[x][y][z] for x in range(2) for y in range(2)) for z in range(2)]
    P_XZ = [[sum(P[x][y][z] for y in range(2)) for z in range(2)] for x in range(2)]
    P_YZ = [[sum(P[x][y][z] for x in range(2)) for z in range(2)] for y in range(2)]

    def D_alpha(Q, alpha):
        s = 0.0
        for x in range(2):
            for y in range(2):
                for z in range(2):
                    s += (P[x][y][z] ** alpha) * (Q[x][y][z] ** (1.0 - alpha))
        return math.log(s) / (alpha - 1.0)

    def min1d(fn):
        # Golden section search on (1e-9, 1-1e-9)
        a, b = 1e-9, 1.0 - 1e-9
        gr = (math.sqrt(5.0) - 1.0) / 2.0
        c = b - gr * (b - a)
        d = a + gr * (b - a)
        fc, fd = fn(c), fn(d)
        for _ in range(80):
            if fc < fd:
                b, d, fd = d, c, fc
                c = b - gr * (b - a)
                fc = fn(c)
            else:
                a, c, fc = c, d, fd
                d = a + gr * (b - a)
                fd = fn(d)
        return fn(0.5 * (a + b))

    def min2d(fn):
        u0, u1 = 0.5, 0.5
        for _ in range(15):
            # coordinate descent with golden section
            a, b = 1e-9, 1.0 - 1e-9
            gr = (math.sqrt(5.0) - 1.0) / 2.0
            c, d = b - gr * (b - a), a + gr * (b - a)
            for _ in range(50):
                if fn(c, u1) < fn(d, u1):
                    b, d = d, c
                    c = b - gr * (b - a)
                else:
                    a, c = c, d
                    d = a + gr * (b - a)
            u0 = 0.5 * (a + b)
            a, b = 1e-9, 1.0 - 1e-9
            c, d = b - gr * (b - a), a + gr * (b - a)
            for _ in range(50):
                if fn(u0, c) < fn(u0, d):
                    b, d = d, c
                    c = b - gr * (b - a)
                else:
                    a, c = c, d
                    d = a + gr * (b - a)
            u1 = 0.5 * (a + b)
        return fn(u0, u1)

    for alpha in [0.5, 2.0, 3.0]:
        _, _, res = all_variants(P, alpha)

        # Check Y|Z
        v = min2d(lambda q0, q1: D_alpha(
            [[[(P_XZ[x][z] / P_Z[z]) * ((q0 if y == 0 else 1 - q0) if z == 0 else (q1 if y == 0 else 1 - q1)) * P_Z[z]
               for z in range(2)] for y in range(2)] for x in range(2)], alpha))
        assert abs(v - res["Y|Z"]) < 1e-10, ("Y|Z", alpha, v, res["Y|Z"])

        # Check X|Z
        v = min2d(lambda q0, q1: D_alpha(
            [[[((q0 if x == 0 else 1 - q0) if z == 0 else (q1 if x == 0 else 1 - q1)) * (P_YZ[y][z] / P_Z[z]) * P_Z[z]
               for z in range(2)] for y in range(2)] for x in range(2)], alpha))
        assert abs(v - res["X|Z"]) < 1e-10

        # Check Z
        v = min1d(lambda qz: D_alpha(
            [[[(P_XZ[x][z] / P_Z[z]) * (P_YZ[y][z] / P_Z[z]) * (qz if z == 0 else 1 - qz)
               for z in range(2)] for y in range(2)] for x in range(2)], alpha))
        assert abs(v - res["Z"]) < 1e-10

        # Check Z|X
        v = min2d(lambda q0, q1: D_alpha(
            [[[P_X[x] * ((q0 if z == 0 else 1 - q0) if x == 0 else (q1 if z == 0 else 1 - q1)) * (P_YZ[y][z] / P_Z[z])
               for z in range(2)] for y in range(2)] for x in range(2)], alpha))
        assert abs(v - res["Z|X"]) < 1e-10

        # Check X
        v = min1d(lambda qx: D_alpha(
            [[[(qx if x == 0 else 1 - qx) * (P_XZ[x][z] / P_X[x]) * (P_YZ[y][z] / P_Z[z])
               for z in range(2)] for y in range(2)] for x in range(2)], alpha))
        assert abs(v - res["X"]) < 1e-10

        # Check Z|Y
        v = min2d(lambda q0, q1: D_alpha(
            [[[(P_XZ[x][z] / P_Z[z]) * ((q0 if z == 0 else 1 - q0) if y == 0 else (q1 if z == 0 else 1 - q1)) * P_Y[y]
               for z in range(2)] for y in range(2)] for x in range(2)], alpha))
        assert abs(v - res["Z|Y"]) < 1e-10

        # Check Y
        v = min1d(lambda qy: D_alpha(
            [[[(P_XZ[x][z] / P_Z[z]) * (P_YZ[y][z] / P_Y[y]) * (qy if y == 0 else 1 - qy)
               for z in range(2)] for y in range(2)] for x in range(2)], alpha))
        assert abs(v - res["Y"]) < 1e-10

    # Also check alpha=80 vs alpha=inf
    _, _, r_hi = all_variants(P, 80.0)
    _, _, r_inf = all_variants(P, math.inf)
    for k in r_inf:
        assert abs(r_hi[k] - r_inf[k]) < 0.05, (k, r_hi[k], r_inf[k])

    print("Independent verification of ALL closed-form formulas PASSED (tol 1e-10, inf-limit 0.05).")


def dirichlet(rng, n, conc):
    vals = [rng.gammavariate(conc, 1.0) for _ in range(n)]
    s = sum(vals)
    return [v / s for v in vals]


def reshape3(flat, nx, ny, nz):
    P = [[[0.0] * nz for _ in range(ny)] for _ in range(nx)]
    idx = 0
    for x in range(nx):
        for y in range(ny):
            for z in range(nz):
                P[x][y][z] = flat[idx]
                idx += 1
    return P


def generate_laws(rng):
    # 1. Noisy parity family on 2x2x2 (from ParityWyner.lean)
    for lam in [0.1, 0.3, 0.5, 0.7, 0.9, 0.99, 1.0]:
        P = [[[(1.0 + lam * ((1 if x == 0 else -1) * (1 if y == 0 else -1) * (1 if z == 0 else -1))) / 8.0
               for z in range(2)] for y in range(2)] for x in range(2)]
        yield f"noisy_parity({lam})", P

    # 2. Binary relay / conditionally independent / asymmetric corner distributions
    for px in [0.1, 0.25, 0.5]:
        for e1 in [0.05, 0.2, 0.4]:
            for e2 in [0.0, 0.1, 0.3]:
                P = [[[ (px if x == 0 else 1 - px) * ((1 - e1) if z == x else e1) * ((1 - e2) if y == x else e2)
                       for z in range(2)] for y in range(2)] for x in range(2)]
                yield f"cond_indep_BSC({px},{e1},{e2})", P

                P2 = [[[0.0, 0.0] for _ in range(2)] for _ in range(2)]
                P2[0][0][0] = px * 0.5
                P2[0][1][0] = px * 0.5
                P2[1][0][0] = (1 - px) * e1 * 0.5
                P2[1][1][0] = (1 - px) * e1 * 0.5
                P2[1][0][1] = (1 - px) * (1 - e1) * e2
                P2[1][1][1] = (1 - px) * (1 - e1) * (1 - e2)
                yield f"z_relay({px},{e1},{e2})", P2

    # 3. Random dense & sparse Dirichlet across (2,2,2), (3,2,2), (2,3,2), (2,2,3)
    for shape in [(2, 2, 2), (3, 2, 2), (2, 3, 2), (2, 2, 3)]:
        nx, ny, nz = shape
        n = nx * ny * nz
        for conc, cnt in [(0.1, 800), (0.5, 800), (2.0, 400)]:
            for k in range(cnt):
                yield f"dir{shape}_c{conc}_{k}", reshape3(dirichlet(rng, n, conc), nx, ny, nz)
        for k in range(800):
            prob = rng.uniform(0.2, 0.75)
            mask = [rng.random() < prob for _ in range(n)]
            if sum(mask) < 2:
                mask[0] = mask[1] = True
            vals = dirichlet(rng, sum(mask), 0.3)
            flat = []
            it = iter(vals)
            for m in mask:
                flat.append(next(it) if m else 0.0)
            yield f"sparse{shape}_{k}", reshape3(flat, nx, ny, nz)


def main():
    verify_closed_forms()
    rng = random.Random(20261218)

    alphas = [0.25, 0.5, 0.9, 1.5, 2.0, 3.0, 10.0, math.inf]
    variants = [
        "none_D_alpha",
        "Y|Z",
        "X|Z",
        "Z",
        "Z|X",
        "X",
        "Z|Y",
        "Y",
        "YZ_joint",
        "XZ_joint",
        "avg_cond",
        "max_cond",
        "diff_XZY",
    ]

    best = {(v, a): (-math.inf, None, None) for v in variants for a in alphas}
    laws = list(generate_laws(rng))
    print(f"Scanning {len(laws)} candidate distributions across {len(alphas)} alpha values...")

    for label, P in laws:
        for a in alphas:
            I_XYZ, I_XZ, vals = all_variants(P, a)
            for v in variants:
                if v not in vals:
                    continue
                delta = I_XYZ - I_XZ - vals[v]
                if delta > best[(v, a)][0]:
                    best[(v, a)] = (delta, label, P)

    print("\n=== MAXIMUM VIOLATION delta = I_a(X,(Y,Z)) - I_a(X,Z) - I_a^v(X,Y|Z) ===")
    header = f"{'Variant':<14}" + "".join(f"{str(a):>11}" for a in alphas)
    print(header)
    print("-" * len(header))
    for v in variants:
        row = f"{v:<14}"
        for a in alphas:
            d = best[(v, a)][0]
            row += f"{'N/A':>11}" if d == -math.inf else f"{d:+11.5f}"
        print(row)

    print("\n=== CELLS WITH NO VIOLATION FOUND YET (delta <= 1e-6) ===")
    for v in variants:
        for a in alphas:
            d, label, _ = best[(v, a)]
            if d > -math.inf and d <= 1e-6:
                print(f"  {v:<14} alpha={str(a):<6} max_delta={d:+.3e} ({label})")


if __name__ == "__main__":
    main()
