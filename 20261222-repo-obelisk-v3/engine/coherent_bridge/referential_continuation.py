"""Two-round adaptive continuation of the zone-rule comparator.

The four coherent records stay in a two-dimensional occupied span. Passive evolution
under H_A transports that span. A passive tap T_b moves the frame to orth(T_b Q),
which still has rank at most two. The measured coupling is Q† b, not renormalized,
and the vacuum floor stays 1/2. The second port is chosen from the first sample
and the declared family. Constitutive memory is not used.

Theory: theory/dynamics/referential-continuation.md
"""
from __future__ import annotations

import math
from dataclasses import dataclass
from typing import Dict, List, Optional, Sequence, Tuple

import numpy as np

from engine.coherent_bridge.apex_engine import ApexReference
from engine.coherent_bridge.finite_mixture import (
    FiniteCoherentMixture,
    gaussian_logpdf,
    logsumexp,
)
from engine.coherent_bridge.obelisk_system import (
    ObeliskSystem,
    from_quadratures,
    real_rep,
    to_quadratures,
)
from engine.coherent_bridge.referential_computation import (
    UmpireRuleSpec,
    default_umpire_cells,
)
from engine.coherent_bridge.smooth_profiles import SmoothCell

RECORDS: Tuple[Tuple[int, int], ...] = ((1, 1), (1, -1), (-1, 1), (-1, -1))
MENU_NAMES = (
    "agreement_signal",
    "agreement_quadrature",
    "violation_signal",
    "violation_quadrature",
)


def physical_homodyne(
    coupling: np.ndarray,
    mean: np.ndarray,
    p_cl: np.ndarray,
    zeta: float,
    phase: float,
    obs_var: float = 0.0,
) -> Tuple[float, float]:
    """Homodyne law for a coupling that is not forced onto the unit sphere.

    y_pred = sqrt(2 (1 - zeta)) Re(e^{-i phase} coupling† mean). The added 1/2 is
    the output vacuum. It does not scale with ||coupling||. Passing coupling / ||coupling||
    would inflate a partial overlap into a full-strength reading.
    """
    g = np.exp(1j * float(phase)) * np.asarray(coupling, dtype=complex)
    h = math.sqrt(1.0 - float(zeta)) * np.concatenate([g.real, g.imag])
    xi = to_quadratures(np.asarray(mean, dtype=complex))
    y_pred = float(h @ xi)
    var = float(h @ np.asarray(p_cl, dtype=float) @ h) + 0.5 + float(obs_var)
    return y_pred, var


def _entropy(weights: np.ndarray) -> float:
    w = np.asarray(weights, dtype=float)
    w = w[w > 0.0]
    return float(-np.sum(w * np.log(w)))


def _posterior(weights: np.ndarray, means: np.ndarray, variances: np.ndarray, y: float) -> np.ndarray:
    logw = np.log(np.asarray(weights, dtype=float))
    ll = np.array([
        gaussian_logpdf(float(y), float(means[k]), float(variances[k]))
        for k in range(len(weights))
    ])
    joint = logw + ll
    return np.exp(joint - logsumexp(joint))


def expected_posterior_entropy(
    weights: np.ndarray,
    means: np.ndarray,
    variances: np.ndarray,
    half_width: float = 8.0,
    points: int = 401,
) -> float:
    """∫ H(w | y) p(y) dy on a grid. Same variance across components is not required."""
    w = np.asarray(weights, dtype=float)
    m = np.asarray(means, dtype=float)
    v = np.asarray(variances, dtype=float)
    scale = float(np.sqrt(np.max(v)))
    lo = float(np.min(m) - half_width * scale)
    hi = float(np.max(m) + half_width * scale)
    ys = np.linspace(lo, hi, int(points))
    density = np.zeros_like(ys)
    entropy = np.zeros_like(ys)
    for i, y in enumerate(ys):
        post = _posterior(w, m, v, float(y))
        density[i] = float(np.dot(w, np.exp([
            gaussian_logpdf(float(y), float(m[k]), float(v[k])) for k in range(len(w))
        ])))
        entropy[i] = _entropy(post)
    mass = float(np.trapezoid(density, ys))
    if mass <= 0.0:
        return _entropy(w)
    return float(np.trapezoid(density * entropy, ys) / mass)


def measured_coupling(frame: np.ndarray, port: np.ndarray) -> np.ndarray:
    """Coupling Q† b. The norm is the overlap of the port with the frame, left as it is."""
    return np.asarray(frame, dtype=complex).conj().T @ np.asarray(port, dtype=complex)


