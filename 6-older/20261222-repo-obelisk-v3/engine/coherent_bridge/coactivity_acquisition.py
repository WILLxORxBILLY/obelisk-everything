"""Estimate one declared coupling from port readings of a frozen stationary field.

The estimator in ``estimate_from_readings`` sees the readings, the measurement settings,
and a calibration. The calibration may evaluate the known family ``K_g = k0 I - g T`` at a
candidate coupling. It does not receive the coupling that prepared the state, that state's
covariance, or the predictive variance at that coupling.

A preparation draws one centered Gaussian reading from a fresh copy of the stationary law
and is then discarded. ``passive_port_observe`` is not applied: a second tap on the same
copy would not be another draw from that law. Preparation energy is ``Tr(C)`` of the
prepared copy. Extracted energy is the expected intensity carried by the homodyne tap;
a classical reading extracts none. Settling time is zero because the copy is the exact
stationary law, not a transient. The damping time ``1/kappa`` is recorded as the scale
that was not waited.
"""
from __future__ import annotations

import math
from dataclasses import dataclass
from typing import Callable, Dict, List, Optional, Sequence, Tuple

import numpy as np
from scipy.linalg import eigh
from scipy.optimize import brentq, minimize_scalar
from scipy.special import gammaln

from engine.coherent_bridge.obelisk_system import ProcessNoise, complex_covariance

# A nominal 95% interval. The half-width is ``Z_95 * se``.
Z_95 = 1.96
# On this fixture a 95% set narrower than this width admits a homodyne that stays
# strictly monotone on the set and beats the two-port at every grid center. Wider
# sets, including the whole bracket, do not.
ROBUST_SET_WIDTH = 0.72


def _unit(v: np.ndarray) -> np.ndarray:
    n = float(np.linalg.norm(v))
    if n <= 0.0:
        raise ValueError("a port direction must be nonzero")
    return np.asarray(v, dtype=complex) / n


@dataclass(frozen=True)
class Setting:
    """One series: a port direction, a quadrature phase, and its coefficient in q = c + sum a_j M_j.

    ``M_j`` is the mean of ``y^2`` on that series. The direction is part of the declared
    measurement, not a hidden state.
    """

    name: str
    phase: float
    coefficient: float
    direction: np.ndarray
    kind: str
    zeta: float
    obs_var: float
    scale: float


@dataclass(frozen=True)
class Design:
    """A linear second-moment design for the stationary coactivity."""

    label: str
    settings: Tuple[Setting, ...]
    constant: float
    nu: float

    def __post_init__(self) -> None:
        if any(s.kind not in ("homodyne", "classical") for s in self.settings):
            raise ValueError("kind must be homodyne or classical")


def noise_floor(kind: str, obs_var: float) -> float:
    """Known quadrature floor added to one reading's variance."""
    if kind == "homodyne":
        return 0.5 + float(obs_var)
    if kind == "classical":
        return float(obs_var)
    raise ValueError("kind must be homodyne or classical")


def _pair_directions(b_e: np.ndarray, b_f: np.ndarray) -> Dict[str, object]:
    be, bf = _unit(b_e), _unit(b_f)
    plus, minus = be + bf, be - bf
    n_plus, n_minus = float(np.linalg.norm(plus)), float(np.linalg.norm(minus))
    if n_plus < 1e-8 or n_minus < 1e-8:
        raise ValueError(
            "sum-and-difference ports are degenerate: "
            f"||b_e+b_f||={n_plus:.3e}, ||b_e-b_f||={n_minus:.3e}"
        )
    return {"be": be, "bf": bf, "u_plus": plus / n_plus, "u_minus": minus / n_minus,
            "n_plus": n_plus, "n_minus": n_minus}


def _phases() -> Tuple[float, float]:
    return (0.0, 0.5 * math.pi)


def two_port_design(b_e: np.ndarray, b_f: np.ndarray, *, kind: str = "homodyne",
                    zeta: float = 0.0, obs_var: float = 0.0, scale: float = math.sqrt(2.0)) -> Design:
    """q = (||b_e+b_f||^2 I(u_+) - ||b_e-b_f||^2 I(u_-)) / 4.

    ``I(u)`` is the average of the two quadrature state-variances, divided by ``1-zeta``
    for a homodyne tap. Both phases are kept, so a nonzero anomalous covariance may split
    them without changing the identity.
    """
    d = _pair_directions(b_e, b_f)
    if kind == "homodyne":
        if not (0.0 <= float(zeta) < 1.0):
            raise ValueError("homodyne zeta must lie in [0, 1)")
        gain = 1.0 - float(zeta)
    else:
        gain = 1.0
        zeta = 0.0
    nu = noise_floor(kind, obs_var)
    n2p, n2m = d["n_plus"] ** 2, d["n_minus"] ** 2
    # I = ((M0 - nu) + (M90 - nu)) / (2 gain), q = (n2p I+ - n2m I-) / 4.
    a_plus = n2p / (8.0 * gain)
    a_minus = -n2m / (8.0 * gain)
    constant = -nu * (n2p - n2m) / (4.0 * gain)
    settings = []
    for name, direction, coeff in (("sum", d["u_plus"], a_plus), ("diff", d["u_minus"], a_minus)):
        for phase in _phases():
            settings.append(Setting(name, phase, coeff, np.array(direction), kind, float(zeta),
                                    float(obs_var), float(scale)))
    return Design("two-port", tuple(settings), constant, nu)


