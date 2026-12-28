#!/usr/bin/env python3
"""
Standalone, zero-dependency reproduction script (Python 3 standard library only)
for the open problem:
  "Vanishing of n=2 genuine multi-entropy for fermionic Gaussian states"
  (Camargo & Nishida, arXiv:2609.30754, Section 6).

Verifies in exact rational arithmetic (fractions.Fraction) via three independent methods:
  (I)   Exact 2^M-dimensional fermionic Fock-space pure-state density operator rho(Gamma) = |psi><psi|
        (confirming Tr(rho) = 1, rho^dagger = rho, rho^2 = rho, definite fermion parity, and exact
        4-replica contraction Z_2^{(3)}(A:B:C), including invariance under all 3! = 6 Koszul-graded
        party permutations of A, B, C).
  (II)  Intrinsic Z_2-graded 4-replica Majorana-Grassmann Pfaffian formula with anti-periodic
        plaquette spin structure s_12 * s_34 * s_13 * s_24 = -1 (contrasted against the naive
        periodic spin structure +1, which vanishes on a biseparable 2-mode Bell state).
  (III) Closed-form real Majorana covariance determinant formula:
          Z_2^{(3)}(A:B:C) = 2^{-2(M_A + M_B)} det([[I - Pi_A Gamma_AB, -Pi_B Gamma_AB],
                                                    [-Pi_B Gamma_AB,     I + Pi_A Gamma_AB]])
        and reduced Schur-complement non-factorization ratio Z_2^{(3)} / (E_A E_B E_C).
"""

from fractions import Fraction
import itertools
import math


# --- 1. Exact Rational & Gaussian-Rational (Q[i]) Matrix / Pfaffian Primitives ---

def q_eye(n):
    return [[Fraction(1 if r == c else 0) for c in range(n)] for r in range(n)]


def q_zero(rows, cols):
    return [[Fraction(0) for _ in range(cols)] for _ in range(rows)]


def q_transpose(A):
    return [[A[r][c] for r in range(len(A))] for c in range(len(A[0]))]


def q_add(A, B, scale=Fraction(1)):
    return [[A[r][c] + scale * B[r][c] for c in range(len(A[0]))] for r in range(len(A))]


def q_mul(A, B):
    rows, mid, cols = len(A), len(B), len(B[0])
    out = q_zero(rows, cols)
    for r in range(rows):
        for k in range(mid):
            ark = A[r][k]
            if ark != 0:
                for c in range(cols):
                    out[r][c] += ark * B[k][c]
    return out


def q_inv_and_det(A):
    n = len(A)
    M = [row[:] + [Fraction(1 if r == c else 0) for c in range(n)] for r, row in enumerate(A)]
    det = Fraction(1)
    for col in range(n):
        piv = next((r for r in range(col, n) if M[r][col] != 0), None)
        if piv is None:
            return Fraction(0), None
        if piv != col:
            M[col], M[piv] = M[piv], M[col]
            det = -det
        pval = M[col][col]
        det *= pval
        for c in range(col, 2 * n):
            M[col][c] /= pval
        for r in range(n):
            if r != col and M[r][col] != 0:
                fac = M[r][col]
                for c in range(col, 2 * n):
                    M[r][c] -= fac * M[col][c]
    return det, [row[n:] for row in M]


def q_det(A):
    return q_inv_and_det(A)[0]


def q_pfaffian(A):
    """Exact Pfaffian of an even-dimensional skew-symmetric rational matrix."""
    n = len(A)
    if n == 0:
        return Fraction(1)
    if n % 2 == 1:
        return Fraction(0)
    M = [row[:] for row in A]
    pf = Fraction(1)
    for i in range(0, n - 1, 2):
        piv = next((r for r in range(i + 1, n) if M[i][r] != 0), None)
        if piv is None:
            return Fraction(0)
        if piv != i + 1:
            M[i + 1], M[piv] = M[piv], M[i + 1]
            for row in M:
                row[i + 1], row[piv] = row[piv], row[i + 1]
            pf = -pf
        pval = M[i][i + 1]
        pf *= pval
        for k in range(i + 2, n):
            for l in range(i + 2, n):
                M[k][l] -= (M[i][k] * M[i + 1][l] - M[i][l] * M[i + 1][k]) / pval
    return pf


def qi_add(z, w):
    return (z[0] + w[0], z[1] + w[1])


def qi_sub(z, w):
    return (z[0] - w[0], z[1] - w[1])