def tap_image(frame: np.ndarray, port: np.ndarray, zeta: float) -> np.ndarray:
    """The two full-field templates after T_b = I + (√ζ − 1)|b⟩⟨b|. Shape (d, 2)."""
    b = np.asarray(port, dtype=complex)
    scale = math.sqrt(float(zeta)) - 1.0
    q = np.asarray(frame, dtype=complex)
    return q + scale * np.outer(b, np.conjugate(b) @ q)


def retained_factor(frame: np.ndarray, port: np.ndarray, zeta: float) -> Dict[str, object]:
    """Moving frame orth(T_b Q) and the coordinate map R with T_b Q = Q' R.

    T_b Q has two columns, so its rank is at most two. Projecting the image back
    onto the old Q drops the part of the tap that left that frame.
    """
    image = tap_image(frame, port, zeta)
    q_new, factor = np.linalg.qr(image, mode="reduced")
    singular = np.linalg.svd(image, compute_uv=False)
    rank = int(np.sum(singular > 1e-10 * max(1.0, float(singular[0]))))
    return {"Q": q_new, "R": factor, "image": image, "singular_values": singular, "rank": rank}


def choose_second_measurement(
    posterior: np.ndarray,
    candidates: Dict[str, Tuple[np.ndarray, np.ndarray]],
) -> str:
    """Pick the menu entry with the smallest expected posterior entropy.

    The arguments are the posterior after the first sample and each candidate's
    componentwise predictive law on the retained field. No record label and no
    future sample enter. Ties break by name.
    """
    scores = {
        name: expected_posterior_entropy(posterior, means, variances)
        for name, (means, variances) in candidates.items()
    }
    return min(scores, key=lambda name: (scores[name], name))


@dataclass
class TwoModeMixture:
    """K coherent components on at most two bosonic modes, with vacuum elsewhere."""

    mu: List[np.ndarray]
    weights: np.ndarray
    p_cl: List[np.ndarray]

    @classmethod
    def from_coordinates(cls, coordinates: Sequence[np.ndarray], weights: Sequence[float]) -> "TwoModeMixture":
        w = np.asarray(weights, dtype=float)
        zero = np.zeros((4, 4), dtype=float)
        return cls(
            mu=[np.asarray(c, dtype=complex).copy() for c in coordinates],
            weights=w.copy(),
            p_cl=[zero.copy() for _ in coordinates],
        )

    def copy(self) -> "TwoModeMixture":
        return TwoModeMixture(
            [m.copy() for m in self.mu],
            self.weights.copy(),
            [p.copy() for p in self.p_cl],
        )

    def predict(self, coupling: np.ndarray, phase: float, zeta: float, obs_var: float = 0.0) -> Dict[str, np.ndarray]:
        means = np.zeros(len(self.mu))
        variances = np.zeros(len(self.mu))
        for k, (mu, p_cl) in enumerate(zip(self.mu, self.p_cl)):
            means[k], variances[k] = physical_homodyne(coupling, mu, p_cl, zeta, phase, obs_var)
        return {"mean": means, "var": variances, "weights": self.weights.copy()}

    def log_density(self, prediction: Dict[str, np.ndarray], y: float) -> float:
        terms = [
            math.log(float(self.weights[k])) + gaussian_logpdf(
                float(y), float(prediction["mean"][k]), float(prediction["var"][k])
            )
            for k in range(len(self.mu)) if self.weights[k] > 0.0
        ]
        return logsumexp(terms)

    def observe(
        self,
        coupling: np.ndarray,
        y: float,
        phase: float,
        zeta: float,
        obs_var: float = 0.0,
    ) -> Dict[str, float]:
        """Condition each component, then tap inside the current frame.

        Exact when the port already lies in that frame. An off-span port needs
        condition_and_retain, whose factor is R from T_b Q = Q' R.
        """
        prediction = self.predict(coupling, phase, zeta, obs_var)
        log_py = self.log_density(prediction, y)
        post = _posterior(self.weights, prediction["mean"], prediction["var"], y)
        c = np.asarray(coupling, dtype=complex)
        g = np.exp(1j * float(phase)) * c
        h = math.sqrt(1.0 - float(zeta)) * np.concatenate([g.real, g.imag])
        noise = 0.5 + float(obs_var)
        scale = math.sqrt(float(zeta)) - 1.0
        tap = np.eye(2, dtype=complex) + scale * np.outer(c, np.conjugate(c))
        tap_r = real_rep(tap)
        for k in range(len(self.mu)):
            xi = to_quadratures(self.mu[k])
            p_cl = self.p_cl[k]
            y_pred = float(h @ xi)
            s = float(h @ p_cl @ h) + noise
            gain = (p_cl @ h) / s
            xi_post = xi + gain * (float(y) - y_pred)
            eye = np.eye(4) - np.outer(gain, h)
            p_post = eye @ p_cl @ eye.T + noise * np.outer(gain, gain)
            self.mu[k] = tap @ from_quadratures(xi_post)
            self.p_cl[k] = tap_r @ p_post @ tap_r.T
        self.weights = post
        return {"log_density": log_py}

    def condition_and_retain(
        self,
        coupling: np.ndarray,
        factor: np.ndarray,
        y: float,
        phase: float,
        zeta: float,
        obs_var: float = 0.0,
    ) -> Dict[str, float]:
        """Componentwise instrument, then the moving-frame coordinate change.

        For each component, with m = Q μ and the port's unit vector b,
        y ~ N(√(2(1−ζ)) Re(e^{-iφ} (Q† b)† μ), h P hᵀ + 1/2). The 1/2 is the
        output vacuum. The Kalman update stays in the old frame because the
        prior covariance does. The retained mean is T_b of that updated mean,
        stored as μ' = R μ_post where T_b Q = Q' R. The same R acts on the
        covariance by its real representation. Mixture weights are the normalized
        component likelihoods, so the identity is per component and holds for
        every weight vector.
        """
        prediction = self.predict(coupling, phase, zeta, obs_var)
        log_py = self.log_density(prediction, y)
        post = _posterior(self.weights, prediction["mean"], prediction["var"], y)
        c = np.asarray(coupling, dtype=complex)
        g = np.exp(1j * float(phase)) * c
        h = math.sqrt(1.0 - float(zeta)) * np.concatenate([g.real, g.imag])
        noise = 0.5 + float(obs_var)
        linear = np.asarray(factor, dtype=complex)
        linear_r = real_rep(linear)
        for k in range(len(self.mu)):
            xi = to_quadratures(self.mu[k])
            p_cl = self.p_cl[k]
            y_pred = float(h @ xi)
            s = float(h @ p_cl @ h) + noise
            gain = (p_cl @ h) / s
            xi_post = xi + gain * (float(y) - y_pred)
            eye = np.eye(4) - np.outer(gain, h)
            p_post = eye @ p_cl @ eye.T + noise * np.outer(gain, gain)
            self.mu[k] = linear @ from_quadratures(xi_post)
            self.p_cl[k] = linear_r @ p_post @ linear_r.T
        self.weights = post
        return {"log_density": log_py}