def three_port_reading_design(b_e: np.ndarray, b_f: np.ndarray, *, kind: str = "homodyne",
                      zeta: float = 0.0, obs_var: float = 0.0, scale: float = math.sqrt(2.0)) -> Design:
    """The earlier comparison design: q = (||b_e+b_f||^2 I(u_+) - I_e - I_f) / 2."""
    d = _pair_directions(b_e, b_f)
    if kind == "homodyne":
        if not (0.0 <= float(zeta) < 1.0):
            raise ValueError("homodyne zeta must lie in [0, 1)")
        gain = 1.0 - float(zeta)
    else:
        gain = 1.0
        zeta = 0.0
    nu = noise_floor(kind, obs_var)
    n2p = d["n_plus"] ** 2
    a_plus = n2p / (4.0 * gain)
    a_end = -1.0 / (4.0 * gain)
    constant = -nu * (n2p / 2.0 - 1.0) / gain
    settings = []
    for name, direction, coeff in (("sum", d["u_plus"], a_plus), ("e", d["be"], a_end), ("f", d["bf"], a_end)):
        for phase in _phases():
            settings.append(Setting(name, phase, coeff, np.array(direction), kind, float(zeta),
                                    float(obs_var), float(scale)))
    return Design("three-port", tuple(settings), constant, nu)


def allocate(weights: Sequence[float], n_total: int) -> np.ndarray:
    """Largest-remainder allocation. ``n_j`` proportional to ``weights`` and sums to ``n_total``.

    Every strictly positive weight receives at least one shot when ``n_total`` allows it.
    """
    w = np.asarray(weights, dtype=float)
    if n_total < 0 or int(n_total) != n_total:
        raise ValueError("n_total must be a nonnegative integer")
    if np.any(w < 0.0) or not np.all(np.isfinite(w)) or float(w.sum()) <= 0.0:
        raise ValueError("allocation weights must be finite, nonnegative, and not all zero")
    n_total = int(n_total)
    if n_total < int(np.sum(w > 0.0)):
        raise ValueError("not enough shots to give every used series one reading")
    raw = n_total * w / float(w.sum())
    n = np.floor(raw).astype(int)
    n = np.where(w > 0.0, np.maximum(n, 1), 0)
    # The floor-at-one step can overshoot. Rebuild from the residual budget if it does.
    if int(n.sum()) > n_total:
        n = np.zeros(len(w), dtype=int)
        n[w > 0.0] = 1
    left = n_total - int(n.sum())
    frac = raw - np.floor(raw)
    order = np.argsort(-frac)
    for i in range(left):
        n[order[i % len(n)]] += 1
    if int(n.sum()) != n_total:
        raise RuntimeError("allocation did not exhaust the budget")
    return n


def optimal_n_var(coefficients: Sequence[float], variances: Sequence[float]) -> float:
    """``N Var(q) = 2 (sum |a_j| V_j)^2`` at the allocation ``n_j ∝ |a_j| V_j``.

    This is the Cauchy bound for ``Var(q) = 2 sum a_j^2 V_j^2 / n_j`` with ``sum n_j = N``,
    for independent known-zero Gaussian readings whose second moment estimates ``V_j``.
    """
    acc = 0.0
    for a, v in zip(coefficients, variances):
        if v < 0.0:
            raise ValueError("a reading variance cannot be negative")
        acc += abs(float(a)) * float(v)
    return 2.0 * acc * acc


def ideal_two_port_n_var(intensity_e: float, intensity_f: float, nu: float) -> float:
    """``N Var(q) = 2 ((I_e + I_f)/2 + nu)^2`` for unit ports and both quadrature phases.

    The cross term and a phase split cancel once both phases of the sum and of the
    difference are kept and ``||b_e|| = ||b_f|| = 1``. It is not a one-phase formula.
    """
    return 2.0 * ((float(intensity_e) + float(intensity_f)) / 2.0 + float(nu)) ** 2


@dataclass
class Reading:
    series: int
    y: float


@dataclass
class CostLedger:
    n_preparations: int = 0
    n_readings: int = 0
    preparation_energy: float = 0.0
    extracted_energy: float = 0.0
    settling_time: float = 0.0
    damping_time: float = 0.0
    pilot_readings: int = 0
    main_readings: int = 0

    def add_preparation(self, *, energy: float, extracted: float, pilot: bool) -> None:
        self.n_preparations += 1
        self.n_readings += 1
        self.preparation_energy += float(energy)
        self.extracted_energy += float(extracted)
        if pilot:
            self.pilot_readings += 1
        else:
            self.main_readings += 1


@dataclass
class Estimate:
    q_hat: float
    g_hat: float
    se_q: float
    se_g_delta: float
    q_interval: Tuple[float, float]
    g_interval: Tuple[float, float]
    allocation: np.ndarray
    pilot_variances: np.ndarray
    method: str
    se_note: str = "delta-method standard error from the plug-in second-moment variance; an approximation"


def second_moments(readings: Sequence[Reading], n_series: int) -> Tuple[np.ndarray, np.ndarray]:
    """Mean of ``y^2`` and the count, per series. Known-zero readings: no mean is subtracted."""
    total = np.zeros(n_series)
    count = np.zeros(n_series, dtype=int)
    for r in readings:
        total[r.series] += float(r.y) * float(r.y)
        count[r.series] += 1
    if np.any(count == 0):
        raise ValueError("every series in the design needs at least one reading")
    return total / count, count