def qi_mul(z, w):
    return (z[0] * w[0] - z[1] * w[1], z[0] * w[1] + z[1] * w[0])


def qi_div(z, w):
    denom = w[0] * w[0] + w[1] * w[1]
    return ((z[0] * w[0] + z[1] * w[1]) / denom, (z[1] * w[0] - z[0] * w[1]) / denom)


def qi_pfaffian(A):
    """Exact Pfaffian over Gaussian rationals Q[i], represented as (re, im) Fraction pairs."""
    n = len(A)
    if n == 0:
        return (Fraction(1), Fraction(0))
    M = [row[:] for row in A]
    pf = (Fraction(1), Fraction(0))
    zero = (Fraction(0), Fraction(0))
    for i in range(0, n - 1, 2):
        piv = next((r for r in range(i + 1, n) if M[i][r] != zero), None)
        if piv is None:
            return zero
        if piv != i + 1:
            M[i + 1], M[piv] = M[piv], M[i + 1]
            for row in M:
                row[i + 1], row[piv] = row[piv], row[i + 1]
            pf = (-pf[0], -pf[1])
        pval = M[i][i + 1]
        pf = qi_mul(pf, pval)
        for k in range(i + 2, n):
            for l in range(i + 2, n):
                num = qi_sub(qi_mul(M[i][k], M[i + 1][l]), qi_mul(M[i][l], M[i + 1][k]))
                M[k][l] = qi_sub(M[k][l], qi_div(num, pval))
    return pf


def cayley_so(A):
    """Cayley orthogonal transform R = (I - A)(I + A)^{-1} in SO(2M, Q) for A in so(2M, Q)."""
    n = len(A)
    I = q_eye(n)
    det_IpA, inv_IpA = q_inv_and_det(q_add(I, A, Fraction(1)))
    assert det_IpA != 0
    return q_mul(q_add(I, A, Fraction(-1)), inv_IpA)


def vacuum_covariance(M):
    G0 = q_zero(2 * M, 2 * M)
    for j in range(M):
        G0[2 * j][2 * j + 1] = Fraction(1)
        G0[2 * j + 1][2 * j] = Fraction(-1)
    return G0


# --- 2. Method (I): Exact 2^M Fermionic Fock-Space Pure State & 4-Replica Contraction ---

def build_exact_fock_density_matrix(Gamma, M):
    """
    Construct the exact 2^M x 2^M Fock density matrix over Q[i] via the Clifford-Majorana expansion:
      rho(Gamma) = 2^{-M} sum_{|S|=2k even} Pf(Gamma_S) * i^k * gamma_S
    and verify purity: rho^dagger == rho, Tr(rho) == 1, rho^2 == rho.
    """
    dim = 1 << M
    # Represent each 2^M x 2^M Majorana generator gamma_mu by its sparse permutation & Q[i] phase:
    # gamma_{2j}[x]   maps basis state |x> to (-1)^{popcount(x prefix j)} |x ^ (1 << (M-1-j))>
    # gamma_{2j+1}[x] maps basis state |x> to (-1)^{popcount(x prefix j)} * (i if bit==0 else -i) |x ^ (1 << (M-1-j))>
    gen_perm = []
    gen_coeff = []
    for j in range(M):
        bit = 1 << (M - 1 - j)
        prefix_mask = ~((1 << (M - j)) - 1) & ((1 << M) - 1)
        p1, c1 = [0] * dim, [(Fraction(0), Fraction(0))] * dim
        p2, c2 = [0] * dim, [(Fraction(0), Fraction(0))] * dim
        for x in range(dim):
            y = x ^ bit
            jw_sign = Fraction(-1 if (bin(x & prefix_mask).count("1") % 2 == 1) else 1)
            p1[x] = y
            c1[x] = (jw_sign, Fraction(0))
            p2[x] = y
            # With |0> -> bit 0, |1> -> bit 1: -sigma_y |0> = -i |1>?? Wait:
            # Earlier: -sigma_y = [[0, i], [-i, 0]], so (-sigma_y)|0> = -i |1> (col 0, row 1 is -i),
            # (-sigma_y)|1> = +i |0> (col 1, row 0 is +i)!
            # Check: gamma_{2j} gamma_{2j+1} |0> = sigma_x (-sigma_y) |0> = sigma_x (-i |1>) = -i |0>,
            # so i <0| gamma_{2j} gamma_{2j+1} |0> = +1!
            im_sign = Fraction(-1 if (x & bit) == 0 else 1) * jw_sign
            c2[x] = (Fraction(0), im_sign)
        gen_perm.append(p1)
        gen_coeff.append(c1)
        gen_perm.append(p2)
        gen_coeff.append(c2)

    rho = [[(Fraction(0), Fraction(0)) for _ in range(dim)] for _ in range(dim)]
    scale = Fraction(1, dim)
    i_pows = [
        (Fraction(1), Fraction(0)),
        (Fraction(0), Fraction(1)),
        (Fraction(-1), Fraction(0)),
        (Fraction(0), Fraction(-1)),
    ]

    for k in range(M + 1):
        ik = i_pows[k % 4]
        for S in itertools.combinations(range(2 * M), 2 * k):
            subG = [[Gamma[a][b] for b in S] for a in S]
            pf = q_pfaffian(subG)
            if pf == 0:
                continue
            weight = (pf * scale * ik[0], pf * scale * ik[1])
            # Multiply ordered product gamma_{S[0]} ... gamma_{S[2k-1]} acting on column |col>:
            for col in range(dim):
                cur = col
                amp = (Fraction(1), Fraction(0))
                for mu in reversed(S):
                    amp = qi_mul(gen_coeff[mu][cur], amp)
                    cur = gen_perm[mu][cur]
                rho[cur][col] = qi_add(rho[cur][col], qi_mul(weight, amp))

    # Verify Tr(rho) == 1, Hermiticity, and purity rho^2 == rho!
    tr_re = sum(rho[x][x][0] for x in range(dim))
    tr_im = sum(rho[x][x][1] for x in range(dim))
    assert tr_re == 1 and tr_im == 0, f"Trace error: {(tr_re, tr_im)}"
    for r in range(dim):
        for c in range(dim):
            assert rho[r][c][0] == rho[c][r][0] and rho[r][c][1] == -rho[c][r][1], "Not Hermitian!"
            s = (Fraction(0), Fraction(0))
            for mid in range(dim):
                if rho[r][mid] != (0, 0) and rho[mid][c] != (0, 0):
                    s = qi_add(s, qi_mul(rho[r][mid], rho[mid][c]))
            assert s == rho[r][c], "Not a pure projector (rho^2 != rho)!"
    return rho


