"""Exact fixed-K finite mixture of Gaussian coherent-state components on an ObeliskSystem.

The state is  p(xi) = sum_k pi_k N(xi; mu_k, P_k)  over the engine's real quadratures
xi = sqrt(2) (Re alpha, Im alpha) on supp(G), with pi_k >= 0, sum pi_k = 1 and every P_k PSD on supp(G).
Every component shares the host's geometry and undergoes the same known linear operations. Each
component operation is the engine's own ObeliskSystem operation, run on a private workspace (a shallow
copy of the host: shared geometry, its own (m, P_cl) and its own telemetry); the host is never mutated.

Supported, and exact for this family (theory/dynamics/non-gaussian-coherent-mixtures-and-active-ports.md
sections 1, 2.1', 6; theory/dynamics/coherent-mixture-field-architecture.md):
  * classical nondestructive native-port readings (explicit observation variance, no vacuum term);
    a missing reading (None or non-finite) skips conditioning, as in ObeliskSystem;
  * passive homodyne native-port readings (1/2 output vacuum plus obs_var, then the tap T_e on the
    retained field), including zeta = 1 (no information, no change) and zeta = 0 (condition, then the
    rank-dropping retained map); y = None means the tap happened but its result is unavailable: the
    unconditional retained-field channel alpha -> T_e alpha is applied with no likelihood update;
  * coherent displacement writes; known linear propagation with loss and the declared additive
    Gaussian ProcessNoise (componentwise Gaussian, so still exact);
  * the deterministic cross-overlap transfers refine_cells / adapt, componentwise, with energy accounting.

Weights are updated only by observation likelihoods, scored before conditioning:
  log pi_k' = log pi_k + log N(y; mu_yk, S_k) - log p(y),  p(y) = sum_k pi_k N(y; mu_yk, S_k)
(log-sum-exp). Deterministic maps (loss, taps, transfers) never reweight: energy is reported
separately. Nothing is merged, pruned or resampled; K is fixed.

Also here: GaussianReferenceDecoder, the independent control for Theorem 2.1' (a single Gaussian filter
plus the recorded affine state map, decoded against the same initial hypotheses), and the small parity
helpers of Prop 2.3'.
"""
from __future__ import annotations

import copy
import math
from dataclasses import dataclass, field
from typing import Callable, Dict, List, Optional, Sequence, Tuple

import numpy as np
from scipy.linalg import cho_factor, cho_solve, solve_triangular

from engine.coherent_bridge.obelisk_system import (
    ConstructionTelemetry,
    ObeliskSystem,
    ProcessNoise,
    anomalous_covariance,
    complex_covariance,
    from_quadratures,
    real_rep,
    to_quadratures,
)

# Same threshold ObeliskSystem.classical_port_observe uses to reject a deterministic predictive law.
DETERMINISTIC_VAR = 1e-24
_LOG_2PI = math.log(2.0 * math.pi)

ENGINE_OPERATIONS_USED = (
    "ObeliskSystem.set_gaussian_state",
    "ObeliskSystem.predict_classical_port_reading",
    "ObeliskSystem.classical_port_observe",
    "ObeliskSystem.predict_port_reading",
    "ObeliskSystem.passive_port_observe",
    "ObeliskSystem.apply_unread_tap",
    "ObeliskSystem.coherent_write",
    "ObeliskSystem.evolve (van_loan_step, declared ProcessNoise)",
    "ObeliskSystem._transfer_to (field_transfer cross-overlap T)",
    "ObeliskSystem.native_port / cell_port",
)
ENGINE_OPERATIONS_NOT_USED = (
    "query_interior_field", "query_exterior_cells", "activation", "fire_cell", "observe",
    "apply_instrument", "reciprocal_update", "readout", "construction_audit", "memory_kernel",
)


def logsumexp(values: Sequence[float]) -> float:
    """Stable log(sum(exp(v))); -inf when every entry is -inf."""
    v = np.asarray(values, dtype=float)
    if v.size == 0 or not np.any(np.isfinite(v)):
        return -math.inf
    top = float(np.max(v[np.isfinite(v)]))
    return top + math.log(float(np.sum(np.exp(v[np.isfinite(v)] - top))))


def gaussian_logpdf(y: float, mean: float, var: float) -> float:
    try:
        return -0.5 * (_LOG_2PI + math.log(var) + (y - mean) ** 2 / var)
    except OverflowError as exc:
        raise ValueError(
            f"observation y={y!r} is too far from the predictive mean {mean!r} to score (overflow in the Gaussian log-density)"
        ) from exc


def _workspace(system: ObeliskSystem) -> ObeliskSystem:
    """Shallow copy: shared (read-only) geometry, private (m, P_cl) and fresh telemetry."""
    if type(system) is not ObeliskSystem:
        raise TypeError(
            "FiniteCoherentMixture needs a plain ObeliskSystem; subclasses carrying extra state "
            "(e.g. ConstitutiveMemorySystem's z) are out of scope for this layer"
        )
    ws = copy.copy(system)
    ws.telemetry = ConstructionTelemetry(
        wide_span_cells=system.telemetry.wide_span_cells,
        placement_source=system.telemetry.placement_source,
        a_realization=system.telemetry.a_realization,
    )
    return ws


def _tap_channel(ws: ObeliskSystem, port_vec: np.ndarray, zeta: float) -> None:
    """Unconditional retained-field channel of a passive tap: alpha -> T_e alpha (output traced out)."""
    ws.apply_unread_tap(port_vec, zeta)


def _psd_factor(P: np.ndarray, rel_tol: float = 1e-12) -> np.ndarray:
    """L with L L^T = P for symmetric PSD P (columns only on the numerical range)."""
    w, v = np.linalg.eigh(0.5 * (P + P.T))
    keep = w > rel_tol * max(1.0, float(np.max(np.abs(w))) if w.size else 1.0)
    return v[:, keep] * np.sqrt(w[keep])[None, :]


