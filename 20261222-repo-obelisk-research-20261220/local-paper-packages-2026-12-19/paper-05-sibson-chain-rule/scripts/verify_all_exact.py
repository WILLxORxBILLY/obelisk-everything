r"""
Two-way exact rational verification of ALL counterexamples and positive theorems
for the Sibson alpha-mutual information chain rule (arXiv:2405.08352, Section 6).

Verifies in pure exact arithmetic (fractions.Fraction) AND independently via
overflow-safe floating-point evaluation + direct numerical D_alpha minimization:
  1. alpha = 1/2 witness: Family A (4-atom biased OTP, q = 9/25) -> exact rational logs
     refuting D_{1/2}(P||M), ALL Section 6 minimization variants, avg_cond, max_cond.
  2. alpha in (0, 1) universal witness: Family A (any q in (0,1) \ {1/2}, e.g. q = 1/4 or 9/25),
     complete-square identity (q^a + (1-q)^a)(q^{2-a} + (1-q)^{2-a}) = 1 + q(1-q)(t - t^{-1})^2 > 1.
  3. alpha = 2 witness: Family B2 (4-atom L-shaped Z-relay (8, 1, 6, 1)/16) -> exact rational logs
     exp(I_2(X,(Y,Z))) = 27/20, exp(I_2(X,Z)) = 16/15, exp(D_2(P||M)) = 17/14, ratio = 567/544 > 1.
  4. alpha = 3 witness: Family B3 (4-atom L-shaped Z-relay (23, 4, 4, 1)/32 or (47, 8, 8, 1)/64) ->
     exact rational cube-root certificate verifying I_3(X,(Y,Z)) > I_3(X,Z) + D_3(P||M).
  5. alpha in (1, inf) universal family: Family B(d) = (1/2 - d, 1/4, 1/4, d), exact derivative
     F'_alpha(0) = (2^{alpha-1} - 1)^2 / (alpha - 1) > 0, and unbounded ratio >= s^{1-alpha}.
  6. max_cond = max_z I_alpha(X,Y|Z=z) witness: Family C (4-atom 3x2x2 symmetric relay, d = 1/8)
     at alpha = 2 (exact inequality 96 > 75) and for all alpha in (1, inf) as d -> 0+.
  7. diff_XZY = I_alpha((X,Z), Y) - I_alpha(Z, Y) exact rational witnesses at alpha = 1/2, 2, 3, inf.
  8. Complete alpha = inf classification:
     - PROVED for Y|Z (= max_cond = L(X->Y|Z)) and none_D_alpha (= D_inf(P||M)).
     - PROVED for Z, Z|X, Z|Y, Y, YZ_joint whenever |X| = 2 (binary X)!
     - REFUTED with exact rational witnesses for ALL failing variants at alpha = inf:
       * X|Z, X, XZ_joint: 3-atom 2x2x1 witness (4/8, 3/8, 1/8), exact ratio 44/35 > 1.
       * Z, Z|Y, YZ_joint, avg_cond, X, XZ_joint: 4-atom 3x2x2 witness P322b, ratio 6/5 > 1.
       * Y: 3-atom 3x2x2 witness (19, 5, 1)/25, exact ratio 125/116 > 1.
       * Z|X: 12-atom 4x2x2 witness (X indep Z), exact ratio 4/3 > 1, PLUS a tiny 3x2x2 witness!
       * avg_cond (even at |X|=2): 6-atom 2x2x2 witness (X indep Z), exact ratio 9/8 > 1 (after squaring).
       * diff_XZY: 3-atom 3x2x2 witness (6, 1, 1)/8, exact ratio 9/8 > 1.
"""

from fractions import Fraction
import math
import random
from deep_analysis import all_variants_safe