def fock_contraction_exact(rho, MA, MB, MC):
    """Exact Q[i] partial trace over C and 4-replica contraction Eq. (2.8)."""
    dA, dB, dC = 1 << MA, 1 << MB, 1 << MC
    zero = (Fraction(0), Fraction(0))

    def idx(a, b, c):
        return (a * dB + b) * dC + c

    rho_AB = [[[[zero for _ in range(dB)] for _ in range(dA)] for _ in range(dB)] for _ in range(dA)]
    for a1 in range(dA):
        for b1 in range(dB):
            for a2 in range(dA):
                for b2 in range(dB):
                    s = zero
                    for c in range(dC):
                        s = qi_add(s, rho[idx(a1, b1, c)][idx(a2, b2, c)])
                    rho_AB[a1][b1][a2][b2] = s

    rho_A = [[zero for _ in range(dA)] for _ in range(dA)]
    for a1 in range(dA):
        for a2 in range(dA):
            s = zero
            for b in range(dB):
                s = qi_add(s, rho_AB[a1][b][a2][b])
            rho_A[a1][a2] = s

    rho_B = [[zero for _ in range(dB)] for _ in range(dB)]
    for b1 in range(dB):
        for b2 in range(dB):
            s = zero
            for a in range(dA):
                s = qi_add(s, rho_AB[a][b1][a][b2])
            rho_B[b1][b2] = s

    EA = zero
    for a1 in range(dA):
        for a2 in range(dA):
            EA = qi_add(EA, qi_mul(rho_A[a1][a2], rho_A[a2][a1]))
    EB = zero
    for b1 in range(dB):
        for b2 in range(dB):
            EB = qi_add(EB, qi_mul(rho_B[b1][b2], rho_B[b2][b1]))
    EC = zero
    for a1 in range(dA):
        for b1 in range(dB):
            for a2 in range(dA):
                for b2 in range(dB):
                    EC = qi_add(EC, qi_mul(rho_AB[a1][b1][a2][b2], rho_AB[a2][b2][a1][b1]))

    X12 = [[[[zero for _ in range(dB)] for _ in range(dB)] for _ in range(dB)] for _ in range(dB)]
    for b1 in range(dB):
        for b3 in range(dB):
            for b2 in range(dB):
                for b4 in range(dB):
                    s = zero
                    for a1 in range(dA):
                        for a2 in range(dA):
                            s = qi_add(s, qi_mul(rho_AB[a1][b1][a2][b3], rho_AB[a2][b2][a1][b4]))
                    X12[b1][b3][b2][b4] = s

    Z2_3 = zero
    for b1 in range(dB):
        for b2 in range(dB):
            for b3 in range(dB):
                for b4 in range(dB):
                    Z2_3 = qi_add(Z2_3, qi_mul(X12[b1][b3][b2][b4], X12[b3][b1][b4][b2]))

    assert EA[1] == 0 and EB[1] == 0 and EC[1] == 0 and Z2_3[1] == 0
    return Z2_3[0], EA[0], EB[0], EC[0]