def estimate_from_readings(readings: Sequence[Reading], design: Design, *,
                           q_of: Callable[[float], float], bracket: Tuple[float, float],
                           allocation: np.ndarray, pilot_variances: np.ndarray,
                           z_quantile: float = 1.96, method: str = "two-phase second moment"
                           ) -> Estimate:
    """Invert the coactivity identity on recorded second moments, then the monotone model ``q(g)``.

    The Gaussian interval on ``q`` uses the plug-in variance ``2 a_j^2 M_j^2 / n_j``. Propagating
    its endpoints through ``q(g)`` uses monotonicity. ``se_g_delta`` divides that standard error
    by ``q'(g_hat)`` and is labeled as a delta-method approximation.
    """
    moments, counts = second_moments(readings, len(design.settings))
    coeffs = np.array([s.coefficient for s in design.settings])
    q_hat = float(design.constant + coeffs @ moments)
    var_q = float(np.sum(2.0 * coeffs ** 2 * moments ** 2 / counts))
    se_q = math.sqrt(max(var_q, 0.0))
    q_lo, q_hi = q_hat - z_quantile * se_q, q_hat + z_quantile * se_q

    def root(target: float) -> float:
        lo, hi = bracket
        flo, fhi = q_of(lo) - target, q_of(hi) - target
        if flo * fhi > 0.0:
            raise ValueError(f"q target {target} is outside the model on {bracket}")
        return float(brentq(lambda g: q_of(float(g)) - target, lo, hi))

    def root_or_edge(target: float) -> float:
        lo, hi = bracket
        if target <= q_of(lo):
            return float(lo)
        if target >= q_of(hi):
            return float(hi)
        return root(target)

    g_hat = root_or_edge(q_hat)
    # Endpoints can fall outside the bracket when the plug-in interval is wide. Clamp the
    # reported g interval to the bracket and keep the failure visible via the q interval.

    g_lo, g_hi = root_or_edge(q_lo), root_or_edge(q_hi)
    if g_lo > g_hi:
        g_lo, g_hi = g_hi, g_lo
    step = 1e-4
    left, right = bracket
    g_m = min(max(g_hat, left + step), right - step)
    slope = (q_of(g_m + step) - q_of(g_m - step)) / (2.0 * step)
    se_g = se_q / abs(slope) if abs(slope) > 0.0 else math.inf
    return Estimate(q_hat, g_hat, se_q, se_g, (q_lo, q_hi), (g_lo, g_hi),
                    np.asarray(allocation), np.asarray(pilot_variances), method)


@dataclass
class KnownModel:
    """The declared family. Evaluating it at a candidate ``g`` is calibration, not a look at the hidden state."""

    k0: float
    template: np.ndarray
    pi: np.ndarray
    hamiltonian: np.ndarray
    process_noise: ProcessNoise
    ports: Tuple[np.ndarray, np.ndarray]
    stationary_P: Callable[[float], np.ndarray]
    q_of: Callable[[float], float]
    kappa_of: Callable[[float], float]
    bracket: Tuple[float, float]

    def variance(self, g: float, setting: Setting) -> float:
        """Observation variance of ``setting`` at a candidate coupling, from the Lyapunov solution."""
        P = self.stationary_P(float(g))
        h = homodyne_row(setting.direction, setting.phase, setting.kind, setting.zeta, setting.scale)
        return float(h @ P @ h) + noise_floor(setting.kind, setting.obs_var)


def homodyne_row(direction: np.ndarray, phase: float, kind: str, zeta: float, scale: float) -> np.ndarray:
    """The real row ``h`` with ``y``'s state part equal to ``h @ xi``, ``xi = sqrt(2)(Re alpha, Im alpha)``.

    Any unit ``h`` is a phase-0 homodyne of ``b = h_re + i h_im`` at ``zeta = 0``. The port
    interface therefore permits every direction of this quadratic form on the active modes.
    """
    b = _unit(direction)
    g = np.exp(1j * float(phase)) * b
    block = np.concatenate([g.real, g.imag])
    if kind == "homodyne":
        return math.sqrt(1.0 - float(zeta)) * block
    if kind == "classical":
        return (float(scale) / math.sqrt(2.0)) * block
    raise ValueError("kind must be homodyne or classical")


def row_to_port(h: np.ndarray) -> np.ndarray:
    """Complex port whose ``zeta = 0``, phase-0 homodyne row is the unit vector ``h``."""
    h = np.asarray(h, dtype=float)
    h = h / np.linalg.norm(h)
    n = h.size // 2
    return _unit(h[:n] + 1j * h[n:])


@dataclass
class FrozenSource:
    """Draws readings from one frozen stationary law. This object is not passed to the estimator."""

    model: KnownModel
    coupling: float
    covariance: np.ndarray
    preparation_energy: float
    damping_time: float
    _variance_of: Callable[[Setting], float]
    _intensity_of: Callable[[np.ndarray], float]

    def draw(self, setting: Setting, rng: np.random.Generator, ledger: CostLedger, *, pilot: bool) -> Reading:
        variance = float(self._variance_of(setting))
        y = float(rng.normal(0.0, math.sqrt(variance)))
        extracted = 0.0
        if setting.kind == "homodyne":
            extracted = (1.0 - setting.zeta) * float(self._intensity_of(setting.direction))
        ledger.add_preparation(energy=self.preparation_energy, extracted=extracted, pilot=pilot)
        return Reading(-1, y)


def attach_series(reading: Reading, series: int) -> Reading:
    return Reading(series, reading.y)


def run_second_moment(source: FrozenSource, design: Design, *, total_shots: int,
                      pilot_per_series: int, rng: np.random.Generator) -> Tuple[Estimate, CostLedger, List[Reading]]:
    """Equal pilot, then a frozen allocation ``n_j ∝ |a_j| V_j`` on the remaining shots.

    The pilot variances are estimates of ``mean(y^2)``. They are not the hidden predictive
    variances. The allocation is not updated again.
    """
    n_series = len(design.settings)
    if pilot_per_series < 2:
        raise ValueError("the pilot needs at least two readings per series")
    pilot_n = pilot_per_series * n_series
    if total_shots <= pilot_n:
        raise ValueError("the budget must exceed the pilot")
    ledger = CostLedger(settling_time=0.0, damping_time=source.damping_time)
    pilot: List[Reading] = []
    for j, setting in enumerate(design.settings):
        for _ in range(pilot_per_series):
            pilot.append(attach_series(source.draw(setting, rng, ledger, pilot=True), j))
    moments, _ = second_moments(pilot, n_series)
    weights = [abs(s.coefficient) * float(moments[j]) for j, s in enumerate(design.settings)]
    allocation = allocate(weights, total_shots - pilot_n)
    main: List[Reading] = []
    for j, setting in enumerate(design.settings):
        for _ in range(int(allocation[j])):
            main.append(attach_series(source.draw(setting, rng, ledger, pilot=False), j))
    est = estimate_from_readings(main, design, q_of=source.model.q_of, bracket=source.model.bracket,
                                 allocation=allocation, pilot_variances=moments)
    return est, ledger, main


