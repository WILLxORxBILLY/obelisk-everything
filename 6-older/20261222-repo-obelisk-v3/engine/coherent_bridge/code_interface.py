"""Application interface on the paired code: cell readout, instruments, moving frames, field transfer.

From chatgpt:6b03190c (OBELISK_SPEC sections 6-8, 11), re-derived and written in this repo's bridge
conventions (coherent-polar-bridge.md): compact state a in supp(G) (whitened cell coordinates),
interior field x = Q a, paired encoding W = [[Q], [Pi_cell]] / sqrt 2, B = Q S with S = sqrt(G).

1. Cell readout. The Parseval-frame POVM E_i = Pi e_i e_i^T Pi sums to Pi_cell, and
   Tr(rho E_i) = rho_ii: the whitened cell amplitudes already are a valid readout
   (sum_i |a_i|^2 = 1). Raw native returns B^H x = S a are not; their squares need not sum to one.
   On the interior side these are the frame vectors psi_i = F^{+1/2} phi_i with F = B B^H.
2. Instruments. For Kraus operators M_{y,k} on supp(G), p_y = Tr I_y(rho) and the conditional paired
   state is W I_y(rho) W^H / p_y, so a valid instrument keeps the pairing exactly. Lifted Kraus
   operators are W_new M W_old^H. Two instruments with the same effects can give the same first
   probabilities and different later predictions: "read, then feed back" needs its update rule.
3. Moving frame. If B(u) changes smoothly at full rank, Q(u) moves. With
       C_Q = i Q' Q^H - i Q Q'^H - i Q (Q^H Q') Q^H   (Hermitian, C_Q Q = i Q'),
   the joint generator K = [[Q J Q^H + C_Q, B], [B^H, J]], J = H - S, satisfies K W = W H + i W',
   so i Psi' = K Psi keeps Psi = W a exactly while i a' = H a. Without C_Q the pairing drifts.
   Q' comes from the polar derivative: S Om + Om S = F - F^H with F = Q^H B', and
   Q' = Q Om + (I - Q Q^H) B' S^-1.
4. Field transfer. Between two compiled profile sets on one quadrature, T = F_new^H diag(w) F_old
   (F = orthonormal field bases) is a contraction. The retained state is T rho T^H; the missing trace
   goes to an explicit erasure entry instead of being renormalized away.

Not adopted from the bundle: anything that edits canon (see theory/dynamics/
smooth-profiles-and-paired-code-interface.md section 7). The L2 gate B diag(alpha) stays the way
[R-026] is honored: a zero amplitude now is not the same as an unactivated cell. NumPy and SciPy required.
"""
from __future__ import annotations

from typing import Dict, List, Sequence

import numpy as np
from scipy.linalg import solve_sylvester

from engine.coherent_bridge.bridge import _polar_from_b_numpy


def adj(x: np.ndarray) -> np.ndarray:
    return np.asarray(x).conj().T


def _herm(x: np.ndarray) -> np.ndarray:
    return 0.5 * (x + adj(x))


def _psd_sqrt_and_pinv_sqrt(g: np.ndarray, tol: float = 1e-10):
    w, v = np.linalg.eigh(_herm(np.asarray(g, dtype=np.complex128)))
    keep = w > tol * max(1.0, float(w.max()))
    sq = np.where(keep, np.sqrt(np.clip(w, 0.0, None)), 0.0)
    isq = np.where(keep, 1.0 / np.where(keep, sq, 1.0), 0.0)
    return (v * sq) @ adj(v), (v * isq) @ adj(v), (v * keep) @ adj(v)


# ------------------------------------------------------------------------------------ 0. d sqrt(G)


def sqrt_frechet(s: np.ndarray, dg: np.ndarray) -> np.ndarray:
    """Frechet derivative of the PSD square root: dS solving S dS + dS S = dG, for S = sqrt(G) > 0.

    No eigenvalue gaps enter: in S's eigenbasis dS_ij = dG_ij / (sqrt(lam_i) + sqrt(lam_j)), so the
    conditioning is 1 / (2 sqrt(lam_min)) even when eigenvalues repeat (symmetric rings). An eigh-based
    derivative instead carries 1 / (lam_i - lam_j), which is unbounded there. S must be positive definite;
    use sqrt_gram_derivative for a rank-deficient G.
    """
    s = np.asarray(s)
    dg = np.asarray(dg)
    return solve_sylvester(s, s, _herm(dg) if np.iscomplexobj(dg) else 0.5 * (dg + dg.T))