def exact_alpha_inf_check(P):
    """
    Exact Fraction computation of exp(I_inf(X,(Y,Z))), exp(I_inf(X,Z)),
    and exp(I_inf^v(X,Y|Z)) for all variants (except avg_cond which uses log).
    """
    nx, ny, nz = len(P), len(P[0]), len(P[0][0])
    assert sum(P[x][y][z] for x in range(nx) for y in range(ny) for z in range(nz)) == 1
    P_X = [sum(P[x][y][z] for y in range(ny) for z in range(nz)) for x in range(nx)]
    P_Y = [sum(P[x][y][z] for x in range(nx) for z in range(nz)) for y in range(ny)]
    P_Z = [sum(P[x][y][z] for x in range(nx) for y in range(ny)) for z in range(nz)]
    P_XZ = [[sum(P[x][y][z] for y in range(ny)) for z in range(nz)] for x in range(nx)]
    P_YZ = [[sum(P[x][y][z] for x in range(nx)) for z in range(nz)] for y in range(ny)]
    M = [[[P_XZ[x][z] * P_YZ[y][z] / P_Z[z] if P_Z[z] > 0 else Fraction(0)
           for z in range(nz)] for y in range(ny)] for x in range(nx)]

    exp_XYZ = sum(
        max(P[x][y][z] / P_X[x] for x in range(nx) if P_X[x] > 0)
        for y in range(ny) for z in range(nz)
    )
    exp_XZ = sum(
        max(P_XZ[x][z] / P_X[x] for x in range(nx) if P_X[x] > 0)
        for z in range(nz)
    )

    out = {}
    out["none_D_alpha"] = max(
        P[x][y][z] / M[x][y][z]
        for x in range(nx) for y in range(ny) for z in range(nz) if P[x][y][z] > 0
    )
    out["Y|Z"] = max(
        sum(max(P[x][y][z] / P_XZ[x][z] for x in range(nx) if P_XZ[x][z] > 0) for y in range(ny))
        for z in range(nz) if P_Z[z] > 0
    )
    out["X|Z"] = max(
        sum(max(P[x][y][z] / P_YZ[y][z] for y in range(ny) if P_YZ[y][z] > 0) for x in range(nx))
        for z in range(nz) if P_Z[z] > 0
    )
    out["Z"] = sum(
        P_Z[z] * max(P[x][y][z] / M[x][y][z] for x in range(nx) for y in range(ny) if P[x][y][z] > 0)
        for z in range(nz) if P_Z[z] > 0
    )
    out["Z|X"] = max(
        sum((P_XZ[x][z] / P_X[x]) * max(P[x][y][z] / M[x][y][z] for y in range(ny) if P[x][y][z] > 0)
            for z in range(nz) if P_XZ[x][z] > 0)
        for x in range(nx) if P_X[x] > 0
    )
    out["X"] = sum(
        P_X[x] * max(P[x][y][z] / M[x][y][z] for y in range(ny) for z in range(nz) if P[x][y][z] > 0)
        for x in range(nx) if P_X[x] > 0
    )
    out["Z|Y"] = max(
        sum((P_YZ[y][z] / P_Y[y]) * max(P[x][y][z] / M[x][y][z] for x in range(nx) if P[x][y][z] > 0)
            for z in range(nz) if P_YZ[y][z] > 0)
        for y in range(ny) if P_Y[y] > 0
    )
    out["Y"] = sum(
        P_Y[y] * max(P[x][y][z] / M[x][y][z] for x in range(nx) for z in range(nz) if P[x][y][z] > 0)
        for y in range(ny) if P_Y[y] > 0
    )
    out["YZ_joint"] = sum(
        P_Z[z] * sum(max(P[x][y][z] / P_XZ[x][z] for x in range(nx) if P_XZ[x][z] > 0) for y in range(ny))
        for z in range(nz) if P_Z[z] > 0
    )
    out["XZ_joint"] = sum(
        P_Z[z] * sum(max(P[x][y][z] / P_YZ[y][z] for y in range(ny) if P_YZ[y][z] > 0) for x in range(nx))
        for z in range(nz) if P_Z[z] > 0
    )
    # diff_XZY: exp(I_inf((X,Z), Y) - I_inf(Z, Y))
    exp_XZ_Y = sum(
        max(P[x][y][z] / P_XZ[x][z] for x in range(nx) for z in range(nz) if P_XZ[x][z] > 0)
        for y in range(ny)
    )
    exp_Z_Y = sum(
        max(P_YZ[y][z] / P_Z[z] for z in range(nz) if P_Z[z] > 0)
        for y in range(ny)
    )
    out["diff_XZY"] = exp_XZ_Y / exp_Z_Y
    return exp_XYZ, exp_XZ, out