def local_homodyne(model: KnownModel, g: float, nu: float, *, step: float = 1e-4
                   ) -> Dict[str, object]:
    """Best local homodyne at a frozen coupling: ``P' r = λ (P + nu I) r``, ``F = |λ|^2 / 2``.

    The direction is computed at ``g`` and then held fixed. Differentiating does not follow
    a direction that itself depends on ``g``. ``g`` is moved inside the model bracket by one
    step so the difference stays where the stationary law exists.
    """
    lo, hi = model.bracket
    g = min(max(float(g), lo + step), hi - step)
    P0 = model.stationary_P(g)
    dP = (model.stationary_P(g + step) - model.stationary_P(g - step)) / (2.0 * step)
    dP = 0.5 * (dP + dP.T)
    pencil = P0 + float(nu) * np.eye(P0.shape[0])
    lam, vec = eigh(dP, pencil)
    k = int(np.argmax(np.abs(lam)))
    direction = np.real(vec[:, k])
    direction = direction / np.linalg.norm(direction)
    fisher = 0.5 * float(lam[k]) ** 2
    return {"direction": direction, "port": row_to_port(direction), "fisher": fisher,
             "eigenvalue": float(lam[k]), "g_design": float(g)}


def variance_curve(model: KnownModel, port: np.ndarray, nu: float, grid: Sequence[float], *,
                   kind: str = "homodyne", phase: float = 0.0) -> np.ndarray:
    """Observation variance along one port held fixed, at each coupling in ``grid``."""
    if kind == "homodyne":
        setting = Setting("fixed", phase, 0.0, np.asarray(port), kind, 0.0, float(nu) - 0.5, math.sqrt(2.0))
    else:
        setting = Setting("fixed", phase, 0.0, np.asarray(port), kind, 0.0, float(nu), math.sqrt(2.0))
    return np.array([model.variance(float(g), setting) for g in grid])


def curve_is_strictly_monotone(values: Sequence[float]) -> bool:
    d = np.diff(np.asarray(values, dtype=float))
    return bool(np.all(d > 0.0) or np.all(d < 0.0))


@dataclass
class LikelihoodEstimate:
    g_hat: float
    se_g_delta: float
    g_interval: Tuple[float, float]
    fisher: float
    direction_g: float
    oracle: bool
    se_note: str = "delta-method standard error 1/sqrt(n F(g_hat)) at the frozen port; an approximation"


@dataclass
class FullPairEstimate:
    """Gaussian fit of the two port powers. ``n_calibration`` counts readings used only to calibrate.

    Evaluating the declared model is not a reading. A fit on the bracket endpoint is ``boundary``.
    """

    g_hat: float
    se_g: float
    g_interval: Tuple[float, float]
    u_sum: float
    v_sum: float
    n_plus: int
    n_minus: int
    n_physical: int
    n_calibration: int
    boundary: bool
    failed: bool
    method: str


def full_pair_sums(plus: Sequence[float], minus: Sequence[float]) -> Tuple[float, int, float, int]:
    """Squared sums and sample counts of the two ports. Nothing is subtracted."""
    yp = np.asarray(plus, dtype=float)
    ym = np.asarray(minus, dtype=float)
    if yp.size < 1 or ym.size < 1:
        raise ValueError("each port needs at least one reading")
    return float(np.sum(yp * yp)), int(yp.size), float(np.sum(ym * ym)), int(ym.size)


def full_pair_negative_log_likelihood(g: float, u_sum: float, n_plus: int, v_sum: float, n_minus: int,
                                      variance_plus: Callable[[float], float],
                                      variance_minus: Callable[[float], float]) -> float:
    """Declared centered-Gaussian loss of the two squared sums.

    ``-log p = (n/2) log V + U / (2 V)`` on each port, up to a constant that does not depend on ``g``.
    """
    vp = float(variance_plus(float(g)))
    vm = float(variance_minus(float(g)))
    if vp <= 0.0 or vm <= 0.0 or not math.isfinite(vp + vm):
        return math.inf
    return -float(full_pair_log_likelihood(u_sum, n_plus, v_sum, n_minus, vp, vm))


def full_pair_log_likelihood(u_sum, n_plus: int, v_sum, n_minus: int, variance_plus, variance_minus):
    """Broadcasting Gaussian log likelihood of two sums at positive variances, up to a constant."""
    return -0.5 * (n_plus * np.log(variance_plus) + u_sum / variance_plus
                   + n_minus * np.log(variance_minus) + v_sum / variance_minus)


def contrast_log_density(contrast, readings_per_port: int, variance_plus, variance_minus):
    """Log density of U−V for equal positive even counts and independent centered Gaussian ports.

    All arguments other than the count broadcast. For d ≥ 0 the convolution
    integrates (x+d)^(k−1) x^(k−1) exp(−(r₊+r₋)x) over x ≥ 0,
    with k=n/2 and r±=1/(2v±). Negative d exchanges the two rates.
    Evaluate the resulting positive polynomial in (r₊+r₋)|d| by log-space Horner.
    """
    if not isinstance(readings_per_port, (int, np.integer)) or readings_per_port < 2 or readings_per_port % 2:
        raise ValueError("equal port counts must be positive even integers")
    d = np.asarray(contrast, dtype=float)
    vp, vm = np.asarray(variance_plus, dtype=float), np.asarray(variance_minus, dtype=float)
    if not (np.all(np.isfinite(vp) & (vp > 0)) and np.all(np.isfinite(vm) & (vm > 0))):
        raise ValueError("port variances must be finite and positive")
    k = readings_per_port // 2
    log_plus, log_minus = -np.log(2.0) - np.log(vp), -np.log(2.0) - np.log(vm)
    log_rate_sum = np.logaddexp(log_plus, log_minus)
    distance = np.abs(d)
    with np.errstate(divide="ignore"):
        log_x = np.log(distance) + log_rate_sum
    j = np.arange(1, k)
    # Coefficients after factoring out the constant term, which equals one.
    log_coefficients = np.concatenate(([0.0], np.cumsum(
        np.log(k - j) - np.log(j) - np.log(2 * k - 1 - j)
    )))
    poly = log_coefficients[-1]
    for coefficient in log_coefficients[-2::-1]:
        poly = np.logaddexp(coefficient, log_x + poly)
    tail_rate = np.exp(np.where(d >= 0, log_plus, log_minus))
    return (k * (log_plus + log_minus) - tail_rate * distance
            + gammaln(2 * k - 1) - 2 * gammaln(k) - (2 * k - 1) * log_rate_sum + poly)


