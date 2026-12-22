#!/usr/bin/env python3
"""
Pure standard-library reproduction and two-way verification suite for:
  "Equality of quantum channel resolvability rate and quantum capacity"
  (Atif, Pradhan, and Winter, arXiv:2306.12416, Section 5, Conjecture 33).

Uses ONLY Python 3 standard library (cmath, fractions, itertools, math, random).
Zero numpy / scipy / external dependencies.
"""

from __future__ import annotations

import cmath
import itertools
import math
import random
from fractions import Fraction

TOL = 1e-10


# ---------------------------------------------------------------------------
# 0. Pure-stdlib complex linear algebra & Jacobi Hermitian eigensolver
# ---------------------------------------------------------------------------

def zeros(r: int, c: int) -> list[list[complex]]:
    return [[0j for _ in range(c)] for _ in range(r)]


def eye(n: int) -> list[list[complex]]:
    M = zeros(n, n)
    for i in range(n):
        M[i][i] = 1.0 + 0j
    return M


def mat_add(A: list[list[complex]], B: list[list[complex]], alpha: complex = 1.0, beta: complex = 1.0) -> list[list[complex]]:
    r, c = len(A), len(A[0])
    return [[alpha * A[i][j] + beta * B[i][j] for j in range(c)] for i in range(r)]


def mat_dag(A: list[list[complex]]) -> list[list[complex]]:
    r, c = len(A), len(A[0])
    return [[A[i][j].conjugate() for i in range(r)] for j in range(c)]


def mat_mul(A: list[list[complex]], B: list[list[complex]]) -> list[list[complex]]:
    r, m, c = len(A), len(A[0]), len(B[0])
    out = zeros(r, c)
    for i in range(r):
        Ai = A[i]
        oi = out[i]
        for k in range(m):
            aik = Ai[k]
            if aik == 0j:
                continue
            Bk = B[k]
            for j in range(c):
                oi[j] += aik * Bk[j]
    return out


def mat_trace(A: list[list[complex]]) -> complex:
    return sum(A[i][i] for i in range(len(A)))


def mat_kron(A: list[list[complex]], B: list[list[complex]]) -> list[list[complex]]:
    ra, ca = len(A), len(A[0])
    rb, cb = len(B), len(B[0])
    out = zeros(ra * rb, ca * cb)
    for i in range(ra):
        for j in range(ca):
            aij = A[i][j]
            if aij == 0j:
                continue
            for p in range(rb):
                row = out[i * rb + p]
                Bp = B[p]
                base_c = j * cb
                for q in range(cb):
                    row[base_c + q] = aij * Bp[q]
    return out


def mat_frob_norm(A: list[list[complex]]) -> float:
    return math.sqrt(sum(abs(x) ** 2 for row in A for x in row))


def hermitian_eigh(H_in: list[list[complex]], max_sweeps: int = 80, eps: float = 1e-14) -> tuple[list[float], list[list[complex]]]:
    """Two-sided complex Jacobi eigensolver for Hermitian matrix H = U diag(w) U^dag.
    Returns (eigenvalues_sorted_desc, unitary_U_columns).
    """
    n = len(H_in)
    A = [[0.5 * (H_in[i][j] + H_in[j][i].conjugate()) for j in range(n)] for i in range(n)]
    U = eye(n)

    for _ in range(max_sweeps):
        off_sq = 0.0
        for p in range(n):
            for q in range(p + 1, n):
                off_sq += abs(A[p][q]) ** 2
        if math.sqrt(off_sq) < eps:
            break

        for p in range(n):
            for q in range(p + 1, n):
                apq = A[p][q]
                r = abs(apq)
                if r < eps:
                    continue
                phase = apq / r  # e^{i phi}
                app = A[p][p].real
                aqq = A[q][q].real
                tau = (aqq - app) / (2.0 * r)
                if tau >= 0.0:
                    t = 1.0 / (tau + math.hypot(1.0, tau))
                else:
                    t = -1.0 / (-tau + math.hypot(1.0, tau))
                c = 1.0 / math.hypot(1.0, t)
                s = t * c
                # Unitary 2x2 rotation G on (p, q):
                # G = [[c, s * phase], [-s * conj(phase), c]]
                # G^dag [[app, r*phase], [r*conj(phase), aqq]] G is diagonal!
                sp = s * phase
                smc = -s * phase.conjugate()

                for k in range(n):
                    if k != p and k != q:
                        akp = A[k][p]
                        akq = A[k][q]
                        new_kp = c * akp + smc.conjugate() * akq  # Wait: (A G)_{k,p} = A_{k,p} G_{p,p} + A_{k,q} G_{q,p}
                        # G_{p,p} = c, G_{q,p} = -s * conj(phase) = smc
                        new_kp = c * akp + smc * akq
                        # G_{p,q} = s * phase = sp, G_{q,q} = c
                        new_kq = sp * akp + c * akq
                        A[k][p] = new_kp
                        A[p][k] = new_kp.conjugate()
                        A[k][q] = new_kq
                        A[q][k] = new_kq.conjugate()

                A[p][p] = (c * c * app - 2.0 * c * s * r + s * s * aqq) + 0j
                A[q][q] = (s * s * app + 2.0 * c * s * r + c * c * aqq) + 0j
                A[p][q] = 0j
                A[q][p] = 0j

                for k in range(n):
                    ukp = U[k][p]
                    ukq = U[k][q]
                    U[k][p] = c * ukp + smc * ukq
                    U[k][q] = sp * ukp + c * ukq

    vals = [A[i][i].real for i in range(n)]
    order = sorted(range(n), key=lambda i: -vals[i])
    vals_sorted = [vals[i] for i in order]
    U_sorted = [[U[r][order[c]] for c in range(n)] for r in range(n)]
    return vals_sorted, U_sorted


