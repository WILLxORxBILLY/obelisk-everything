"""Native path through the apex-enriched dynamics (theory/dynamics/apex-reference-extension.md §5).

Historical consistency check (cells + axisymmetric modes). The supported engine path is apex_engine.py
(ObeliskSystem(reference=ApexReference(...)), [R-038]).

An ordinary native preparation (a native port direction of an actual cell) is propagated under the principal
operator H_alpha (the Galerkin compression of the apex extension, never the Friedrichs form added back) and read
at an ordinary native port. alpha is external and fixed; two systems that differ only in alpha share the
preparation, ports, damping, noise and bounded internal terms.

Coordinates and bridge convention
---------------------------------
Interior basis functions u = [phi_1 .. phi_m (the engine's normalized, weighted, masked cell profiles),
1 (constant field), g_hat (apex singular mode)], Gram G_ext (validated positive). Orthonormal coordinates
z = W^T-coefficients with F_ext = u W:

* cell block: W[:m, :m] = S^+  -- exactly ObeliskSystem's Loewdin coordinates c on supp(G);
* two added columns: Gram-Schmidt (in the physical L^2 metric G_ext) of the constant, then of g_hat, against
  everything before. They are interior-only directions: no exterior cell is attached to them, and the
  exterior-to-interior map Q is unchanged (it lands in the cell block).

Consequences that are exact, not imposed: a native port <phi_j, .> lifts to (S e_j, 0, 0) because phi_j is
orthogonal to the added directions; distributed native noise q sum_j |phi_j><phi_j| lifts to (q G, 0, 0).
alpha therefore reaches a native reading only through the dynamics (cell <-> added-direction coupling in
H_alpha). The cell effects E_i stay the engine's Parseval frame on the cell block; intensity in the added
directions is reported separately as non_cell_intensity and is never renormalized into cell probabilities.

Perturbations: a learned term is an operator built from native profiles, V = sum c_ij |phi_i><phi_j|, lifted
whole (W^T G_ext[:, :m] C G_ext[:m, :] W); its physical operator norm (coordinates are orthonormal in L^2) must
not exceed a declared bound. Damping K must be positive semidefinite on the whole enriched support; the
negative eigenvalue of H_alpha is a Hamiltonian property and is not clipped. NumPy + SciPy required.
"""
from __future__ import annotations

import math
from typing import Dict, Optional

import numpy as np
from scipy.linalg import expm

from .apex_reference import (ApexChannel, _axisym_basis, apex_channel, axisymmetric_parts, extended_operators,
                             layout_fingerprint, singular_distance, validated_spectrum)
from .obelisk_system import complex_covariance, real_rep, to_quadratures
from .smooth_profiles import cone_quadrature, profile_and_gradient


