"""Coherent polar bridge (B = Q sqrt(G)), non-invertible Ising symmetry (N^2 = I + eta),
observation commutant rule, Barandes stochastic indivisibility, and O(m log m) Fourier ring.

Core analytical & radix-2 FFT routines run in pure Python 3.9 stdlib; dense SVD/eigendecomposition
checks on arbitrary 2D cone layouts (including v3's 24-cell reference_layout and singular 3-cell
acceptance_layout) run whenever NumPy is available.
"""
from __future__ import annotations

import cmath
import math
from dataclasses import dataclass
from typing import Dict, List, Sequence, Tuple


def _fft_radix2(vec: Sequence[complex], inverse: bool = False) -> List[complex]:
    """Pure-stdlib radix-2 Cooley-Tukey unitary FFT (normalized by 1/sqrt(n))."""
    n = len(vec)
    if n == 0 or (n & (n - 1)) != 0:
        raise ValueError(f"Length must be a power of 2; got {n}")
    a = list(vec)
    j = 0
    for i in range(1, n):
        bit = n >> 1
        while j & bit:
            j ^= bit
            bit >>= 1
        j ^= bit
        if i < j:
            a[i], a[j] = a[j], a[i]

    length = 2
    sign = 1.0 if inverse else -1.0
    while length <= n:
        half = length >> 1
        angle = sign * 2.0 * math.pi / length
        w_len = cmath.rect(1.0, angle)
        for start in range(0, n, length):
            w = 1.0 + 0.0j
            for k in range(half):
                u = a[start + k]
                v = a[start + k + half] * w
                a[start + k] = u + v
                a[start + k + half] = u - v
                w *= w_len
        length <<= 1

    scale = 1.0 / math.sqrt(n)
    return [x * scale for x in a]


@dataclass(frozen=True)
class BarandesTwoCellCollision:
    s_star: float
    delta: float
    p_stage0_prep1: Tuple[float, float]
    p_stage0_prep2: Tuple[float, float]
    p_mid_prep1: Tuple[float, float]
    p_mid_prep2: Tuple[float, float]
    p_final_prep1: Tuple[float, float]
    p_final_prep2: Tuple[float, float]
    five_outcome_mid_prep1: Tuple[float, float, float, float, float]
    five_outcome_mid_prep2: Tuple[float, float, float, float, float]


def two_cell_bridge_state(preparation: Tuple[complex, complex], stage: float) -> Tuple[complex, ...]:
    """Evolve a unit compact preparation and return three interior and two exterior amplitudes."""
    left, right = preparation
    if not math.isfinite(stage) or not math.isclose(abs(left)**2 + abs(right)**2, 1.0, rel_tol=1e-12):
        raise ValueError("the two-cell bridge needs a normalized preparation and finite stage")
    s_plus, s_minus = math.sqrt(1.5), math.sqrt(0.5)
    half = 0.5
    plus = half * (left + right) * cmath.rect(1.0, -stage * s_plus)
    minus = half * (left - right) * cmath.rect(1.0, -stage * s_minus)
    # On the symmetric and antisymmetric directions Q = B G^(-1/2).
    interior_plus = half * (plus / s_plus + minus / s_minus)
    interior_minus = half * (plus / s_plus - minus / s_minus)
    return (interior_plus, interior_plus + interior_minus, interior_minus,
            (plus + minus) / math.sqrt(2.0), (plus - minus) / math.sqrt(2.0))


