"""Adopted L3 factors: motion, purity, and Poincaré connectivity (canon 3.4, R-046).

  1 - L3 = m_dyn(ρ) · p_pur(ρ) · κ_conn(p_X)

Motion uses the running Hermitian generator. Connectivity is the continuum
Rayleigh quotient κ_conn = λ_max(Cov_p) · μ₁(p); computation uses an
angular–radial Galerkin trial space that resolves nodal trenches.
"""
from __future__ import annotations

import math
from typing import Dict, List, Optional, Tuple

import numpy as np

# Cylindrical Fourier–polynomial trial space: resolves angular nodal trenches
# that pure Cartesian monomials under-resolve (canon 3.4 / R-046).
_DEFAULT_RADIAL_DEGREE = 2
_DEFAULT_HEIGHT_DEGREE = 2
_DEFAULT_ANGULAR_HARMONICS = 6


def _von_neumann_entropy(mat: np.ndarray, tol: float = 1e-14) -> float:
    h = 0.5 * (mat + mat.conj().T)
    eigs = np.linalg.eigvalsh(h)
    eigs = eigs[eigs > tol]
    if eigs.size == 0:
        return 0.0
    return float(-np.sum(eigs * np.log(eigs)))


def center_hamiltonian(H: np.ndarray) -> np.ndarray:
    """Return a copy with a common energy offset removed from the diagonal."""
    h = np.array(H, dtype=complex, copy=True)
    h[np.diag_indices_from(h)] -= h[0, 0].real
    return h


def spectral_pinch(rho: np.ndarray, H: np.ndarray, rel_tol: float = 0.0) -> np.ndarray:
    """Lüders pinch in the energy basis, grouping levels within numerical tolerance."""
    rho_h = 0.5 * (np.asarray(rho, dtype=complex) + np.asarray(rho, dtype=complex).conj().T)
    tr = float(np.trace(rho_h).real)
    if tr <= 1e-24:
        return np.zeros_like(rho_h)
    rho_h = rho_h / tr
    # Remove the common energy offset before diagonalizing so LAPACK sees the gaps.
    h = center_hamiltonian(H)
    evals, V = np.linalg.eigh(0.5 * (h + h.conj().T))
    V_rho_V = V.conj().T @ rho_h @ V
    pinched = np.zeros_like(V_rho_V)
    start = 0
    d = len(evals)
    spread = float(evals[-1] - evals[0])
    tol = max(rel_tol, 1e-12) * spread
    while start < d:
        end = start + 1
        while end < d and abs(float(evals[end] - evals[start])) <= tol:
            end += 1
        block = V_rho_V[start:end, start:end]
        pinched[start:end, start:end] = block
        start = end
    out = V @ pinched @ V.conj().T
    return 0.5 * (out + out.conj().T)


def energy_coherence(rho: np.ndarray, H: np.ndarray) -> float:
    """C_H(ρ) = S(D_H(ρ)) − S(ρ) ≥ 0 (relative entropy of coherence vs H)."""
    rho_h = 0.5 * (np.asarray(rho, dtype=complex) + np.asarray(rho, dtype=complex).conj().T)
    tr = float(np.trace(rho_h).real)
    if tr <= 1e-24:
        return 0.0
    h = center_hamiltonian(H)
    if not np.any(h):
        return 0.0
    rho_h = rho_h / tr
    s = _von_neumann_entropy(rho_h)
    s_pinch = _von_neumann_entropy(spectral_pinch(rho_h, h))
    return max(0.0, s_pinch - s)


def motion_factor(rho: np.ndarray, H: np.ndarray) -> float:
    """m_dyn(ρ) = 1 − exp(−C_H(ρ)), evaluated with numerical energy grouping."""
    return 1.0 - math.exp(-energy_coherence(rho, H))


def purity_factor(rho: np.ndarray) -> float:
    """p_pur(ρ) = exp(−S(ρ)) ∈ (0, 1]."""
    rho_h = 0.5 * (np.asarray(rho, dtype=complex) + np.asarray(rho, dtype=complex).conj().T)
    tr = float(np.trace(rho_h).real)
    if tr <= 1e-24:
        return 1.0
    return math.exp(-_von_neumann_entropy(rho_h / tr))