class AdaptivePairContinuation:
    """Full-field mixture and its two-mode realization for one declared reference."""

    def __init__(
        self,
        spec: UmpireRuleSpec,
        cells: Optional[Sequence[SmoothCell]] = None,
    ) -> None:
        if not isinstance(spec, UmpireRuleSpec):
            raise TypeError("spec must be a UmpireRuleSpec")
        self.spec = spec
        self.cells = default_umpire_cells() if cells is None else list(cells)
        self.system = ObeliskSystem(
            axiom=spec.axiom_label,
            cells=self.cells,
            roughness_scale="none",
            reference=spec.apex_reference,
        )
        self.be = self.system.native_port(spec.pitch_cell)
        self.bf = self.system.native_port(spec.call_cell)
        self.gamma = float(np.real(np.vdot(self.be, self.bf)))
        denom = 1.0 - self.gamma * self.gamma
        self.fe = (self.be - self.gamma * self.bf) / denom
        self.ff = (self.bf - self.gamma * self.be) / denom

    def record_mean(self, pitch_x: int, call_c: int) -> np.ndarray:
        a0 = float(self.spec.amplitude)
        return a0 * (float(pitch_x) * self.fe + float(call_c) * self.ff)

    def propagate(self, vector: np.ndarray, tau: float, gamma: float) -> np.ndarray:
        d = self.system.dim
        self.system.set_gaussian_state(np.asarray(vector, dtype=complex), np.zeros((2 * d, 2 * d)))
        self.system.evolve(float(tau), H=self.system.L, gamma=float(gamma))
        return self.system.mean.copy()

    def frame(self, tau: float, gamma: float) -> Dict[str, object]:
        """Orthonormal frame of the transported preparation span, and the menu couplings."""
        propagated = np.column_stack([
            self.propagate(self.fe, tau, gamma),
            self.propagate(self.ff, tau, gamma),
        ])
        q, r = np.linalg.qr(propagated, mode="reduced")
        # Keep the loss and the unitary inside the two-mode coordinates, not in Q.
        signal = self._pair_directions()
        ports = {}
        for name, direction in signal.items():
            transported = self.propagate(direction, tau, gamma)
            unit = transported / np.linalg.norm(transported)
            coupling = q.conj().T @ unit
            residual = float(np.linalg.norm(unit - q @ coupling))
            if residual > 1e-8:
                raise RuntimeError(f"{name} left the occupied span (residual {residual})")
            ports[name] = {"vector": unit, "coupling": coupling, "strength": float(np.linalg.norm(coupling))}
        return {"Q": q, "R": r, "ports": ports}

    def _pair_directions(self) -> Dict[str, np.ndarray]:
        sigma = float(self.spec.rule_sign)
        agree = self.be + sigma * self.bf
        viol = self.be - sigma * self.bf
        agree = agree / np.linalg.norm(agree)
        viol = viol / np.linalg.norm(viol)
        return {"agreement": agree, "violation": viol}

    def signal_phase(self, frame: Dict[str, object], weights: Sequence[float]) -> float:
        """Phase that puts the ++ agreement amplitude on the real homodyne axis.

        Compiled from the declared family and the frame, not from a hidden label at runtime.
        """
        reduced = self.reduced_mixture(frame, weights)
        coupling = frame["ports"]["agreement"]["coupling"]
        plus = reduced.mu[0]
        amplitude = np.vdot(coupling, plus)
        return float(np.angle(amplitude))

    def menu(self, frame: Dict[str, object], phase0: float) -> Dict[str, Dict[str, object]]:
        agree = frame["ports"]["agreement"]
        viol = frame["ports"]["violation"]
        table = {
            "agreement_signal": (agree, phase0),
            "agreement_quadrature": (agree, phase0 + 0.5 * math.pi),
            "violation_signal": (viol, phase0),
            "violation_quadrature": (viol, phase0 + 0.5 * math.pi),
        }
        return {
            name: {"vector": port["vector"], "coupling": port["coupling"], "phase": phase, "strength": port["strength"]}
            for name, (port, phase) in table.items()
        }

    def full_mixture(self, weights: Sequence[float], tau: float, gamma: float) -> FiniteCoherentMixture:
        d = self.system.dim
        zero = np.zeros((2 * d, 2 * d))
        means = [self.record_mean(x, c) for x, c in RECORDS]
        mix = FiniteCoherentMixture(
            self.system, weights, means, [zero for _ in RECORDS], labels=list(RECORDS),
        )
        if float(tau) > 0.0:
            mix.evolve(float(tau), H=self.system.L, gamma=float(gamma))
        return mix

    def reduced_mixture(self, frame: Dict[str, object], weights: Sequence[float]) -> TwoModeMixture:
        coordinates = []
        coeff = []
        for x, c in RECORDS:
            coeff.append([float(x) * self.spec.amplitude, float(c) * self.spec.amplitude])
        block = frame["R"] @ np.asarray(coeff, dtype=complex).T
        for k in range(len(RECORDS)):
            coordinates.append(block[:, k])
        return TwoModeMixture.from_coordinates(coordinates, weights)

    def component_means(self, mix: FiniteCoherentMixture) -> List[np.ndarray]:
        return [c.mean.copy() for c in mix._comps]