def estimate_full_pair(plus: Sequence[float], minus: Sequence[float], *,
                       variance_plus: Callable[[float], float],
                       variance_minus: Callable[[float], float],
                       bracket: Tuple[float, float],
                       z_quantile: float = Z_95,
                       n_calibration: int = 0) -> FullPairEstimate:
    """Fit ``g`` from both ports' squared sums and counts. The direction of the ports stays fixed.

    The bracket is a signed interval. A maximizer on its endpoint is marked ``boundary`` and is
    not treated as an interior critical point. The standard error is the expected information
    of the declared variances at the fitted point. It is an approximation.
    """
    u_sum, n_plus, v_sum, n_minus = full_pair_sums(plus, minus)
    lo, hi = float(bracket[0]), float(bracket[1])
    if not lo < hi:
        raise ValueError("the parameter interval must be nonempty and ordered")

    def loss(g: float) -> float:
        return full_pair_negative_log_likelihood(g, u_sum, n_plus, v_sum, n_minus, variance_plus, variance_minus)

    try:
        fit = minimize_scalar(loss, bounds=(lo, hi), method="bounded", options={"xatol": 1e-8})
        g_hat = float(fit.x)
        failed = not bool(fit.success) or not math.isfinite(g_hat) or not math.isfinite(float(fit.fun))
    except (ValueError, FloatingPointError):
        g_hat, failed = 0.5 * (lo + hi), True
    boundary = (not failed) and (abs(g_hat - lo) <= 1e-5 or abs(g_hat - hi) <= 1e-5)
    info = _pair_information(g_hat, n_plus, n_minus, variance_plus, variance_minus, (lo, hi))
    se = 1.0 / math.sqrt(info) if info > 0.0 and not failed else math.inf
    return FullPairEstimate(
        g_hat, se, (g_hat - z_quantile * se, g_hat + z_quantile * se),
        u_sum, v_sum, n_plus, n_minus, n_plus + n_minus, int(n_calibration),
        boundary, failed, "full-pair likelihood")


def _pair_information(g: float, n_plus: int, n_minus: int,
                      variance_plus: Callable[[float], float],
                      variance_minus: Callable[[float], float],
                      bracket: Tuple[float, float]) -> float:
    """Expected information ``n+ F+ + n- F-`` with ``F = (1/2) (V'/V)^2``."""
    step = 1e-4
    lo, hi = bracket
    g = min(max(float(g), lo + step), hi - step)

    def fisher(variance: Callable[[float], float]) -> float:
        vp = (variance(g + step) - variance(g - step)) / (2.0 * step)
        vv = variance(g)
        if vv <= 0.0 or not math.isfinite(vp):
            return 0.0
        return 0.5 * (vp / vv) ** 2

    return n_plus * fisher(variance_plus) + n_minus * fisher(variance_minus)


def estimate_single_port_power(ys: Sequence[float], *, variance_of: Callable[[float], float],
                               bracket: Tuple[float, float], direction_name: str = "best-at-0",
                               z_quantile: float = Z_95, n_calibration: int = 0) -> FullPairEstimate:
    """Gaussian variance fit on one frozen direction. All of the budget is on this port."""
    y = np.asarray(ys, dtype=float)
    if y.size < 1:
        raise ValueError("the baseline needs at least one reading")
    u_sum = float(np.sum(y * y))
    n = int(y.size)
    lo, hi = float(bracket[0]), float(bracket[1])

    def loss(g: float) -> float:
        vv = float(variance_of(float(g)))
        if vv <= 0.0 or not math.isfinite(vv):
            return math.inf
        return 0.5 * (n * math.log(vv) + u_sum / vv)

    try:
        fit = minimize_scalar(loss, bounds=(lo, hi), method="bounded", options={"xatol": 1e-8})
        g_hat = float(fit.x)
        failed = not bool(fit.success) or not math.isfinite(g_hat)
    except (ValueError, FloatingPointError):
        g_hat, failed = 0.5 * (lo + hi), True
    boundary = (not failed) and (abs(g_hat - lo) <= 1e-5 or abs(g_hat - hi) <= 1e-5)
    info = _pair_information(g_hat, n, 0, variance_of, lambda _g: 1.0, (lo, hi))
    se = 1.0 / math.sqrt(info) if info > 0.0 and not failed else math.inf
    return FullPairEstimate(
        g_hat, se, (g_hat - z_quantile * se, g_hat + z_quantile * se),
        u_sum, 0.0, n, 0, n, int(n_calibration), boundary, failed, direction_name)