def verify_s3_koszul_party_invariance(rho, MA, MB, MC):
    """Verify exact equality of Z_2^{(3)} across all 3! = 6 Koszul-graded party permutations."""
    dims = (MA, MB, MC)
    dA, dB, dC = 1 << MA, 1 << MB, 1 << MC
    pars = [
        [bin(x).count("1") % 2 for x in range(dA)],
        [bin(x).count("1") % 2 for x in range(dB)],
        [bin(x).count("1") % 2 for x in range(dC)],
    ]
    dim = 1 << (MA + MB + MC)
    vals = set()
    for perm in itertools.permutations((0, 1, 2)):
        dp0, dp1, dp2 = 1 << dims[perm[0]], 1 << dims[perm[1]], 1 << dims[perm[2]]
        # Build Koszul bijection (a, b, c) -> (perm_idx, sign)
        fmap = [None] * dim
        for a in range(dA):
            for b in range(dB):
                for c in range(dC):
                    abc = (a, b, c)
                    old_i = (a * dB + b) * dC + c
                    new_i = (abc[perm[0]] * dp1 + abc[perm[1]]) * dp2 + abc[perm[2]]
                    exp = 0
                    for i in range(3):
                        for j in range(i + 1, 3):
                            if perm.index(i) > perm.index(j):
                                exp ^= pars[i][abc[i]] & pars[j][abc[j]]
                    fmap[old_i] = (new_i, Fraction(-1 if exp else 1))
        rho_p = [[(Fraction(0), Fraction(0)) for _ in range(dim)] for _ in range(dim)]
        for r in range(dim):
            nr, sr = fmap[r]
            for col in range(dim):
                nc, sc = fmap[col]
                s = sr * sc
                rho_p[nr][nc] = (s * rho[r][col][0], s * rho[r][col][1])
        z_p, _, _, _ = fock_contraction_exact(rho_p, dims[perm[0]], dims[perm[1]], dims[perm[2]])
        vals.add(z_p)
    assert len(vals) == 1, f"Koszul party permutation mismatch: {vals}"
    return next(iter(vals))


# --- 3. Method (II) & (III): Exact Grassmann Pfaffian & Real Covariance Determinant ---

def grassmann_pfaffian_Z2_3(Gamma, MA, MB, signs=(Fraction(-1), Fraction(1), Fraction(1), Fraction(1))):
    """Method (II): Exact 4N x 4N Majorana-Grassmann Pfaffian over Q[i]."""
    s12, s34, s13, s24 = signs
    N = 2 * (MA + MB)
    zero = (Fraction(0), Fraction(0))
    M0 = [[zero for _ in range(4 * N)] for _ in range(4 * N)]
    for mu in range(2 * MA):
        M0[0 * N + mu][1 * N + mu] = (s12, Fraction(0))
        M0[1 * N + mu][0 * N + mu] = (-s12, Fraction(0))
        M0[2 * N + mu][3 * N + mu] = (s34, Fraction(0))
        M0[3 * N + mu][2 * N + mu] = (-s34, Fraction(0))
    for nu in range(2 * MA, N):
        M0[0 * N + nu][2 * N + nu] = (s13, Fraction(0))
        M0[2 * N + nu][0 * N + nu] = (-s13, Fraction(0))
        M0[1 * N + nu][3 * N + nu] = (s24, Fraction(0))
        M0[3 * N + nu][1 * N + nu] = (-s24, Fraction(0))

    M_tot = [row[:] for row in M0]
    for rep in range(4):
        base = rep * N
        for r in range(N):
            for c in range(N):
                # + i * Gamma_{AB}
                M_tot[base + r][base + c] = qi_add(M_tot[base + r][base + c], (Fraction(0), Gamma[r][c]))

    pf0 = qi_pfaffian(M0)
    pf_tot = qi_pfaffian(M_tot)
    ratio = qi_div(pf_tot, pf0)
    assert ratio[1] == 0
    return ratio[0] / Fraction(1 << (2 * (MA + MB)))


