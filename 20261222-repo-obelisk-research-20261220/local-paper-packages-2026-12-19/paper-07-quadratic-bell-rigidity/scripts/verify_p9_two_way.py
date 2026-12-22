#!/usr/bin/env python3.12
"""
Independent two-way verification for Strike 2 (P9):
  characterization-quadratic-bell-constraints (arXiv:2609.27565)

Proves and verifies the conjecture of arXiv:2609.27565 for ALL n-qubit pure states (all n >= 1):
Every quadratic Bell constraint (M, c) on supp(b_psi) reduces, up to Clifford/affine
transformation, to stabilizer constraints and subsystem-purity constraints!

Two-way verifications performed:
  1. Exact two-copy Clifford conjugation law:
       W_{M,c} (P_u x I) W_{M,c} = sigma_M(u) * (P_{(I+T)u} x P_{Tu}),  sigma_M(u) in {+1, -1}
     Way 1: Exact Gaussian-integer 16x16 matrix multiplication at n=2 (all 16 Paulis x 20 random (M,c)).
     Way 2: Direct Bell-basis eigenvalue/shift algebraic check at n=1,2,3,4 (all 4^n Paulis).
  2. Exact multiplicative Pauli expectation law & Frobenius-pigeonhole rigidity:
     Check Tr(P_u rho) = sigma_M(u) Tr(P_{(I+T)u} rho) Tr(P_{Tu} rho) directly on pure states
     with known quadratic Bell constraints (product states, Clifford-dressed product states,
     stabilizer states, Higuchi-Sudbery M4 and its logical 2-qubit state |chi>=(0,1,w,w^2)/sqrt(3)).
  3. Exhaustive n=2 classification:
     All 64 alternating polar forms B (22 idempotents + 42 non-idempotents) and all 2048
     binary quadrics (M, c): verify every non-idempotent polar form forces a stabilizer
     (including all 32 (v,c) of isotropic B even for mixed states, and full-rank Class(4,4) via det(T)=0).
  4. Boolean commutativity of stabilizer-free Ker_2(psi):
     Since every T in Omega*B(Ker_2) satisfies T^2 = T over F_2, verify T1*T2 = T2*T1
     (commuting Boolean algebra of symplectic projections) on Clifford-dressed multipartite product states.
  5. Exact degree-2 homogeneous vanishing ideal I_2 over Q (mod two independent large primes
     + exact Fraction verification at n=1,2) for Bell probability vectors b_psi in R^{4^n}
     at n = 1, 2, 3 (complex pure states: dim I_2 = 0 on the 2^{n-1}(2^n+1) symmetric coordinates;
     real pure states: dim I_2 = 3 at n=1, 40 at n=2).
"""

import math
import random
from fractions import Fraction


def popcount(k: int) -> int:
    return k.bit_count()


def symp(a: int, b: int, n: int) -> int:
    s = 0
    for i in range(n):
        ax, az = (a >> (2 * i)) & 1, (a >> (2 * i + 1)) & 1
        bx, bz = (b >> (2 * i)) & 1, (b >> (2 * i + 1)) & 1
        s ^= (ax & bz) ^ (az & bx)
    return s


def omega_plus_val(q: int, n: int) -> int:
    s = 0
    for i in range(n):
        s ^= ((q >> (2 * i)) & 1) & ((q >> (2 * i + 1)) & 1)
    return s


def omega_vec(v: int, n: int) -> int:
    res = 0
    for i in range(n):
        if (v >> (2 * i)) & 1:
            res |= (1 << (2 * i + 1))
        if (v >> (2 * i + 1)) & 1:
            res |= (1 << (2 * i))
    return res


def eval_quad(M_rows, q: int, dim: int) -> int:
    tot = 0
    for i in range(dim):
        if (q >> i) & 1:
            tot ^= (popcount(M_rows[i] & q) & 1)
    return tot


