"""Common-z finite coherent mixture: FiniteCoherentMixture + ConstitutiveMemorySystem.

Composes a K-component Gaussian coherent-state mixture with a single common, observation-driven
constitutive state z (Model B/C):

  * R_agg = sum_k w_k (m_k m_k^H + C_k) drives the constitutive law z' = -U'(z) + g'(z) Re(b_e^H (R_agg - R_ref) b_f),
    including the full between-component covariance P_between.
  * ConstitutiveMemorySystem.step_with_transition() computes the exact affine Gaussian transition
    (X_c, X_r, Q_d) under K(z_mid) + i H and declared ProcessNoise, and that *exact same* transition
    is applied to every component (m_k -> X_c m_k, P_k -> X_r P_k X_r^T + Q_d) with weights unchanged.
  * Observations (classical or passive) score and update each component and its weights through
    FiniteCoherentMixture, then synchronize the constitutive workspace to the updated aggregate moments.

Note: FiniteCoherentMixture's subclass guard (type(system) is ObeliskSystem) remains intact. This
composition is an observation-driven common-controller model (Model B/C), NOT a Model A sample-path
simulator; Model A retention certificates from noisy_memory.py do not transfer to it.
"""
from __future__ import annotations

import copy
from typing import Dict, Optional, Sequence, Tuple

import numpy as np

from engine.coherent_bridge.constitutive_memory import ConstitutiveMemorySystem
from engine.coherent_bridge.finite_mixture import FiniteCoherentMixture
from engine.coherent_bridge.obelisk_system import ObeliskSystem, ProcessNoise