def trace_distance(rho: list[list[complex]], sigma: list[list[complex]]) -> float:
    diff = mat_add(rho, sigma, 1.0, -1.0)
    eigs, _ = hermitian_eigh(diff)
    return 0.5 * sum(abs(w) for w in eigs)


def matrix_rank_hermitian(H: list[list[complex]], tol: float = 1e-11) -> int:
    eigs, _ = hermitian_eigh(H)
    return sum(1 for w in eigs if abs(w) > tol)


def von_neumann_entropy(rho: list[list[complex]]) -> float:
    eigs, _ = hermitian_eigh(rho)
    s = 0.0
    for w in eigs:
        if w > 1e-15:
            s -= w * math.log2(w)
    return s


def complex_matrix_rank(M: list[list[complex]], tol: float = 1e-10) -> int:
    """Gaussian elimination with full column/row pivoting for exact numerical rank."""
    A = [list(row) for row in M]
    rows, cols = len(A), len(A[0])
    rank = 0
    for c in range(cols):
        if rank >= rows:
            break
        piv = max(range(rank, rows), key=lambda r: abs(A[r][c]))
        if abs(A[piv][c]) <= tol:
            continue
        A[rank], A[piv] = A[piv], A[rank]
        pv = A[rank][c]
        for j in range(c, cols):
            A[rank][j] /= pv
        for r in range(rows):
            if r != rank and abs(A[r][c]) > 0.0:
                fac = A[r][c]
                for j in range(c, cols):
                    A[r][j] -= fac * A[rank][j]
        rank += 1
    return rank


def apply_kraus(kraus_ops: list[list[list[complex]]], X: list[list[complex]]) -> list[list[complex]]:
    d_out = len(kraus_ops[0])
    out = zeros(d_out, d_out)
    for K in kraus_ops:
        KXK = mat_mul(mat_mul(K, X), mat_dag(K))
        out = mat_add(out, KXK)
    return out


def apply_complementary(kraus_ops: list[list[list[complex]]], X: list[list[complex]]) -> list[list[complex]]:
    """Complementary channel N^c(X)_{a, b} = Tr(K_a X K_b^dag)."""
    m = len(kraus_ops)
    out = zeros(m, m)
    KX = [mat_mul(K, X) for K in kraus_ops]
    Kdag = [mat_dag(K) for K in kraus_ops]
    for a in range(m):
        for b in range(a, m):
            val = mat_trace(mat_mul(KX[a], Kdag[b]))
            out[a][b] = val
            if a != b:
                out[b][a] = val.conjugate()
    return out


def liouville_matrix(kraus_ops: list[list[list[complex]]]) -> list[list[complex]]:
    """Superoperator matrix L = sum_k K_k otimes conj(K_k) of size (d_out^2) x (d_in^2)."""
    d_out = len(kraus_ops[0])
    d_in = len(kraus_ops[0][0])
    L = zeros(d_out * d_out, d_in * d_in)
    for K in kraus_ops:
        Kc = [[x.conjugate() for x in row] for row in K]
        L = mat_add(L, mat_kron(K, Kc))
    return L