def estimate_contrast_from_ports(plus: Sequence[float], minus: Sequence[float], *,
                                 q_of: Callable[[float], float], bracket: Tuple[float, float],
                                 z_quantile: float = Z_95, n_calibration: int = 0) -> FullPairEstimate:
    """The existing second-moment inversion, on the same two ports.

    For the observation law ``Y ~ N(0, b† C b + ν)`` and orthonormal ports, ``q = (V+ - V-)/2``.
    The fit uses only that difference. The total ``V+ + V-`` is not a parameter of this estimator.
    """
    u_sum, n_plus, v_sum, n_minus = full_pair_sums(plus, minus)
    mean_plus, mean_minus = u_sum / n_plus, v_sum / n_minus
    q_hat = 0.5 * (mean_plus - mean_minus)
    var_q = 0.25 * (2.0 * mean_plus ** 2 / n_plus + 2.0 * mean_minus ** 2 / n_minus)
    se_q = math.sqrt(max(var_q, 0.0))
    lo, hi = float(bracket[0]), float(bracket[1])

    def root_or_edge(target: float) -> Tuple[float, bool]:
        if target <= q_of(lo):
            return float(lo), True
        if target >= q_of(hi):
            return float(hi), True
        return float(brentq(lambda g: q_of(float(g)) - target, lo, hi)), False

    try:
        g_hat, boundary = root_or_edge(q_hat)
        failed = not math.isfinite(g_hat)
    except ValueError:
        g_hat, boundary, failed = 0.5 * (lo + hi), True, True
    step = 1e-4
    g_m = min(max(g_hat, lo + step), hi - step)
    slope = (q_of(g_m + step) - q_of(g_m - step)) / (2.0 * step)
    se = se_q / abs(slope) if abs(slope) > 0.0 and not failed else math.inf
    return FullPairEstimate(
        g_hat, se, (g_hat - z_quantile * se, g_hat + z_quantile * se),
        u_sum, v_sum, n_plus, n_minus, n_plus + n_minus, int(n_calibration),
        boundary, failed, "contrast second moment")


def estimate_likelihood(ys: Sequence[float], model: KnownModel, port: np.ndarray, nu: float, *,
                        direction_g: float, oracle: bool, z_quantile: float = Z_95,
                        kind: str = "homodyne",
                        bracket_override: Optional[Tuple[float, float]] = None) -> LikelihoodEstimate:
    """Gaussian variance likelihood at one port chosen before these readings and then held fixed.

    ``mean(y^2) = V(g)`` is the critical point whenever ``V'(g) ≠ 0``. The port is not re-chosen.
    ``bracket_override`` restricts the inversion to the confidence set the port was certified on.
    """
    moment = float(np.mean(np.asarray(ys, dtype=float) ** 2))
    setting = _fixed_setting(port, nu, kind)
    lo, hi = model.bracket if bracket_override is None else bracket_override

    def V(g: float) -> float:
        return model.variance(float(g), setting)

    v_lo, v_hi = V(lo), V(hi)
    if moment <= min(v_lo, v_hi):
        g_hat = float(lo if v_lo < v_hi else hi)
    elif moment >= max(v_lo, v_hi):
        g_hat = float(hi if v_hi > v_lo else lo)
    else:
        g_hat = float(brentq(lambda g: V(float(g)) - moment, lo, hi))
    step = 1e-4
    g_m = min(max(g_hat, lo + step), hi - step)
    Vp = (V(g_m + step) - V(g_m - step)) / (2.0 * step)
    Vg = V(g_m)
    fisher = 0.5 * (Vp / Vg) ** 2 if Vg > 0.0 else 0.0
    n = len(ys)
    se = 1.0 / math.sqrt(n * fisher) if fisher > 0.0 else math.inf
    return LikelihoodEstimate(g_hat, se, (g_hat - z_quantile * se, g_hat + z_quantile * se),
                              fisher, float(direction_g), oracle)


def _fixed_setting(port: np.ndarray, nu: float, kind: str) -> Setting:
    if kind == "homodyne":
        return Setting("fixed", 0.0, 0.0, np.asarray(port), kind, 0.0, float(nu) - 0.5, math.sqrt(2.0))
    return Setting("fixed", 0.0, 0.0, np.asarray(port), kind, 0.0, float(nu), math.sqrt(2.0))


def draw_fixed_port(source: FrozenSource, port: np.ndarray, nu: float, n: int,
                    rng: np.random.Generator, ledger: CostLedger, *, pilot: bool,
                    kind: str = "homodyne") -> List[float]:
    setting = _fixed_setting(port, nu, kind)
    return [source.draw(setting, rng, ledger, pilot=pilot).y for _ in range(n)]


# ---------------------------------------------------------------------------
# Intensity-level identities from lean-review 1a02f0d.
# These take intensities, not homodyne readings. three_port_design here is
# that identity. The reading design is three_port_reading_design.
# ---------------------------------------------------------------------------

def _unit_pair(be: np.ndarray, bf: np.ndarray, tol: float = 1e-10) -> Tuple[np.ndarray, np.ndarray, float, float]:
    plus = np.asarray(be, dtype=complex) + np.asarray(bf, dtype=complex)
    minus = np.asarray(be, dtype=complex) - np.asarray(bf, dtype=complex)
    n_plus = float(np.linalg.norm(plus))
    n_minus = float(np.linalg.norm(minus))
    if n_plus <= tol or n_minus <= tol:
        raise ValueError("sum or difference of the two ports is degenerate; the two-port formula does not apply")
    return plus / n_plus, minus / n_minus, n_plus, n_minus


def sum_difference_design(be: np.ndarray, bf: np.ndarray) -> Dict[str, object]:
    """Directions and coefficients for q = a+ I(u+) + a− I(u−)."""
    u_plus, u_minus, n_plus, n_minus = _unit_pair(be, bf)
    return {
        "directions": (u_plus, u_minus),
        "coefficients": (n_plus ** 2 / 4.0, -(n_minus ** 2) / 4.0),
        "names": ("plus", "minus"),
    }


def three_port_design(be: np.ndarray, bf: np.ndarray) -> Dict[str, object]:
    """Directions and coefficients for q = a+ I(u+) + a_e I(b_e) + a_f I(b_f)."""
    u_plus, _, n_plus, _ = _unit_pair(be, bf)
    return {
        "directions": (u_plus, np.asarray(be, dtype=complex), np.asarray(bf, dtype=complex)),
        "coefficients": (n_plus ** 2 / 2.0, -0.5, -0.5),
        "names": ("plus", "e", "f"),
    }


def combine(coefficients: Sequence[float], intensities: Sequence[float]) -> float:
    if len(coefficients) != len(intensities):
        raise ValueError("one intensity per coefficient")
    return float(sum(a * t for a, t in zip(coefficients, intensities)))