def _monomial_exponents(degree: int) -> List[Tuple[int, int, int]]:
    return [
        (i, j, k)
        for i in range(degree + 1)
        for j in range(degree + 1)
        for k in range(degree + 1)
        if 0 <= i + j + k <= degree
    ]


def build_poly_basis(
    points: np.ndarray, degree: int = 4
) -> Tuple[np.ndarray, np.ndarray, np.ndarray, np.ndarray]:
    """Cartesian monomials of total degree ≤ `degree` (legacy / comparison probe)."""
    pts = np.asarray(points, dtype=float)
    X, Y, Z = pts[:, 0], pts[:, 1], pts[:, 2]
    exps = _monomial_exponents(degree)
    m = len(exps)
    n = len(pts)
    Phi = np.zeros((n, m))
    dX = np.zeros((n, m))
    dY = np.zeros((n, m))
    dZ = np.zeros((n, m))
    for idx, (i, j, k) in enumerate(exps):
        Phi[:, idx] = (X ** i) * (Y ** j) * (Z ** k)
        if i > 0:
            dX[:, idx] = i * (X ** (i - 1)) * (Y ** j) * (Z ** k)
        if j > 0:
            dY[:, idx] = j * (X ** i) * (Y ** (j - 1)) * (Z ** k)
        if k > 0:
            dZ[:, idx] = k * (X ** i) * (Y ** j) * (Z ** (k - 1))
    return Phi, dX, dY, dZ


def build_cylindrical_basis(
    points: np.ndarray,
    radial_degree: int = _DEFAULT_RADIAL_DEGREE,
    height_degree: int = _DEFAULT_HEIGHT_DEGREE,
    angular_harmonics: int = _DEFAULT_ANGULAR_HARMONICS,
) -> Tuple[np.ndarray, np.ndarray, np.ndarray, np.ndarray]:
    """Smooth angular–radial modes r^(2i) h^j Re/Im((x + iy)^k).

    The factor r^k in a nonzero Fourier harmonic makes its Cartesian
    derivatives finite on the axis, even when the density is positive there.
    """
    x, y, h = np.asarray(points, dtype=float).T
    xy = x + 1j * y
    r2 = x * x + y * y
    zero = np.zeros_like(x)
    harmonics = [(np.ones_like(x), zero, zero)]
    for k in range(1, angular_harmonics + 1):
        mode = xy**k
        slope = k * xy**(k - 1)
        harmonics.extend([
            (mode.real, slope.real, -slope.imag),
            (mode.imag, slope.imag, slope.real),
        ])

    cols: List[np.ndarray] = []
    dXs: List[np.ndarray] = []
    dYs: List[np.ndarray] = []
    dZs: List[np.ndarray] = []
    for ir in range(radial_degree + 1):
        radial = r2**ir
        radial_slope = 2 * ir * r2**(ir - 1) if ir else zero
        for ih in range(height_degree + 1):
            height = h**ih
            height_slope = ih * h**(ih - 1) if ih else zero
            for mode, dx, dy in harmonics:
                cols.append(radial * height * mode)
                dXs.append(height * (radial * dx + radial_slope * x * mode))
                dYs.append(height * (radial * dy + radial_slope * y * mode))
                dZs.append(radial * height_slope * mode)
    return (
        np.column_stack(cols),
        np.column_stack(dXs),
        np.column_stack(dYs),
        np.column_stack(dZs),
    )


# Default computational basis for κ_conn (canon 3.4).
build_conn_basis = build_cylindrical_basis


def spatial_density(
    F: np.ndarray, rho: np.ndarray, weights: np.ndarray
) -> Optional[np.ndarray]:
    """Normalized spatial density p(q) on the quadrature: ∫ p dV = 1. None if mass vanishes."""
    FR = np.asarray(F, dtype=complex) @ np.asarray(rho, dtype=complex)
    pq = np.maximum(0.0, np.real(np.sum(FR * np.asarray(F, dtype=complex).conj(), axis=1)))
    mass = float(np.sum(pq * np.asarray(weights, dtype=float)))
    if mass <= 1e-24:
        return None
    return pq / mass