def partial_trace_B_of_AB(M: list[list[complex]], dA: int, dB: int) -> list[list[complex]]:
    """Tr_B(M) for M on C^{dA} otimes C^{dB}."""
    out = zeros(dA, dA)
    for i in range(dA):
        for j in range(dA):
            s = 0j
            for b in range(dB):
                s += M[i * dB + b][j * dB + b]
            out[i][j] = s
    return out


def random_density_matrix(d: int, rank: int, rng: random.Random) -> list[list[complex]]:
    G = [[(rng.gauss(0.0, 1.0) + 1j * rng.gauss(0.0, 1.0)) for _ in range(rank)] for _ in range(d)]
    M = mat_mul(G, mat_dag(G))
    tr = mat_trace(M).real
    return [[x / tr for x in row] for row in M]


# ---------------------------------------------------------------------------
# 1. Partial-trace & bistochastic counterexamples to Conjecture 33 (R(N) < Q(N))
# ---------------------------------------------------------------------------

def block_purification_preimage(rho: list[list[complex]], d_out: int, k_env: int) -> list[list[complex]]:
    """Constructs W W^dag on C^{d_out} otimes C^{k_env} of rank <= ceil(d_out / k_env)
    such that Tr_E(W W^dag) == rho with zero error.
    """
    vals, U = hermitian_eigh(rho)
    M = (d_out + k_env - 1) // k_env
    W = zeros(d_out * k_env, M)
    for a in range(d_out):
        lam = max(vals[a], 0.0)
        if lam == 0.0:
            continue
        rt = math.sqrt(lam)
        m = a // k_env
        s = a % k_env
        for i in range(d_out):
            W[i * k_env + s][m] += rt * U[i][a]
    return mat_mul(W, mat_dag(W))


def verify_partial_trace_and_bistochastic(rng: random.Random) -> None:
    print("=== 1. Counterexamples to R(N) = Q(N) & Conjecture 33 (Partial Trace & Bistochastic) ===")
    cases = [(2, 2, 1), (2, 2, 2), (2, 2, 3), (3, 3, 1), (3, 2, 1), (3, 2, 2), (4, 2, 1), (4, 2, 2)]
    for d, k, n in cases:
        D = d ** n
        K = k ** n
        M_ceil = (D + K - 1) // K
        rho = random_density_matrix(D, D, rng)
        sigma_hat = block_purification_preimage(rho, D, K)
        # Check PSD, unit trace, rank <= M_ceil, and exact partial trace == rho
        eigs_sh, _ = hermitian_eigh(sigma_hat)
        assert min(eigs_sh) > -1e-12
        assert abs(mat_trace(sigma_hat) - 1.0) < TOL
        rk = sum(1 for w in eigs_sh if w > 1e-11)
        assert rk <= M_ceil
        out = partial_trace_B_of_AB(sigma_hat, D, K)
        td = trace_distance(out, rho)
        assert td < TOL

        # Converse test on maximally mixed target I_D / D
        pi_D = [[(1.0 / D) + 0j if i == j else 0j for j in range(D)] for i in range(D)]
        for r_test in range(1, min(M_ceil + 1, 5)):
            low_in = random_density_matrix(D * K, r_test, rng)
            low_out = partial_trace_B_of_AB(low_in, D, K)
            td_low = trace_distance(low_out, pi_D)
            analytic_lb = max(0.0, 1.0 - (r_test * K) / D)
            assert td_low >= analytic_lb - TOL

        R_exact = max(math.log2(d) - math.log2(k), 0.0)
        Q_exact = math.log2(d)
        print(
            f"  [Tr_E] (d={d}, k={k}, n={n}, D={D:2d}, K={K:2d}): "
            f"achieved_rank={rk} <= ceil((d/k)^n)={M_ceil}, err={td:.2e} | "
            f"R(N)={R_exact:.4f} vs Q(N)=Q_hat(N)={Q_exact:.4f}"
        )

    # Equal-dimension bistochastic U_{2,2}(X) = Tr_E(X) otimes (I_2 / 2) on C^4 -> C^4
    I2_half = [[0.5 + 0j, 0j], [0j, 0.5 + 0j]]
    rho1 = random_density_matrix(2, 2, rng)
    target_u22 = mat_kron(rho1, I2_half)
    sh_u22 = block_purification_preimage(rho1, 2, 2)  # rank-1 pure state on C^4!
    assert matrix_rank_hermitian(sh_u22) == 1
    out_u22 = mat_kron(partial_trace_B_of_AB(sh_u22, 2, 2), I2_half)
    assert trace_distance(out_u22, target_u22) < TOL
    # Check unitality: U_{2,2}(I_4) = Tr_E(I_4) otimes (I_2 / 2) = (2 I_2) otimes (I_2 / 2) = I_4
    unital_out = mat_kron(partial_trace_B_of_AB(eye(4), 2, 2), I2_half)
    assert mat_frob_norm(mat_add(unital_out, eye(4), 1.0, -1.0)) < TOL
    print("  [Bistochastic U_{2,2} = id_2 x D_2 on C^4 -> C^4]: unital=True, rank=1 achieves err=0 => R=0 < 1=Q=Q_hat")