def preparation_family(
    alpha: float = -2.0,
    rule_sign: int = 1,
    window: int = 40,
) -> AdaptivePairContinuation:
    ref = ApexReference(
        apex_alpha=float(alpha),
        provenance="Declared zone-rule continuation (fixed reference, not fitted)",
        resolution=(3, 6),
        cutoff=(0.45, 0.9),
        window=window,
    )
    spec = UmpireRuleSpec(apex_reference=ref, rule_sign=int(rule_sign), pitch_cell=0, call_cell=4)
    return AdaptivePairContinuation(spec)


def continuation_cost(
    family: AdaptivePairContinuation,
    frame: Dict[str, object],
    weights: Sequence[float],
    rounds: int = 2,
) -> Dict[str, object]:
    """What is paid once, what is retained, and what this reduction does not claim."""
    means = [family.record_mean(x, c) for x, c in RECORDS]
    energy = float(sum(float(w) * np.real(np.vdot(m, m)) for w, m in zip(weights, means)))
    strengths = {name: port["strength"] for name, port in frame["ports"].items()}
    return {
        "full_field_complex_dimension": family.system.dim,
        "retained_bosonic_modes": 2,
        "finite_hilbert_dimension": None,
        "total_speedup_claimed": False,
        "components": len(RECORDS),
        "classical_weight_degrees_of_freedom": len(RECORDS) - 1,
        "preparation_energy": energy,
        "measurement_rounds": rounds,
        "constitutive_learning": "frozen",
        "menu_coupling_strength": strengths,
        "compiled_once_per_evolution": ("full_field_template_propagation", "initial_frame", "signal_phase"),
        "paid_when_the_frame_moves": ("full_field_template_update", "recompiled_couplings"),
        "paid_per_round": ("one_homodyne_sample", "componentwise_reweight", "retained_factor"),
        "controller_state": ("posterior_weights", "round_record", "current_frame"),
    }


