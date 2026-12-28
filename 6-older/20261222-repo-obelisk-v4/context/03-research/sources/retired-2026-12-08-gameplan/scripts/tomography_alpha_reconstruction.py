"""
tomography_alpha_reconstruction.py
Deep test of:
1. True pairing subspace P_pair^(E) = {u on E : R_x u = 0, R_y u = 0} (Diaconis-Sturmfels Markov basis,
   dim = (n-1)(n-2)/2) observability & singular value spectrum on Cone3D, Cone3DExactArea,
   WeightedTable, OrderedTable, FlatMeridian, MatchedCylinder at n = 4, 8, 12, 16, (32).
2. Exact signal strength, optimal time, detection SNR, and noisy reconstruction (Tikhonov + TSVD)
   for:
   - Coarse Order-1 plaquette: [(1,2),(2,3)] - [(1,3),(2,2)] (touches diagonal)
   - Coarse Order-2 plaquette: [(0,2),(1,3)] - [(0,3),(1,2)] (PREP_I - PREP_II)
   - Single-cell elementary 2x2 plaquettes at varying distance d from diagonal (d = 0, 1, 2, ..., n-3)
3. Top-k slow pairing mode conditioning as n grows (n = 4, 8, 12, 16, 24, 32):
   proves which modes survive in the continuum vs which collapse exponentially.
"""
import sys
import math
from fractions import Fraction as F
sys.path.insert(0, '/Users/will/Developer/obelisk-v5/arena')
import hosts as H
import evaluate as E
import numpy as np
from scipy.linalg import svd, null_space

np.set_printoptions(precision=4, suppress=False, linewidth=140)


def build_system(mk, n, g_val=0):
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
    L = Lap / V[None, :]
    inv_sqrtV = 1.0 / np.sqrt(V)
    sqrtV = np.sqrt(V)
    Asym = (inv_sqrtV[:, None] * Lap) * inv_sqrtV[None, :]
    Asym = 0.5 * (Asym + Asym.T)
    eigvals, Q = np.linalg.eigh(Asym)
    eigvals = np.minimum(eigvals, 0.0)
    R = np.zeros((n, N), dtype=np.float64)
    Rx = np.zeros((n, N), dtype=np.float64)
    Ry = np.zeros((n, N), dtype=np.float64)
    for a, s in enumerate(h.sites):
        R[h.y[s], a] += 0.5
        R[h.x[s], a] += 0.5
        Rx[h.x[s], a] += 1.0
        Ry[h.y[s], a] += 1.0
    return h, ix, L, R, Rx, Ry, V, sqrtV, inv_sqrtV, eigvals, Q


def semigroup_obs(R, sqrtV, inv_sqrtV, eigvals, Q, times):
    B = (R * sqrtV[None, :]) @ Q
    C_right = Q.T * inv_sqrtV[None, :]
    blocks = []
    for t in times:
        blocks.append((B * np.exp(t * eigvals)[None, :]) @ C_right)
    return np.vstack(blocks)


def exterior_pairing_basis(h, Rx, Ry):
    """Orthonormal basis Z_pair (N x d) for vectors supported on Exterior sheet
    with zero row marginals (Rx u = 0) AND zero column marginals (Ry u = 0).
    Dimension is (n-1)(n-2)/2 for upper-triangular exterior sheet (including diagonal).
    """
    N = len(h.sites)
    ext_idx = [a for a, s in enumerate(h.sites) if (len(s) == 2 or s[0] == "E")]
    M = np.vstack([Rx[:, ext_idx], Ry[:, ext_idx]])
    Z_ext = null_space(M)
    Z = np.zeros((N, Z_ext.shape[1]), dtype=np.float64)
    Z[ext_idx, :] = Z_ext
    return Z


def make_coarse_plaquette(h, cells_pos, cells_neg):
    u1 = np.array([float(x) for x in E.prepare(h, cells_pos)], dtype=np.float64)
    u2 = np.array([float(x) for x in E.prepare(h, cells_neg)], dtype=np.float64)
    return u1 - u2  # TV distance = 1, L1 norm = 2