def barandes_two_cell_collision() -> BarandesTwoCellCollision:
    """Exact 2-footprint, 3-tile Barandes indivisible collision on Obelisk footprints.

    B = (1/sqrt(2)) * [[1, 0], [1, 1], [0, 1]], G = B^T B = [[1, 1/2], [1/2, 1]].
    Eigenvalues of G: 3/2 (|+>) and 1/2 (|->).
    """
    lam_plus = 1.5
    lam_minus = 0.5
    s_plus = math.sqrt(lam_plus)
    s_minus = math.sqrt(lam_minus)
    delta = s_plus - s_minus
    s_star = math.pi / (2.0 * delta)

    def five_outcomes(z0: Tuple[complex, complex], s: float) -> Tuple[float, ...]:
        return tuple(abs(amplitude) ** 2 for amplitude in two_cell_bridge_state(z0, s))

    def cond_cell_probs(z0: Tuple[complex, complex], s: float) -> Tuple[float, float]:
        left, right = five_outcomes(z0, s)[-2:]
        return (2.0 * left, 2.0 * right)

    p1 = (1.0 + 0.0j, 0.0 + 0.0j)
    p2 = (0.0 + 0.0j, 1.0 + 0.0j)

    return BarandesTwoCellCollision(
        s_star=s_star,
        delta=delta,
        p_stage0_prep1=cond_cell_probs(p1, 0.0),
        p_stage0_prep2=cond_cell_probs(p2, 0.0),
        p_mid_prep1=cond_cell_probs(p1, s_star),
        p_mid_prep2=cond_cell_probs(p2, s_star),
        p_final_prep1=cond_cell_probs(p1, 2.0 * s_star),
        p_final_prep2=cond_cell_probs(p2, 2.0 * s_star),
        five_outcome_mid_prep1=five_outcomes(p1, s_star),
        five_outcome_mid_prep2=five_outcomes(p2, s_star),
    )


class FourierRingBridge:
    """Tractable O(m log m) Fourier ring realization of the coherent polar bridge.

    m footprints around an annulus (m a power of 2 >= 4) with G = I + (1/4)(T + T^dagger),
    exact eigenvalues lambda_k = 1 + (1/2) cos(2*pi*k/m) in [1/2, 3/2], kappa(B) <= sqrt(3).
    """

    def __init__(self, m: int) -> None:
        if m < 4 or (m & (m - 1)) != 0:
            raise ValueError(f"m must be a power of 2 >= 4; got {m}")
        self.m = m
        self.lambdas = [1.0 + 0.5 * math.cos(2.0 * math.pi * k / m) for k in range(m)]
        self.sqrt_lambdas = [math.sqrt(lk) for lk in self.lambdas]

    @property
    def condition_number_g(self) -> float:
        return max(self.lambdas) / min(self.lambdas)

    @property
    def condition_number_b(self) -> float:
        return max(self.sqrt_lambdas) / min(self.sqrt_lambdas)

    def evolve_fourier(self, q: Sequence[complex], s: float) -> List[complex]:
        """O(m) reciprocal stage evolution in Fourier coordinates: q_k -> exp(-i*s*sqrt(lambda_k)) q_k."""
        return [qk * cmath.rect(1.0, -s * sk) for qk, sk in zip(q, self.sqrt_lambdas)]

    def apply_coordinated_cell_phases(self, q: Sequence[complex], phases: Sequence[float]) -> List[complex]:
        """O(m log m) coordinated cell phase layer in R's commutant via inverse/forward FFT."""
        z = _fft_radix2(q, inverse=True)
        z_rot = [zk * cmath.rect(1.0, -phi) for zk, phi in zip(z, phases)]
        return _fft_radix2(z_rot, inverse=False)

    def g_inv_sqrt_first_row(self) -> List[float]:
        """Exact first row of G^{-1/2} demonstrating exponential quasi-local decay around the ring."""
        inv_sqrt = [1.0 / sk for sk in self.sqrt_lambdas]
        row: List[float] = []
        for dist in range(self.m):
            val = sum(
                inv_sqrt[k] * math.cos(2.0 * math.pi * k * dist / self.m)
                for k in range(self.m)
            ) / self.m
            row.append(val)
        return row