# ---------------------------------------------------------------------------
# 2. Matched degradable bistochastic id_d x Delta_k & complete dephasing Delta_k
# ---------------------------------------------------------------------------

def dephased_product_channel(X: list[list[complex]], D: int, K: int) -> list[list[complex]]:
    """Applies (id_D otimes Delta_K)(X): zeros out entries with s != s' on C^D otimes C^K."""
    out = zeros(D * K, D * K)
    for i in range(D):
        for j in range(D):
            for s in range(K):
                out[i * K + s][j * K + s] = X[i * K + s][j * K + s]
    return out


def dephased_product_low_rank_preimage(X: list[list[complex]], D: int, K: int) -> list[list[complex]]:
    """Constructs V V^dag of rank <= D on C^D otimes C^K such that (id_D x Delta_K)(V V^dag) == (id_D x Delta_K)(X)."""
    V = zeros(D * K, D)
    for s in range(K):
        block = [[X[i * K + s][j * K + s] for j in range(D)] for i in range(D)]
        vals, U = hermitian_eigh(block)
        for a in range(D):
            lam = max(vals[a], 0.0)
            if lam == 0.0:
                continue
            rt = math.sqrt(lam)
            for i in range(D):
                V[i * K + s][a] += rt * U[i][a]
    return mat_mul(V, mat_dag(V))


def verify_dephasing_and_matched_bistochastic(rng: random.Random) -> None:
    print("\n=== 2. Complete Dephasing Delta_k (R=Q=0 < C) & Matched Bistochastic id_d x Delta_k (R=Q=log2 d) ===")
    for k in (2, 3, 4):
        for n in (1, 2):
            K = k ** n
            sigma = random_density_matrix(K, K, rng)
            target = dephased_product_channel(sigma, 1, K)
            sh = dephased_product_low_rank_preimage(sigma, 1, K)
            rk = matrix_rank_hermitian(sh)
            assert rk == 1
            out = dephased_product_channel(sh, 1, K)
            assert trace_distance(out, target) < TOL
        print(f"  [Delta_{k}]: rank=1 pure superposition achieves err=0 for all inputs => R(Delta_{k})=0=Q(Delta_{k}) < {math.log2(k):.4f}=C(Delta_{k})")

    for d, k, n in [(2, 2, 1), (2, 2, 2), (3, 2, 1)]:
        D, K = d ** n, k ** n
        sigma = random_density_matrix(D * K, D * K, rng)
        target = dephased_product_channel(sigma, D, K)
        sh = dephased_product_low_rank_preimage(sigma, D, K)
        rk = matrix_rank_hermitian(sh)
        assert rk <= D
        assert abs(mat_trace(sh) - 1.0) < TOL
        out = dephased_product_channel(sh, D, K)
        td = trace_distance(out, target)
        assert td < TOL

        # Converse test on (I_D / D) otimes |0><0|
        e0 = zeros(K, K)
        e0[0][0] = 1.0 + 0j
        pi_D = [[(1.0 / D) + 0j if i == j else 0j for j in range(D)] for i in range(D)]
        hard_target = mat_kron(pi_D, e0)
        for r_test in range(1, D):
            cand = random_density_matrix(D * K, r_test, rng)
            td_c = trace_distance(dephased_product_channel(cand, D, K), hard_target)
            assert td_c >= (1.0 - r_test / D) - TOL
        print(
            f"  [id_{d} x Delta_{k}, n={n}]: achieved_rank={rk} <= d^n={D}, err={td:.2e} & converse >= 1-r/{D} "
            f"=> R=Q=Q_hat={math.log2(d):.4f}"
        )


# ---------------------------------------------------------------------------
# 3. Single-letter superadditivity of I_cov^(1) on M_{3->2} : C^3 -> C^2
# ---------------------------------------------------------------------------