def _state_R(mean: np.ndarray, P: np.ndarray) -> np.ndarray:
    R = np.outer(mean, mean.conj()) + complex_covariance(P)
    return 0.5 * (R + R.conj().T)


@dataclass
class MixtureTelemetry:
    """Mixture-level operation counts (the workspace's ConstructionTelemetry counts component calls)."""

    classical_reads: int = 0
    classical_missing: int = 0
    passive_reads: int = 0
    passive_unread_taps: int = 0
    coherent_writes: int = 0
    evolutions: int = 0
    process_noise_steps: int = 0
    transfers: int = 0
    lossy_transfers: int = 0
    predictions: int = 0
    events: List[str] = field(default_factory=list)


@dataclass
class _Component:
    label: object
    log_weight: float
    mean: np.ndarray
    P_cl: np.ndarray

    def clone(self) -> "_Component":
        return _Component(self.label, float(self.log_weight), self.mean.copy(), self.P_cl.copy())


class FiniteCoherentMixture:
    """Exact fixed-K mixture sum_k pi_k N(mu_k, P_k) of Gaussian coherent-state components.

    ``means`` are complex mean amplitudes m_k (length n_cells, the ObeliskSystem convention of
    set_gaussian_state) and ``covariances`` the real 2n x 2n P_cl of xi = sqrt(2)(Re alpha, Im alpha).
    Each component must lie on supp(G) (it is rejected, not silently projected, if it does not) and
    each P_k must be PSD; singular P_k, including atoms P_k = 0, are allowed. Zero-weight components
    are allowed and *inert*: their weight stays exactly 0, they receive every unconditional map
    (evolution, writes, taps, transfers) but are never conditioned, and they do not enter the evidence.
    """

    def __init__(
        self,
        system: ObeliskSystem,
        weights: Sequence[float],
        means: Sequence[np.ndarray],
        covariances: Sequence[np.ndarray],
        labels: Optional[Sequence[object]] = None,
        support_tol: float = 1e-9,
    ) -> None:
        ws = _workspace(system)
        n = ws.dim  # state dimension (n_cells in the legacy configuration)
        w = np.asarray(weights, dtype=float)
        if w.ndim != 1 or w.size == 0:
            raise ValueError("weights must be a non-empty 1-D sequence")
        K = int(w.size)
        if len(means) != K or len(covariances) != K:
            raise ValueError("weights, means and covariances must have the same length K")
        if not np.all(np.isfinite(w)) or np.any(w < 0.0):
            raise ValueError("weights must be finite and nonnegative")
        if abs(float(np.sum(w)) - 1.0) > 1e-9:
            raise ValueError(f"weights must sum to 1 (got {float(np.sum(w))!r}); they are not silently renormalized")
        if not np.any(w > 0.0):
            raise ValueError("at least one component must have positive weight")
        if labels is None:
            labels = list(range(K))
        if len(labels) != K:
            raise ValueError("labels must have length K")
        with np.errstate(divide="ignore"):
            logw = np.log(w)
        logw = logw - logsumexp(logw)

        comps: List[_Component] = []
        pi_real = ws._Pi_real
        for k in range(K):
            m = np.asarray(means[k], dtype=complex)
            P = np.asarray(covariances[k], dtype=float)
            if m.shape != (n,) or not np.all(np.isfinite(m)):
                raise ValueError(f"component {k}: mean must be a finite complex vector of length {n}")
            if P.shape != (2 * n, 2 * n) or not np.all(np.isfinite(P)):
                raise ValueError(f"component {k}: P_cl must be a finite ({2 * n}, {2 * n}) matrix")
            scale_p = max(1.0, float(np.max(np.abs(P))))
            if float(np.max(np.abs(P - P.T))) > 1e-9 * scale_p:
                raise ValueError(f"component {k}: P_cl must be symmetric")
            P = 0.5 * (P + P.T)
            eig = np.linalg.eigvalsh(P)
            if float(eig.min()) < -1e-10 * max(1.0, float(np.max(np.abs(eig)))):
                raise ValueError(f"component {k}: P_cl must be positive semidefinite")
            m_proj = ws.Pi @ m
            P_proj = pi_real @ P @ pi_real
            if float(np.linalg.norm(m - m_proj)) > support_tol * max(1.0, float(np.linalg.norm(m))):
                raise ValueError(f"component {k}: mean has weight off supp(G) (declared support)")
            if float(np.max(np.abs(P - P_proj))) > support_tol * scale_p:
                raise ValueError(f"component {k}: P_cl has weight off supp(G) (declared support)")
            ws.set_gaussian_state(m_proj, P_proj)
            comps.append(_Component(labels[k], float(logw[k]), ws.mean.copy(), ws.P_cl.copy()))
        self._init_from(ws, comps, MixtureTelemetry(), 0.0)

    def _init_from(self, ws: ObeliskSystem, comps: List[_Component], tel: MixtureTelemetry, log_ev: float) -> None:
        self._ws = ws
        self._comps = comps
        self.telemetry = tel
        self.log_evidence = float(log_ev)

    @classmethod
    def from_quadratures(
        cls,
        system: ObeliskSystem,
        weights: Sequence[float],
        xis: Sequence[np.ndarray],
        covariances: Sequence[np.ndarray],
        labels: Optional[Sequence[object]] = None,
    ) -> "FiniteCoherentMixture":
        """Build from real quadrature means xi_k = sqrt(2)(Re m_k, Im m_k)."""
        return cls(system, weights, [from_quadratures(x) for x in xis], covariances, labels)

    # ------------------------------------------------------------------
    # Copies, accessors, aggregate state
    # ------------------------------------------------------------------

    def copy(self) -> "FiniteCoherentMixture":
        """Independent fork: no mutable component state, telemetry or workspace is shared."""
        new = object.__new__(FiniteCoherentMixture)
        ws = copy.copy(self._ws)
        ws.telemetry = copy.deepcopy(self._ws.telemetry)
        new._init_from(ws, [c.clone() for c in self._comps], copy.deepcopy(self.telemetry), self.log_evidence)
        return new

    @property
    def system(self) -> ObeliskSystem:
        """The private workspace (geometry and operations). Its (m, P_cl) is scratch, not the mixture."""
        return self._ws

    @property
    def K(self) -> int:
        return len(self._comps)

    @property
    def n_cells(self) -> int:
        return self._ws.n_cells

    @property
    def dim(self) -> int:
        return self._ws.dim

    @property
    def log_weights(self) -> np.ndarray:
        return np.array([c.log_weight for c in self._comps], dtype=float)

    @property
    def weights(self) -> np.ndarray:
        return np.exp(self.log_weights)

    @property
    def labels(self) -> List[object]:
        return [c.label for c in self._comps]

    def _active(self) -> np.ndarray:
        return np.isfinite(self.log_weights)

    def component_states(self) -> List[Dict[str, object]]:
        """Copies of each component's (label, weight, m, xi, P_cl, eta, min eig of V_phys)."""
        out = []
        for c in self._comps:
            R = _state_R(c.mean, c.P_cl)
            out.append({
                "label": c.label,
                "weight": math.exp(c.log_weight) if math.isfinite(c.log_weight) else 0.0,
                "log_weight": c.log_weight,
                "mean": c.mean.copy(),
                "xi": to_quadratures(c.mean),
                "P_cl": c.P_cl.copy(),
                "eta": float(np.trace(R).real),
                "V_phys_min_eig": 0.5 + float(np.linalg.eigvalsh(c.P_cl).min()),
            })
        return out

    def aggregate_moments(self) -> Dict[str, object]:
        """Mixture first and second moments (diagnostics and Gaussian compatibility).

        mu_bar = sum pi_k mu_k,  P_bar = sum pi_k [P_k + (mu_k - mu_bar)(mu_k - mu_bar)^T] in quadratures;
        m_bar = from_quadratures(mu_bar). R_bar = sum pi_k R_k must equal m_bar m_bar^H + C(P_bar):
        both are returned with their difference. This is the moment-matched projection, not the mixture.
        """
        w = self.weights
        xis = [to_quadratures(c.mean) for c in self._comps]
        mu_bar = sum(wk * x for wk, x in zip(w, xis))
        P_within = sum(wk * c.P_cl for wk, c in zip(w, self._comps))
        P_between = sum(wk * np.outer(x - mu_bar, x - mu_bar) for wk, x in zip(w, xis))
        P_bar = P_within + P_between
        P_bar = 0.5 * (P_bar + P_bar.T)
        m_bar = from_quadratures(mu_bar)
        R_weighted = sum(wk * _state_R(c.mean, c.P_cl) for wk, c in zip(w, self._comps))
        R_from_moments = _state_R(m_bar, P_bar)
        return {
            "xi": mu_bar,
            "mean": m_bar,
            "P_cl": P_bar,
            "P_within": P_within,
            "P_between": P_between,
            "R": R_weighted,
            "R_from_aggregate_moments": R_from_moments,
            "R_consistency_error": float(np.max(np.abs(R_weighted - R_from_moments))),
            "C": complex_covariance(P_bar),
            "Z": anomalous_covariance(P_bar),
            "eta": float(np.trace(R_weighted).real),
            "V_phys_min_eig": 0.5 + float(np.linalg.eigvalsh(P_bar).min()),
        }

    def component_eta(self) -> np.ndarray:
        return np.array([float(np.trace(_state_R(c.mean, c.P_cl)).real) for c in self._comps])

    def eta(self) -> float:
        """Aggregate field energy sum_k pi_k eta_k = Tr R_bar (distinct from the weights)."""
        return float(np.dot(self.weights, self.component_eta()))

    def min_vphys_eig(self) -> float:
        return min(0.5 + float(np.linalg.eigvalsh(c.P_cl).min()) for c in self._comps)

    def as_gaussian_system(self) -> ObeliskSystem:
        """A fresh workspace copy holding the moment-matched (m_bar, P_bar): for compatibility only."""
        agg = self.aggregate_moments()
        ws = _workspace(self._ws)
        ws.set_gaussian_state(agg["mean"], agg["P_cl"])
        return ws

    def native_port(self, j: int) -> np.ndarray:
        return self._ws.native_port(j)

    def cell_port(self, j: int) -> np.ndarray:
        return self._ws.cell_port(j)

    def capabilities(self) -> Dict[str, object]:
        """What this layer actually exercised, stated plainly (no audit-padding calls are made)."""
        t = self.telemetry
        return {
            "mixture_operations": {
                "classical_reads": t.classical_reads, "classical_missing": t.classical_missing,
                "passive_reads": t.passive_reads, "passive_unread_taps": t.passive_unread_taps,
                "coherent_writes": t.coherent_writes, "evolutions": t.evolutions,
                "process_noise_steps": t.process_noise_steps, "transfers": t.transfers,
                "lossy_transfers": t.lossy_transfers, "predictions": t.predictions,
            },
            "engine_operations_used": ENGINE_OPERATIONS_USED,
            "engine_operations_not_used": ENGINE_OPERATIONS_NOT_USED,
            "component_calls": {
                "propagations": self._ws.telemetry.propagations,
                "passive_port_reads": self._ws.telemetry.passive_port_reads,
                "classical_port_reads": self._ws.telemetry.classical_port_reads,
                "coherent_writes": self._ws.telemetry.coherent_writes,
                "adaptations": self._ws.telemetry.adaptations,
            },
            "max_vphys_violation": self._ws.telemetry.max_vphys_violation,
        }

    # ------------------------------------------------------------------
    # Workspace load / store
    # ------------------------------------------------------------------

    def _load(self, k: int) -> ObeliskSystem:
        c = self._comps[k]
        self._ws.set_gaussian_state(c.mean, c.P_cl)
        return self._ws

    def _store(self, k: int) -> None:
        self._comps[k].mean = self._ws.mean.copy()
        self._comps[k].P_cl = self._ws.P_cl.copy()

    def _each(self, fn: Callable[[ObeliskSystem], object], only_active: bool = False) -> List[object]:
        out = []
        active = self._active()
        for k in range(self.K):
            if only_active and not active[k]:
                out.append(None)
                continue
            out.append(fn(self._load(k)))
            self._store(k)
        return out

    def _predict(self, fn: Callable[[ObeliskSystem], Dict[str, float]]) -> Dict[str, object]:
        y_pred = np.zeros(self.K)
        var = np.zeros(self.K)
        for k in range(self.K):
            r = fn(self._load(k))
            y_pred[k], var[k] = r["y_pred"], r["predictive_var"]
        w = self.weights
        mean = float(np.dot(w, y_pred))
        total = float(np.dot(w, var + (y_pred - mean) ** 2))
        self.telemetry.predictions += 1
        return {"weights": w, "component_mean": y_pred, "component_var": var,
                "active": self._active(), "mean": mean, "var": total}

    @staticmethod
    def predictive_log_density(pred: Dict[str, object], y: float) -> float:
        """log p(y) = log sum_k pi_k N(y; mu_yk, S_k) for a prediction dict (positive-weight components)."""
        lw = np.log(np.asarray(pred["weights"], dtype=float), where=pred["active"],
                    out=np.full(len(pred["weights"]), -math.inf))
        terms = []
        for k in range(len(lw)):
            if not pred["active"][k]:
                continue
            s = float(pred["component_var"][k])
            if s <= DETERMINISTIC_VAR:
                raise ValueError(f"component {k} has a deterministic predictive law; no density exists")
            terms.append(lw[k] + gaussian_logpdf(float(y), float(pred["component_mean"][k]), s))
        return logsumexp(terms)

    # ------------------------------------------------------------------
    # Predictions (never mutate the mixture)
    # ------------------------------------------------------------------

    def predict_classical(self, port_vec: np.ndarray, obs_var: float, phase: float = 0.0,
                          scale: float = 1.0, offset: float = 0.0) -> Dict[str, object]:
        return self._predict(lambda ws: ws.predict_classical_port_reading(
            port_vec, obs_var, phase=phase, scale=scale, offset=offset))

    def predict_passive(self, port_vec: np.ndarray, zeta: float, obs_var: float = 0.0,
                        phase: float = 0.0) -> Dict[str, object]:
        return self._predict(lambda ws: ws.predict_port_reading(port_vec, zeta, obs_var=obs_var, phase=phase))

    # ------------------------------------------------------------------
    # Observations
    # ------------------------------------------------------------------

    def _reweight(self, pred: Dict[str, object], y: float) -> Tuple[np.ndarray, float]:
        active = pred["active"]
        bad = [k for k in range(self.K) if active[k] and pred["component_var"][k] <= DETERMINISTIC_VAR]
        if bad:
            raise ValueError(
                f"components {bad} have a deterministic predictive law (S_k = 0): the mixture update "
                "would need a mixed atom/density measure; rejected (no jitter is added)"
            )
        ll = np.full(self.K, -math.inf)
        for k in range(self.K):
            if active[k]:
                ll[k] = gaussian_logpdf(y, float(pred["component_mean"][k]), float(pred["component_var"][k]))
        joint = self.log_weights + ll
        log_py = logsumexp(joint)
        if not math.isfinite(log_py):
            raise FloatingPointError("observation has zero predictive density under every component")
        return joint - log_py, log_py

    def _commit_weights(self, new_logw: np.ndarray, log_py: float) -> None:
        for k, c in enumerate(self._comps):
            c.log_weight = float(new_logw[k])
        self.log_evidence += log_py

    def _check_component_ll(self, k: int, engine_ll: float, ours: float) -> None:
        if abs(engine_ll - ours) > 1e-8 * (1.0 + abs(ours)):
            raise FloatingPointError(f"component {k}: engine log-likelihood {engine_ll} != scored {ours}")

    def classical_observe(self, port_vec: np.ndarray, y_obs: Optional[float], obs_var: float,
                          phase: float = 0.0, scale: float = 1.0, offset: float = 0.0) -> Dict[str, object]:
        """Classical nondestructive native-port reading: score every component, then condition.

        Missing data (None or non-finite) skips conditioning and leaves weights and state unchanged.
        A positive-weight component with S_k = h P_k h^T + obs_var = 0 is rejected before anything
        changes, consistently with ObeliskSystem.classical_port_observe.
        """
        pred = self.predict_classical(port_vec, obs_var, phase=phase, scale=scale, offset=offset)
        eta_before = self.eta()
        if y_obs is None or not math.isfinite(float(y_obs)):
            self.telemetry.classical_missing += 1
            self.telemetry.events.append("classical_missing")
            return {"missing": True, "log_predictive": 0.0, "prediction": pred,
                    "weights_before": pred["weights"], "weights_after": self.weights,
                    "eta_before": eta_before, "eta_after": eta_before}
        y = float(y_obs)
        new_logw, log_py = self._reweight(pred, y)
        weights_before = self.weights
        lls = self._each(lambda ws: ws.classical_port_observe(
            port_vec, y, obs_var, phase=phase, scale=scale, offset=offset)["log_likelihood"], only_active=True)
        for k, ll in enumerate(lls):
            if ll is not None:
                self._check_component_ll(k, float(ll), float(new_logw[k] - self.log_weights[k] + log_py))
        self._commit_weights(new_logw, log_py)
        self.telemetry.classical_reads += 1
        self.telemetry.events.append("classical")
        return {"missing": False, "log_predictive": log_py, "prediction": pred,
                "weights_before": weights_before, "weights_after": self.weights,
                "eta_before": eta_before, "eta_after": self.eta()}

    def passive_observe(self, port_vec: np.ndarray, y_obs: Optional[float], zeta: float,
                        obs_var: float = 0.0, phase: float = 0.0) -> Dict[str, object]:
        """Passive homodyne tap on a port: score, condition each component, then its retained map T_e.

        ``y_obs=None`` means the tap physically happened but its result is unavailable: the
        unconditional retained-field channel alpha -> T_e alpha is applied to every component and no
        weight changes (the reading's marginal law integrates to 1 for every component). A non-finite
        float is invalid input, not a missing value, for this physical operation.
        """
        z = float(zeta)
        if not (math.isfinite(z) and 0.0 <= z <= 1.0):
            raise ValueError("zeta (retained power) must lie in [0, 1]")
        eta_before = self.eta()
        comp_eta_before = self.component_eta()
        if y_obs is None:
            if obs_var < 0.0 or not math.isfinite(float(obs_var)):
                raise ValueError("obs_var must be finite and nonnegative")
            self._each(lambda ws: _tap_channel(ws, port_vec, z))
            self.telemetry.passive_unread_taps += 1
            self.telemetry.events.append("passive_unread")
            eta_after = self.eta()
            return {"result_available": False, "log_predictive": 0.0, "weights_after": self.weights,
                    "eta_before": eta_before, "eta_after": eta_after,
                    "energy_extracted": eta_before - eta_after,
                    "component_eta_before": comp_eta_before, "component_eta_after": self.component_eta()}
        y = float(y_obs)
        if not math.isfinite(y):
            raise ValueError("passive_observe: y_obs must be finite, or None for a tap whose result is unavailable")
        pred = self.predict_passive(port_vec, z, obs_var=obs_var, phase=phase)
        new_logw, log_py = self._reweight(pred, y)
        weights_before = self.weights
        active = self._active()
        for k in range(self.K):
            ws = self._load(k)
            if active[k]:
                r = ws.passive_port_observe(port_vec, y, z, obs_var=obs_var, phase=phase)
                self._check_component_ll(k, float(r["log_likelihood"]), float(new_logw[k] - self.log_weights[k] + log_py))
            else:
                _tap_channel(ws, port_vec, z)  # inert: unconditional channel only
            self._store(k)
        self._commit_weights(new_logw, log_py)
        self.telemetry.passive_reads += 1
        self.telemetry.events.append("passive")
        return {"result_available": True, "log_predictive": log_py, "prediction": pred,
                "weights_before": weights_before, "weights_after": self.weights,
                "eta_before": eta_before, "eta_after": self.eta(),
                "component_eta_before": comp_eta_before, "component_eta_after": self.component_eta()}

    # ------------------------------------------------------------------
    # Unconditional linear operations (weights never change)
    # ------------------------------------------------------------------

    def coherent_write(self, f: np.ndarray) -> Dict[str, object]:
        """Displacement D(f) on every component; aggregate delta eta = 2 Re<m_bar, f> + |f|^2."""
        eta_before = self.eta()
        deltas = self._each(lambda ws: ws.coherent_write(f)["delta_eta"])
        self.telemetry.coherent_writes += 1
        self.telemetry.events.append("write")
        return {"eta_before": eta_before, "eta_after": self.eta(), "component_delta_eta": np.array(deltas),
                "weights": self.weights}

    def evolve(self, u: float, H: Optional[np.ndarray] = None, gamma: float = 0.0,
               process_noise: Optional[ProcessNoise] = None) -> Dict[str, object]:
        """Known linear propagation (and declared additive Gaussian ProcessNoise) on every component."""
        eta_before = self.eta()
        comp_before = self.component_eta()
        self._each(lambda ws: ws.evolve(u, H=H, gamma=gamma, process_noise=process_noise))
        self.telemetry.evolutions += 1
        if process_noise is not None:
            self.telemetry.process_noise_steps += 1
        self.telemetry.events.append("evolve" + ("+noise" if process_noise is not None else ""))
        return {"eta_before": eta_before, "eta_after": self.eta(), "energy_change": self.eta() - eta_before,
                "component_eta_before": comp_before, "component_eta_after": self.component_eta(),
                "weights": self.weights, "process_noise": process_noise is not None}

    # ------------------------------------------------------------------
    # Deterministic transfers (componentwise cross-overlap T)
    # ------------------------------------------------------------------

    def _transfer(self, cells, weights) -> Tuple["FiniteCoherentMixture", Dict[str, object]]:
        self._load(int(np.argmax(self._active())))
        target, transfer = self._ws._transfer_to(cells, weights)
        T = np.asarray(transfer["T"], dtype=complex)
        T_r = real_rep(T)
        erasure = self._ws.Pi - T.conj().T @ T
        isometry_defect = float(np.linalg.norm(erasure, 2))
        new_ws = _workspace(target)
        new_ws.telemetry = copy.deepcopy(target.telemetry)
        comps: List[_Component] = []
        retained, lost = [], []
        for c in self._comps:
            R = _state_R(c.mean, c.P_cl)
            retained.append(float(np.real(np.trace(T @ R @ T.conj().T))))
            lost.append(float(np.real(np.trace(erasure @ R))))
            new_ws.set_gaussian_state(T @ c.mean, T_r @ c.P_cl @ T_r.T)
            comps.append(_Component(c.label, c.log_weight, new_ws.mean.copy(), new_ws.P_cl.copy()))
        tel = copy.deepcopy(self.telemetry)
        tel.transfers += 1
        w = self.weights
        lost_agg = float(np.dot(w, lost))
        eta_before = self.eta()
        lossy = isometry_defect > 1e-9 or lost_agg > 1e-12 * max(1.0, eta_before)
        if lossy:
            tel.lossy_transfers += 1
        tel.events.append("transfer" + ("(lossy)" if lossy else ""))
        new = object.__new__(FiniteCoherentMixture)
        new._init_from(new_ws, comps, tel, self.log_evidence)
        return new, {
            "T": T,
            "isometry_defect": isometry_defect,
            "isometric_on_support": isometry_defect <= 1e-9,
            "contraction_defect_min": float(transfer["contraction_defect_min"]),
            "lossy": lossy,
            "eta_before": eta_before,
            "eta_after": new.eta(),
            "retained_trace": float(np.dot(w, retained)),
            "lost_trace": lost_agg,
            "component_retained_trace": np.array(retained),
            "component_lost_trace": np.array(lost),
            "weights_before": w,
            "weights_after": new.weights,
        }

    def refine_cells(self, new_cells, new_weights=None) -> Tuple["FiniteCoherentMixture", Dict[str, object]]:
        """Componentwise ObeliskSystem.refine_cells (same default weights); returns a new mixture."""
        if new_weights is None:
            new_weights = np.full(len(new_cells), float(np.sum(self._ws.cell_weights)) / len(new_cells))
        return self._transfer(new_cells, new_weights)

    def adapt(self, new_cells=None, new_cell_weights=None) -> Tuple["FiniteCoherentMixture", Dict[str, object]]:
        """Componentwise ObeliskSystem.adapt (same default weights); returns a new mixture."""
        if new_cells is None:
            cells = self._ws.cells
            weights = self._ws.cell_weights if new_cell_weights is None else new_cell_weights
        else:
            cells, weights = new_cells, new_cell_weights
        return self._transfer(cells, weights)


