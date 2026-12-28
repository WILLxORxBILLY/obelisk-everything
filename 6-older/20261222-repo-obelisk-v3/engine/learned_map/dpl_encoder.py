"""Projective Dictionary Pair Learning (DPL) encoder for per-domain cone ontology writes.

Clean NumPy/SciPy port of Gu, Zhang, Zuo, & Feng (NIPS 2014), "Projective Dictionary Pair
Learning for Pattern Classification" (`ProjectiveDictionaryPairLearning.jl`, MIT):

    min_{D_k, P_k, A_k} sum_{k=0}^{K-1} (
        ||X_k - D_k A_k||_F^2 + tau ||P_k X_k - A_k||_F^2 + lam ||P_k X_{~k}||_F^2
    )   s.t. ||d_{k,j}||_2 <= 1.

Each ontology distinction k learns BOTH:
  - `D_k` (d_feat x m_atoms): synthesis dictionary reconstructing class-k signals, and
  - `P_k` (m_atoms x d_feat): projective analysis operator explicitly regularized to null out
    out-of-class features `X_{~k}` (`lam > 0`), eliminating iterative L1 sparse coding at query time.

Strictly fitted on training splits (`[R-027]`). At test time, an unseen feature vector `x`
produces class-subspace activations `||P_k x||_2` and synthesis residuals `||x - D_k P_k x||_2`
in one matrix multiply, driving dual cell coherent writes on `ObeliskSystem`.
"""
from __future__ import annotations

from dataclasses import dataclass
import math
from typing import Dict, List, Tuple

import numpy as np


def _project_unit_columns(mat: np.ndarray) -> np.ndarray:
    norms = np.linalg.norm(mat, axis=0, keepdims=True)
    scale = np.maximum(1.0, norms)
    return mat / scale


def _update_d_admm(x_k: np.ndarray, a_k: np.ndarray, d_init: np.ndarray, max_iter: int = 35) -> np.ndarray:
    """Closed-form ADMM column-ball update for `min_{||d_j||<=1} ||X_k - D_k A_k||_F^2`."""
    d_cur = d_init.copy()
    s_var = d_cur.copy()
    t_dual = np.zeros_like(d_cur)
    xa_t = x_k @ a_k.T
    aa_t = a_k @ a_k.T
    m_atoms = a_k.shape[0]
    eye_m = np.eye(m_atoms)
    rho = 1.0
    for _ in range(max_iter):
        rhs = xa_t + rho * (s_var - t_dual)
        d_next = np.linalg.solve((aa_t + rho * eye_m).T, rhs.T).T
        s_var = _project_unit_columns(d_next + t_dual)
        t_dual = t_dual + (d_next - s_var)
        if float(np.mean((d_next - d_cur) ** 2)) <= 1e-8:
            d_cur = s_var
            break
        d_cur = d_next
        rho = min(rho * 1.2, 1e4)
    return _project_unit_columns(d_cur)


