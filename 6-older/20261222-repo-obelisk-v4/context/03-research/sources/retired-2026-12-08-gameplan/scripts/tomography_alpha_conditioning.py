"""
tomography_alpha_conditioning.py
Stress-test Cone3D Krylov tomographic observability in real float64 arithmetic:
1. Full singular value spectra, effective numerical ranks (at rel tol 1e-3, 1e-6, 1e-10),
   and condition numbers for:
   - Unscaled Krylov [R; RL; ...; RL^{K-1}]
   - Spectral-normalized Krylov [R; R(L/rho); ...; R(L/rho)^{K-1}]
   - Discrete-time semigroup map [R; R exp(dt L); ...; R exp((M-1) dt L)]
     (uniform physical dt, fast generator dt, and optimal log-spaced multi-scale grid)
   - Exact continuous-time Observability Gramian W_O(T) (upper bound on any sampling)
   - Restriction to ker(R) (purely dynamic / hidden-pairing observability)
2. Hosts: Cone3D, Cone3DExactArea, FlatMeridian, MatchedCylinder (+ WeightedTable, OrderedTable)
   at n = 4, 8, 12, 16, g = 0 and g = 1.
"""
import sys
import math
from fractions import Fraction as F
sys.path.insert(0, '/Users/will/Developer/obelisk-v5/arena')
import hosts as H
import evaluate as E
import numpy as np
from scipy.linalg import expm, svd, null_space

np.set_printoptions(precision=4, suppress=False, linewidth=140)


def build_float_system(mk, n, g_val=0):
    h = mk(n)
    N = len(h.sites)
    ix = {s: a for a, s in enumerate(h.sites)}
    V = np.array([float(h.vol[s]) for s in h.sites], dtype=np.float64)
    C = np.zeros((N, N), dtype=np.float64)
    for (a, b), w in h.links.items():
        i, j, wf = ix[a], ix[b], float(w)
        C[i, j] += wf
        C[j, i] += wf
    if g_val and h.has_partner:
        for s in h.sites:
            p = h.partner[s]
            i, j = ix[s], ix[p]
            if i < j:
                c = float(g_val) * 0.5 * (V[i] + V[j])
                C[i, j] += c
                C[j, i] += c
    col = C.sum(axis=0)
    Lap = C - np.diag(col)
    L = Lap / V[None, :]  # L[a, b] = Lap[a, b] / V[b]
    # Symmetric similarity: A = V^{-1/2} Lap V^{-1/2}, L = V^{1/2} A V^{-1/2}
    inv_sqrtV = 1.0 / np.sqrt(V)
    sqrtV = np.sqrt(V)
    Asym = (inv_sqrtV[:, None] * Lap) * inv_sqrtV[None, :]
    Asym = 0.5 * (Asym + Asym.T)
    eigvals, Q = np.linalg.eigh(Asym)  # ascending order, <= 0
    # Clamp tiny positive numerical noise to 0
    eigvals = np.minimum(eigvals, 0.0)
    # Fine pooled sensor R (n x N)
    R = np.zeros((n, N), dtype=np.float64)
    for a, s in enumerate(h.sites):
        R[h.y[s], a] += 0.5
        R[h.x[s], a] += 0.5
    return h, L, R, V, sqrtV, inv_sqrtV, eigvals, Q


def krylov_matrix(L, R, K, normalize_L=False):
    rho = np.linalg.norm(L, 2) if normalize_L else 1.0
    if rho == 0:
        rho = 1.0
    Ls = L / rho
    blocks = []
    cur = R.copy()
    for _ in range(K):
        blocks.append(cur)
        cur = cur @ Ls
    return np.vstack(blocks)


def semigroup_matrix_fast(R, sqrtV, inv_sqrtV, eigvals, Q, times):
    """Build O_semi = [R exp(t_0 L); R exp(t_1 L); ...] via exact spectral decomposition.
    exp(t L) = diag(sqrtV) @ Q @ diag(exp(t * eigvals)) @ Q.T @ diag(inv_sqrtV)
    So R exp(t L) = (R diag(sqrtV) Q) @ diag(exp(t * eigvals)) @ (Q.T diag(inv_sqrtV)).
    """
    B = (R * sqrtV[None, :]) @ Q          # (n, N)
    C_right = Q.T * inv_sqrtV[None, :]    # (N, N)
    blocks = []
    for t in times:
        E_t = np.exp(t * eigvals)
        blocks.append((B * E_t[None, :]) @ C_right)
    return np.vstack(blocks)