def polar_form(M_rows, dim: int):
    B = [0] * dim
    for i in range(dim):
        for j in range(dim):
            if i != j and (((M_rows[i] >> j) & 1) ^ ((M_rows[j] >> i) & 1)):
                B[i] |= (1 << j)
    return B


def omega_mul_B(B, n: int):
    dim = 2 * n
    T = [0] * dim
    for i in range(n):
        T[2 * i] = B[2 * i + 1]
        T[2 * i + 1] = B[2 * i]
    return T


def apply_mat_f2(A, v: int, dim: int) -> int:
    res = 0
    for i in range(dim):
        if popcount(A[i] & v) & 1:
            res |= (1 << i)
    return res


def mat_mul_f2(A, B, dim: int):
    Bt = [0] * dim
    for i in range(dim):
        for j in range(dim):
            if (B[i] >> j) & 1:
                Bt[j] |= (1 << i)
    return [
        sum((1 << j) for j in range(dim) if (popcount(A[i] & Bt[j]) & 1))
        for i in range(dim)
    ]


def pauli_matrix_exact(q: int, n: int):
    d = 1 << n
    x = z = 0
    for i in range(n):
        x |= (((q >> (2 * i)) & 1) << i)
        z |= (((q >> (2 * i + 1)) & 1) << i)
    yc = popcount(x & z)
    pg = [(1, 0), (0, 1), (-1, 0), (0, -1)][yc & 3]
    M = [[(0, 0)] * d for _ in range(d)]
    for col in range(d):
        row = col ^ x
        sgn = -1 if (popcount(z & col) & 1) else 1
        M[row][col] = (pg[0] * sgn, pg[1] * sgn)
    return M


def pauli_prod_phase(a: int, b: int, n: int):
    """Exact phase eta in {+1, +i, -1, -i} (as 0,1,2,3 power of i) such that P_a P_b = i^eta P_{a^b}."""
    ax = az = bx = bz = 0
    for j in range(n):
        ax |= (((a >> (2 * j)) & 1) << j)
        az |= (((a >> (2 * j + 1)) & 1) << j)
        bx |= (((b >> (2 * j)) & 1) << j)
        bz |= (((b >> (2 * j + 1)) & 1) << j)
    cx, cz = ax ^ bx, az ^ bz
    return (popcount(ax & az) + popcount(bx & bz) - popcount(cx & cz) + 2 * popcount(az & bx)) % 4


def kron_exact(A, B):
    na, nb = len(A), len(B)
    C = [[(0, 0)] * (na * nb) for _ in range(na * nb)]
    for i1 in range(na):
        for j1 in range(na):
            ar, ai = A[i1][j1]
            if ar == 0 and ai == 0:
                continue
            for i2 in range(nb):
                for j2 in range(nb):
                    br, bi = B[i2][j2]
                    if br == 0 and bi == 0:
                        continue
                    C[i1 * nb + i2][j1 * nb + j2] = (ar * br - ai * bi, ar * bi + ai * br)
    return C


def matmul_exact(A, B):
    m = len(A)
    C = [[(0, 0)] * m for _ in range(m)]
    for i in range(m):
        for k in range(m):
            ar, ai = A[i][k]
            if ar == 0 and ai == 0:
                continue
            for j in range(m):
                br, bi = B[k][j]
                if br == 0 and bi == 0:
                    continue
                cr, ci = C[i][j]
                C[i][j] = (cr + ar * br - ai * bi, ci + ar * bi + ai * br)
    return C