def _agree_mask(rule_sign: int) -> np.ndarray:
    return np.array([1.0 if int(rule_sign) * x * c > 0 else 0.0 for x, c in RECORDS])


def _binary_entropy(probability: np.ndarray) -> np.ndarray:
    p = np.clip(probability, 1e-300, 1.0 - 1e-300)
    return -(p * np.log(p) + (1.0 - p) * np.log(1.0 - p))


def _observation_curve(
    weights: np.ndarray,
    means: np.ndarray,
    variances: np.ndarray,
    half_width: float,
    points: int,
) -> Tuple[np.ndarray, np.ndarray, np.ndarray]:
    """Grid, mixture density, and component posteriors for one homodyne."""
    scale = float(np.sqrt(np.max(variances)))
    ys = np.linspace(
        float(np.min(means) - half_width * scale),
        float(np.max(means) + half_width * scale),
        int(points),
    )
    log_norm = -0.5 * (
        math.log(2.0 * math.pi)
        + np.log(variances)[:, None]
        + (ys[None, :] - means[:, None]) ** 2 / variances[:, None]
    )
    log_joint = np.log(weights)[:, None] + log_norm
    top = np.max(log_joint, axis=0)
    shifted = np.exp(log_joint - top)
    density = np.exp(top) * np.sum(shifted, axis=0)
    posterior = shifted / np.sum(shifted, axis=0)
    return ys, density, posterior


def _next_record_and_agreement(
    posterior: np.ndarray,
    means: np.ndarray,
    variances: np.ndarray,
    agree: np.ndarray,
    half_width: float,
    points: int,
) -> Tuple[np.ndarray, np.ndarray]:
    """E[H_record | y] and E[H_agreement | y] for each column of the current posterior."""
    scale = float(np.sqrt(np.max(variances)))
    y_next = np.linspace(
        float(np.min(means) - half_width * scale),
        float(np.max(means) + half_width * scale),
        int(points),
    )
    log_norm = -0.5 * (
        math.log(2.0 * math.pi)
        + np.log(variances)[:, None]
        + (y_next[None, :] - means[:, None]) ** 2 / variances[:, None]
    )
    log_post = np.log(np.clip(posterior, 1e-300, None))
    log_joint = log_post[:, :, None] + log_norm[:, None, :]
    top = np.max(log_joint, axis=0)
    shifted = np.exp(log_joint - top)
    density = np.exp(top) * np.sum(shifted, axis=0)
    updated = shifted / np.sum(shifted, axis=0)
    record = -np.sum(np.where(updated > 0.0, updated * np.log(np.clip(updated, 1e-300, None)), 0.0), axis=0)
    agreement = _binary_entropy(np.tensordot(agree, updated, axes=(0, 0)))
    mass = np.trapezoid(density, y_next, axis=1)
    record_expect = np.trapezoid(density * record, y_next, axis=1) / mass
    agreement_expect = np.trapezoid(density * agreement, y_next, axis=1) / mass
    return record_expect, agreement_expect