def gramian_svs(R, sqrtV, inv_sqrtV, eigvals, Q, T_gen):
    """Exact singular values of the continuous-time observation operator u -> R e^{tL} u on L^2([0, T_gen]).
    W_O(T) = int_0^T (R e^{tL})^T (R e^{tL}) dt
           = C_right^T [ (B^T B) * H(T) ] C_right
    Note: normalized by 1/T so singular values are RMS observation amplitude over [0, T].
    """
    B = (R * sqrtV[None, :]) @ Q
    C_right = Q.T * inv_sqrtV[None, :]
    BtB = B.T @ B
    lam_sum = eigvals[:, None] + eigvals[None, :]
    with np.errstate(divide='ignore', invalid='ignore'):
        H = np.where(np.abs(lam_sum) < 1e-13, T_gen, (np.exp(lam_sum * T_gen) - 1.0) / lam_sum)
    M = BtB * H
    W = C_right.T @ M @ C_right
    W = 0.5 * (W + W.T)
    evals = np.linalg.eigvalsh(W)[::-1]
    evals = np.maximum(evals, 0.0)
    return np.sqrt(evals / T_gen)


def sv_metrics(svs, N):
    s1 = svs[0] if len(svs) > 0 and svs[0] > 0 else 1.0
    rel = svs / s1
    r3 = int(np.sum(rel > 1e-3))
    r6 = int(np.sum(rel > 1e-6))
    r10 = int(np.sum(rel > 1e-10))
    s_min = svs[N - 1] if len(svs) >= N else 0.0
    cond = (s1 / s_min) if s_min > 1e-300 else np.inf
    return s1, s_min, cond, r3, r6, r10