def enriched_matrices(system, alpha: float, channel: ApexChannel, degree: int) -> Dict[str, np.ndarray]:
    """G_ext, A_ext on [cells, axisymmetric regular modes P_k(2r^2-1) P_l(2h-1) (k+l <= degree; contains the
    constant), g_hat]. The regular modes are interior resolution directions with no exterior partner."""
    if channel.fingerprint != layout_fingerprint(system, channel.r1, channel.r0, channel.orders):
        raise ValueError("stale ApexChannel: recompute with apex_channel(system)")
    m = system.n_cells
    M, K, Mg, Kg, gg, kap = axisymmetric_parts(degree, channel.r1, channel.r0)
    npoly = M.shape[0]
    pts, w = cone_quadrature(*system.orders)
    r = np.hypot(pts[:, 0], pts[:, 1])
    B, Br, Bh = _axisym_basis(r, pts[:, 2], degree)
    gradB = np.stack((Br * pts[None, :, 0] / r, Br * pts[None, :, 1] / r, Bh), axis=-1)  # (npoly, q, 3)
    scale = np.sqrt(system.cell_weights) * system.structural_mask
    cp_mass = np.zeros((m, npoly))
    cp_stiff = np.zeros((m, npoly))
    for i, c in enumerate(system.cells):
        if not system.ops.active[i] or scale[i] == 0.0:
            continue
        val, grad = profile_and_gradient(pts, c)
        val, grad = val / system.ops.norms[i] * scale[i], grad / system.ops.norms[i] * scale[i]
        cp_mass[i] = (B * w) @ val
        cp_stiff[i] = np.einsum("pqk,q,qk->p", gradB, w, grad)
    n = m + npoly + 1
    Ge, Ae = np.zeros((n, n)), np.zeros((n, n))
    Ge[:m, :m], Ae[:m, :m] = system.G, system.A
    Ge[:m, m:m + npoly], Ae[:m, m:m + npoly] = cp_mass, cp_stiff
    Ge[m:m + npoly, :m], Ae[m:m + npoly, :m] = cp_mass.T, cp_stiff.T
    Ge[m:m + npoly, m:m + npoly], Ae[m:m + npoly, m:m + npoly] = M, K
    gn = channel.g_norm
    Ge[:m, -1] = Ge[-1, :m] = channel.gamma
    Ae[:m, -1] = Ae[-1, :m] = channel.coupling
    Ge[m:m + npoly, -1] = Ge[-1, m:m + npoly] = Mg / gn
    Ae[m:m + npoly, -1] = Ae[-1, m:m + npoly] = Kg / gn
    Ge[-1, -1] = gg / gn ** 2
    Ae[-1, -1] = (kap + float(alpha)) / gn ** 2
    validated_spectrum(Ge, Ae, tol=1e-13)  # rejects an indefinite Gram matrix
    return {"G_ext": Ge, "A_ext": Ae, "n_regular": npoly}