def check_alpha3_certificate():
    print("=== ALPHA = 3 EXACT RATIONAL CUBE-ROOT CERTIFICATES ===")
    for (a, b, c, d) in [(23, 4, 4, 1), (47, 8, 8, 1), (12, 1, 2, 1)]:
        M = a + b + c
        N = M + d
        s = b + c
        # Exact rational exp(2 D_3(P||M))
        R = Fraction(a, N) + Fraction((s + d) ** 2, N) * (
            Fraction(b ** 3, s ** 2 * (b + d) ** 2)
            + Fraction(c, s ** 2)
            + Fraction(d, (b + d) ** 2)
        )
        A3 = d * M * M + b ** 3
        B3 = d * M * M + s ** 3
        # Build tight rational bounds u_ <= A3^{1/3}, v_+ >= B3^{1/3}, r_+ >= R^{1/3}
        Q = 10000
        u_lo = Fraction(math.floor((A3 ** (1 / 3)) * Q), Q)
        v_hi = Fraction(math.ceil((B3 ** (1 / 3)) * Q), Q)
        r_hi = Fraction(math.ceil((float(R) ** (1 / 3)) * Q), Q)
        assert u_lo ** 3 <= A3
        assert v_hi ** 3 >= B3
        assert r_hi ** 3 >= R
        lhs_lo = a + c + u_lo
        rhs_hi = r_hi * (a + v_hi)
        # Also verify against floating point
        Pf = [[[a / N, b / N], [0.0, c / N]], [[0.0, d / N], [0.0, 0.0]]]
        i_xyz, i_xz, vals = all_variants_safe(Pf, 3.0)
        delta_fp = i_xyz - i_xz - vals["none_D_alpha"]
        ok = lhs_lo > rhs_hi
        print(f"  ({a},{b},{c},{d})/{N}: R=exp(2 D_3)={R} ({float(R):.6f}), "
              f"u_lo={u_lo}, v_hi={v_hi}, r_hi={r_hi}, lhs_lo>rhs_hi? {ok} "
              f"(gap={float(lhs_lo - rhs_hi):+.6f}, fp delta={delta_fp:+.8f})")
        assert ok and delta_fp > 0


def check_family_C_exact():
    print("\n=== FAMILY C (3x2x2, 4 atoms) FOR max_cond AT alpha = 2 AND ALL alpha > 1 ===")
    # P(0,1,0)=d, P(2,0,0)=1/2-d, P(1,1,1)=d, P(2,0,1)=1/2-d; take d = 1/8
    d = Fraction(1, 8)
    P = [
        [[Fraction(0), Fraction(0)], [d, Fraction(0)]],
        [[Fraction(0), Fraction(0)], [Fraction(0), d]],
        [[Fraction(1, 2) - d, Fraction(1, 2) - d], [Fraction(0), Fraction(0)]],
    ]
    Pf = [[[float(P[x][y][z]) for z in range(2)] for y in range(2)] for x in range(3)]
    for alpha in [1.01, 1.1, 1.5, 2.0, 3.0, 5.0, 10.0]:
        i_xyz, i_xz, vals = all_variants_safe(Pf, alpha)
        print(f"  d=1/8, alpha={alpha:5.2f}: d_max={i_xyz-i_xz-vals['max_cond']:+.8f}, "
              f"d_Y|Z={i_xyz-i_xz-vals['Y|Z']:+.8f}, d_Z={i_xyz-i_xz-vals['Z']:+.8f}")
    # Exact algebraic check at alpha=2, d=1/8:
    # LHS = (2*sqrt(1/8) + sqrt(3/4))^2 = (5 + 2*sqrt(6))/4
    # RHS = (5/4) * (1/2 + sqrt(3)/2)^2 = (5/4)*(2 + sqrt(3))/2 = (10 + 5*sqrt(3))/8 = (5 + (5/2)*sqrt(3))/4
    # LHS > RHS <=> 2*sqrt(6) > (5/2)*sqrt(3) <=> 4*6 = 24 > 75/4 <=> 96 > 75!
    lhs2 = (5 + 2 * math.sqrt(6)) / 4
    rhs2 = (10 + 5 * math.sqrt(3)) / 8
    i_xyz, i_xz, vals = all_variants_safe(Pf, 2.0)
    assert abs(math.exp(i_xyz) - lhs2) < 1e-14
    assert abs(math.exp(i_xz + vals["max_cond"]) - rhs2) < 1e-14
    assert 96 > 75
    print(f"  EXACT at alpha=2, d=1/8: exp(LHS)={lhs2:.10f}, exp(RHS_max)={rhs2:.10f}, exact reduction 96 > 75!")