def _polar_from_b_numpy(b_mat: "object", tol: float = 1e-10) -> Dict[str, "object"]:
    """Compute partial-isometry polar decomposition B = Q S via Moore-Penrose pseudo-inverse of G = B^H B."""
    import numpy as np

    b = np.asarray(b_mat, dtype=np.complex128)
    t_dim, m_dim = b.shape
    g = b.conj().T @ b
    g = 0.5 * (g + g.conj().T)
    eigvals, eigvecs = np.linalg.eigh(g)
    active = eigvals > tol
    rank = int(np.sum(active))

    sqrt_vals = np.where(active, np.sqrt(np.maximum(eigvals, 0.0)), 0.0)
    pinv_sqrt_vals = np.where(active, 1.0 / np.where(active, sqrt_vals, 1.0), 0.0)

    s_mat = (eigvecs * sqrt_vals) @ eigvecs.conj().T
    g_pinv_sqrt = (eigvecs * pinv_sqrt_vals) @ eigvecs.conj().T
    q_mat = b @ g_pinv_sqrt

    pi_cell = q_mat.conj().T @ q_mat
    pi_int = q_mat @ q_mat.conj().T

    k_mat = np.zeros((t_dim + m_dim, t_dim + m_dim), dtype=np.complex128)
    k_mat[:t_dim, t_dim:] = b
    k_mat[t_dim:, :t_dim] = b.conj().T

    r_mat = np.zeros_like(k_mat)
    r_mat[:t_dim, t_dim:] = q_mat
    r_mat[t_dim:, :t_dim] = q_mat.conj().T

    pi_full = np.zeros_like(k_mat)
    pi_full[:t_dim, :t_dim] = pi_int
    pi_full[t_dim:, t_dim:] = pi_cell

    w_mat = np.zeros((t_dim + m_dim, m_dim), dtype=np.complex128)
    w_mat[:t_dim, :] = q_mat / math.sqrt(2.0)
    w_mat[t_dim:, :] = pi_cell / math.sqrt(2.0)

    return {
        "B": b,
        "G": g,
        "S": s_mat,
        "Q": q_mat,
        "K": k_mat,
        "R": r_mat,
        "Pi": pi_full,
        "Pi_cell": pi_cell,
        "Pi_int": pi_int,
        "W": w_mat,
        "rank": rank,
        "eigvals": eigvals,
    }


def check_v3_cone_layouts_numpy() -> Dict[str, float]:
    """Verify partial-isometry polar bridge on BOTH v3's 24-cell reference_layout and 3-cell acceptance_layout."""
    import numpy as np
    from engine.constraint_field import cone

    out: Dict[str, float] = {}
    for name, cells in [("reference", cone.reference_layout()), ("acceptance", cone.acceptance_layout())]:
        til = cone.tile(cells)
        b_mat = til.B
        res = _polar_from_b_numpy(b_mat)
        b = res["B"]
        q = res["Q"]
        s = res["S"]
        k = res["K"]
        r = res["R"]
        pi = res["Pi"]
        w = res["W"]

        out[f"{name}_rank"] = float(res["rank"])
        out[f"{name}_b_eq_qs_err"] = float(np.linalg.norm(b - q @ s))
        out[f"{name}_kw_eq_ws_err"] = float(np.linalg.norm(k @ w - w @ s))
        out[f"{name}_r2_eq_pi_err"] = float(np.linalg.norm(r @ r - pi))
        out[f"{name}_rk_comm_err"] = float(np.linalg.norm(r @ k - k @ r))

        # Ising fusion rules on full space: N = sqrt(2)*R, eta = 2*Pi - I
        ident = np.eye(k.shape[0], dtype=np.complex128)
        n_op = math.sqrt(2.0) * r
        eta = 2.0 * pi - ident
        out[f"{name}_ising_n2_err"] = float(np.linalg.norm(n_op @ n_op - (ident + eta)))
        out[f"{name}_ising_neta_err"] = float(np.linalg.norm(n_op @ eta - n_op))
        out[f"{name}_ising_eta2_err"] = float(np.linalg.norm(eta @ eta - ident))
    return out