def compare_fixed_and_adaptive(
    family: AdaptivePairContinuation,
    frame: Dict[str, object],
    menu: Dict[str, Dict[str, object]],
    weights: Sequence[float],
    zeta: float,
    points: int = 161,
    coarse_points: int = 81,
    half_width: float = 8.0,
) -> Dict[str, object]:
    """Best fixed two-read schedule against the best adaptive two-read policy.

    Both may choose the first menu entry. The adaptive second entry minimizes
    expected final record entropy given the first sample, the same objective as
    `choose_second_measurement`. The prior covariance is vacuum, so the tap
    `R` does not depend on the sample and the second-round means are known
    once the first port is chosen. Agreement-bit entropy is reported beside
    the record entropy and is not the objective.
    """
    w = np.asarray(weights, dtype=float)
    reduced = family.reduced_mixture(frame, w)
    vacuum = np.zeros((4, 4))
    agree = _agree_mask(family.spec.rule_sign)
    names = list(menu)
    signal_before = np.array([float(np.real(np.vdot(mu, mu))) for mu in reduced.mu])
    prepared = {
        name: _round_tables(frame["Q"], reduced.mu, menu, name, zeta, vacuum)
        for name in names
    }

    def evaluate(grid: int) -> Dict[str, object]:
        fixed_rows = []
        for first in names:
            table = prepared[first]
            ys, density, posterior = _observation_curve(
                w, table["means"], table["vars"], half_width, grid,
            )
            for second in names:
                record_given, agree_given = _next_record_and_agreement(
                    posterior, table["second"][second]["means"], table["second"][second]["vars"],
                    agree, half_width, grid,
                )
                fixed_rows.append({
                    "first": first,
                    "second": second,
                    "record_entropy": _average(ys, density, record_given),
                    "agreement_entropy": _average(ys, density, agree_given),
                    "extracted": _average(ys, density, posterior.T @ table["extracted_total"][second]),
                    "remaining": _average(ys, density, posterior.T @ table["remaining"][second]),
                })
        best_fixed = min(fixed_rows, key=lambda row: (row["record_entropy"], row["first"], row["second"]))
        adaptive_rows = []
        for first in names:
            table = prepared[first]
            ys, density, posterior = _observation_curve(
                w, table["means"], table["vars"], half_width, grid,
            )
            given = {
                second: _next_record_and_agreement(
                    posterior, table["second"][second]["means"], table["second"][second]["vars"],
                    agree, half_width, grid,
                )
                for second in names
            }
            record_stack = np.vstack([given[second][0] for second in names])
            best = np.min(record_stack, axis=0)
            alpha = {name: index for index, name in enumerate(sorted(names))}
            rank = np.where(
                np.isclose(record_stack, best),
                np.array([alpha[name] for name in names])[:, None],
                len(names),
            )
            choice = np.argmin(rank, axis=0)
            picked = np.array(names)[choice]
            record_given = record_stack[choice, np.arange(choice.size)]
            agree_stack = np.vstack([given[second][1] for second in names])
            agree_given = agree_stack[choice, np.arange(choice.size)]
            extracted_stack = np.vstack([posterior.T @ table["extracted_total"][second] for second in names])
            remaining_stack = np.vstack([posterior.T @ table["remaining"][second] for second in names])
            extracted = extracted_stack[choice, np.arange(choice.size)]
            remaining = remaining_stack[choice, np.arange(choice.size)]
            adaptive_rows.append({
                "first": first,
                "record_entropy": _average(ys, density, record_given),
                "agreement_entropy": _average(ys, density, agree_given),
                "extracted": _average(ys, density, extracted),
                "remaining": _average(ys, density, remaining),
                "second_mass": {second: float(np.trapezoid(density * (picked == second), ys) / np.trapezoid(density, ys)) for second in names},
            })
        best_adaptive = min(adaptive_rows, key=lambda row: (row["record_entropy"], row["first"]))
        return {"fixed": best_fixed, "adaptive": best_adaptive, "fixed_rows": fixed_rows, "adaptive_rows": adaptive_rows}

    fine = evaluate(points)
    coarse = evaluate(coarse_points)
    coarse_fixed = next(
        row for row in coarse["fixed_rows"]
        if row["first"] == fine["fixed"]["first"] and row["second"] == fine["fixed"]["second"]
    )
    coarse_adaptive = next(
        row for row in coarse["adaptive_rows"] if row["first"] == fine["adaptive"]["first"]
    )
    fixed_unc = abs(fine["fixed"]["record_entropy"] - coarse_fixed["record_entropy"])
    adaptive_unc = abs(fine["adaptive"]["record_entropy"] - coarse_adaptive["record_entropy"])
    benefit = fine["fixed"]["record_entropy"] - fine["adaptive"]["record_entropy"]
    uncertainty = fixed_unc + adaptive_unc
    return {
        "objective": "expected_final_record_entropy",
        "prior": w.copy(),
        "zeta": float(zeta),
        "grid_points": int(points),
        "coarse_points": int(coarse_points),
        "signal_energy_before_reads": float(np.dot(w, signal_before)),
        "best_fixed": {key: fine["fixed"][key] for key in ("first", "second", "record_entropy", "agreement_entropy", "extracted", "remaining")},
        "best_adaptive": {key: fine["adaptive"][key] for key in ("first", "record_entropy", "agreement_entropy", "extracted", "remaining", "second_mass")},
        "fixed_record_entropy_uncertainty": fixed_unc,
        "adaptive_record_entropy_uncertainty": adaptive_unc,
        "adaptive_benefit": benefit,
        "benefit_uncertainty": uncertainty,
        "adaptive_benefit_demonstrated": bool(benefit > uncertainty),
        "chain": _chain(fine["fixed"], fine["adaptive"]),
        "accounting": continuation_cost(family, frame, w),
    }


def _chain(fixed: Dict[str, object], adaptive: Dict[str, object]) -> Dict[str, float]:
    """Split the record entropy by the agreement bit.

    Agreement is a function of the record, so for every observation record D,
    H(record | D) = H(agreement | D) + H(record | agreement, D). The same
    split passes inside the expectation.
    """
    fixed_within = float(fixed["record_entropy"]) - float(fixed["agreement_entropy"])
    adaptive_within = float(adaptive["record_entropy"]) - float(adaptive["agreement_entropy"])
    agreement_gain = float(fixed["agreement_entropy"]) - float(adaptive["agreement_entropy"])
    within_increase = adaptive_within - fixed_within
    return {
        "fixed_within_class": fixed_within,
        "adaptive_within_class": adaptive_within,
        "agreement_gain": agreement_gain,
        "within_class_increase": within_increase,
        "net_record_gain": agreement_gain - within_increase,
    }