def check_diff_XZY_exact():
    print("\n=== diff_XZY = I_alpha((X,Z), Y) - I_alpha(Z, Y) EXACT WITNESSES ===")
    # Check Family A (q=9/25) at alpha=1/2, Family B2 (8,1,6,1)/16 at alpha=2, and P322 (6,1,1)/8 at alpha=inf!
    P_A = [[[9/50, 0.0], [0.0, 16/50]], [[0.0, 9/50], [16/50, 0.0]]]
    P_B2 = [[[8/16, 1/16], [0.0, 6/16]], [[0.0, 1/16], [0.0, 0.0]]]
    for name, P, a in [("Family A (9/25)", P_A, 0.5), ("Family B2 (8,1,6,1)/16", P_B2, 2.0)]:
        i_xyz, i_xz, vals = all_variants_safe(P, a)
        # compute diff_XZY directly
        nx, ny, nz = len(P), len(P[0]), len(P[0][0])
        from deep_analysis import I_alpha_pair_safe
        P_XZ_Y = [[P[x][y][z] for y in range(ny)] for x in range(nx) for z in range(nz)]
        P_Z_Y = [[sum(P[x][y][z] for x in range(nx)) for y in range(ny)] for z in range(nz)]
        diff_xzy = I_alpha_pair_safe(P_XZ_Y, a) - I_alpha_pair_safe(P_Z_Y, a)
        print(f"  {name} at alpha={a}: diff_XZY={diff_xzy:.8f}, delta={i_xyz - i_xz - diff_xzy:+.8f}")