# ----------------------------------------------------------------------
# Gaussian-reference decoder: independent control for Theorem 2.1'
# ----------------------------------------------------------------------


class GaussianReferenceDecoder:
    """One Gaussian (Kalman) filter on the engine plus the recorded affine state map, decoded afterwards.

    Regime of Theorem 2.1' (non-gaussian-coherent-mixtures-and-active-ports.md): hypotheses differ only
    in their initial preparations, share the known linear dynamics and observation laws applied here,
    the cumulative retained-state map is invertible on the reference support, there is no latent
    process noise, and the reference prior is nondegenerate on that support (the default reference is
    the moment-matched Gaussian of the hypotheses, whose affine support contains every hypothesis).

    The decoder records, for every operation actually applied (including data-dependent choices),
    the affine map xi_t = d_t + B_t z of the reference coordinates z = U^T (xi_0 - mu_0). The final
    (mu_T, P_T) alone do not determine this map; it is required control metadata. ``decode`` pulls the
    final Gaussian back to initial coordinates, forms Lambda = P_init^-1 - P_0^-1 and
    eta = P_init^-1 mu_init - P_0^-1 mu_0 on the support, and integrates each hypothesis against the
    kernel L(x0) ~ exp(-x0^T Lambda x0 / 2 + eta^T x0). Outside the regime it reports inapplicable.
    """

    def __init__(
        self,
        system: ObeliskSystem,
        weights: Sequence[float],
        means: Sequence[np.ndarray],
        covariances: Sequence[np.ndarray],
        reference_mean: Optional[np.ndarray] = None,
        reference_P: Optional[np.ndarray] = None,
        rank_tol: float = 1e-10,
    ) -> None:
        # Validate the hypotheses exactly as the mixture does (same information, same checks).
        hyp = FiniteCoherentMixture(system, weights, means, covariances)
        self._hyp_logw = hyp.log_weights
        self._hyp_xi = [to_quadratures(c.mean) for c in hyp._comps]
        self._hyp_P = [c.P_cl.copy() for c in hyp._comps]
        self.rank_tol = float(rank_tol)
        if reference_mean is None and reference_P is None:
            agg = hyp.aggregate_moments()
            ref_m, ref_P = agg["mean"], agg["P_cl"]
        elif reference_mean is not None and reference_P is not None:
            ref_m, ref_P = np.asarray(reference_mean, dtype=complex), np.asarray(reference_P, dtype=float)
        else:
            raise ValueError("give both reference_mean and reference_P, or neither")
        self._ref = _workspace(system)
        self._ref.set_gaussian_state(ref_m, ref_P)
        self._probe = _workspace(system)
        self.mu0 = to_quadratures(self._ref.mean)
        self.P0 = self._ref.P_cl.copy()
        w, v = np.linalg.eigh(self.P0)
        keep = w > rank_tol * max(1.0, float(np.max(np.abs(w))))
        self.U = v[:, keep]
        self.d = self.mu0.copy()
        self.B = self.U.copy()
        self.log_evidence_ref = 0.0
        self.process_noise_steps = 0
        self.history: List[Tuple[str, Dict[str, object]]] = []

    def copy(self) -> "GaussianReferenceDecoder":
        new = copy.copy(self)
        new._ref = copy.copy(self._ref)
        new._ref.telemetry = copy.deepcopy(self._ref.telemetry)
        new._probe = copy.copy(self._probe)
        new.d, new.B = self.d.copy(), self.B.copy()
        new.history = list(self.history)
        return new

    # -- affine map bookkeeping through the engine's own mean maps (P = 0 probes) --
    def _push(self, fn: Callable[[ObeliskSystem], object], xi: np.ndarray) -> np.ndarray:
        dim = 2 * self._probe.dim  # the probe follows the current state space, not the initial one
        self._probe.set_gaussian_state(from_quadratures(xi), np.zeros((dim, dim)))
        fn(self._probe)
        return to_quadratures(self._probe.mean)

    def _advance(self, fn: Callable[[ObeliskSystem], object]) -> None:
        d_new = self._push(fn, self.d)
        B_new = np.column_stack([self._push(fn, self.d + self.B[:, j]) - d_new for j in range(self.B.shape[1])]) \
            if self.B.shape[1] else self.B.copy()
        self.d, self.B = d_new, B_new

    # -- operations, mirroring FiniteCoherentMixture --
    def classical_observe(self, port_vec, y_obs, obs_var, phase=0.0, scale=1.0, offset=0.0):
        r = self._ref.classical_port_observe(port_vec, y_obs, obs_var, phase=phase, scale=scale, offset=offset)
        self.log_evidence_ref += float(r["log_likelihood"])
        self.history.append(("classical", {"missing": bool(r["missing"]), "y": y_obs, "obs_var": obs_var,
                                           "phase": phase, "scale": scale, "offset": offset}))
        return r

    def passive_observe(self, port_vec, y_obs, zeta, obs_var=0.0, phase=0.0):
        z = float(zeta)
        if not (math.isfinite(z) and 0.0 <= z <= 1.0):
            raise ValueError("zeta (retained power) must lie in [0, 1]")
        ov = float(obs_var)
        if not (math.isfinite(ov) and ov >= 0.0):
            raise ValueError("obs_var must be finite and nonnegative")
        if y_obs is None:
            _tap_channel(self._ref, port_vec, z)
            r = {"log_likelihood": 0.0, "result_available": False}
        else:
            y = float(y_obs)
            if not math.isfinite(y):
                raise ValueError("passive_observe: y_obs must be finite, or None for a tap whose result is unavailable")
            r = self._ref.passive_port_observe(port_vec, y, z, obs_var=ov, phase=phase)
            self.log_evidence_ref += float(r["log_likelihood"])
        self._advance(lambda ws: _tap_channel(ws, port_vec, z))
        self.history.append(("passive", {"y": y_obs, "zeta": z, "obs_var": ov, "phase": phase}))
        return r

    def coherent_write(self, f):
        self._ref.coherent_write(f)
        self._advance(lambda ws: ws.coherent_write(f))
        self.history.append(("write", {"f": np.asarray(f, dtype=complex).copy()}))

    def evolve(self, u, H=None, gamma=0.0, process_noise=None):
        self._ref.evolve(u, H=H, gamma=gamma, process_noise=process_noise)
        self._advance(lambda ws: ws.evolve(u, H=H, gamma=gamma))  # the mean map ignores process noise
        if process_noise is not None:
            self.process_noise_steps += 1
        self.history.append(("evolve", {"u": u, "gamma": gamma, "process_noise": process_noise is not None}))

    def _transfer(self, cells, weights):
        new = self.copy()
        target, transfer = new._ref._transfer_to(cells, weights)
        T_r = real_rep(np.asarray(transfer["T"], dtype=complex))
        new._ref = _workspace(target)
        new._ref.set_gaussian_state(target.mean, target.P_cl)
        new._probe = _workspace(target)
        new.d, new.B = T_r @ self.d, T_r @ self.B
        new.history.append(("transfer", {"n_cells": target.n_cells}))
        return new

    def refine_cells(self, new_cells, new_weights=None):
        if new_weights is None:
            new_weights = np.full(len(new_cells), float(np.sum(self._ref.cell_weights)) / len(new_cells))
        return self._transfer(new_cells, new_weights)

    # -- decoding --
    @staticmethod
    def _log_kernel_integral(m: np.ndarray, Q: np.ndarray, Lam: np.ndarray, eta: np.ndarray) -> float:
        """log int N(z; m, Q) exp(-z^T Lam z / 2 + eta^T z) dz, valid for singular Q (atoms included)."""
        L = _psd_factor(Q)
        g = eta - Lam @ m
        base = -0.5 * float(m @ Lam @ m) + float(eta @ m)
        if L.shape[1] == 0:
            return base
        M = np.eye(L.shape[1]) + L.T @ Lam @ L
        cf = cho_factor(0.5 * (M + M.T), lower=True)
        logdet = 2.0 * float(np.sum(np.log(np.diag(cf[0]))))
        Lg = L.T @ g
        return base - 0.5 * logdet + 0.5 * float(Lg @ cho_solve(cf, Lg))

    def decode(self) -> Dict[str, object]:
        reasons: List[str] = []
        d_dim = self.U.shape[1]
        if self.process_noise_steps > 0:
            reasons.append(f"latent process noise in {self.process_noise_steps} propagation step(s)")
        if d_dim == 0:
            reasons.append("reference prior has empty support (all hypotheses identical atoms)")
        # hypotheses must lie in the reference's affine support mu0 + range(U)
        proj = self.U @ self.U.T
        for k, (x, P) in enumerate(zip(self._hyp_xi, self._hyp_P)):
            if not math.isfinite(self._hyp_logw[k]):
                continue
            off_m = float(np.linalg.norm((x - self.mu0) - proj @ (x - self.mu0)))
            off_P = float(np.max(np.abs(P - proj @ P @ proj))) if P.size else 0.0
            if off_m > 1e-8 * max(1.0, float(np.linalg.norm(x))) or off_P > 1e-8 * max(1.0, float(np.max(np.abs(P)))):
                reasons.append(f"hypothesis {k} is not supported by the reference prior (off-support {off_m:.2e}, {off_P:.2e})")
        sv = np.linalg.svd(self.B, compute_uv=False) if d_dim else np.zeros(0)
        rank_B = int(np.sum(sv > self.rank_tol * max(1.0, float(sv.max())))) if sv.size else 0
        if d_dim and rank_B < d_dim:
            reasons.append(
                f"cumulative retained-state map is not invertible on the reference support (rank {rank_B} < "
                f"{d_dim}; smallest singular value {float(sv.min()):.2e}; e.g. a zeta = 0 read or a "
                "rank-dropping transfer)"
            )
        base = {"applicable": False, "reasons": reasons, "history": list(self.history),
                "singular_values_B": sv, "log_evidence_reference": self.log_evidence_ref}
        if reasons:
            return base

        mu_T = to_quadratures(self._ref.mean)
        P_T = self._ref.P_cl
        Q_B, R_B = np.linalg.qr(self.B)
        r_mean = mu_T - self.d
        resid_mean = float(np.linalg.norm(r_mean - Q_B @ (Q_B.T @ r_mean)))
        resid_P = float(np.max(np.abs(P_T - Q_B @ (Q_B.T @ P_T @ Q_B) @ Q_B.T)))
        z_mean = solve_triangular(R_B, Q_B.T @ r_mean)
        X = solve_triangular(R_B, Q_B.T @ P_T @ Q_B)  # R^-1 (Q^T P_T Q)
        P_z = solve_triangular(R_B, X.T).T  # ... R^-T
        P_z = 0.5 * (P_z + P_z.T)
        P0_red = self.U.T @ self.P0 @ self.U
        P0_red = 0.5 * (P0_red + P0_red.T)
        try:
            cf_T = cho_factor(P_z, lower=True)
        except np.linalg.LinAlgError:
            base["reasons"] = reasons + ["pulled-back reference covariance is singular (a noiseless hard constraint)"]
            return base
        cf_0 = cho_factor(P0_red, lower=True)
        I_d = np.eye(d_dim)
        J_T = cho_solve(cf_T, I_d)
        J_0 = cho_solve(cf_0, I_d)
        Lam = 0.5 * ((J_T - J_0) + (J_T - J_0).T)
        eta_z = cho_solve(cf_T, z_mean)
        kernel_min_eig = float(np.linalg.eigvalsh(Lam).min())

        log_E = np.full(len(self._hyp_xi), -math.inf)
        for k, (x, P) in enumerate(zip(self._hyp_xi, self._hyp_P)):
            if not math.isfinite(self._hyp_logw[k]):
                continue
            m_k = self.U.T @ (x - self.mu0)
            Q_k = self.U.T @ P @ self.U
            log_E[k] = self._log_kernel_integral(m_k, Q_k, Lam, eta_z)
        log_E_ref = self._log_kernel_integral(np.zeros(d_dim), P0_red, Lam, eta_z)
        joint = self._hyp_logw + log_E
        lse = logsumexp(joint)
        Lam_x = self.U @ Lam @ self.U.T
        base.update({
            "applicable": True,
            "log_weights": joint - lse,
            "weights": np.exp(joint - lse),
            "log_kernel_integrals": log_E,
            "log_evidence_mixture_implied": self.log_evidence_ref - log_E_ref + lse,
            "Lambda": Lam_x,
            "eta": Lam_x @ self.mu0 + self.U @ eta_z,
            "Lambda_reduced": Lam,
            "eta_reduced": eta_z,
            "kernel_min_eig": kernel_min_eig,
            "mean_initial": self.mu0 + self.U @ z_mean,
            "P_initial": self.U @ P_z @ self.U.T,
            "pullback_residual_mean": resid_mean,
            "pullback_residual_P": resid_P,
        })
        return base