def make_elementary_plaquette(h, ix, j1, j2, i1, i2):
    """Elementary 2x2 plaquette on exterior sheet: +[(i1,j1),(i2,j2)] - [(i1,j2),(i2,j1)].
    Requires i1 >= j2 > j1 and i2 > i1 so all 4 cells are on E (i >= j).
    Normalized so L1 norm = 2 (TV = 1), i.e., +-0.5 on each of the 4 cells.
    """
    N = len(h.sites)
    d = np.zeros(N, dtype=np.float64)
    def site(i, j):
        return ("E", i, j) if h.has_partner else (i, j)
    for (i, j), sgn in [((i1, j1), +0.5), ((i2, j2), +0.5), ((i1, j2), -0.5), ((i2, j1), -0.5)]:
        d[ix[site(i, j)]] += sgn
    return d


def first_nonzero_order(L, R, d, tol=1e-12):
    v = d.copy()
    for k in range(30):
        y = R @ v
        if np.linalg.norm(y, ord=1) > tol:
            return k, np.linalg.norm(y, ord=1), y
        v = L @ v
    return None, 0.0, None


def main():
    print("=" * 125)
    print("SECTION A: TRUE PAIRING SUBSPACE P_pair^(E) = {u on E : Rx u = 0, Ry u = 0} (dim = (n-1)(n-2)/2)")
    print("Strips out BOTH static R AND E-vs-I / Rx-vs-Ry asymmetries. Measures PURE cross-scale pairing observability!")
    print("Observation map: O_semi on log-spaced grid (M=100, t_phys in [0, 4.0]), normalized by 1/sqrt(M).")
    print("=" * 125)
    print(f"{'Host':17s} {'n':>2s} {'g':>2s} {'dimP':>4s} | "
          f"{'sv1':>9s} {'sv2':>9s} {'sv3':>9s} {'sv5':>9s} {'sv_min':>9s} | "
          f"{'k(top3)':>8s} {'k(top5)':>8s} {'k(all)':>9s} | {'>1e-3':>5s} {'>1e-5':>5s}")
    print("-" * 125)

    for n in [4, 8, 12, 16]:
        sc = (n / 4.0) ** 2
        for mk in [H.Cone3D, H.Cone3DExactArea, H.WeightedTable, H.OrderedTable, H.FlatMeridian, H.MatchedCylinder]:
            h_tmp = mk(n)
            gs = (0, 1) if h_tmp.has_partner else (0,)
            for g in gs:
                h, ix, L, R, Rx, Ry, V, sqrtV, inv_sqrtV, eigvals, Q = build_system(mk, n, g)
                Z = exterior_pairing_basis(h, Rx, Ry)
                dP = Z.shape[1]
                rho = max(abs(eigvals[0]), 1.0)
                t_log = np.concatenate([[0.0], np.geomspace(1e-3 / rho, 4.0 * sc, 99)])
                O = semigroup_obs(R, sqrtV, inv_sqrtV, eigvals, Q, t_log) / math.sqrt(len(t_log))
                sv = svd(O @ Z, compute_uv=False)
                g_sv = lambda i: f"{sv[i]:9.2e}" if i < len(sv) else f"{'--':>9s}"
                k3 = f"{sv[0]/sv[2]:8.1f}" if len(sv) >= 3 and sv[2] > 1e-15 else "     inf"
                k5 = f"{sv[0]/sv[4]:8.1f}" if len(sv) >= 5 and sv[4] > 1e-15 else "     inf"
                kall = f"{sv[0]/sv[-1]:9.2e}" if sv[-1] > 1e-15 else "      inf"
                c3 = int(np.sum(sv > 1e-3))
                c5 = int(np.sum(sv > 1e-5))
                print(f"{h.name:17s} {n:2d} {g:2d} {dP:4d} | "
                      f"{g_sv(0)} {g_sv(1)} {g_sv(2)} {g_sv(4)} {sv[-1]:9.2e} | "
                      f"{k3} {k5} {kall} | {c3:5d} {c5:5d}")
        print()

    print("=" * 125)
    print("SECTION B: CONTINUUM SCALING OF TOP-5 PAIRING MODES (Cone3D vs OrderedTable) for n = 4, 8, 12, 16, 24")
    print("Measured on FIXED physical time window t_phys in [0.05, 2.0] (M=80). Also prints TV-scaled peak signal.")
    print("=" * 125)
    for label, mk, g in [("Cone3D g=0", H.Cone3D, 0), ("Cone3D g=1", H.Cone3D, 1),
                         ("Cone3DExactArea g=0", H.Cone3DExactArea, 0), ("OrderedTable g=0 (lattice control)", H.OrderedTable, 0)]:
        print(f"\n--- {label} ---")
        print(f"{'n':>3s} {'dimP':>4s} | {'Eucl sv1':>9s} {'sv2':>9s} {'sv3':>9s} {'sv5':>9s} {'k(top3)':>8s} {'k(top5)':>8s} | "
              f"{'TV-peak(v1)':>11s} {'TV-peak(PREP)':>13s} {'sv_min':>10s}")
        for n in [4, 8, 12, 16, 24]:
            sc = (n / 4.0) ** 2
            h, ix, L, R, Rx, Ry, V, sqrtV, inv_sqrtV, eigvals, Q = build_system(mk, n, g)
            Z = exterior_pairing_basis(h, Rx, Ry)
            dP = Z.shape[1]
            t_phys = np.linspace(0.05, 2.0, 80)
            O = semigroup_obs(R, sqrtV, inv_sqrtV, eigvals, Q, t_phys * sc) / math.sqrt(len(t_phys))
            U_o, sv, Vt_o = svd(O @ Z, full_matrices=False)
            v1 = Z @ Vt_o[0]
            v1 = v1 * (2.0 / np.sum(np.abs(v1)))
            y_all = (O * math.sqrt(len(t_phys))) @ v1
            y_mat = y_all.reshape(len(t_phys), n)
            peak_tv = 0.5 * np.max(np.sum(np.abs(y_mat), axis=1))
            d_prep = make_coarse_plaquette(h, E.PREP_I, E.PREP_II)
            yp = ((O * math.sqrt(len(t_phys))) @ d_prep).reshape(len(t_phys), n)
            peak_prep = 0.5 * np.max(np.sum(np.abs(yp), axis=1))
            k3 = f"{sv[0]/sv[2]:8.2f}" if len(sv) >= 3 else "      --"
            k5 = f"{sv[0]/sv[4]:8.2f}" if len(sv) >= 5 else "      --"
            s2 = f"{sv[1]:9.2e}" if len(sv) >= 2 else "       --"
            s3 = f"{sv[2]:9.2e}" if len(sv) >= 3 else "       --"
            s5 = f"{sv[4]:9.2e}" if len(sv) >= 5 else "       --"
            print(f"{n:3d} {dP:4d} | {sv[0]:9.2e} {s2} {s3} {s5} {k3} {k5} | {peak_tv:11.6f} {peak_prep:13.6f} {sv[-1]:10.2e}")

    print("\n" + "=" * 125)
    print("SECTION C: EXACT SIGNAL STRENGTH & DETECTION THRESHOLDS FOR ORDER-1 AND ORDER-2 PLAQUETTE ANOMALIES")
    print("Each anomaly delta has TV = 1 (||delta||_1 = 2: 100% swap of pairing mass).")
    print("Note: Coarse Ord-1 [(1,2),(2,3)]-[(1,3),(2,2)] touches diagonal block (2,2), so its 4-bin coarse marginals")
    print("vanish exactly (Q4 d = 0) for all n; fine marginals vanish at n=4. We also test Fine Ord-1 (diagonal-touching")
    print("2x2 square scaled to macroscopic width) and Coarse Ord-2 (PREP_I - PREP_II, strictly in ker(Rx) cap ker(Ry) for all n).")
    print("Noise model: y_k(t_m) = (sensor @ e^{t_m L} delta)_k + eps_{k,m}, eps ~ N(0, sigma^2) i.i.d.")
    print("=" * 125)
    ORD1_I, ORD1_II = [(1, 2), (2, 3)], [(1, 3), (2, 2)]
    ORD2_I, ORD2_II = E.PREP_I, E.PREP_II  # [(0,2),(1,3)] vs [(0,3),(1,2)]

    print(f"{'Anomaly':26s} {'Host':15s} {'n':>2s} {'g':>2s} {'ord':>3s} | "
          f"{'peak_TV':>9s} {'t*_phys':>7s} {'peak_L2':>9s} {'||O d||_2':>9s} | "
          f"{'max_sig(5s)':>11s} {'M_req(1e-3)':>11s} {'M_req(1e-2)':>11s}")
    print("-" * 125)

    M_grid = 100
    for mode_type in ["ord1_coarse_Q4", "ord1_elem_fineR", "ord2_coarse_fineR"]:
        for n in [4, 8, 12, 16]:
            sc = (n / 4.0) ** 2
            t_phys = np.linspace(0.0, 3.0, M_grid)
            for mk in [H.Cone3D, H.Cone3DExactArea]:
                for g in [0, 1]:
                    h, ix, L, R, Rx, Ry, V, sqrtV, inv_sqrtV, eigvals, Q = build_system(mk, n, g)
                    if mode_type == "ord1_coarse_Q4":
                        name = "Coarse Ord-1 (4-bin Q4)"
                        d = make_coarse_plaquette(h, ORD1_I, ORD1_II)
                        # Build 4-bin pooled sensor Q4
                        m = n // 4
                        S_obs = np.zeros((4, len(h.sites)), dtype=np.float64)
                        for a, s in enumerate(h.sites):
                            S_obs[h.y[s] // m, a] += 0.5
                            S_obs[h.x[s] // m, a] += 0.5
                        assert np.allclose(S_obs @ d, 0, atol=1e-12)
                    elif mode_type == "ord1_elem_fineR":
                        name = "Elem Ord-1 (diag, fine R)"
                        j = n // 2 - 1
                        i = n // 2
                        d = make_elementary_plaquette(h, ix, j, j + 1, i, i + 1)
                        S_obs = R
                        assert np.allclose(Rx @ d, 0, atol=1e-12) and np.allclose(Ry @ d, 0, atol=1e-12)
                    else:
                        name = "Coarse Ord-2 (PREP, R)"
                        d = make_coarse_plaquette(h, ORD2_I, ORD2_II)
                        S_obs = R
                        assert np.allclose(Rx @ d, 0, atol=1e-12) and np.allclose(Ry @ d, 0, atol=1e-12)
                    order, _, _ = first_nonzero_order(L, S_obs, d)
                    O = semigroup_obs(S_obs, sqrtV, inv_sqrtV, eigvals, Q, t_phys * sc)
                    nb = S_obs.shape[0]
                    y = (O @ d).reshape(M_grid, nb)
                    tvs = 0.5 * np.sum(np.abs(y), axis=1)
                    l2s = np.linalg.norm(y, axis=1)
                    idx_max = int(np.argmax(tvs))
                    peak_tv = tvs[idx_max]
                    t_star = t_phys[idx_max]
                    peak_l2 = float(np.max(l2s))
                    total_l2 = float(np.linalg.norm(y))
                    rms_per_sample_l2 = total_l2 / math.sqrt(M_grid)
                    max_sig_5 = total_l2 / 5.0
                    m_1e3 = int(math.ceil((5.0 * 1e-3 / rms_per_sample_l2) ** 2)) if rms_per_sample_l2 > 1e-15 else -1
                    m_1e2 = int(math.ceil((5.0 * 1e-2 / rms_per_sample_l2) ** 2)) if rms_per_sample_l2 > 1e-15 else -1
                    print(f"{name:26s} {h.name:15s} {n:2d} {g:2d} {str(order):>3s} | "
                          f"{peak_tv:9.5f} {t_star:7.3f} {peak_l2:9.5f} {total_l2:9.5f} | "
                          f"{max_sig_5:11.2e} {m_1e3:11d} {m_1e2:11d}")
        print()

    print("=" * 125)
    print("SECTION D: ELEMENTARY SINGLE-CELL 2x2 PLAQUETTES AT VARYING DISTANCE FROM DIAGONAL (Cone3D, g=0)")
    print("Square: (i, j), (i+1, j+1) vs (i, j+1), (i+1, j), with distance from diagonal dist = i - (j+1) >= 0.")
    print("=" * 125)
    print(f"{'n':>2s} {'square(i,j)':>14s} {'dist':>4s} {'ord':>3s} | "
          f"{'peak_TV':>10s} {'t*_phys':>7s} {'rms_L2/step':>11s} {'M_req(sig=1e-3)':>15s} {'M_req(sig=1e-4)':>15s}")
    print("-" * 100)
    for n in [4, 8, 12, 16]:
        sc = (n / 4.0) ** 2
        t_phys = np.linspace(0.0, 3.0, 150)
        h, ix, L, R, Rx, Ry, V, sqrtV, inv_sqrtV, eigvals, Q = build_system(H.Cone3D, n, 0)
        O = semigroup_obs(R, sqrtV, inv_sqrtV, eigvals, Q, t_phys * sc)
        # Test squares along the anti-diagonal from dist=0 (touching diagonal) to max dist (corner)
        test_squares = []
        # dist = 0: j = n//2 - 1, i = j + 1
        j0 = max(0, n // 2 - 2)
        for dist in sorted(set([0, 1, 2, n // 2 - 1, n - 3])):
            # Choose j=0 for max distance, or centered when possible
            if dist == 0:
                j, i = max(0, n // 2 - 1), max(1, n // 2)
            else:
                j = 0
                i = dist + 1
            if i + 1 < n and j + 1 <= i:
                test_squares.append((i, j, i - (j + 1)))
        for (i, j, dist) in test_squares:
            d = make_elementary_plaquette(h, ix, j, j + 1, i, i + 1)
            order, _, _ = first_nonzero_order(L, R, d)
            y = (O @ d).reshape(len(t_phys), n)
            tvs = 0.5 * np.sum(np.abs(y), axis=1)
            idx_max = int(np.argmax(tvs))
            rms_l2 = float(np.linalg.norm(y)) / math.sqrt(len(t_phys))
            m3 = int(math.ceil((5.0 * 1e-3 / rms_l2) ** 2)) if rms_l2 > 1e-15 else -1
            m4 = int(math.ceil((5.0 * 1e-4 / rms_l2) ** 2)) if rms_l2 > 1e-15 else -1
            print(f"{n:2d} {f'({i},{j})':>14s} {dist:4d} {str(order):>3s} | "
                  f"{tvs[idx_max]:10.6f} {t_phys[idx_max]:7.3f} {rms_l2:11.3e} {m3:15d} {m4:15d}")
        print()

    print("=" * 125)
    print("SECTION E: NOISY RECONSTRUCTION EXPERIMENT (Cone3D g=0, M=100 samples, 30 Monte Carlo trials)")
    print("Goal: Reconstruct an interior pairing anomaly delta in P_pair^(E) from y = O delta + N(0, sigma^2 I).")
    print("Compare: (1) Full P_pair^(E) Tikhonov inversion vs (2) Top-k slow pairing mode projection (k=3).")
    print("Metrics: relative L2 error ||d_hat - d|| / ||d|| and cosine similarity <d_hat, d> / (||d_hat|| ||d||).")
    print("=" * 125)
    rng = np.random.default_rng(42)
    for n in [4, 8, 12, 16]:
        sc = (n / 4.0) ** 2
        h, ix, L, R, Rx, Ry, V, sqrtV, inv_sqrtV, eigvals, Q = build_system(H.Cone3D, n, 0)
        Z = exterior_pairing_basis(h, Rx, Ry)
        dP = Z.shape[1]
        t_phys = np.linspace(0.0, 3.0, 100)
        O = semigroup_obs(R, sqrtV, inv_sqrtV, eigvals, Q, t_phys * sc)
        OZ = O @ Z
        U, sv, Vt = svd(OZ, full_matrices=False)
        # Test 3 anomalies (all strictly in P_pair^(E) = span(Z)):
        # (a) Elem Ord-1 (diagonal-touching 2x2), (b) Coarse Ord-2 (PREP), (c) Slowest pairing mode v1
        d_ord1 = make_elementary_plaquette(h, ix, n // 2 - 1, n // 2, n // 2, n // 2 + 1)
        d_ord2 = make_coarse_plaquette(h, ORD2_I, ORD2_II)
        d_mode1 = Z @ Vt[0]
        d_mode1 = d_mode1 * (2.0 / np.sum(np.abs(d_mode1)))  # TV = 1
        assert np.allclose(Z @ (Z.T @ d_ord1), d_ord1, atol=1e-12)
        assert np.allclose(Z @ (Z.T @ d_ord2), d_ord2, atol=1e-12)
        print(f"\n--- Cone3D n={n} (dim P_pair^(E) = {dP}, sv1={sv[0]:.3e}, sv3={sv[min(2,dP-1)]:.3e}, sv_min={sv[-1]:.3e}) ---")
        print(f"  {'Anomaly':16s} {'sigma':>8s} | {'Full Tikh relErr':>16s} {'Full cos':>9s} | "
              f"{'Top-3 relErr':>12s} {'Top-3 cos':>9s} {'Frac in Top-3':>13s}")
        for aname, d in [("Elem Ord-1", d_ord1), ("Coarse Ord-2", d_ord2), ("Top-1 Mode", d_mode1)]:
            c_true = Z.T @ d
            y_clean = OZ @ c_true
            k_top = min(3, dP)
            frac_top = np.linalg.norm(Vt[:k_top] @ c_true) / np.linalg.norm(c_true)
            for sigma in [1e-2, 1e-3, 1e-4, 1e-5, 1e-6]:
                errs_full, cos_full = [], []
                errs_top, cos_top = [], []
                # Optimal Morozov/Oracle ridge lambda for full reconstruction: lambda ~ sigma / (||c_true||/sqrt(dP))
                # Actually pick best over a small grid of ridge lambdas on a held-out trial (oracle best Tikhonov!)
                # so we give tomography the MAXIMUM possible benefit of the doubt.
                best_lam = None
                best_e = 1e9
                for lam_exp in np.linspace(-8, 0, 17):
                    lam = 10.0 ** lam_exp
                    eta = rng.normal(0.0, sigma, size=y_clean.shape)
                    filt = sv / (sv ** 2 + lam ** 2)
                    c_hat = Vt.T @ (filt * (U.T @ (y_clean + eta)))
                    e = np.linalg.norm(c_hat - c_true) / np.linalg.norm(c_true)
                    if e < best_e:
                        best_e = e
                        best_lam = lam
                filt_full = sv / (sv ** 2 + best_lam ** 2)
                for _ in range(30):
                    eta = rng.normal(0.0, sigma, size=y_clean.shape)
                    y_noisy = y_clean + eta
                    c_hat = Vt.T @ (filt_full * (U.T @ y_noisy))
                    errs_full.append(np.linalg.norm(c_hat - c_true) / np.linalg.norm(c_true))
                    nc = np.linalg.norm(c_hat)
                    cos_full.append(float(np.dot(c_hat, c_true) / (nc * np.linalg.norm(c_true))) if nc > 0 else 0.0)
                    # Top-k TSVD reconstruction (compare against true top-k projection!)
                    c_top_true = Vt[:k_top].T @ (Vt[:k_top] @ c_true)
                    c_top_hat = Vt[:k_top].T @ ((U[:, :k_top].T @ y_noisy) / sv[:k_top])
                    errs_top.append(np.linalg.norm(c_top_hat - c_top_true) / (np.linalg.norm(c_top_true) + 1e-15))
                    nt = np.linalg.norm(c_top_hat)
                    cos_top.append(float(np.dot(c_top_hat, c_top_true) / (nt * np.linalg.norm(c_top_true))) if nt > 0 else 0.0)
                print(f"  {aname:16s} {sigma:8.0e} | {np.mean(errs_full):16.3f} {np.mean(cos_full):9.3f} | "
                      f"{np.mean(errs_top):12.3f} {np.mean(cos_top):9.3f} {frac_top:13.3f}")


if __name__ == "__main__":
    main()