@dataclass
class ProjectiveDictionaryPair:
    """Fitted `(D_k, P_k)` synthesis/analysis dictionary pair across `K` ontology classes."""

    synthesis_D: List[np.ndarray]       # length K, each (d_feat, m_atoms)
    analysis_P: List[np.ndarray]        # length K, each (m_atoms, d_feat)
    stacked_P: np.ndarray               # (K * m_atoms, d_feat) for single-GEMM query encoding
    block_recon: List[np.ndarray]       # length K, each `D_k @ P_k` (d_feat, d_feat)
    n_classes: int
    atoms_per_class: int
    feature_dim: int

    @classmethod
    def fit(
        cls,
        features: np.ndarray,
        labels: np.ndarray,
        n_classes: int,
        atoms_per_class: int = 8,
        tau: float = 0.05,
        lam: float = 0.003,
        gamma: float = 1e-4,
        n_iter: int = 15,
        seed: int = 0,
    ) -> "ProjectiveDictionaryPair":
        """Train `(D_k, P_k)` strictly on training `(features, labels)` via alternating minimization."""
        x_all = np.asarray(features, dtype=float)
        if x_all.ndim != 2:
            raise ValueError("features must have shape (n_samples, d_feat)")
        # Column-major convention inside DPL equations: X has shape (d_feat, n_samples)
        X = x_all.T
        norms = np.maximum(1e-12, np.linalg.norm(X, axis=0, keepdims=True))
        X = X / norms
        y = np.asarray(labels, dtype=int)
        d_feat, _ = X.shape
        K = int(n_classes)
        m = int(atoms_per_class)
        rng = np.random.default_rng(seed)

        x_by_k: List[np.ndarray] = []
        inv_by_k: List[np.ndarray] = []
        D_list: List[np.ndarray] = []
        P_list: List[np.ndarray] = []
        A_list: List[np.ndarray] = []
        eye_d = np.eye(d_feat)
        eye_m = np.eye(m)
        xx_total = X @ X.T  # X_k X_k^T + X_{~k} X_{~k}^T = xx_total!

        for k in range(K):
            mask_k = y == k
            if not np.any(mask_k):
                raise ValueError(f"class {k} has zero training samples")
            x_k = X[:, mask_k]
            x_by_k.append(x_k)
            xx_k = x_k @ x_k.T
            xx_comp = xx_total - xx_k
            # Precompute (tau X_k X_k^T + lam X_{~k} X_{~k}^T + gamma I)^{-1} once!
            gram_reg = float(tau) * xx_k + float(lam) * xx_comp + float(gamma) * eye_d
            inv_by_k.append(np.linalg.inv(gram_reg))

            # Initialize D_k from top-m SVD directions of X_k (+ tiny jitter if rank < m)
            u_k, s_k, _ = np.linalg.svd(x_k, full_matrices=False)
            r_use = min(m, u_k.shape[1])
            d_init = np.zeros((d_feat, m), dtype=float)
            d_init[:, :r_use] = u_k[:, :r_use]
            if r_use < m:
                d_init[:, r_use:] = rng.normal(0.0, 0.05, size=(d_feat, m - r_use))
            d_init = _project_unit_columns(d_init)
            p_init = rng.normal(0.0, 1.0 / math.sqrt(d_feat), size=(m, d_feat))
            a_init = np.linalg.solve(
                d_init.T @ d_init + float(tau) * eye_m,
                d_init.T @ x_k + float(tau) * (p_init @ x_k),
            )
            D_list.append(d_init)
            P_list.append(p_init)
            A_list.append(a_init)

        for _ in range(int(n_iter)):
            for k in range(K):
                x_k = x_by_k[k]
                P_list[k] = float(tau) * (A_list[k] @ x_k.T) @ inv_by_k[k]
                D_list[k] = _update_d_admm(x_k, A_list[k], D_list[k])
                A_list[k] = np.linalg.solve(
                    D_list[k].T @ D_list[k] + float(tau) * eye_m,
                    D_list[k].T @ x_k + float(tau) * (P_list[k] @ x_k),
                )

        stacked = np.vstack(P_list)
        recons = [d_k @ p_k for d_k, p_k in zip(D_list, P_list)]
        return cls(
            synthesis_D=D_list,
            analysis_P=P_list,
            stacked_P=stacked,
            block_recon=recons,
            n_classes=K,
            atoms_per_class=m,
            feature_dim=d_feat,
        )

    def project_scores(self, features: np.ndarray) -> Dict[str, np.ndarray]:
        """Single-pass projective analysis: returns residuals, projective norms, and contrast drives."""
        x_in = np.asarray(features, dtype=float)
        single = x_in.ndim == 1
        if single:
            x_in = x_in[None, :]
        norms = np.maximum(1e-12, np.linalg.norm(x_in, axis=1, keepdims=True))
        X_norm = (x_in / norms)  # (N, d_feat)

        N = X_norm.shape[0]
        K = self.n_classes
        m = self.atoms_per_class
        codes = (X_norm @ self.stacked_P.T).reshape(N, K, m)  # single GEMM!
        proj_energy = np.sum(codes ** 2, axis=2)              # (N, K)

        residuals = np.zeros((N, K), dtype=float)
        for k in range(K):
            rec_k = codes[:, k, :] @ self.synthesis_D[k].T    # (N, d_feat)
            residuals[:, k] = np.sum((X_norm - rec_k) ** 2, axis=1)

        # Signed drive per class: high when reconstruction residual is small AND projective energy is high
        # Zero class-label access; strictly a deterministic linear/quadratic function of `features`.
        drive = np.exp(-2.5 * residuals) * np.sqrt(np.maximum(1e-12, proj_energy))
        if single:
            return {
                "residuals": residuals[0],
                "proj_energy": proj_energy[0],
                "drive": drive[0],
                "predicted_class": np.array(int(np.argmin(residuals[0]))),
            }
        return {
            "residuals": residuals,
            "proj_energy": proj_energy,
            "drive": drive,
            "predicted_class": np.argmin(residuals, axis=1),
        }

    def out_of_class_leakage_ratio(self, features: np.ndarray, labels: np.ndarray) -> float:
        """Ratio `mean_{k} (||P_k X_{~k}||_F^2 / N_{~k}) / (||P_k X_k||_F^2 / N_k)` (< 1 confirms nulling)."""
        x_in = np.asarray(features, dtype=float)
        norms = np.maximum(1e-12, np.linalg.norm(x_in, axis=1, keepdims=True))
        X_norm = x_in / norms
        y = np.asarray(labels, dtype=int)
        ratios: List[float] = []
        for k in range(self.n_classes):
            p_k = self.analysis_P[k]
            proj = X_norm @ p_k.T
            sq = np.sum(proj ** 2, axis=1)
            in_mean = float(np.mean(sq[y == k]))
            out_mean = float(np.mean(sq[y != k]))
            ratios.append(out_mean / max(1e-12, in_mean))
        return float(np.mean(ratios))