def check_ising_fusion_and_commutant_numpy(m: int = 16) -> Dict[str, float]:
    """Verify non-tautological commutant of R: [R, K_M] = 0, [R, X_u] = 0 while [K, K_M] != 0, [K, X_u] != 0."""
    import numpy as np

    rng = np.random.default_rng(20261122)
    t_dim = 2 * m
    # Exact w = 4d/3 ring layout: 2m equal tiles; cell j has 1 unique middle tile (weight 1/sqrt(2))
    # and shares 1 boundary tile with each neighbor (weight 1/2), giving G = I + (1/4)(T + T^H)
    b = np.zeros((t_dim, m), dtype=np.complex128)
    for j in range(m):
        b[(2 * j) % t_dim, j] = 0.5
        b[(2 * j + 1) % t_dim, j] = 1.0 / math.sqrt(2.0)
        b[(2 * j + 2) % t_dim, j] = 0.5

    res = _polar_from_b_numpy(b)
    q = res["Q"]
    k = res["K"]
    r = res["R"]
    pi = res["Pi"]
    pi_cell = res["Pi_cell"]

    # 1. Alternative coupling K_M with indefinite Hermitian M on supp(G) (not a function of K!)
    a_rand = rng.normal(size=(m, m)) + 1j * rng.normal(size=(m, m))
    m_herm = pi_cell @ (0.5 * (a_rand + a_rand.conj().T)) @ pi_cell
    b_m = q @ m_herm
    k_m = np.zeros_like(k)
    k_m[:t_dim, t_dim:] = b_m
    k_m[t_dim:, :t_dim] = b_m.conj().T

    # 2. Coordinated observation/phase update X_u = (Q u Q^H) (+) u on supp(G)
    phases = np.exp(-1j * rng.uniform(0.2, 2.5, size=m))
    u_op = pi_cell @ np.diag(phases) @ pi_cell
    x_u = np.zeros_like(k)
    x_u[:t_dim, :t_dim] = q @ u_op @ q.conj().T
    x_u[t_dim:, t_dim:] = u_op

    # 3. Exterior-only update I (+) u (breaks R!)
    ext_only = np.zeros_like(k)
    ext_only[:t_dim, :t_dim] = np.eye(t_dim, dtype=np.complex128)
    ext_only[t_dim:, t_dim:] = u_op

    ident = np.eye(k.shape[0], dtype=np.complex128)
    n_op = math.sqrt(2.0) * r
    eta = 2.0 * pi - ident

    return {
        "ising_n2_err": float(np.linalg.norm(n_op @ n_op - (ident + eta))),
        "comm_r_km": float(np.linalg.norm(r @ k_m - k_m @ r)),
        "comm_k_km": float(np.linalg.norm(k @ k_m - k_m @ k)),
        "comm_r_xu": float(np.linalg.norm(r @ x_u - x_u @ r)),
        "comm_k_xu": float(np.linalg.norm(k @ x_u - x_u @ k)),
        "comm_r_ext_only": float(np.linalg.norm(r @ ext_only - ext_only @ r)),
    }


def equal_area_pyramid_counts(
    depths: Sequence[float],
    log_span_ell: float,
    cell_area: float,
) -> List[Tuple[float, int, int]]:
    """Theorem 5: For equal-area cells (area A, log span ell = ln(D_b/D_a)), compute
    (D, m(D), max_harmonic_k) where m(D) = floor(c * D^2), c = pi * sqrt(2) * (e^{2*ell} - 1) / A.
    """
    if log_span_ell <= 0.0 or cell_area <= 0.0:
        raise ValueError("log_span_ell and cell_area must be positive")
    c_const = math.pi * math.sqrt(2.0) * (math.exp(2.0 * log_span_ell) - 1.0) / cell_area
    out: List[Tuple[float, int, int]] = []
    for d_val in depths:
        m_d = int(math.floor(c_const * d_val * d_val))
        max_k = m_d // 2 if m_d >= 1 else 0
        out.append((d_val, m_d, max_k))
    return out