def connectivity_factor(
    points: np.ndarray,
    weights: np.ndarray,
    p_density: np.ndarray,
    basis: Optional[Tuple[np.ndarray, np.ndarray, np.ndarray, np.ndarray]] = None,
    degree: int = 4,
) -> Dict[str, float]:
    """κ_conn(p) = λ_max(Cov_p) · μ₁(p) ∈ [0, 1] via Galerkin on L²(I, p dV).

    `degree` is used only when falling back to Cartesian monomials (no `basis`).
    """
    pts = np.asarray(points, dtype=float)
    w = np.asarray(weights, dtype=float)
    p = np.asarray(p_density, dtype=float)
    mw = p * w
    total = float(np.sum(mw))
    if total <= 1e-24:
        return {"kappa_conn": 0.0, "mu1": 0.0, "lambda_max_cov": 0.0}
    mw = mw / total

    mean_x = pts.T @ mw
    centered = pts - mean_x[None, :]
    cov = centered.T @ (mw[:, None] * centered)
    cov = 0.5 * (cov + cov.T)
    lam_cov = float(np.linalg.eigvalsh(cov).max()) if cov.size else 0.0

    if basis is None:
        Phi, dX, dY, dZ = build_poly_basis(pts, degree=degree)
    else:
        Phi, dX, dY, dZ = basis

    M = Phi.T @ (mw[:, None] * Phi)
    E = dX.T @ (mw[:, None] * dX) + dY.T @ (mw[:, None] * dY) + dZ.T @ (mw[:, None] * dZ)
    M = 0.5 * (M + M.T)
    E = 0.5 * (E + E.T)
    wm, Vm = np.linalg.eigh(M)
    keep = wm > 1e-10 * float(wm.max())
    if int(np.count_nonzero(keep)) < 2:
        return {"kappa_conn": 0.0, "mu1": 0.0, "lambda_max_cov": lam_cov}
    U = Vm[:, keep] / np.sqrt(wm[keep])[None, :]
    Lw = U.T @ E @ U
    eigs = np.linalg.eigvalsh(0.5 * (Lw + Lw.T))
    # Remove one constant mode. Further zero modes contribute to the infimum.
    mu1 = max(0.0, float(eigs[1]))
    kappa = min(1.0, max(0.0, lam_cov * mu1))
    return {"kappa_conn": kappa, "mu1": mu1, "lambda_max_cov": lam_cov}


def l3_mpc_factors(
    rho: np.ndarray,
    H: np.ndarray,
    F: np.ndarray,
    points: np.ndarray,
    weights: np.ndarray,
    basis: Optional[Tuple[np.ndarray, np.ndarray, np.ndarray, np.ndarray]] = None,
    generator_basis: str = "running_H",
) -> Dict[str, object]:
    """Return the three L3 factors plus the folded adopted scalar (canon 3.4)."""
    m_dyn = motion_factor(rho, H)
    p_pur = purity_factor(rho)
    dens = spatial_density(F, rho, weights)
    if dens is None:
        conn = {"kappa_conn": 0.0, "mu1": 0.0, "lambda_max_cov": 0.0}
    else:
        if basis is None:
            basis = build_cylindrical_basis(points)
        conn = connectivity_factor(points, weights, dens, basis=basis)
    one_minus = m_dyn * p_pur * float(conn["kappa_conn"])
    return {
        "status": "adopted",
        "generator_basis": generator_basis,
        "motion": m_dyn,
        "purity": p_pur,
        "connectivity": float(conn["kappa_conn"]),
        "mu1": float(conn["mu1"]),
        "lambda_max_cov": float(conn["lambda_max_cov"]),
        "C_H": energy_coherence(rho, H),
        "one_minus_L3": one_minus,
        "L3": 1.0 - one_minus,
        # Aliases kept for callers that still say L3_mpc.
        "one_minus_L3_mpc": one_minus,
        "L3_mpc": 1.0 - one_minus,
    }