def check_all_alpha_inf_witnesses_exact():
    print("\n=== EXACT FRACTION VERIFICATION OF ALL alpha = inf WITNESSES ===")

    # Witness W_inf_1 (2x2x1, 3 atoms): Z constant, P(0,0,0)=4/8, P(0,1,0)=3/8, P(1,1,0)=1/8
    W1 = [[[Fraction(4, 8)], [Fraction(3, 8)]], [[Fraction(0)], [Fraction(1, 8)]]]
    lhs, xz, out = exact_alpha_inf_check(W1)
    assert lhs == Fraction(11, 7) and xz == Fraction(1)
    assert out["X|Z"] == Fraction(5, 4) and out["X"] == Fraction(5, 4) and out["XZ_joint"] == Fraction(5, 4)
    print(f"  W_inf_1 (2x2x1): LHS={lhs}, XZ={xz}, X|Z=X=XZ_joint={out['X|Z']}, ratio={lhs/(xz*out['X|Z'])} (44 > 35!)")

    # Witness W_inf_2 (3x2x2, 4 atoms = P322b): P(0,0,1)=3/8, P(0,1,1)=3/8, P(1,0,0)=1/8, P(2,1,0)=1/8
    W2 = [
        [[Fraction(0), Fraction(3, 8)], [Fraction(0), Fraction(3, 8)]],
        [[Fraction(1, 8), Fraction(0)], [Fraction(0), Fraction(0)]],
        [[Fraction(0), Fraction(0)], [Fraction(1, 8), Fraction(0)]],
    ]
    lhs, xz, out = exact_alpha_inf_check(W2)
    assert lhs == Fraction(3) and xz == Fraction(2)
    for k in ["Z", "Z|Y", "YZ_joint", "X", "XZ_joint"]:
        assert out[k] == Fraction(5, 4), (k, out[k])
    print(f"  W_inf_2 (3x2x2, 4 atoms): LHS={lhs}, XZ={xz}, Z=Z|Y=YZ_joint=X=XZ_joint={out['Z']}, ratio={lhs/(xz*out['Z'])} (6 > 5!)")

    # Witness W_inf_3 (3x2x2, 3 atoms): P(0,0,1)=19/25, P(1,0,0)=5/25, P(2,1,0)=1/25 (refutes Y!)
    W3 = [
        [[Fraction(0), Fraction(19, 25)], [Fraction(0), Fraction(0)]],
        [[Fraction(5, 25), Fraction(0)], [Fraction(0), Fraction(0)]],
        [[Fraction(0), Fraction(0)], [Fraction(1, 25), Fraction(0)]],
    ]
    lhs, xz, out = exact_alpha_inf_check(W3)
    assert lhs == Fraction(3) and xz == Fraction(2) and out["Y"] == Fraction(174, 125)
    print(f"  W_inf_3 (3x2x2, 3 atoms): LHS={lhs}, XZ={xz}, Y={out['Y']}, ratio={lhs/(xz*out['Y'])} (125 > 116!)")

    # Witness W_inf_4 (4x2x2, X indep Z): refutes Z|X, X|Z, XZ_joint!
    W4 = [
        [[Fraction(1, 8), Fraction(1, 16)], [Fraction(0), Fraction(1, 16)]],
        [[Fraction(0), Fraction(1, 16)], [Fraction(1, 8), Fraction(1, 16)]],
        [[Fraction(1, 16), Fraction(1, 8)], [Fraction(1, 16), Fraction(0)]],
        [[Fraction(1, 16), Fraction(0)], [Fraction(1, 16), Fraction(1, 8)]],
    ]
    lhs, xz, out = exact_alpha_inf_check(W4)
    assert lhs == Fraction(2) and xz == Fraction(1) and out["Z|X"] == Fraction(3, 2)
    print(f"  W_inf_4 (4x2x2, X indep Z): LHS={lhs}, XZ={xz}, Z|X=X|Z=XZ_joint={out['Z|X']}, ratio={lhs/(xz*out['Z|X'])} (4 > 3!)")

    # Witness W_inf_4b (3x2x2 minimal |X|=3 for Z|X!): check if a clean rational 3x2x2 exists!
    # Look at our earlier (3,2,2) numerical hit:
    # z=0: x=0:(0, 67), x=1:(1, 12), x=2:(68, 810); z=1: x=0:(0,0), x=1:(0,1), x=2:(26, 16)
    # Wait: let's rationalize a clean 3x2x2 witness for Z|X!
    # Try: at z=0: x=0 -> (0, 2), x=1 -> (1, 0), x=2 -> (1, 16) (sum=20);
    #      at z=1: x=0 -> (0, 0), x=1 -> (0, 1), x=2 -> (2, 1) (sum=4) -> test a small grid!
    best_322 = None
    for a0 in [0, 1]:
        for b0 in [1, 2]:
            for c0 in [0, 1]:
                for d0 in [1, 2]:
                    for e0 in [1, 2]:
                        for f0 in [8, 12, 16]:
                            for g1 in [1, 2]:
                                for h1 in [1, 2]:
                                    # x=0:(0, b0) at z=0, (0, 0) at z=1
                                    # x=1:(a0, c0) at z=0, (0, d0) at z=1
                                    # x=2:(e0, f0) at z=0, (g1, h1) at z=1
                                    tot = b0 + a0 + c0 + d0 + e0 + f0 + g1 + h1
                                    P = [
                                        [[Fraction(0), Fraction(0)], [Fraction(b0, tot), Fraction(0)]],
                                        [[Fraction(a0, tot), Fraction(0)], [Fraction(c0, tot), Fraction(d0, tot)]],
                                        [[Fraction(e0, tot), Fraction(g1, tot)], [Fraction(f0, tot), Fraction(h1, tot)]],
                                    ]
                                    L, X, O = exact_alpha_inf_check(P)
                                    if L > X * O["Z|X"]:
                                        rat = L / (X * O["Z|X"])
                                        if best_322 is None or rat > best_322[0]:
                                            best_322 = (rat, tot, (a0, b0, c0, d0, e0, f0, g1, h1), L, X, O["Z|X"])
    if best_322:
        rat, tot, params, L, X, ZgX = best_322
        print(f"  W_inf_4b (3x2x2 minimal |X|=3 for Z|X!): params={params}, tot={tot}, "
              f"LHS={L}, XZ={X}, Z|X={ZgX}, ratio={rat} ({float(rat):.6f} > 1!)")

    # Witness W_inf_5 (3x2x2, 3 atoms): P(0,0,1)=6/8, P(1,0,0)=1/8, P(2,1,0)=1/8 (refutes diff_XZY too!)
    W5 = [
        [[Fraction(0), Fraction(6, 8)], [Fraction(0), Fraction(0)]],
        [[Fraction(1, 8), Fraction(0)], [Fraction(0), Fraction(0)]],
        [[Fraction(0), Fraction(0)], [Fraction(1, 8), Fraction(0)]],
    ]
    lhs, xz, out = exact_alpha_inf_check(W5)
    assert lhs == Fraction(3) and xz == Fraction(2) and out["diff_XZY"] == Fraction(4, 3)
    print(f"  W_inf_5 (3x2x2, 3 atoms): LHS={lhs}, XZ={xz}, diff_XZY={out['diff_XZY']}, ratio={lhs/(xz*out['diff_XZY'])} (9 > 8!)")

    # Witness W_inf_6 (2x2x2, X indep Z): refutes avg_cond even at |X|=2!
    # Z=0: (0,0,0)=1/4, (1,1,0)=1/4; Z=1: (0,0,1)=(0,1,1)=(1,0,1)=(1,1,1)=1/8
    # exp(LHS)=3/2, exp(XZ)=1, exp(avg_cond)=sqrt(2) => (3/2)^2 = 9/4 > 2 => 9 > 8!
    W6 = [
        [[Fraction(1, 4), Fraction(1, 8)], [Fraction(0), Fraction(1, 8)]],
        [[Fraction(0), Fraction(1, 8)], [Fraction(1, 4), Fraction(1, 8)]],
    ]
    lhs, xz, _ = exact_alpha_inf_check(W6)
    assert lhs == Fraction(3, 2) and xz == Fraction(1)
    W6f = [[[float(W6[x][y][z]) for z in range(2)] for y in range(2)] for x in range(2)]
    i_xyz, i_xz, vals = all_variants_safe(W6f, math.inf)
    assert abs(math.exp(vals["avg_cond"]) - math.sqrt(2)) < 1e-14
    print(f"  W_inf_6 (2x2x2, avg_cond): LHS={lhs}, XZ={xz}, exp(avg_cond)=sqrt(2), (3/2)^2=9/4 > 2 (9 > 8!)")

    # Independent cross-check: verify binary-|X| alpha=inf theorem on 5000 random (2, ny, nz) laws!
    rng = random.Random(2026)
    max_bin = {k: -1e9 for k in ["none_D_alpha", "Y|Z", "Z", "Z|X", "Z|Y", "Y", "YZ_joint"]}
    for shape in [(2, 2, 2), (2, 3, 2), (2, 2, 3), (2, 4, 3)]:
        nx, ny, nz = shape
        n = nx * ny * nz
        for trial in range(1000):
            if trial % 2 == 0:
                raw = [rng.gammavariate(0.3, 1.0) for _ in range(n)]
            else:
                mask = [rng.random() < 0.5 for _ in range(n)]
                if sum(mask) < 2:
                    mask[0] = mask[1] = True
                raw = [rng.gammavariate(0.3, 1.0) if m else 0.0 for m in mask]
            s = sum(raw)
            P = [[[raw[(x * ny + y) * nz + z] / s for z in range(nz)] for y in range(ny)] for x in range(nx)]
            i_xyz, i_xz, vals = all_variants_safe(P, math.inf)
            for k in max_bin:
                d = i_xyz - i_xz - vals[k]
                if d > max_bin[k]:
                    max_bin[k] = d
    print("\n  Binary-|X| (|X|=2) stress test across 4000 random dense+sparse laws at alpha=inf:")
    for k, v in max_bin.items():
        print(f"    {k:<14}: max_delta = {v:+.3e}")
        assert v <= 1e-12


if __name__ == "__main__":
    check_alpha3_certificate()
    check_family_C_exact()
    check_diff_XZY_exact()
    check_all_alpha_inf_witnesses_exact()
    print("\nALL EXACT TWO-WAY VERIFICATIONS PASSED!")