def sqrt_gram_derivative(g: np.ndarray, dg: np.ndarray, tol: float = 1e-10,
                         support: str = "fixed") -> Dict[str, np.ndarray]:
    """d sqrt(G) along dG at a possibly rank-deficient G, under a declared support contract.

    Work in G's eigenbasis (found once by eigh, never differentiated), active block a (eigenvalues Lam > 0)
    and null block n. Write E = U^H dG U in blocks.

    support="fixed": the support is held fixed. dS_aa solves S_a X + X S_a = E_aa; the cross and null
        blocks are discarded and their norm is returned as ``off_support``. Exact when Pi dG Pi = dG.
    support="moving": the rank is held fixed but the support may rotate (a curve G(t) of constant rank,
        e.g. v(t) v(t)^T with v = (cos t, sin t), whose derivative is [[0, 1], [1, 0]] at t = 0). Then
        E_nn = 0 to first order, and S X + X S = E also fixes the cross block: X_na = E_na Lam^{-1/2}.
        A first-order null block E_nn != 0 raises the rank; sqrt(G + tE) then has a t^{1/2} term and no
        derivative, so it is rejected (ValueError).
    """
    g = _herm(np.asarray(g, dtype=np.complex128)) if np.iscomplexobj(g) else 0.5 * (np.asarray(g) + np.asarray(g).T)
    dg = np.asarray(dg)
    if support not in ("fixed", "moving"):
        raise ValueError("support must be 'fixed' or 'moving'")
    w, v = np.linalg.eigh(g)
    keep = w > tol * max(1.0, float(w.max()))
    u_a, u_n = v[:, keep], v[:, ~keep]
    lam_sqrt = np.sqrt(w[keep])
    s_a = np.diag(lam_sqrt)  # U^H S U is diagonal in G's eigenbasis
    x = sqrt_frechet(s_a, adj(u_a) @ dg @ u_a)
    pi = u_a @ adj(u_a)
    ds = u_a @ x @ adj(u_a)
    e_na = adj(u_n) @ dg @ u_a
    e_nn = adj(u_n) @ dg @ u_n
    if support == "moving":
        scale = max(1.0, float(np.linalg.norm(dg)))
        if float(np.linalg.norm(e_nn)) > 1e-9 * scale:
            raise ValueError("dG has a null-null block: the rank grows and sqrt(G) has no derivative")
        x_na = e_na / lam_sqrt[None, :]
        cross = u_n @ x_na @ adj(u_a)
        ds = ds + cross + adj(cross)
    if not np.iscomplexobj(g) and not np.iscomplexobj(dg):
        ds = np.real(ds)
    return {"dS": ds, "Pi": pi, "rank": int(keep.sum()),
            "off_support": float(np.linalg.norm(dg - pi @ dg @ pi)),
            "null_block": float(np.linalg.norm(e_nn))}


# ------------------------------------------------------------------------------------ 1. cell readout


def cell_effects(g: np.ndarray, tol: float = 1e-10) -> List[np.ndarray]:
    """Parseval-frame effects E_i = Pi e_i e_i^T Pi on supp(G); they sum to Pi_cell."""
    pi = _psd_sqrt_and_pinv_sqrt(g, tol)[2]
    return [np.outer(pi[:, i], pi[:, i].conj()) for i in range(pi.shape[0])]


def cell_probabilities(rho: np.ndarray, g: np.ndarray, tol: float = 1e-10) -> np.ndarray:
    """p_i = Tr(rho E_i) for a unit-trace rho on supp(G)."""
    rho = np.asarray(rho, dtype=np.complex128)
    p = np.real(np.array([np.trace(rho @ e) for e in cell_effects(g, tol)]))
    if p.min() < -1e-10 or abs(p.sum() - np.trace(rho).real) > 1e-9:
        raise FloatingPointError("invalid readout: rho is not a state on supp(G)")
    return np.clip(p, 0.0, None)


# ------------------------------------------------------------------------------------ 2. instruments


def validate_instrument(branches: Sequence[Sequence[np.ndarray]], dim: int, pi: np.ndarray = None,
                        atol: float = 1e-9) -> None:
    """sum_{y,k} M_{y,k}^H M_{y,k} must equal the identity on the active space (Pi if given)."""
    total = np.zeros((dim, dim), dtype=np.complex128)
    for branch in branches:
        for m in branch:
            total += adj(m) @ np.asarray(m, dtype=np.complex128)
    target = np.eye(dim) if pi is None else pi
    if np.linalg.norm(total - target) > atol:
        raise ValueError("instrument is not trace preserving on the active space")


def instrument_branch(rho: np.ndarray, branch: Sequence[np.ndarray], floor: float = 1e-14):
    """(p_y, rho_y) for one outcome; a zero-likelihood outcome is a model mismatch, not a 0/0."""
    out = sum(np.asarray(m) @ rho @ adj(m) for m in branch)
    p = float(np.trace(out).real)
    if p < floor:
        raise ValueError("zero-likelihood outcome: model mismatch, cannot normalize")
    return p, _herm(out / p)


def lift_kraus(m: np.ndarray, w_new: np.ndarray, w_old: np.ndarray) -> np.ndarray:
    """Code-to-code Kraus operator W_new M W_old^H."""
    return np.asarray(w_new) @ np.asarray(m) @ adj(w_old)