def _mixture_under_cap(rows: Sequence[Dict[str, object]], cap: float) -> Dict[str, object]:
    """Minimum expected record entropy over known mixtures of prepared rows.

    A row is a schedule or a fully specified adaptive policy. The mixture is
    drawn before the hidden record, and the observer is told which row was drawn.
    """
    from scipy.optimize import linprog

    entropy = np.array([float(row["record_entropy"]) for row in rows])
    extracted = np.array([float(row["extracted"]) for row in rows])
    result = linprog(
        entropy,
        A_ub=extracted.reshape(1, -1),
        b_ub=np.array([float(cap) + 1e-12]),
        A_eq=np.ones((1, len(rows))),
        b_eq=np.array([1.0]),
        bounds=(0.0, 1.0),
        method="highs",
    )
    if not result.success:
        raise RuntimeError(result.message)
    weight = np.asarray(result.x, dtype=float)
    support = [
        {"weight": float(weight[i]), **rows[i]}
        for i in range(len(rows)) if weight[i] > 1e-8
    ]
    def expect(key: str) -> float:
        return float(sum(weight[i] * float(rows[i][key]) for i in range(len(rows))))
    return {
        "record_entropy": expect("record_entropy"),
        "agreement_entropy": expect("agreement_entropy"),
        "extracted": expect("extracted"),
        "remaining": expect("remaining"),
        "support": support,
    }


def compare_at_extraction_cap(
    family: AdaptivePairContinuation,
    frame: Dict[str, object],
    menu: Dict[str, Dict[str, object]],
    weights: Sequence[float],
    zeta: float,
    points: int = 161,
    coarse_points: int = 81,
    half_width: float = 8.0,
) -> Dict[str, object]:
    """Reoptimize both policies at the fixed winner's expected extraction.

    The cap is that winner's unrounded extraction on the same grid. The fixed
    side may mix schedules drawn independently of the hidden record. The
    adaptive side may mix, on the same terms, policies whose second read
    minimizes record entropy plus a penalty on extraction. The observer is
    told which schedule or policy was drawn.
    """
    w = np.asarray(weights, dtype=float)
    reduced = family.reduced_mixture(frame, w)
    vacuum = np.zeros((4, 4))
    agree = _agree_mask(family.spec.rule_sign)
    names = list(menu)
    prepared = {
        name: _round_tables(frame["Q"], reduced.mu, menu, name, zeta, vacuum)
        for name in names
    }
    lambdas = np.concatenate([np.array([0.0]), np.logspace(-6, 3, 48)])

    def evaluate(grid: int) -> Dict[str, object]:
        fixed_rows = []
        curves = {}
        for first in names:
            table = prepared[first]
            ys, density, posterior = _observation_curve(
                w, table["means"], table["vars"], half_width, grid,
            )
            record_rows = []
            agree_rows = []
            extracted_rows = []
            remaining_rows = []
            for second in names:
                record_given, agree_given = _next_record_and_agreement(
                    posterior, table["second"][second]["means"], table["second"][second]["vars"],
                    agree, half_width, grid,
                )
                extracted = posterior.T @ table["extracted_total"][second]
                remaining = posterior.T @ table["remaining"][second]
                record_rows.append(record_given)
                agree_rows.append(agree_given)
                extracted_rows.append(extracted)
                remaining_rows.append(remaining)
                fixed_rows.append({
                    "first": first,
                    "second": second,
                    "record_entropy": _average(ys, density, record_given),
                    "agreement_entropy": _average(ys, density, agree_given),
                    "extracted": _average(ys, density, extracted),
                    "remaining": _average(ys, density, remaining),
                })
            curves[first] = {
                "ys": ys,
                "density": density,
                "record": np.vstack(record_rows),
                "agreement": np.vstack(agree_rows),
                "extracted": np.vstack(extracted_rows),
                "remaining": np.vstack(remaining_rows),
            }
        winner = min(fixed_rows, key=lambda row: (row["record_entropy"], row["first"], row["second"]))
        cap = float(winner["extracted"])
        fixed = _mixture_under_cap(fixed_rows, cap)
        adaptive_rows = []
        alpha = {name: index for index, name in enumerate(sorted(names))}
        for first, curve in curves.items():
            for penalty in lambdas:
                score = curve["record"] + float(penalty) * curve["extracted"]
                best = np.min(score, axis=0)
                rank = np.where(
                    np.isclose(score, best),
                    np.array([alpha[name] for name in names])[:, None],
                    len(names),
                )
                choice = np.argmin(rank, axis=0)
                picked = np.array(names)[choice]
                index = np.arange(choice.size)
                adaptive_rows.append({
                    "first": first,
                    "penalty": float(penalty),
                    "record_entropy": _average(curve["ys"], curve["density"], curve["record"][choice, index]),
                    "agreement_entropy": _average(curve["ys"], curve["density"], curve["agreement"][choice, index]),
                    "extracted": _average(curve["ys"], curve["density"], curve["extracted"][choice, index]),
                    "remaining": _average(curve["ys"], curve["density"], curve["remaining"][choice, index]),
                    "second_mass": {
                        second: float(
                            np.trapezoid(curve["density"] * (picked == second), curve["ys"])
                            / np.trapezoid(curve["density"], curve["ys"])
                        )
                        for second in names
                    },
                })
        adaptive = _mixture_under_cap(adaptive_rows, cap)
        return {"cap": cap, "fixed": fixed, "adaptive": adaptive, "winner": winner}

    fine = evaluate(points)
    coarse = evaluate(coarse_points)
    gap = fine["fixed"]["record_entropy"] - fine["adaptive"]["record_entropy"]
    coarse_gap = coarse["fixed"]["record_entropy"] - coarse["adaptive"]["record_entropy"]
    refinement = abs(gap - coarse_gap)
    return {
        "objective": "expected_final_record_entropy",
        "cap": fine["cap"],
        "cap_is_fixed_winner_extraction": True,
        "grid_points": int(points),
        "coarse_points": int(coarse_points),
        "fixed": fine["fixed"],
        "adaptive": fine["adaptive"],
        "record_entropy_gap": gap,
        "gap_refinement": refinement,
        "adaptive_benefit_resolved": bool(gap > refinement),
        "accounting": continuation_cost(family, frame, w),
    }