def gaussian_second_moment_variance(variance: float, n_shots: int) -> float:
    """Variance of the mean of y² for n i.i.d. N(0, variance) draws."""
    if n_shots < 1:
        raise ValueError("n_shots must be positive")
    if variance < 0.0:
        raise ValueError("variance must be nonnegative")
    return 2.0 * float(variance) ** 2 / int(n_shots)


def allocation(coefficients: Sequence[float], variances: Sequence[float], total: int) -> np.ndarray:
    """Freeze n_j ∝ |a_j| V_j, summing to total. A zero weight gets no shots."""
    if total < 1:
        raise ValueError("total shot count must be positive")
    weights = np.array([abs(float(a)) * float(v) for a, v in zip(coefficients, variances)], dtype=float)
    if weights.shape != (len(coefficients),) or np.any(weights < 0.0):
        raise ValueError("coefficients and variances must match and be finite")
    if float(weights.sum()) == 0.0:
        raise ValueError("every |a| V is zero; there is nothing to allocate")
    raw = total * weights / float(weights.sum())
    counts = np.floor(raw).astype(int)
    # Give the leftover shots to the largest fractional parts, then to the largest weights.
    leftover = int(total - int(counts.sum()))
    order = np.argsort(-(raw - counts) - 1e-12 * weights)
    for k in range(leftover):
        counts[int(order[k % len(counts)])] += 1
    return counts


def allocated_variance(coefficients: Sequence[float], variances: Sequence[float], counts: Sequence[int]) -> float:
    """2 Σ a_j² V_j² / n_j. A term with a_j = 0 contributes nothing and may have n_j = 0."""
    total = 0.0
    for a, v, n in zip(coefficients, variances, counts):
        if a == 0.0:
            continue
        if int(n) < 1:
            raise ValueError("a nonzero coefficient needs at least one shot")
        total += gaussian_second_moment_variance(float(v), int(n)) * float(a) ** 2
    return total


def ideal_two_port(intensity_e: float, intensity_f: float, floor: float) -> float:
    """N Var(q̂) for any unit pair whose reading variances are I(u) + floor."""
    return 2.0 * ((float(intensity_e) + float(intensity_f)) / 2.0 + float(floor)) ** 2


def intensity_from_two_phases(second_moments: Sequence[float], floor: float, gain: float = 1.0) -> float:
    """Average of two quadrature second moments, floor removed, divided by the retained-power gain.

    gain is 1 − ζ for a homodyne tap and 1 for a classical reading whose scale already
    matches the intensity. One phase is not enough when the anomalous covariance is nonzero.
    """
    if len(second_moments) != 2:
        raise ValueError("two phases are required")
    if gain <= 0.0:
        raise ValueError("gain must be positive (zeta < 1)")
    return float((0.5 * (second_moments[0] + second_moments[1]) - floor) / gain)


def estimate_from_second_moments(
    coefficients: Sequence[float],
    second_moments: Sequence[Tuple[float, float]],
    floor: float,
    gain: float = 1.0,
) -> float:
    intensities = [intensity_from_two_phases(pair, floor, gain) for pair in second_moments]
    return combine(coefficients, intensities)


def source_at(model: KnownModel, coupling: float) -> FrozenSource:
    """A fresh stationary copy at ``coupling``. The estimator never receives this object."""
    g = float(coupling)
    P = model.stationary_P(g)
    C = complex_covariance(P)
    energy = float(np.real(np.trace(C)))

    def intensity(direction: np.ndarray, covariance: np.ndarray = C) -> float:
        b = direction / np.linalg.norm(direction)
        return float(np.real(np.vdot(b, covariance @ b)))

    return FrozenSource(
        model, g, P, energy, 1.0 / model.kappa_of(g),
        lambda setting, coupling=g: model.variance(coupling, setting), intensity)


def two_port_fisher(model: KnownModel, g: float, nu: float, *, step: float = 1e-3) -> float:
    """Fisher information per reading of the optimal two-port design, ``1 / (N Var(ĝ)) * N``.

    ``Var(ĝ) = NVar(q) / (N q'(g)^2)`` with ``NVar(q) = 2 ((I_e+I_f)/2 + ν)^2``.
    """
    lo, hi = model.bracket
    g = min(max(float(g), lo + step), hi - step)
    slope = (model.q_of(g + step) - model.q_of(g - step)) / (2.0 * step)
    C = complex_covariance(model.stationary_P(g))
    be, bf = model.ports
    Ie = float(np.real(np.vdot(be, C @ be)))
    If = float(np.real(np.vdot(bf, C @ bf)))
    nvar = ideal_two_port_n_var(Ie, If, nu)
    if nvar <= 0.0 or slope == 0.0:
        return 0.0
    return float(slope ** 2 / nvar)


def pilot_shots_for_half_width(fisher: float, half_width: float, *, z: float = Z_95) -> int:
    """Readings of a design with this Fisher information whose ``z``-interval has the given half-width."""
    if fisher <= 0.0 or half_width <= 0.0:
        raise ValueError("fisher and half-width must be positive")
    return math.ceil((z / half_width) ** 2 / fisher)