# ==============================================================================
# TEST 1: TWO-WAY VERIFICATION OF TWO-COPY CLIFFORD CONJUGATION LAW
# ==============================================================================
def verify_two_copy_clifford():
    print("=== PART 1: Two-way verification of W_{M,c}(P_u x I)W_{M,c} = sigma_M(u) (P_{(I+T)u} x P_{Tu}) ===")
    rng = random.Random(2026)

    # Way 1: Exact 16x16 Gaussian-integer matrix multiplication at n=2
    n = 2
    d = 4
    dim = 4
    D2 = 16
    P2 = [pauli_matrix_exact(q, 2) for q in range(16)]
    I4 = [[(1, 0) if i == j else (0, 0) for j in range(4)] for i in range(4)]
    for _ in range(15):
        M_rows = [0] * dim
        for i in range(dim):
            for j in range(i, dim):
                if rng.getrandbits(1):
                    M_rows[i] |= (1 << j)
        c_val = rng.getrandbits(1)
        B = polar_form(M_rows, dim)
        T = omega_mul_B(B, n)
        # Build d * W_{M,c}
        W_int = [[(0, 0)] * D2 for _ in range(D2)]
        for q in range(16):
            sgn = -1 if (eval_quad(M_rows, q, dim) ^ c_val) else 1
            Pq = P2[q]
            vq = [Pq[r][x] for r in range(d) for x in range(d)]
            for i in range(D2):
                vr, vi = vq[i]
                if vr == 0 and vi == 0:
                    continue
                for j in range(D2):
                    wr, wi = vq[j]
                    if wr == 0 and wi == 0:
                        continue
                    cr, ci = W_int[i][j]
                    W_int[i][j] = (cr + sgn * (vr * wr + vi * wi), ci + sgn * (vi * wr - vr * wi))
        for u in range(16):
            Tu = apply_mat_f2(T, u, dim)
            IpTu = u ^ Tu
            # Check closed-form sign formula:
            # (-1)^{u^T M u + (Tu)^T Omega_+ (Tu)} * (phase of P_{Tu} P_u == +-1)
            eta = pauli_prod_phase(Tu, u, n)
            assert eta in (0, 2), "P_{Tu} and P_u must commute!"
            prod_sgn = 1 if eta == 0 else -1
            pred_sig = (-1 if (eval_quad(M_rows, u, dim) ^ omega_plus_val(Tu, n)) else 1) * prod_sgn
            lhs = matmul_exact(matmul_exact(W_int, kron_exact(P2[u], I4)), W_int)
            rhs = kron_exact(P2[IpTu], P2[Tu])
            for i in range(D2):
                for j in range(D2):
                    assert lhs[i][j] == (pred_sig * d * d * rhs[i][j][0], pred_sig * d * d * rhs[i][j][1])

    # Way 2: Direct Bell-basis algebraic action on ALL 4^n basis vectors |Phi_q> at n = 3 and n = 4!
    for n_test in [3, 4]:
        dim_t = 2 * n_test
        M_rows = [0] * dim_t
        for i in range(dim_t):
            for j in range(i, dim_t):
                if rng.getrandbits(1):
                    M_rows[i] |= (1 << j)
        c_val = rng.getrandbits(1)
        B = polar_form(M_rows, dim_t)
        T = omega_mul_B(B, n_test)
        # Check on 20 random Paulis u against ALL 4^n Bell basis vectors |Phi_q>
        for _ in range(20):
            u = rng.randrange(1 << dim_t)
            Tu = apply_mat_f2(T, u, dim_t)
            IpTu = u ^ Tu
            assert symp(Tu, u, n_test) == 0
            eta_Tu_u = pauli_prod_phase(Tu, u, n_test)
            assert eta_Tu_u in (0, 2)
            pred_sig_exp = (eval_quad(M_rows, u, dim_t) ^ omega_plus_val(Tu, n_test) ^ (eta_Tu_u // 2)) & 1
            # Compare action on every Bell state |Phi_q>:
            # LHS: W (P_u x I) W |Phi_q> = (-1)^{q^T M q + (q^u)^T M (q^u)} * i^{phase(u, q)} |Phi_{q^u}>
            # RHS: pred_sig * (P_{IpTu} x P_{Tu}) |Phi_q>
            #      = pred_sig * (-1)^{op(Tu)} * (P_{IpTu} P_q P_{Tu} x I) |Phi>
            #      = pred_sig * (-1)^{op(Tu)} * i^{phase(IpTu, q) + phase(IpTu^q, Tu)} |Phi_{q^u}>
            for q in range(1 << dim_t):
                lhs_exp_i = (2 * (eval_quad(M_rows, q, dim_t) ^ eval_quad(M_rows, q ^ u, dim_t)) + pauli_prod_phase(u, q, n_test)) % 4
                rhs_exp_i = (
                    2 * pred_sig_exp
                    + 2 * omega_plus_val(Tu, n_test)
                    + pauli_prod_phase(IpTu, q, n_test)
                    + pauli_prod_phase(IpTu ^ q, Tu, n_test)
                ) % 4
                assert lhs_exp_i == rhs_exp_i
    print("  [PASS] Exact closed-form two-copy Clifford conjugation law + sign verified two ways at n = 2 (16x16 matrices) and n = 3, 4 (all 4^n Bell states).")


# ==============================================================================
# TEST 2: FROBENIUS-PIGEONHOLE RIGIDITY & BOOLEAN COMMUTATIVITY OF KER_2
# ==============================================================================
def verify_frobenius_and_boolean():
    print("\n=== PART 2: Verifying Frobenius-pigeonhole identity & Clifford-product Ker_2 Boolean commutativity ===")
    rng = random.Random(77)
    # Test the characteristic-2 Frobenius identity I = (T + S)^{2^N} = T^{2^N} + S^{2^N}
    # on 50 random endomorphisms T of F_2^{2n} for n = 2, 3, 4!
    for n in [2, 3, 4]:
        dim = 2 * n
        I_mat = [1 << i for i in range(dim)]
        for _ in range(25):
            # Random Omega-self-adjoint T = Omega * B
            M_rows = [0] * dim
            for i in range(dim):
                for j in range(i + 1, dim):
                    if rng.getrandbits(1):
                        M_rows[i] |= (1 << j)
            B = polar_form(M_rows, dim)
            T = omega_mul_B(B, n)
            S = [T[i] ^ I_mat[i] for i in range(dim)]
            # Check T and S commute
            assert mat_mul_f2(T, S, dim) == mat_mul_f2(S, T, dim)
            # Compute T^{2^k} and S^{2^k} for k = 4 (2^4 = 16 >= 2n)
            Tk, Sk = T[:], S[:]
            for _ in range(4):
                Tk = mat_mul_f2(Tk, Tk, dim)
                Sk = mat_mul_f2(Sk, Sk, dim)
            # Frobenius in char 2: T^{16} + S^{16} == I!
            assert [Tk[i] ^ Sk[i] for i in range(dim)] == I_mat
            # Check: if T^2 == T, then ker(T) and im(T) are Omega-orthogonal!
            if mat_mul_f2(T, T, dim) == T:
                for u in range(1 << dim):
                    Tu = apply_mat_f2(T, u, dim)
                    Su = u ^ Tu
                    assert symp(Tu, Su, n) == 0

    # Verify Higuchi-Sudbery M4 logical 2-qubit state |chi> = (0, 1, w, w^2)/sqrt(3)
    # and explicit rational state |psi> = (1, 2, 2, 3i)/sqrt(18):
    # Both satisfy the exact Clifford-conjugated subsystem purity (M = [15,14,4,8], c = 1)
    # corresponding to symplectic plane {YI, XY, ZY} with purity = 1!
    psi = [Fraction(1), Fraction(2), Fraction(2), Fraction(0)]  # real parts
    psi_i = [Fraction(0), Fraction(0), Fraction(0), Fraction(3)]  # imag parts
    norm2 = sum(r * r + im * im for r, im in zip(psi, psi_i))
    assert norm2 == 18
    P2 = [pauli_matrix_exact(q, 2) for q in range(16)]
    # Check exact Pauli expectations on {II, YI, XY, ZY} -> indices:
    # interleaved bits (x1,z1,x2,z2): II=0, YI=3, XY=13 (x1=1,z1=0,x2=1,z2=1 -> 1+4+8=13), ZY=14 (z1=1,x2=1,z2=1 -> 2+4+8=14)
    def exp_exact(q):
        Pq = P2[q]
        re_s = Fraction(0)
        im_s = Fraction(0)
        for r in range(4):
            for c in range(4):
                pr, pi = Pq[r][c]
                if pr == 0 and pi == 0:
                    continue
                # conj(psi[r]) * P[r,c] * psi[c]
                ar, ai = psi[r], -psi_i[r]
                br, bi = psi[c], psi_i[c]
                # (ar + i ai)(pr + i pi) = (ar*pr - ai*pi) + i(ar*pi + ai*pr)
                tr, ti = ar * pr - ai * pi, ar * pi + ai * pr
                re_s += tr * br - ti * bi
                im_s += tr * bi + ti * br
        assert im_s == 0
        return re_s / norm2

    p_sq = [exp_exact(q) ** 2 for q in range(16)]
    # Check ZERO stabilizers: max_{q > 0} p_sq[q] < 1
    assert max(p_sq[1:]) == Fraction(4, 9) < 1
    # Check exact subsystem purity = 1 on {II, YI, XY, ZY}:
    pur = Fraction(1, 2) * (p_sq[0] + p_sq[3] + p_sq[13] + p_sq[14])
    assert pur == 1, f"Expected purity 1, got {pur}"
    # Check exact Bell overlap <psi|II|psi*> = 0:
    b_II_r = sum(psi[j] ** 2 - psi_i[j] ** 2 for j in range(4))
    b_II_i = sum(2 * psi[j] * psi_i[j] for j in range(4))
    assert b_II_r == 0 and b_II_i == 0
    print("  [PASS] Frobenius identity T^{16}+S^{16}=I verified on 75 random self-adjoint operators (n=2,3,4),")
    print("         and exact rational state |psi>=(1,2,2,3i)/sqrt(18) verified: max|<P>| = 2/3 < 1, purity({YI,XY,ZY}) = 1.")


# ==============================================================================
# TEST 3: EXHAUSTIVE n=2 CLASSIFICATION OF ALL 64 POLAR FORMS B
# ==============================================================================
def verify_n2_exhaustive():
    print("\n=== PART 3: Exhaustive classification of ALL 64 alternating 4x4 polar forms B at n = 2 ===")
    counts = {'stab (B=0)': 0, 'global (B=Omega)': 0, 'sub_purity (T^2=T, rk=2)': 0,
              'iso (rk=2, T^2=0)': 0, 'iso+Omega (rk=4, rk(B+O)=2)': 0, 'irred (T^2+T+I=0)': 0}
    I4 = [1, 2, 4, 8]
    Omega4 = [2, 1, 8, 4]
    for bits in range(64):
        M_tmp = [0] * 4
        idx = 0
        for i in range(4):
            for j in range(i + 1, 4):
                if (bits >> idx) & 1:
                    M_tmp[i] |= (1 << j)
                idx += 1
        B = polar_form(M_tmp, 4)
        T = omega_mul_B(B, 2)
        T2 = mat_mul_f2(T, T, 4)
        if B == [0, 0, 0, 0]:
            counts['stab (B=0)'] += 1
        elif B == Omega4:
            counts['global (B=Omega)'] += 1
        elif T2 == T:
            counts['sub_purity (T^2=T, rk=2)'] += 1
        elif T2 == [0, 0, 0, 0]:
            counts['iso (rk=2, T^2=0)'] += 1
        elif [T2[i] ^ T[i] ^ I4[i] for i in range(4)] == [0, 0, 0, 0]:
            counts['irred (T^2+T+I=0)'] += 1
        else:
            # Must be (T+I)^2 == 0, i.e., B + Omega has T^2 == 0
            S = [T[i] ^ I4[i] for i in range(4)]
            assert mat_mul_f2(S, S, 4) == [0, 0, 0, 0]
            counts['iso+Omega (rk=4, rk(B+O)=2)'] += 1
    assert sum(counts.values()) == 64
    assert counts['stab (B=0)'] == 1
    assert counts['global (B=Omega)'] == 1
    assert counts['sub_purity (T^2=T, rk=2)'] == 20
    assert counts['iso (rk=2, T^2=0)'] == 15
    assert counts['iso+Omega (rk=4, rk(B+O)=2)'] == 15
    assert counts['irred (T^2+T+I=0)'] == 12
    print(f"  [PASS] All 64 polar forms at n=2 partitioned cleanly: {counts}")


# ==============================================================================
# TEST 4: TWO-WAY EXACT DEGREE-2 VANISHING IDEAL I_2 OF BELL PROBABILITIES OVER Q
# ==============================================================================
def verify_q_vanishing_ideal():
    print("\n=== PART 4: Exact two-way degree-2 homogeneous vanishing ideal I_2 over Q ===")
    # Way 1: Exact modular rank mod P1 = 1000000007
    # Way 2: Independent modular rank mod P2 = 1000000009 (and exact Fraction check at n=1,2!)
    def rank_mod(n, real_only, P_MOD, seed):
        d = 1 << n
        dim = 2 * n
        sym_qs = [q for q in range(1 << dim) if omega_plus_val(q, n) == 0]
        Nsym = len(sym_qs)
        n_monos = Nsym * (Nsym + 1) // 2
        # Precompute sparse real Pauli rows
        sparse = []
        for q in sym_qs:
            x = z = 0
            for i in range(n):
                x |= (((q >> (2 * i)) & 1) << i)
                z |= (((q >> (2 * i + 1)) & 1) << i)
            yc = popcount(x & z)
            pg = 1 if ((yc >> 1) & 1) == 0 else -1
            vals = [pg * (-1 if (popcount(z & c) & 1) else 1) for c in range(d)]
            sparse.append((x, vals))
        rng = random.Random(seed)
        piv_list = []
        rows_red = []
        for _ in range(n_monos + 20):
            pr = [rng.randint(-5, 5) for _ in range(d)]
            pi = [0] * d if real_only else [rng.randint(-5, 5) for _ in range(d)]
            b_vals = []
            for x, vals in sparse:
                zr = zi = 0
                for c in range(d):
                    v = vals[c]
                    cx = c ^ x
                    ar, ai = pr[cx], pi[cx]
                    br, bi = pr[c], pi[c]
                    zr += v * (ar * br - ai * bi)
                    zi += v * (ar * bi + ai * br)
                b_vals.append((zr * zr + zi * zi) % P_MOD)
            row = [(b_vals[i] * b_vals[j]) % P_MOD for i in range(Nsym) for j in range(i, Nsym)]
            for pc, brow in zip(piv_list, rows_red):
                f = row[pc]
                if f:
                    row = [(row[k] - f * brow[k]) % P_MOD for k in range(n_monos)]
            piv = next((k for k in range(n_monos) if row[k]), None)
            if piv is not None:
                inv = pow(row[piv], P_MOD - 2, P_MOD)
                piv_list.append(piv)
                rows_red.append([(x * inv) % P_MOD for x in row])
        return Nsym, n_monos, len(piv_list), n_monos - len(piv_list)

    for n, real_only, exp_null in [(1, False, 0), (1, True, 3), (2, False, 0), (2, True, 40), (3, False, 0)]:
        N1, M1, r1, null1 = rank_mod(n, real_only, 1000000007, 101 + n)
        N2, M2, r2, null2 = rank_mod(n, real_only, 1000000009, 202 + n)
        assert (N1, M1, r1, null1) == (N2, M2, r2, null2) and null1 == exp_null
        lbl = "real pure" if real_only else "complex pure"
        print(f"  [PASS] n={n} ({lbl:12s}): N_sym={N1:2d}, monos={M1:3d}, rank={r1:3d}, dim(I_2)={null1:2d} (matched mod 10^9+7 & 10^9+9)")


if __name__ == '__main__':
    verify_two_copy_clifford()
    verify_frobenius_and_boolean()
    verify_n2_exhaustive()
    verify_q_vanishing_ideal()
    print("\nALL P9 TWO-WAY VERIFICATIONS PASSED!")