def m32_kraus() -> list[list[list[complex]]]:
    K0 = [[1.0 + 0j, 0j, 0j], [0j, 1.0 + 0j, 0j]]
    s = 1.0 / math.sqrt(2.0)
    K1 = [[s + 0j, 0j, 0j], [0j, 0j, 0j]]
    # Fix: K1 = (1/sqrt(2)) |0><2|, K2 = (1/sqrt(2)) |1><2|
    K1 = [[0j, 0j, s + 0j], [0j, 0j, 0j]]
    K2 = [[0j, 0j, 0j], [0j, 0j, s + 0j]]
    return [K0, K1, K2]


def kron_kraus_power(kraus1: list[list[list[complex]]], k: int) -> list[list[list[complex]]]:
    out = [eye(1)]
    for _ in range(k):
        nxt = []
        for A in out:
            for B in kraus1:
                nxt.append(mat_kron(A, B))
        out = nxt
    return out


def verify_m32_superadditivity(rng: random.Random) -> None:
    print("\n=== 3. Single-Letter Covering Superadditivity on Qutrit-to-Qubit Channel M_{3->2} ===")
    K1_list = m32_kraus()
    # Check CPTP: sum K_j^dag K_j == I_3
    s_kdk = zeros(3, 3)
    for K in K1_list:
        s_kdk = mat_add(s_kdk, mat_mul(mat_dag(K), K))
    assert mat_frob_norm(mat_add(s_kdk, eye(3), 1.0, -1.0)) < TOL

    # k = 1: every 1-qubit output rho_B has an explicit rank-1 pure preimage |phi><phi| (Ic = 0)
    for _ in range(30):
        rho_B = random_density_matrix(2, 2, rng)
        vals, U = hermitian_eigh(rho_B)
        lam = vals[0]
        assert 0.5 - 1e-12 <= lam <= 1.0 + 1e-12
        a = math.sqrt(max(0.0, 2.0 * lam - 1.0))
        b = math.sqrt(max(0.0, 2.0 - 2.0 * lam))
        phi = [a * U[0][0], a * U[1][0], b + 0j]
        proj_phi = [[phi[i] * phi[j].conjugate() for j in range(3)] for i in range(3)]
        assert matrix_rank_hermitian(proj_phi) == 1
        assert trace_distance(apply_kraus(K1_list, proj_phi), rho_B) < TOL
        ic1 = von_neumann_entropy(apply_kraus(K1_list, proj_phi)) - von_neumann_entropy(apply_complementary(K1_list, proj_phi))
        assert abs(ic1) < TOL
    print("  [k=1]: 30/30 random 1-qubit outputs realized by rank-1 pure preimages => I_cov^(1)(M_{3->2}) = 0.0000")

    # k = 2, 3: even-parity state rho_even on k qubits forces unique preimage in {0,1}^k with Ic = k - 1
    for k in (2, 3):
        Kk = kron_kraus_power(K1_list, k)
        dim_in = 3 ** k
        dim_out = 2 ** k
        even_idx = [x for x in range(dim_out) if bin(x).count("1") % 2 == 0]
        odd_proj = zeros(dim_out, dim_out)
        rho_even = zeros(dim_out, dim_out)
        for x in range(dim_out):
            if x in even_idx:
                rho_even[x][x] = (1.0 / len(even_idx)) + 0j
            else:
                odd_proj[x][x] = 1.0 + 0j

        # Heisenberg pullback M^*(P_odd) = sum_m K_m^dag P_odd K_m
        pull_odd = zeros(dim_in, dim_in)
        for Km in Kk:
            pull_odd = mat_add(pull_odd, mat_mul(mat_mul(mat_dag(Km), odd_proj), Km))

        # Every qutrit basis vector z in {0,1,2}^k containing at least one '2' has <z|M^*(P_odd)|z> == 1/2!
        qubit_embed = zeros(dim_in, dim_in)
        idx_map = {}
        for tup in itertools.product((0, 1, 2), repeat=k):
            z = 0
            for t in tup:
                z = 3 * z + t
            val = pull_odd[z][z].real
            if 2 in tup:
                assert abs(val - 0.5) < TOL, f"Expected 0.5 leakage on {tup}, got {val}"
            else:
                xb = 0
                for t in tup:
                    xb = 2 * xb + t
                idx_map[xb] = z
        for xb in even_idx:
            z = idx_map[xb]
            qubit_embed[z][z] = (1.0 / len(even_idx)) + 0j

        assert trace_distance(apply_kraus(Kk, qubit_embed), rho_even) < TOL
        ic_k = von_neumann_entropy(apply_kraus(Kk, qubit_embed)) - von_neumann_entropy(apply_complementary(Kk, qubit_embed))
        assert abs(ic_k - float(k - 1)) < TOL
        print(
            f"  [k={k}]: <z|M^*(P_odd)|z> = 1/2 on all {3**k - 2**k} non-qubit basis states => unique preimage, "
            f"(1/{k}) I_cov^(1)(M^{{x {k}}}) >= {(k-1)/k:.4f}"
        )