def select_robust_port(model: KnownModel, interval: Tuple[float, float], nu: float, *,
                       points: int = 7) -> Optional[Dict[str, object]]:
    """A homodyne that stays identifiable on the sampled interval and beats the two-port there.

    Candidates are the local homodyne directions at the sample points. This is a numerical
    search, not a proof that no other direction would do better. A candidate is kept only
    when its variance curve is strictly monotone on those points. The score is the minimum
    Fisher information on the sample. The two-port is the fallback when no sampled
    candidate's minimum exceeds the two-port's minimum on the same points.
    """
    lo, hi = model.bracket
    a = min(max(float(interval[0]), lo), hi)
    b = min(max(float(interval[1]), lo), hi)
    if b < a:
        a, b = b, a
    if b - a < 1e-6:
        b = min(hi, a + 1e-3)
        a = max(lo, b - 1e-3)
    grid = np.linspace(a, b, points)
    cache: Dict[float, np.ndarray] = {}

    def P(g: float) -> np.ndarray:
        key = float(g)
        if key not in cache:
            cache[key] = model.stationary_P(key)
        return cache[key]

    def fisher_curve(port: np.ndarray) -> Tuple[bool, float]:
        h = homodyne_row(port, 0.0, "homodyne", 0.0, math.sqrt(2.0))
        values = np.array([float(h @ P(float(g)) @ h) + nu for g in grid])
        if not curve_is_strictly_monotone(values):
            return False, 0.0
        scores = []
        for k in range(1, len(grid) - 1):
            dV = (values[k + 1] - values[k - 1]) / (grid[k + 1] - grid[k - 1])
            scores.append(0.5 * (dV / values[k]) ** 2)
        return True, (min(scores) if scores else 0.0)

    two_port_floor = min(two_port_fisher(model, float(g), nu) for g in grid)
    best: Optional[Dict[str, object]] = None
    for g in grid:
        info = local_homodyne(model, float(g), nu)
        ok, score = fisher_curve(info["port"])
        if ok and score > two_port_floor and (best is None or score > float(best["min_fisher"])):
            best = {"port": info["port"], "min_fisher": score, "two_port_floor": two_port_floor,
                    "g_design": float(g), "interval": (float(a), float(b))}
    return best


@dataclass
class AdaptiveEstimate:
    g_hat: float
    nominal_interval: Tuple[float, float]
    method: str
    pilot_readings: int
    n_readings: int
    nominal_z: float
    interval_note: str


def run_confidence_set(source: FrozenSource, total_shots: int, rng: np.random.Generator, *,
                       nu: float = 0.55, batch: int = 400, nominal_z: float = Z_95
                       ) -> AdaptiveEstimate:
    """Grow a two-port pilot until its nominal interval admits a better port, or fall back.

    Stopping is data-dependent. After each batch the pilot rebuilds a nominal delta-method
    interval and searches local homodyne directions inside it. It stops early when one of
    those directions is strictly monotone on that interval and its worst-case Fisher there
    is large enough that the remaining shots beat spending the whole budget on the two-port.
    Otherwise it stops at half the budget and stays with the two-port. The pilot count is
    not fixed.

    The port's point estimate is inverted only inside the pilot interval. The returned
    interval is a fresh nominal delta-method band around that point, or around the pooled
    two-port estimate on a fallback. It uses ``nominal_z`` and the plug-in slope. It does
    not widen for the stopping rule or for the choice of port, so it is not a confidence set.
    """
    if nominal_z != Z_95:
        raise ValueError("this construction uses the nominal z = 1.96 plug-in")
    design = two_port_design(*source.model.ports, kind="homodyne", obs_var=nu - 0.5)
    n_series = len(design.settings)
    if total_shots < n_series * 4:
        raise ValueError("the budget cannot cover one two-port batch")
    ledger = CostLedger(settling_time=0.0, damping_time=source.damping_time)
    readings: List[Reading] = []
    allocation: Optional[np.ndarray] = None
    chosen: Optional[Dict[str, object]] = None
    estimate: Optional[Estimate] = None
    while ledger.n_readings + batch <= total_shots // 2:
        if allocation is None:
            counts = allocate([1.0] * n_series, batch)
        else:
            counts = allocate(allocation.tolist(), batch)
        for j, setting in enumerate(design.settings):
            for _ in range(int(counts[j])):
                readings.append(attach_series(
                    source.draw(setting, rng, ledger, pilot=True), j))
        if allocation is None:
            moments, _ = second_moments(readings, n_series)
            allocation = np.array([abs(s.coefficient) * float(moments[j])
                                   for j, s in enumerate(design.settings)])
        estimate = estimate_from_readings(
            readings, design, q_of=source.model.q_of, bracket=source.model.bracket,
            allocation=counts, pilot_variances=np.ones(n_series))
        chosen = select_robust_port(source.model, estimate.g_interval, nu, points=9)
        if chosen is not None:
            remaining = total_shots - ledger.n_readings
            # Worst-case variance of switching versus putting every shot on the two-port.
            if remaining * float(chosen["min_fisher"]) > total_shots * float(chosen["two_port_floor"]):
                break
            chosen = None
    if estimate is None:
        raise ValueError("the budget cannot cover one pilot batch")
    if chosen is None:
        remaining = total_shots - ledger.n_readings
        counts = allocate(allocation.tolist(), remaining)
        for j, setting in enumerate(design.settings):
            for _ in range(int(counts[j])):
                readings.append(attach_series(
                    source.draw(setting, rng, ledger, pilot=False), j))
        final = estimate_from_readings(
            readings, design, q_of=source.model.q_of, bracket=source.model.bracket,
            allocation=counts, pilot_variances=np.ones(n_series))
        return AdaptiveEstimate(
            final.g_hat, final.g_interval, "two-port-fallback",
            ledger.pilot_readings, ledger.n_readings, nominal_z,
            "Nominal delta-method interval from the two-port identity. The pilot stopped "
            "at the half-budget cap: the search inside its nominal interval did not find a "
            "port that paid for the shots already spent. This band does not account for that "
            "stopping and is not a confidence set.")
    remaining = total_shots - ledger.n_readings
    ys = draw_fixed_port(source, chosen["port"], nu, remaining, rng, ledger, pilot=False)
    like = estimate_likelihood(
        ys, source.model, chosen["port"], nu, direction_g=float(chosen["g_design"]),
        oracle=False, bracket_override=chosen["interval"])
    return AdaptiveEstimate(
        like.g_hat, like.g_interval, "robust-port",
        ledger.pilot_readings, ledger.n_readings, nominal_z,
        "Nominal delta-method interval at the frozen port. The point estimate was inverted "
        "only inside the pilot's nominal interval. The pilot stopped when that interval first "
        "admitted the port. This band does not widen for the stopping or the selection, and "
        "it is not a confidence set.")