def main():
    hosts_list = [H.Cone3D, H.Cone3DExactArea, H.FlatMeridian, H.MatchedCylinder]
    sizes = [4, 8, 12, 16]

    print("=" * 130)
    print("PART 1: KRYLOV OBSERVABILITY MATRIX [R; RL; ...; RL^{K-1}] (K = N // n + 6, capped at N)")
    print("Relative tolerance effective rank: sigma_i / sigma_1 > tol")
    print("=" * 130)
    header = (f"{'Host':17s} {'n':>2s} {'g':>2s} {'N':>4s} {'K':>3s} | "
              f"{'Unscaled Krylov':^36s} | {'Norm-L Krylov (L/||L||_2)':^36s}")
    subhdr = (f"{'':17s} {'':>2s} {'':>2s} {'':>4s} {'':>3s} | "
              f"{'cond':>11s} {'r(1e-3)':>7s} {'r(1e-6)':>7s} {'r(1e-10)':>8s} | "
              f"{'cond':>11s} {'r(1e-3)':>7s} {'r(1e-6)':>7s} {'r(1e-10)':>8s}")
    print(header)
    print(subhdr)
    print("-" * 130)

    for n in sizes:
        for mk in hosts_list:
            h_tmp = mk(n)
            gs = (0, 1) if h_tmp.has_partner else (0,)
            for g in gs:
                h, L, R, V, sqrtV, inv_sqrtV, eigvals, Q = build_float_system(mk, n, g)
                N = len(h.sites)
                # Number of steps K: enough to reach full algebraic rank (for Cone3D steps ~ 2n-1 to 2n+2)
                K = min(N, 2 * n + 4)
                O_raw = krylov_matrix(L, R, K, normalize_L=False)
                O_nrm = krylov_matrix(L, R, K, normalize_L=True)
                sv_raw = svd(O_raw, compute_uv=False)
                sv_nrm = svd(O_nrm, compute_uv=False)
                _, _, c_raw, r3a, r6a, r10a = sv_metrics(sv_raw, N)
                _, _, c_nrm, r3b, r6b, r10b = sv_metrics(sv_nrm, N)
                print(f"{h.name:17s} {n:2d} {g:2d} {N:4d} {K:3d} | "
                      f"{c_raw:11.2e} {r3a:7d} {r6a:7d} {r10a:8d} | "
                      f"{c_nrm:11.2e} {r3b:7d} {r6b:7d} {r10b:8d}")
        print()

    print("=" * 130)
    print("PART 2: DISCRETE-TIME SEMIGROUP MAP [R; R exp(dt L); ...] & EXACT CONTINUOUS GRAMIAN W_O(T)")
    print("Grid A: Uniform physical time t_phys in [0, 2.0], M=100 (dt_gen = 0.02*(n/4)^2)")
    print("Grid B: Optimal multi-scale log grid: t=0 + 99 log-spaced in [1e-3/||L||, 4.0*(n/4)^2]")
    print("Gramian: Exact continuous L^2([0, T]) over T_phys = 4.0 (theoretical upper bound)")
    print("=" * 130)
    header2 = (f"{'Host':17s} {'n':>2s} {'g':>2s} {'N':>4s} | "
               f"{'Uniform Semi (M=100)':^30s} | {'Log-spaced Semi (M=100)':^30s} | {'Cont. Gramian W_O':^30s}")
    subhdr2 = (f"{'':17s} {'':>2s} {'':>2s} {'':>4s} | "
               f"{'cond':>9s} {'r-3':>5s} {'r-6':>5s} {'r-10':>6s} | "
               f"{'cond':>9s} {'r-3':>5s} {'r-6':>5s} {'r-10':>6s} | "
               f"{'cond':>9s} {'r-3':>5s} {'r-6':>5s} {'r-10':>6s}")
    print(header2)
    print(subhdr2)
    print("-" * 130)

    for n in sizes:
        sc = (n / 4.0) ** 2
        for mk in hosts_list:
            h_tmp = mk(n)
            gs = (0, 1) if h_tmp.has_partner else (0,)
            for g in gs:
                h, L, R, V, sqrtV, inv_sqrtV, eigvals, Q = build_float_system(mk, n, g)
                N = len(h.sites)
                rho = max(abs(eigvals[0]), 1.0)
                t_unif = np.linspace(0.0, 2.0 * sc, 100)
                t_log = np.concatenate([[0.0], np.geomspace(1e-3 / rho, 4.0 * sc, 99)])
                O_u = semigroup_matrix_fast(R, sqrtV, inv_sqrtV, eigvals, Q, t_unif) / math.sqrt(len(t_unif))
                O_l = semigroup_matrix_fast(R, sqrtV, inv_sqrtV, eigvals, Q, t_log) / math.sqrt(len(t_log))
                sv_u = svd(O_u, compute_uv=False)
                sv_l = svd(O_l, compute_uv=False)
                sv_g = gramian_svs(R, sqrtV, inv_sqrtV, eigvals, Q, 4.0 * sc)
                _, _, cu, r3u, r6u, r10u = sv_metrics(sv_u, N)
                _, _, cl, r3l, r6l, r10l = sv_metrics(sv_l, N)
                _, _, cg, r3g, r6g, r10g = sv_metrics(sv_g, N)
                print(f"{h.name:17s} {n:2d} {g:2d} {N:4d} | "
                      f"{cu:9.2e} {r3u:5d} {r6u:5d} {r10u:6d} | "
                      f"{cl:9.2e} {r3l:5d} {r6l:5d} {r10l:6d} | "
                      f"{cg:9.2e} {r3g:5d} {r6g:5d} {r10g:6d}")
        print()

    print("=" * 130)
    print("PART 3: PURELY DYNAMIC OBSERVABILITY ON ker(R) (STATIC-BLIND SUBSPACE, dim = N - n)")
    print("This strips out the trivial n static boundary readings at t=0 and measures ONLY")
    print("how many hidden-pairing degrees of freedom are numerically recoverable from time evolution!")
    print("Using Log-spaced Semi (M=100) normalized by 1/sqrt(M) -> RMS boundary signal per unit L2 hidden state.")
    print("=" * 130)
    print(f"{'Host':17s} {'n':>2s} {'g':>2s} {'dim(kerR)':>9s} | "
          f"{'sv1(kerR)':>10s} {'sv5':>9s} {'sv10':>9s} {'sv20':>9s} {'sv_min':>10s} | "
          f"{'>1e-2':>5s} {'>1e-3':>5s} {'>1e-6':>5s} {'>1e-10':>6s} | {'frac>1e-3':>9s}")
    print("-" * 130)

    for n in sizes:
        sc = (n / 4.0) ** 2
        for mk in hosts_list:
            h_tmp = mk(n)
            gs = (0, 1) if h_tmp.has_partner else (0,)
            for g in gs:
                h, L, R, V, sqrtV, inv_sqrtV, eigvals, Q = build_float_system(mk, n, g)
                N = len(h.sites)
                Z = null_space(R)  # N x (N - n) orthonormal basis of ker(R)
                d_ker = Z.shape[1]
                rho = max(abs(eigvals[0]), 1.0)
                t_log = np.concatenate([[0.0], np.geomspace(1e-3 / rho, 4.0 * sc, 99)])
                O_l = semigroup_matrix_fast(R, sqrtV, inv_sqrtV, eigvals, Q, t_log) / math.sqrt(len(t_log))
                sv_k = svd(O_l @ Z, compute_uv=False)
                # Note: absolute RMS signal per unit L2 vector in ker(R)
                def get_sv(idx):
                    return f"{sv_k[idx]:9.2e}" if idx < len(sv_k) else f"{'--':>9s}"
                c2 = int(np.sum(sv_k > 1e-2))
                c3 = int(np.sum(sv_k > 1e-3))
                c6 = int(np.sum(sv_k > 1e-6))
                c10 = int(np.sum(sv_k > 1e-10))
                print(f"{h.name:17s} {n:2d} {g:2d} {d_ker:9d} | "
                      f"{sv_k[0]:10.2e} {get_sv(4)} {get_sv(9)} {get_sv(19)} {sv_k[-1]:10.2e} | "
                      f"{c2:5d} {c3:5d} {c6:5d} {c10:6d} | {100.0*c3/d_ker:8.1f}%")
        print()

    print("=" * 130)
    print("PART 4: SINGULAR VALUE DECAY PROFILE OF Cone3D (g=0, g=1) vs n — EXPONENTIAL OR POLYNOMIAL?")
    print("Printing top 30 singular values of O_semi @ Z (hidden subspace ker(R)) for Cone3D g=0:")
    print("=" * 130)
    for n in [4, 8, 12, 16]:
        sc = (n / 4.0) ** 2
        h, L, R, V, sqrtV, inv_sqrtV, eigvals, Q = build_float_system(H.Cone3D, n, 0)
        Z = null_space(R)
        rho = max(abs(eigvals[0]), 1.0)
        t_log = np.concatenate([[0.0], np.geomspace(1e-3 / rho, 4.0 * sc, 99)])
        O_l = semigroup_matrix_fast(R, sqrtV, inv_sqrtV, eigvals, Q, t_log) / math.sqrt(len(t_log))
        sv_k = svd(O_l @ Z, compute_uv=False)
        top = sv_k[:min(24, len(sv_k))]
        print(f"Cone3D n={n:2d} (dim ker(R)={Z.shape[1]:3d}):")
        for row_start in range(0, len(top), 8):
            chunk = top[row_start:row_start+8]
            lbl = f"  sv[{row_start+1:2d}..{row_start+len(chunk):2d}]:"
            print(lbl + " " + " ".join(f"{x:.2e}" for x in chunk))
        # Also print quantiles
        q_idx = [int(p * (len(sv_k) - 1)) for p in [0.0, 0.1, 0.25, 0.5, 0.75, 0.9, 1.0]]
        print("  quantiles (0%,10%,25%,50%,75%,90%,100%): " +
              " ".join(f"{sv_k[i]:.2e}" for i in q_idx))


if __name__ == "__main__":
    main()