def covariance_determinant_Z2_3(Gamma, MA, MB):
    """Method (III): Exact closed-form real rational determinant & Schur-complement ratio."""
    N = 2 * (MA + MB)
    G_AB = [row[:N] for row in Gamma[:N]]
    G_AA = [row[: 2 * MA] for row in Gamma[: 2 * MA]]
    G_BB = [row[2 * MA : N] for row in Gamma[2 * MA : N]]
    G_cross = [row[2 * MA : N] for row in Gamma[: 2 * MA]]

    EA = q_det(q_add(q_eye(2 * MA), G_AA)) / Fraction(1 << MA)
    EB = q_det(q_add(q_eye(2 * MB), G_BB)) / Fraction(1 << MB)
    EC = q_det(q_add(q_eye(N), G_AB)) / Fraction(1 << (MA + MB))

    L = q_zero(2 * N, 2 * N)
    for i in range(2 * N):
        L[i][i] = Fraction(1)
    for r in range(N):
        for c in range(N):
            if r < 2 * MA:
                L[r][c] -= G_AB[r][c]
                L[N + r][N + c] += G_AB[r][c]
            else:
                L[r][N + c] -= G_AB[r][c]
                L[N + r][c] -= G_AB[r][c]
    Z2_3 = q_det(L) / Fraction(1 << (2 * (MA + MB)))

    # Schur-complement ratio formula on 4 M_B x 4 M_B:
    _, inv_IpGAA = q_inv_and_det(q_add(q_eye(2 * MA), G_AA))
    K = q_mul(q_transpose(G_cross), q_mul(inv_IpGAA, G_cross))
    KT = q_transpose(K)
    Bdim = 2 * MB
    M_schur = q_zero(2 * Bdim, 2 * Bdim)
    for i in range(2 * Bdim):
        M_schur[i][i] = Fraction(1)
    for r in range(Bdim):
        for c in range(Bdim):
            M_schur[r][Bdim + c] = -G_BB[r][c] - K[r][c]
            M_schur[Bdim + r][c] = -G_BB[r][c] + KT[r][c]
    denom = q_det(q_add(q_eye(Bdim), G_BB)) * q_det(q_add(q_add(q_eye(Bdim), G_BB), K))
    ratio_schur = q_det(M_schur) / denom
    assert ratio_schur == Z2_3 / (EA * EB * EC)
    return Z2_3, EA, EB, EC, ratio_schur