class EnrichedApexSystem:
    """Gaussian coherent-mixture state on cells + constant + apex mode, evolved under H_alpha."""

    def __init__(self, system, alpha: Optional[float], channel: Optional[ApexChannel] = None,
                 resolution_degree: Optional[int] = None, L_scale: float = 1.0, tol: float = 1e-10,
                 null_tol: float = 1e-9, include_constant: bool = True):
        """resolution_degree=None: added directions are the constant and g_hat only. An integer N adds the
        axisymmetric regular modes of degree <= N (the constant among them) before g_hat. alpha=None drops g_hat
        (Friedrichs). Added regular directions are orthonormalized through the Schur complement of the cell block;
        only verified numerical null directions (relative eigenvalue < null_tol) are dropped, and g_hat is
        required to stay at a nonzero distance from the regular span."""
        if not (math.isfinite(L_scale) and L_scale > 0.0):
            raise ValueError("L_scale must be a fixed positive number (the same for every alpha compared)")
        self.base = system
        self.alpha = alpha
        if resolution_degree is None:
            ext = extended_operators(system, alpha, channel, include_constant=include_constant, tol=tol)
            Ge, Ae = ext["G_ext"], ext["A_ext"]
        else:
            if alpha is None:
                raise ValueError("resolution modes are defined here for a finite alpha (compare two finite values)")
            ch = channel if channel is not None else apex_channel(system)
            ext = enriched_matrices(system, alpha, ch, int(resolution_degree))
            Ge, Ae = ext["G_ext"], ext["A_ext"]
        m = system.n_cells
        n = Ge.shape[0]
        has_g = alpha is not None
        reg = list(range(m, n - 1)) if has_g else list(range(m, n))
        # cell block: the engine's Loewdin coordinates
        Wc = np.zeros((n, m))
        Wc[:m, :m] = system.S_pinv
        cols = [Wc]
        # regular added block: Schur complement against the cell span, eigen-orthonormalized
        if reg:
            E = np.zeros((n, len(reg)))
            E[reg, np.arange(len(reg))] = 1.0
            Pc = Wc @ (Wc.T @ Ge @ E)
            Ered = E - Pc
            Sr = Ered.T @ Ge @ Ered
            Sr = 0.5 * (Sr + Sr.T)
            ev, U = np.linalg.eigh(Sr)
            if float(ev.min()) < -1e-9 * max(1.0, float(ev.max())):
                raise ValueError("regular block Schur complement is indefinite")
            keep = ev > null_tol * float(ev.max())
            Wr = Ered @ (U[:, keep] / np.sqrt(ev[keep]))
            Wr = Wr - Wc @ (Wc.T @ Ge @ Wr)  # re-orthogonalize against round-off
            cols.append(Wr)
            self.n_regular_kept, self.n_regular_dropped = int(keep.sum()), int((~keep).sum())
        else:
            self.n_regular_kept = self.n_regular_dropped = 0
        if has_g:
            Wsofar = np.hstack(cols)
            v = np.zeros(n)
            v[-1] = 1.0
            for _ in range(2):
                v = v - Wsofar @ (Wsofar.T @ Ge @ v)
            nv = float(v @ Ge @ v)
            self.singular_distance = nv
            if nv < 1e-8 * float(Ge[-1, -1]):
                raise ValueError("the apex mode lies numerically in the regular span (singular coordinate lost)")
            cols.append((v / math.sqrt(nv))[:, None])
        W = np.hstack(cols)
        d = W.shape[1]
        self.W, self.G_ext, self.A_ext = W, Ge, Ae
        self.n_cells, self.dim = m, d
        self.Pi = np.zeros((d, d))
        self.Pi[:m, :m] = system.Pi
        self.Pi[m:, m:] = np.eye(d - m)
        gram = W.T @ Ge @ W
        self.orthonormality_defect = float(np.max(np.abs(gram - self.Pi)))
        if self.orthonormality_defect > 1e-8:
            raise FloatingPointError(f"enriched coordinates are not orthonormal in the physical metric "
                                     f"(defect {self.orthonormality_defect:.2e}); raise null_tol")
        self.L_scale = float(L_scale)
        H = W.T @ Ae @ W / self.L_scale
        self.H_alpha = 0.5 * (H + H.T)                 # principal operator in orthonormal coordinates
        self.extra = np.zeros((d, d))
        self.extra[m:, m:] = np.eye(d - m)              # projector on the non-cell (interior-only) directions
        self.mean = np.zeros(d, dtype=complex)
        self.P_cl = np.zeros((2 * d, 2 * d))

    # ------------------------------------------------------------------ lifting

    def lift_native_operator(self, coeffs: np.ndarray, cells=None) -> np.ndarray:
        """V = sum_ij c_ij |phi_i><phi_j| over the listed cells, in enriched orthonormal coordinates, all entries
        kept. Passing the same cells (same profile functions) on two layouts gives the same physical operator."""
        idx = list(range(self.n_cells)) if cells is None else [int(i) for i in cells]
        C = np.asarray(coeffs, dtype=complex)
        if C.shape != (len(idx), len(idx)):
            raise ValueError(f"coefficient matrix must be {len(idx)} x {len(idx)}")
        Gm = self.G_ext[:, idx]
        return self.W.T @ Gm @ C @ Gm.T @ self.W

    def native_port(self, j: int) -> np.ndarray:
        """Normalized coordinates of the functional <phi_j, .> (exactly (S e_j, 0, 0) / norm)."""
        b = self.W.T @ self.G_ext[:, int(j)]
        nb = float(np.linalg.norm(b))
        if nb <= 1e-12:
            raise ValueError(f"cell {j} has no active native port")
        return b.astype(complex) / nb

    def native_noise(self, q: float, cells=None) -> np.ndarray:
        """Distributed native innovation q sum_j |phi_j><phi_j| (engine's q Re(G) on the cell block)."""
        k = self.n_cells if cells is None else len(cells)
        return self.lift_native_operator(float(q) * np.eye(k), cells)

    # ------------------------------------------------------------------ state

    def prepare_native(self, j: int, eta: float = 1.0) -> None:
        """Known coherent amplitude sqrt(eta) along native port j: an ordinary cell preparation."""
        self.mean = math.sqrt(float(eta)) * self.native_port(j)
        self.P_cl = np.zeros((2 * self.dim, 2 * self.dim))

    @property
    def R(self) -> np.ndarray:
        return np.outer(self.mean, self.mean.conj()) + complex_covariance(self.P_cl)

    # ------------------------------------------------------------------ dynamics

    def generator(self, gamma: float, V: Optional[np.ndarray] = None, K_extra: Optional[np.ndarray] = None,
                  V_bound: float = np.inf) -> np.ndarray:
        """gen = K + i (H_alpha + V); checks K >= 0 on the enriched support and ||V||_phys <= V_bound."""
        K = float(gamma) * self.Pi.astype(complex)
        if K_extra is not None:
            K = K + np.asarray(K_extra, dtype=complex)
        K = 0.5 * (K + K.conj().T)
        kmin = float(np.linalg.eigvalsh(self.Pi @ K @ self.Pi + (np.eye(self.dim) - self.Pi)).min())
        if kmin < -1e-10:
            raise ValueError(f"damping is not positive semidefinite on the enriched support (min {kmin:.3e})")
        H = self.H_alpha.astype(complex)
        if V is not None:
            Vh = 0.5 * (np.asarray(V, dtype=complex) + np.asarray(V, dtype=complex).conj().T)
            norm = float(np.linalg.norm(Vh, 2))
            if norm > V_bound * (1.0 + 1e-12):
                raise ValueError(f"internal term exceeds its declared physical bound ({norm:.4g} > {V_bound:.4g})")
            H = H + Vh
        return self.Pi @ (K + 1j * H) @ self.Pi

    def evolve(self, tau: float, gen: np.ndarray, noise: Optional[np.ndarray] = None) -> None:
        """Exact Gaussian step (Van Loan), the same formula as ObeliskSystem.van_loan_step."""
        t = float(tau)
        X = self.Pi @ expm(-t * gen) @ self.Pi
        Xr = real_rep(X)
        Q = np.zeros_like(self.P_cl)
        if noise is not None and t > 0.0:
            Dr = real_rep(0.5 * (noise + noise.conj().T))
            Fr = real_rep(-gen)
            d = Dr.shape[0]
            blk = np.zeros((2 * d, 2 * d))
            blk[:d, :d] = -Fr * t
            blk[:d, d:] = Dr * t
            blk[d:, d:] = Fr.T * t
            em = expm(blk)
            Q = em[d:, d:].T @ em[:d, d:]
            Q = 0.5 * (Q + Q.T)
        P = Xr @ self.P_cl @ Xr.T + Q
        P = 0.5 * (P + P.T)
        w = np.linalg.eigvalsh(P)
        if float(w.min()) < -1e-10 * max(1.0, float(np.abs(w).max())):
            raise FloatingPointError(f"covariance lost positivity on the enriched support ({w.min():.3e})")
        self.mean = X @ self.mean
        self.P_cl = P

    # ------------------------------------------------------------------ native readouts

    def predict_port_reading(self, j: int, zeta: float = 0.0, phase: float = 0.0, obs_var: float = 0.0
                             ) -> Dict[str, float]:
        """Same law as ObeliskSystem.predict_port_reading, at the lifted native port j."""
        b = self.native_port(j)
        g = np.exp(1j * float(phase)) * b
        h = math.sqrt(1.0 - float(zeta)) * np.concatenate([g.real, g.imag])
        return {"y_pred": float(h @ to_quadratures(self.mean)),
                "predictive_var": float(h @ self.P_cl @ h) + 0.5 + float(obs_var),
                "port_intensity": float((1.0 - float(zeta)) * np.real(np.vdot(b, self.R @ b)))}

    def intensity_ledger(self) -> Dict[str, object]:
        """Cell intensities Tr(R E_i) on the engine's Parseval frame, plus the non-cell intensity, separately."""
        R = self.R
        m = self.n_cells
        Pc = self.Pi[:m, :m]
        cell = np.array([float(np.real(Pc[:, i].conj() @ R[:m, :m] @ Pc[:, i])) for i in range(m)])
        non_cell = float(np.real(np.trace(self.extra @ R)))
        total = float(np.real(np.trace(R)))
        return {"cell_intensities": cell, "non_cell_intensity": non_cell, "total": total,
                "closure_defect": abs(cell.sum() + non_cell - total)}