def _average(ys: np.ndarray, density: np.ndarray, value: np.ndarray) -> float:
    mass = float(np.trapezoid(density, ys))
    return float(np.trapezoid(density * value, ys) / mass)


def _round_tables(
    frame: np.ndarray,
    mus: Sequence[np.ndarray],
    menu: Dict[str, Dict[str, object]],
    first: str,
    zeta: float,
    vacuum: np.ndarray,
) -> Dict[str, object]:
    """Pre-tap law of `first`, and every second-read law in the moved frame."""
    opened = menu[first]
    coupling = measured_coupling(frame, opened["vector"])
    means, variances = _homodyne_family(mus, coupling, opened["phase"], zeta, vacuum)
    factor = retained_factor(frame, opened["vector"], zeta)
    retained = [factor["R"] @ mu for mu in mus]
    extracted_first = np.array([
        float(np.real(np.vdot(mu, mu) - np.vdot(mu_r, mu_r))) for mu, mu_r in zip(mus, retained)
    ])
    second: Dict[str, Dict[str, np.ndarray]] = {}
    extracted_total: Dict[str, np.ndarray] = {}
    remaining: Dict[str, np.ndarray] = {}
    for name, item in menu.items():
        follow = measured_coupling(factor["Q"], item["vector"])
        means2, vars2 = _homodyne_family(retained, follow, item["phase"], zeta, vacuum)
        follow_factor = retained_factor(factor["Q"], item["vector"], zeta)
        retained_again = [follow_factor["R"] @ mu for mu in retained]
        extracted_second = np.array([
            float(np.real(np.vdot(mu, mu) - np.vdot(mu2, mu2)))
            for mu, mu2 in zip(retained, retained_again)
        ])
        second[name] = {"means": means2, "vars": vars2}
        extracted_total[name] = extracted_first + extracted_second
        remaining[name] = np.array([
            float(np.real(np.vdot(mu, mu))) - float(extracted_first[k] + extracted_second[k])
            for k, mu in enumerate(mus)
        ])
    return {
        "means": means,
        "vars": variances,
        "second": second,
        "extracted_total": extracted_total,
        "remaining": remaining,
        "rank": factor["rank"],
    }


def _homodyne_family(
    mus: Sequence[np.ndarray],
    coupling: np.ndarray,
    phase: float,
    zeta: float,
    vacuum: np.ndarray,
) -> Tuple[np.ndarray, np.ndarray]:
    pairs = [physical_homodyne(coupling, mu, vacuum, zeta, phase) for mu in mus]
    return np.array([pair[0] for pair in pairs]), np.array([pair[1] for pair in pairs])