def check_theorem6_and_gradient_separation() -> Dict[str, float]:
    """Verify Theorem 6 (flat angular-width cone overlaps == cylinder overlaps under u = D^2/2)
    and measure the Mechanism-B gap against ONE cylinder: the identity height map at radius 1.

    Scope note (2026-11-22): this gap is not an escape from Theorem 6. A cylinder whose height
    axis is re-weighted reproduces these three bands' G to ~1e-16
    (density_pyramid.best_cylinder_height_map; test_density_pyramid.py). See
    theory/dynamics/density-pyramid-cylinder-audit.md.
    """
    # Three overlapping depth intervals [D_a, D_b]
    bands = [(0.20, 0.60), (0.35, 0.80), (0.50, 0.95)]
    n = len(bands)

    # 1. Theorem 6: Flat uniform density on cone (measure D dD) vs cylinder at u = D^2 / 2 (measure du)
    g_cone_flat = [[0.0] * n for _ in range(n)]
    g_cyl_u = [[0.0] * n for _ in range(n)]
    for i, (da_i, db_i) in enumerate(bands):
        area_cone_i = 0.5 * (db_i * db_i - da_i * da_i)
        ui_a, ui_b = 0.5 * da_i * da_i, 0.5 * db_i * db_i
        area_cyl_i = ui_b - ui_a
        for j, (da_j, db_j) in enumerate(bands):
            area_cone_j = 0.5 * (db_j * db_j - da_j * da_j)
            uj_a, uj_b = 0.5 * da_j * da_j, 0.5 * db_j * db_j
            area_cyl_j = uj_b - uj_a

            lo, hi = max(da_i, da_j), min(db_i, db_j)
            shared_cone = 0.5 * (hi * hi - lo * lo) if hi > lo else 0.0
            ulo, uhi = max(ui_a, uj_a), min(ui_b, uj_b)
            shared_cyl = (uhi - ulo) if uhi > ulo else 0.0

            g_cone_flat[i][j] = shared_cone / math.sqrt(area_cone_i * area_cone_j)
            g_cyl_u[i][j] = shared_cyl / math.sqrt(area_cyl_i * area_cyl_j)

    thm6_max_diff = max(
        abs(g_cone_flat[i][j] - g_cyl_u[i][j]) for i in range(n) for j in range(n)
    )

    # 2. Mechanism B: Cell-anchored density gradient phi_i(D, r) = sqrt(p_i(D, r)) in L^2(Omega)
    # where g_i(D) = (D - D_a) / (D_b - D_a) rises from radial setpoint D_a toward vertical setpoint D_b,
    # and radial profile f_i(r) = exp(-2 * (r - D_a)^2) peaks at the interior partner radius r_partner = D_a!
    # Cone volume element: D dD * r dr (with 0 <= r <= D); Cylinder volume element: dD * r dr (0 <= r <= 1).
    n_grid = 120

    def bhattacharyya_gram(is_cone: bool) -> List[List[float]]:
        norms = [0.0] * n
        profiles: List[List[List[float]]] = []
        for i, (da_i, db_i) in enumerate(bands):
            grid_i: List[List[float]] = []
            norm_sq = 0.0
            for kd in range(n_grid):
                d_val = (kd + 0.5) / n_grid
                dd = 1.0 / n_grid
                if not (da_i <= d_val <= db_i):
                    grid_i.append([0.0] * n_grid)
                    continue
                g_val = (d_val - da_i) / (db_i - da_i)
                r_max = d_val if is_cone else 1.0
                dr = r_max / n_grid
                row_r: List[float] = []
                for kr in range(n_grid):
                    r_val = (kr + 0.5) * dr
                    # Radial density peaks at partner radius r_partner = da_i
                    f_val = math.exp(-4.0 * (r_val - da_i) ** 2)
                    # Volume weight dV = r dr dD (on cone r runs 0..D so D^2 factor enters naturally)
                    weight = r_val * dr * dd
                    amp = g_val * f_val * math.sqrt(weight)
                    row_r.append(amp)
                    norm_sq += amp * amp
                grid_i.append(row_r)
            norms[i] = math.sqrt(norm_sq)
            profiles.append(grid_i)

        gram = [[0.0] * n for _ in range(n)]
        for i in range(n):
            for j in range(n):
                dot = 0.0
                for kd in range(n_grid):
                    ri = profiles[i][kd]
                    rj = profiles[j][kd]
                    for kr in range(n_grid):
                        dot += ri[kr] * rj[kr]
                gram[i][j] = dot / (norms[i] * norms[j])
        return gram

    g_cone_grad = bhattacharyya_gram(is_cone=True)
    g_cyl_grad = bhattacharyya_gram(is_cone=False)
    grad_separation = max(
        abs(g_cone_grad[i][j] - g_cyl_grad[i][j]) for i in range(n) for j in range(n)
    )

    return {
        "thm6_cone_vs_cylinder_flat_err": thm6_max_diff,
        "gradient_cone_vs_cylinder_diff": grad_separation,
    }