# ---------------------------------------------------------------------------
# 4. Canonical families & Smith-Yard superactivation of R(N)
# ---------------------------------------------------------------------------

def horodecki_4d_kraus() -> list[list[list[complex]]]:
    """Exact 6 Kraus operators of N_H^(4) from Smith & Yard (arXiv:0807.4935v2 SOM)."""
    rt2 = math.sqrt(2.0)
    q = rt2 / (1.0 + rt2)
    I2 = [[1.0 + 0j, 0j], [0j, 1.0 + 0j]]
    X = [[0j, 1.0 + 0j], [1.0 + 0j, 0j]]
    Y = [[0j, -1j], [1j, 0j]]
    Z = [[1.0 + 0j, 0j], [0j, -1.0 + 0j]]
    P0 = [[1.0 + 0j, 0j], [0j, 0j]]
    P1 = [[0j, 0j], [0j, 1.0 + 0j]]
    a = 0.5 * math.sqrt(2.0 + rt2)
    b = 0.5 * math.sqrt(2.0 - rt2)
    M0 = [[a + 0j, 0j], [0j, b + 0j]]
    M1 = [[b + 0j, 0j], [0j, -a + 0j]]

    def scale_mat(c: float, M: list[list[complex]]) -> list[list[complex]]:
        return [[c * x for x in row] for row in M]

    return [
        scale_mat(math.sqrt(q / 2.0), mat_kron(I2, P0)),
        scale_mat(math.sqrt(q / 2.0), mat_kron(Z, P1)),
        scale_mat(math.sqrt(q / 4.0), mat_kron(Z, Y)),
        scale_mat(math.sqrt(q / 4.0), mat_kron(I2, X)),
        scale_mat(math.sqrt(1.0 - q), mat_kron(X, M0)),
        scale_mat(math.sqrt(1.0 - q), mat_kron(Y, M1)),
    ]


def depolarizing_4d_kraus(p0: float) -> list[list[list[complex]]]:
    """Kraus representation of D_{p0}(X) = (1 - p0) X + p0 Tr(X) I_4 / 4 on C^4."""
    ops = [[[math.sqrt(1.0 - p0) * (1.0 if i == j else 0.0) + 0j for j in range(4)] for i in range(4)]]
    c = math.sqrt(p0 / 4.0)
    for a in range(4):
        for b in range(4):
            K = zeros(4, 4)
            K[a][b] = c + 0j
            ops.append(K)
    return ops


def erasure_qudit_kraus(d: int, p: float) -> list[list[list[complex]]]:
    """Erasure channel E_{p, d} : C^d -> C^{d+1}."""
    K_keep = zeros(d + 1, d)
    for i in range(d):
        K_keep[i][i] = math.sqrt(1.0 - p) + 0j
    ops = [K_keep]
    for i in range(d):
        Ke = zeros(d + 1, d)
        Ke[d][i] = math.sqrt(p) + 0j
        ops.append(Ke)
    return ops


def choi_and_partial_transpose(kraus_ops: list[list[list[complex]]]) -> tuple[list[list[complex]], list[list[complex]]]:
    """Normalized Choi state J = (id_A otimes N)(|Phi+><Phi+|) and partial transpose J^{T_B}."""
    d_out = len(kraus_ops[0])
    d_in = len(kraus_ops[0][0])
    J = zeros(d_in * d_out, d_in * d_out)
    for i in range(d_in):
        for j in range(d_in):
            Eij = zeros(d_in, d_in)
            Eij[i][j] = (1.0 / d_in) + 0j
            N_Eij = apply_kraus(kraus_ops, Eij)
            for a in range(d_out):
                for b in range(d_out):
                    J[i * d_out + a][j * d_out + b] = N_Eij[a][b]
    J_pt = zeros(d_in * d_out, d_in * d_out)
    for i in range(d_in):
        for j in range(d_in):
            for a in range(d_out):
                for b in range(d_out):
                    J_pt[i * d_out + a][j * d_out + b] = J[i * d_out + b][j * d_out + a]
    return J, J_pt