# ----------------------------------------------------------------------
# Native-port parity preparation (Prop 2.3') on the actual construction
# ----------------------------------------------------------------------


def parity_cube_components(system: ObeliskSystem, amplitude: float):
    """The 8 atoms alpha = a x, x in {+-1}^3, on a full-rank 3-cell system (weights 1/8, P = 0).

    Labels are (x tuple, chi = x1 x2 x3). The chi = +1 and chi = -1 halves have identical (m, P_cl).
    """
    if system.n_cells != 3 or system.rank != 3:
        raise ValueError("parity_cube_components needs a full-rank 3-cell ObeliskSystem")
    weights, means, covs, labels = [], [], [], []
    for idx in np.ndindex(2, 2, 2):
        x = 2.0 * np.array(idx, dtype=float) - 1.0
        weights.append(1.0 / 8.0)
        means.append(float(amplitude) * x.astype(complex))
        covs.append(np.zeros((6, 6)))
        labels.append((tuple(int(v) for v in x), int(np.prod(x))))
    return weights, means, covs, labels


def native_readout_matrix(system: ObeliskSystem, ports: Sequence[np.ndarray], zeta: float,
                          amplitude: float = 1.0, phases: Optional[Sequence[float]] = None) -> np.ndarray:
    """M[j, i]: noise-free reading of port j (after ports < j tapped) when alpha = amplitude e_i (Prop 2.3')."""
    ws = _workspace(system)
    phases = [0.0] * len(ports) if phases is None else list(phases)
    n = ws.n_cells
    M = np.zeros((len(ports), n))
    for i in range(n):
        ws.set_gaussian_state(float(amplitude) * (ws.J @ np.eye(n, dtype=complex)[i]),
                              np.zeros((2 * ws.dim, 2 * ws.dim)))
        for j, b in enumerate(ports):
            M[j, i] = ws.predict_port_reading(b, zeta, phase=phases[j])["y_pred"]
            _tap_channel(ws, b, zeta)
    return M


def permanent3(M: np.ndarray) -> float:
    M = np.asarray(M, dtype=float)
    return float(
        M[0, 0] * M[1, 1] * M[2, 2] + M[0, 0] * M[1, 2] * M[2, 1] + M[0, 1] * M[1, 0] * M[2, 2]
        + M[0, 1] * M[1, 2] * M[2, 0] + M[0, 2] * M[1, 0] * M[2, 1] + M[0, 2] * M[1, 1] * M[2, 0]
    )