class ConstitutiveCoherentMixture:
    """K-component coherent mixture coupled to one common constitutive state z."""

    def __init__(
        self,
        constitutive_system: ConstitutiveMemorySystem,
        weights: Sequence[float],
        means: Sequence[np.ndarray],
        covariances: Sequence[np.ndarray],
        labels: Optional[Sequence[object]] = None,
        support_tol: float = 1e-9,
    ) -> None:
        if not isinstance(constitutive_system, ConstitutiveMemorySystem):
            raise TypeError("constitutive_system must be a ConstitutiveMemorySystem")
        self.constitutive: ConstitutiveMemorySystem = copy.deepcopy(constitutive_system)
        # Plain ObeliskSystem workspace for FiniteCoherentMixture (preserves its subclass guard).
        plain = ObeliskSystem(
            axiom=self.constitutive.axiom,
            cells=self.constitutive.cells,
            orders=self.constitutive.orders,
            coalesced_policy=self.constitutive.coalesced_policy,
            placement_source=self.constitutive.placement_source,
            tol=self.constitutive.tol,
            activation_tol=self.constitutive.activation_tol,
            cell_weights=self.constitutive.cell_weights,
            roughness_scale=self.constitutive.roughness_scale,
            reference=self.constitutive.reference,  # same installed realization: identical state space
        )
        self.mixture: FiniteCoherentMixture = FiniteCoherentMixture(
            plain,
            weights=weights,
            means=means,
            covariances=covariances,
            labels=labels,
            support_tol=support_tol,
        )
        self._sync_constitutive_moments()

    def _sync_constitutive_moments(self) -> Dict[str, object]:
        agg = self.mixture.aggregate_moments()
        self.constitutive._set_moments(agg["mean"], agg["P_cl"])
        return agg

    @property
    def z(self) -> np.ndarray:
        return self.constitutive.z

    @property
    def weights(self) -> np.ndarray:
        return self.mixture.weights

    @property
    def K(self) -> int:
        return self.mixture.K

    def state_dict(self) -> Dict[str, object]:
        """Complete saved state: every component (weight, mean, covariance) and the common z (state_io)."""
        from engine.coherent_bridge import state_io
        return state_io.mixture_state(self)

    @classmethod
    def from_state_dict(cls, d: Dict[str, object]) -> "ConstitutiveCoherentMixture":
        from engine.coherent_bridge import state_io
        return state_io.load_mixture(d)

    def aggregate_moments(self) -> Dict[str, object]:
        return self.mixture.aggregate_moments()

    def step(
        self,
        dt: float,
        H: Optional[np.ndarray] = None,
        freeze: bool = False,
        process_noise: Optional[ProcessNoise] = None,
    ) -> Dict[str, object]:
        """Propagate z and all K mixture components through ConstitutiveMemorySystem's common transition."""
        self._sync_constitutive_moments()
        tr = self.constitutive.step_with_transition(dt, H=H, freeze=freeze, process_noise=process_noise)
        X_c, X_r, Q_d = tr["X_c"], tr["X_r"], tr["Q_d"]
        ws = self.mixture._ws
        for c in self.mixture._comps:
            ws.set_gaussian_state(X_c @ c.mean, X_r @ c.P_cl @ X_r.T + Q_d)
            c.mean = ws.mean.copy()
            c.P_cl = ws.P_cl.copy()
        self.mixture.telemetry.evolutions += 1
        if process_noise is not None:
            self.mixture.telemetry.process_noise_steps += 1
        self.mixture.telemetry.events.append("constitutive_evolve")

        agg = self.mixture.aggregate_moments()
        mean_sync_err = float(np.linalg.norm(agg["mean"] - self.constitutive.mean))
        cov_sync_err = float(np.linalg.norm(agg["P_cl"] - self.constitutive.P_cl))
        return {
            "z": self.constitutive.z.copy(),
            "mean_sync_error": mean_sync_err,
            "cov_sync_error": cov_sync_err,
            "eta": float(agg["eta"]),
            "R_consistency_error": float(agg["R_consistency_error"]),
        }

    def coherent_write(self, f: np.ndarray) -> Dict[str, object]:
        res_m = self.mixture.coherent_write(f)
        res_c = self.constitutive.drive(f)
        self._sync_constitutive_moments()
        return {"mixture": res_m, "constitutive": res_c, "z": self.constitutive.z.copy()}

    def classical_observe(
        self,
        port_vec: np.ndarray,
        y_obs: Optional[float],
        obs_var: float,
        phase: float = 0.0,
        scale: float = 1.0,
        offset: float = 0.0,
    ) -> Dict[str, object]:
        res = self.mixture.classical_observe(
            port_vec, y_obs=y_obs, obs_var=obs_var, phase=phase, scale=scale, offset=offset
        )
        self._sync_constitutive_moments()
        return res

    def passive_observe(
        self,
        port_vec: np.ndarray,
        y_obs: Optional[float],
        zeta: float,
        obs_var: float = 0.0,
        phase: float = 0.0,
    ) -> Dict[str, object]:
        res = self.mixture.passive_observe(
            port_vec, y_obs=y_obs, zeta=zeta, obs_var=obs_var, phase=phase
        )
        self._sync_constitutive_moments()
        return res

    def refine_cells(
        self,
        new_cells,
        new_weights: Optional[Sequence[float]] = None,
        **spawn_kwargs,
    ) -> Tuple["ConstitutiveCoherentMixture", Dict[str, object]]:
        if new_weights is None:
            new_weights = np.full(
                len(new_cells), float(np.sum(self.constitutive.cell_weights)) / len(new_cells)
            )
        new_const, tr_c = self.constitutive.refine_cells(new_cells, new_weights=new_weights, **spawn_kwargs)
        new_mix, tr_m = self.mixture.refine_cells(new_cells, new_weights=new_weights)
        out = object.__new__(ConstitutiveCoherentMixture)
        out.constitutive = new_const
        out.mixture = new_mix
        out._sync_constitutive_moments()
        return out, {"constitutive_transfer": tr_c, "mixture_transfer": tr_m}

    def construction_audit(self, require_learned_placement: bool = False,
                           require_apex: bool = False) -> Dict[str, object]:
        """Audit the composed mixture + constitutive run, merging mixture observation counts."""
        # Only readings bypass the constitutive telemetry. Each write already calls drive().
        tel_c = self.constitutive.telemetry
        tel_m = self.mixture.telemetry
        saved = (tel_c.classical_port_reads, tel_c.passive_port_reads)
        try:
            tel_c.classical_port_reads += tel_m.classical_reads
            tel_c.passive_port_reads += tel_m.passive_reads
            audit = self.constitutive.construction_audit(require_learned_placement=require_learned_placement,
                                                         require_apex=require_apex)
        finally:
            tel_c.classical_port_reads, tel_c.passive_port_reads = saved
        audit["mixture_components"] = int(self.K)
        audit["mixture_classical_reads"] = int(tel_m.classical_reads)
        audit["mixture_passive_reads"] = int(tel_m.passive_reads)
        audit["mixture_coherent_writes"] = int(tel_m.coherent_writes)
        return audit