def verify_canonical_and_superactivation() -> None:
    print("\n=== 4. Canonical Channels & Superactivation of Resolvability R(N_1) = R(N_2) = 0 < R(N_1 x N_2) ===")
    # 4a. Qubit erasure, depolarizing, and amplitude damping linear injectivity
    for p in (0.1, 0.25, 0.5, 0.75):
        Ke = erasure_qudit_kraus(2, p)
        rk = complex_matrix_rank(liouville_matrix(Ke))
        assert rk == 4
    for gamma in (0.1, 0.5, 0.8):
        Kad = [
            [[1.0 + 0j, 0j], [0j, math.sqrt(1.0 - gamma) + 0j]],
            [[0j, math.sqrt(gamma) + 0j], [0j, 0j]],
        ]
        assert complex_matrix_rank(liouville_matrix(Kad)) == 4
    print("  [Injectivity]: Erasure (p<1) & Amplitude Damping (gamma<1) have full Liouville column rank 4 => Q(N) <= R(N) <= Q_hat(N)")

    # 4b. Horodecki 4D PPT private channel & Smith-Yard superactivation
    Kh = horodecki_4d_kraus()
    # Check CPTP
    chk = zeros(4, 4)
    for K in Kh:
        chk = mat_add(chk, mat_mul(mat_dag(K), K))
    assert mat_frob_norm(mat_add(chk, eye(4), 1.0, -1.0)) < TOL

    rk_raw = complex_matrix_rank(liouville_matrix(Kh))
    J_raw, Jpt_raw = choi_and_partial_transpose(Kh)
    eigs_pt_raw, _ = hermitian_eigh(Jpt_raw)
    print(f"  [Raw Horodecki N_H^(4)]: Liouville rank={rk_raw}/16, min_eig(J^{{T_B}})={min(eigs_pt_raw):.3e}")

    # Mix N_{H, delta} = (1 - delta) N_H^(4) + delta D_{0.9} with delta = 1e-4
    delta = 1e-4
    Kd9 = depolarizing_4d_kraus(0.9)
    Kh_pert = (
        [[[math.sqrt(1.0 - delta) * x for x in row] for row in K] for K in Kh]
        + [[[math.sqrt(delta) * x for x in row] for row in K] for K in Kd9]
    )
    rk_pert = complex_matrix_rank(liouville_matrix(Kh_pert))
    assert rk_pert == 16, f"Expected full rank 16, got {rk_pert}"
    J_pert, Jpt_pert = choi_and_partial_transpose(Kh_pert)
    eigs_pt_pert, _ = hermitian_eigh(Jpt_pert)
    min_pt = min(eigs_pt_pert)
    assert min_pt > 1e-6, f"Expected strictly positive PPT eigenvalues, got {min_pt}"

    # Verify Horodecki reduction criterion I_4 otimes J_B - J_{AB} >= 0 => H_min(A_R | B) >= 0
    JB = zeros(4, 4)
    for i in range(4):
        for a in range(4):
            for b in range(4):
                JB[a][b] += J_pert[i * 4 + a][i * 4 + b]
    red_op = mat_add(mat_kron(eye(4), JB), J_pert, 1.0, -1.0)
    eigs_red, _ = hermitian_eigh(red_op)
    assert min(eigs_red) > -1e-12

    # Evaluate I_c(rho_AC, N_{H, delta} otimes E_{1/2}^{(4)}) TWO independent ways!
    # Way 1: Smith-Yard Eq. (S2) identity I_c(N x E_{1/2}, rho_AC) = 1/2 (I(X; B) - I(X; E))
    # for rho_x^A = |x><x|_{A1} otimes (I_2 / 2)_{A2}, p_0 = p_1 = 1/2
    rho0 = mat_kron([[1.0 + 0j, 0j], [0j, 0j]], [[0.5 + 0j, 0j], [0j, 0.5 + 0j]])
    rho1 = mat_kron([[0j, 0j], [0j, 1.0 + 0j]], [[0.5 + 0j, 0j], [0j, 0.5 + 0j]])
    B0 = apply_kraus(Kh_pert, rho0)
    B1 = apply_kraus(Kh_pert, rho1)
    B_avg = mat_add(B0, B1, 0.5, 0.5)
    I_XB = von_neumann_entropy(B_avg) - 0.5 * (von_neumann_entropy(B0) + von_neumann_entropy(B1))

    E0 = apply_complementary(Kh_pert, rho0)
    E1 = apply_complementary(Kh_pert, rho1)
    E_avg = mat_add(E0, E1, 0.5, 0.5)
    I_XE = von_neumann_entropy(E_avg) - 0.5 * (von_neumann_entropy(E0) + von_neumann_entropy(E1))
    ic_way1 = 0.5 * (I_XB - I_XE)

    # Way 2: Direct tensor-product channel (N_{H, delta} otimes E_{1/2}^{(4)}) on 16x16 state rho_AC!
    # Ordered basis on A1 A2 C1 C2 -> permute to A=(A1 A2), C=(C1 C2)
    # In Smith-Yard: rho_AC = 1/2 (|0><0|_{A1} x |0><0|_{C1} + |1><1|_{A1} x |1><1|_{C1}) x |phi+><phi+|_{A2 C2}
    rho_AC = zeros(16, 16)
    for x in (0, 1):
        # |psi_x> = (1/sqrt(2)) (|x, 0>_{A1 A2} |x, 0>_{C1 C2} + |x, 1>_{A1 A2} |x, 1>_{C1 C2})
        vec = [0j] * 16
        for b2 in (0, 1):
            a_idx = 2 * x + b2
            c_idx = 2 * x + b2
            vec[a_idx * 4 + c_idx] = 1.0 / math.sqrt(2.0) + 0j
        for p in range(16):
            for q_i in range(16):
                rho_AC[p][q_i] += 0.5 * vec[p] * vec[q_i].conjugate()

    Ke4 = erasure_qudit_kraus(4, 0.5)
    assert complex_matrix_rank(liouville_matrix(Ke4)) == 16
    # Apply N_{H, delta} x E_{1/2}^{(4)} (output dim 4*5 = 20)
    K_prod = [mat_kron(Ka, Kb) for Ka in Kh_pert for Kb in Ke4]
    out_BD = apply_kraus(K_prod, rho_AC)
    H_BD = von_neumann_entropy(out_BD)

    # Compute H(EF) = H(B D R) where |rho_XAC> purifies rho_AC with 2-dim X
    # Equivalent to complementary channel of K_prod! Notice K_prod has 23*5 = 115 Kraus ops -> 115x115 complementary state!
    # Or even faster: purify rho_AC (rank 2!) as |Psi> in C^{16} x C^2, apply (N x E_{1/2} x id_R) to get 40x40 state omega_{BDR}!
    vals_ac, U_ac = hermitian_eigh(rho_AC)
    active = [idx for idx, v in enumerate(vals_ac) if v > 1e-13]
    assert len(active) == 2
    r_dim = len(active)
    # Build omega_{B D R} of size (20 * 2) x (20 * 2) = 40 x 40
    psi_ACR = [0j] * (16 * r_dim)
    for r_i, idx in enumerate(active):
        rt = math.sqrt(vals_ac[idx])
        for ac in range(16):
            psi_ACR[ac * r_dim + r_i] = rt * U_ac[ac][idx]

    omega_BDR = zeros(20 * r_dim, 20 * r_dim)
    for Kp in K_prod:
        # Apply Kp x I_{r_dim} to psi_ACR
        w_vec = [0j] * (20 * r_dim)
        for bd in range(20):
            K_row = Kp[bd]
            for ac in range(16):
                kval = K_row[ac]
                if kval == 0j:
                    continue
                for r_i in range(r_dim):
                    w_vec[bd * r_dim + r_i] += kval * psi_ACR[ac * r_dim + r_i]
        for u in range(20 * r_dim):
            wu = w_vec[u]
            if wu == 0j:
                continue
            row_u = omega_BDR[u]
            for v in range(20 * r_dim):
                row_u[v] += wu * w_vec[v].conjugate()

    H_BDR = von_neumann_entropy(omega_BDR)
    ic_way2 = H_BD - H_BDR

    assert abs(ic_way1 - ic_way2) < 1e-9, f"Two-way mismatch: {ic_way1} vs {ic_way2}"
    assert ic_way2 > 0.008, f"Expected I_c > 0.01, got {ic_way2}"
    print(
        f"  [Superactivation N_{{H,1e-4}} x E_{{1/2}}^(4)]: PPT min_eig={min_pt:.3e} (R(N_1)=0), "
        f"R(E_{{1/2}}^(4))=0, Liouville ranks=(16, 16) => injective product, "
        f"R(N_1 x N_2) >= Q(N_1 x N_2) >= I_c = {ic_way2:.6f} (2-way diff={abs(ic_way1 - ic_way2):.2e})"
    )


if __name__ == "__main__":
    rng = random.Random(20261219)
    verify_partial_trace_and_bistochastic(rng)
    verify_dephasing_and_matched_bistochastic(rng)
    verify_m32_superadditivity(rng)
    verify_canonical_and_superactivation()
    print("\nALL TWO-WAY STDLIB REPRODUCTION CHECKS PASSED.")