def pairing_leakage(omega: np.ndarray, w: np.ndarray) -> float:
    """||Omega - P_+ Omega P_+|| with P_+ = W W^H: zero iff the joint state lies in the paired code."""
    p_plus = np.asarray(w) @ adj(w)
    return float(np.linalg.norm(omega - p_plus @ omega @ p_plus))


# ------------------------------------------------------------------------------------ 3. moving frame


def polar_parts(b: np.ndarray) -> Dict[str, np.ndarray]:
    """Full-rank polar factorization B = Q S; raises at rank deficiency (transfer explicitly instead)."""
    b = np.asarray(b, dtype=np.complex128)
    if np.linalg.matrix_rank(b) < b.shape[1]:
        raise ValueError("moving-frame transport needs full column rank; use field_transfer at rank changes")
    pol = _polar_from_b_numpy(b)
    return {"Q": pol["Q"], "S": pol["S"], "W": pol["W"]}


def polar_derivative(b: np.ndarray, bdot: np.ndarray) -> Dict[str, np.ndarray]:
    """Q' and S' along B(u), from S Om + Om S = F - F^H, F = Q^H B'."""
    parts = polar_parts(b)
    q, s = parts["Q"], parts["S"]
    bdot = np.asarray(bdot, dtype=np.complex128)
    f = adj(q) @ bdot
    om = solve_sylvester(s, s, f - adj(f))
    qdot = q @ om + (np.eye(q.shape[0]) - q @ adj(q)) @ bdot @ np.linalg.inv(s)
    sdot = _herm(f - om @ s)
    return {"Q": q, "S": s, "Qdot": qdot, "Sdot": sdot, "Omega": om}


def moving_connection(q: np.ndarray, qdot: np.ndarray) -> np.ndarray:
    """Interior-only Hermitian C_Q with C_Q Q = i Q' (needs Q^H Q = I)."""
    return 1j * qdot @ adj(q) - 1j * q @ adj(qdot) - 1j * q @ (adj(q) @ qdot) @ adj(q)


def moving_frame_generator(b: np.ndarray, bdot: np.ndarray, h: np.ndarray,
                           with_connection: bool = True) -> np.ndarray:
    """K = [[Q J Q^H + C_Q, B], [B^H, J]], J = H - S, so that K W = W H + i W'."""
    der = polar_derivative(b, bdot)
    q, s = der["Q"], der["S"]
    b = np.asarray(b, dtype=np.complex128)
    j = np.asarray(h, dtype=np.complex128) - s
    t_dim, m_dim = b.shape
    k = np.zeros((t_dim + m_dim, t_dim + m_dim), dtype=np.complex128)
    k[:t_dim, :t_dim] = q @ j @ adj(q) + (moving_connection(q, der["Qdot"]) if with_connection else 0.0)
    k[:t_dim, t_dim:] = b
    k[t_dim:, :t_dim] = adj(b)
    k[t_dim:, t_dim:] = j
    return k


# ------------------------------------------------------------------------------------ 4. field transfer


def field_basis(values: np.ndarray, g: np.ndarray, tol: float = 1e-10) -> np.ndarray:
    """Columns Q e_j sampled at quadrature points: normalized profile values times S^+."""
    return np.asarray(values) @ _psd_sqrt_and_pinv_sqrt(g, tol)[1]


def field_transfer(old_values: np.ndarray, g_old: np.ndarray, new_values: np.ndarray, g_new: np.ndarray,
                   weights: np.ndarray, rho: np.ndarray, tol: float = 1e-10) -> Dict[str, object]:
    """Carry the old represented field into the new span; report what is lost instead of renormalizing.

    Both profile sets must be sampled at the same quadrature (points, weights).
    """
    f_old = field_basis(old_values, g_old, tol)
    f_new = field_basis(new_values, g_new, tol)
    t = adj(f_new) @ (np.asarray(weights)[:, None] * f_old)
    pi_old = _psd_sqrt_and_pinv_sqrt(g_old, tol)[2]
    defect = float(np.linalg.eigvalsh(_herm(pi_old - adj(t) @ t)).min())
    if defect < -1e-8:
        raise FloatingPointError("transfer is not contractive: refine the quadrature")
    kept = _herm(t @ rho @ adj(t))
    retained = float(np.trace(kept).real)
    lost = max(0.0, 1.0 - retained)
    erasure = np.zeros((kept.shape[0] + 1, kept.shape[0] + 1), dtype=np.complex128)
    erasure[:-1, :-1] = kept
    erasure[-1, -1] = lost
    return {"T": t, "retained": retained, "lost": lost, "erasure_state": erasure,
            "conditional_state": kept / retained if retained > 1e-14 else None,
            "contraction_defect_min": defect}