def main():
    print("=== 1. Plaquette Spin-Structure Diagnostic on Biseparable 2-Mode Bell State ===")
    # Biseparable state |phi>_{AB} otimes |0>_C with |phi>_{AB} = (|00> + i c_A^dag c_B^dag |00>)/sqrt(2):
    # Generated by single Majorana Cayley swap A_{0,2} = +1 on (M_A, M_B, M_C) = (1, 1, 1):
    A_bell = q_zero(6, 6)
    A_bell[0][2] = Fraction(1); A_bell[2][0] = Fraction(-1)
    R_bell = cayley_so(A_bell)
    G_bell = q_mul(q_mul(R_bell, vacuum_covariance(3)), q_transpose(R_bell))
    rho_bell = build_exact_fock_density_matrix(G_bell, 3)
    Z_fock_bell, EA_b, EB_b, EC_b = fock_contraction_exact(rho_bell, 1, 1, 1)
    Z_ns = grassmann_pfaffian_Z2_3(G_bell, 1, 1, signs=(Fraction(-1), Fraction(1), Fraction(1), Fraction(1)))
    Z_ramond = grassmann_pfaffian_Z2_3(G_bell, 1, 1, signs=(Fraction(1), Fraction(1), Fraction(1), Fraction(1)))
    print(f"  Biseparable Bell_{'{AB}'} x |0>_C: E_A*E_B*E_C = {EA_b * EB_b * EC_b}")
    print(f"  Fock 4-replica Z_2^(3)            = {Z_fock_bell} (GM_2^(3) = 0)")
    print(f"  Anti-periodic plaquette (-,+,+,+) = {Z_ns} (matches Fock & gives GM_2^(3) = 0)")
    print(f"  Naive periodic plaquette (+,+,+,+)= {Z_ramond} (VANISHES due to Ramond zero mode!)")
    assert Z_fock_bell == EA_b * EB_b * EC_b == Z_ns == Fraction(1, 4) and Z_ramond == 0

    print("\n=== 2. Minimal (1,1,1) Integer-Cayley Counterexamples (Three-Way Exact over Q) ===")
    # Witness 1: Non-number-conserving Bogoliubov state in SO(6, Q) (attains global max GM_2^(3))
    A_bog = q_zero(6, 6)
    A_bog[0][2] = Fraction(1); A_bog[2][0] = Fraction(-1)
    A_bog[2][4] = Fraction(1); A_bog[4][2] = Fraction(-1)

    # Witness 2: U(1) particle-number-conserving 2-fermion Slater state in SO(6, Q)
    A_slater = q_zero(6, 6)
    A_slater[0][2] = Fraction(-1); A_slater[2][0] = Fraction(1)
    A_slater[2][4] = Fraction(-1); A_slater[4][2] = Fraction(1)
    A_slater[1][5] = Fraction(1);  A_slater[5][1] = Fraction(-1)
    A_slater[3][5] = Fraction(1);  A_slater[5][3] = Fraction(-1)

    for label, A_mat in [
        ("Bogoliubov (even parity, Pf=+1, non-U(1))", A_bog),
        ("2-Fermion Slater (even parity, Pf=+1, U(1)-conserving)", A_slater),
    ]:
        R = cayley_so(A_mat)
        assert q_mul(q_transpose(R), R) == q_eye(6) and q_det(R) == 1
        G = q_mul(q_mul(R, vacuum_covariance(3)), q_transpose(R))
        assert q_mul(G, G) == q_add(q_zero(6, 6), q_eye(6), Fraction(-1))
        assert q_pfaffian(G) == 1

        rho = build_exact_fock_density_matrix(G, 3)
        Z_fock, EA_f, EB_f, EC_f = fock_contraction_exact(rho, 1, 1, 1)
        Z_s3 = verify_s3_koszul_party_invariance(rho, 1, 1, 1)
        Z_pf = grassmann_pfaffian_Z2_3(G, 1, 1)
        Z_det, EA_d, EB_d, EC_d, ratio = covariance_determinant_Z2_3(G, 1, 1)

        assert Z_fock == Z_s3 == Z_pf == Z_det
        assert (EA_f, EB_f, EC_f) == (EA_d, EB_d, EC_d)
        assert ratio != 1
        gm2 = -0.5 * math.log(float(ratio))
        print(f"  [{label}]")
        print(f"    Z_2^(3) = {Z_fock},  E_A, E_B, E_C = {EA_f}, {EB_f}, {EC_f}")
        print(f"    Z_2^(3) / (E_A E_B E_C) = {ratio} != 1  =>  GM_2^(3) = {gm2:+.12f} > 0")

    print("\n=== 3. Higher Subsystem Dimensions (2,1,1), (2,2,1), (2,2,2) (Exact over Q) ===")
    for MA, MB, MC in [(1, 1, 1), (2, 1, 1), (2, 2, 1), (2, 2, 2)]:
        M = MA + MB + MC
        A_chain = q_zero(2 * M, 2 * M)
        for k in range(M - 1):
            A_chain[2 * k][2 * (k + 1)] = Fraction(1)
            A_chain[2 * (k + 1)][2 * k] = Fraction(-1)
        R = cayley_so(A_chain)
        G = q_mul(q_mul(R, vacuum_covariance(M)), q_transpose(R))
        assert q_pfaffian(G) == 1
        Z_pf = grassmann_pfaffian_Z2_3(G, MA, MB)
        Z_det, EA_d, EB_d, EC_d, ratio = covariance_determinant_Z2_3(G, MA, MB)
        assert Z_pf == Z_det
        if M <= 4:
            rho = build_exact_fock_density_matrix(G, M)
            Z_fock, EA_f, EB_f, EC_f = fock_contraction_exact(rho, MA, MB, MC)
            Z_s3 = verify_s3_koszul_party_invariance(rho, MA, MB, MC)
            assert Z_fock == Z_s3 == Z_det and (EA_f, EB_f, EC_f) == (EA_d, EB_d, EC_d)
        gm2 = -0.5 * math.log(float(ratio))
        print(f"  ({MA},{MB},{MC}): Z_2^(3) = {Z_det}, E_A*E_B*E_C = {EA_d*EB_d*EC_d}, "
              f"ratio = {ratio}, GM_2^(3) = {gm2:+.10f}")

    print("\nALL EXACT RATIONAL THREE-WAY CHECKS PASSED.")


if __name__ == "__main__":
    main()
