"""Write, return, and read the conditional relationship memory. Not a preloaded equilibrium.

One declared ApexReference is shared by every arm. γ = loop_coupling is 0.2 on the coupled arms
and 0 on the independent-well control. Both contextual sectors start from the same Gaussian
reference and the same z = 0, and move only through declared port clamps (coherent_write).
The probed edge is written with the same coactivity in both sectors. The other two edges carry
the loop. After the field is returned, one common dual-probe reads that edge.
"""
from __future__ import annotations

import math
from typing import Dict, Optional, Sequence, Tuple

import numpy as np
from scipy.linalg import expm
from scipy.special import erfcinv

from engine.coherent_bridge.apex_engine import ApexReference
from engine.coherent_bridge.constitutive_memory import ConstitutiveMemorySystem, sequence_error
from engine.coherent_bridge.smooth_profiles import SmoothCell

APEX_ALPHA = -2.0
PROVENANCE = ("declared sensitivity value of theory/dynamics/apex-reference-extension.md §5; "
              "fixed for every arm of the conditional-relationship protocol")
LOOP = 0.2
PAIRS = ((0, 1), (2, 3), (4, 5))


def declared_reference(window: int = 24, resolution: Sequence[int] = (2, 4)) -> ApexReference:
    return ApexReference(APEX_ALPHA, PROVENANCE, resolution=(int(resolution[0]), int(resolution[1])),
                         window=int(window))


def _targets(sector: str, scale: float) -> np.ndarray:
    """Port amplitudes. Pair 01 has coactivity +scale² in both sectors; the other two set the loop."""
    if sector == "positive":
        # q01 > 0, q12 < 0, q20 < 0. Loop sign of the three writes is positive.
        amps = np.array([scale, scale, -scale], dtype=complex)
    elif sector == "negative":
        # q01 > 0, q12 > 0, q20 < 0, and |q01| = scale². Loop sign of the writes is negative.
        boost = math.sqrt(2.0)
        amps = boost * scale * np.array([1.0, np.exp(1j * np.pi / 3.0), np.exp(2j * np.pi / 3.0)])
    else:
        raise ValueError("sector must be 'positive' or 'negative'")
    return np.array([[amps[0], amps[1]], [amps[1], amps[2]], [amps[2], amps[0]]], dtype=complex)


def _cells() -> list:
    """Three disjoint pairs, separated by a third of a turn, so a probe of one pair does not ride the others."""
    cells = []
    for theta in (0.0, 2.0 * math.pi / 3.0, 4.0 * math.pi / 3.0):
        cells.append(SmoothCell(0.62, 0.48, theta, azimuth_width=0.05))
        cells.append(SmoothCell(0.62, 0.48, theta + 0.12, azimuth_width=0.05))
    return cells


def make_system(loop_coupling: float, *, window: int = 12, k0: float = 6.0,
                memory_coupling: float = 1.0) -> ConstitutiveMemorySystem:
    cells = _cells()
    ref = declared_reference(window=window)
    system = ConstitutiveMemorySystem(
        "A", cells, PAIRS, k0=k0, memory_coupling=memory_coupling, loop_coupling=loop_coupling,
        port_basis="native", roughness_scale="none", reference=ref, z0=0.0,
    )
    if system.reference.apex_alpha != APEX_ALPHA:
        raise RuntimeError("apex reference drifted")
    return system


def _hamiltonian(system: ConstitutiveMemorySystem) -> np.ndarray:
    """The installed principal operator, in the units the reference declared."""
    return (system.L / system.L_scale).astype(complex)


def run_arm(
    sector: str,
    loop_coupling: float,
    *,
    scale: float = 0.8,
    write_time: float = 4.0,
    retain_time: float = 3.0,
    probe_eps: float = 1.0,
    t_read: float = 0.25,
    dt: float = 0.05,
    zeta: float = 0.0,
    window: int = 12,
    k0: float = 6.0,
    reset_memory: bool = False,
    system: Optional[ConstitutiveMemorySystem] = None,
) -> Dict[str, object]:
    """One history. z starts at 0. The field is clamped, returned, then read. No z is assigned a sector value."""
    s = make_system(loop_coupling, window=window, k0=k0) if system is None else system
    if abs(float(s.loop_coupling) - float(loop_coupling)) > 0.0:
        raise ValueError("the supplied system has a different loop coupling")
    # The common expressed reference is the zero coherent state, not the constructor's pure-state default.
    s.set_gaussian_state(np.zeros(s.dim, dtype=complex), np.zeros_like(s.P_cl))
    s.z = np.zeros(len(s.pairs))
    H = _hamiltonian(s)
    m_ref = s.mean.copy()
    P_ref = s.P_cl.copy()
    z_start = s.z.copy()
    targets = _targets(sector, scale)
    s.evolve_for(write_time, dt, H=H, clamp=targets)
    returned = s.return_to_reference(m_ref, P_ref, wait=0.0, dt=dt, H=H)
    s.evolve_for(retain_time, dt, H=H)
    retained_field = s.field_return_error(m_ref, P_ref)
    z_retained = s.z.copy()
    if reset_memory:
        s.z = z_start.copy()
        s.interventions.append({
            "label": "reset-memory control",
            "constitutive_steps": s.constitutive_steps,
            "z": s.z.copy(),
        })
    z_before_probe = s.z.copy()
    preparation_impulse = float(s.drive_impulse)
    preparation_delta_eta = float(s.drive_delta_eta)
    # Initial cross-velocity of the common dual probe, from the drift the step actually integrates.
    # A finite homodyne averages this against the apex oscillation, so the two readings are reported apart.
    probe = s.dual_probe(0, probe_eps)
    bf = s.ports[0][1]
    m0 = s.mean + probe
    cross_velocity = float(np.real(np.vdot(bf, -(s._drift_generator(s.z, H) @ m0))))
    saved_impulse = s.drive_impulse
    saved_eta = s.drive_delta_eta
    saved_energy = s.drive_energy
    s.drive(probe)
    micro = 1e-6
    s.step(micro, H=H, freeze=True)
    cross_velocity_step = float(np.real(np.vdot(bf, (s.mean - m0) / micro)))
    s.set_gaussian_state(m_ref, P_ref)
    s.z = z_before_probe.copy()
    s.drive_impulse = saved_impulse
    s.drive_delta_eta = saved_eta
    s.drive_energy = saved_energy
    shot = s.read_shot(0, probe_eps, t_read, zeta, dt, H=H, observation_mode="passive")
    gap = float(z_retained[0] - z_before_probe[0]) if reset_memory else float(shot["z_after"] - shot["z_before"])
    return {
        "sector": sector,
        "loop_coupling": float(s.loop_coupling),
        "apex_alpha": float(s.reference.apex_alpha),
        "provenance": s.reference.provenance,
        "reset_memory": bool(reset_memory),
        "z_retained": z_retained.tolist(),
        "loop_sign": float(np.sign(np.prod(np.tanh(z_retained)))),
        "z_probe_before": z_before_probe.tolist(),
        "cross_velocity": cross_velocity,
        "cross_velocity_step": cross_velocity_step,
        "y_pred": float(shot["y_pred"]),
        "predictive_var": float(shot["predictive_var"]),
        "predictive_sd": float(math.sqrt(shot["predictive_var"])),
        "z_after_probe": float(shot["z_after"]),
        "probe_disturbance": float(shot["z_after"] - z_before_probe[0]),
        "other_disturbance": (s.z[1:] - z_before_probe[1:]).tolist(),
        "preparation_impulse": preparation_impulse,
        "preparation_delta_eta": preparation_delta_eta,
        "probe_impulse": float(s.drive_impulse - preparation_impulse),
        "preparation_energy_ledger": float(s.drive_energy),
        "write_time": write_time,
        "retain_time": retain_time,
        "return_error": returned["total"],
        "retained_field_error": retained_field["total"],
        "mean_error": retained_field["mean_error"],
        "cov_error": retained_field["cov_error"],
        "kappa": float(s.kappa),
        "disturbance_note": gap,
    }


def run_protocol(**kwargs) -> Dict[str, object]:
    """Coupled sectors, independent-well control, and reset-memory control, one fixed apex."""
    coupled = {name: run_arm(name, LOOP, **kwargs) for name in ("positive", "negative")}
    independent = {name: run_arm(name, 0.0, **kwargs) for name in ("positive", "negative")}
    reset = {name: run_arm(name, LOOP, reset_memory=True, **kwargs) for name in ("positive", "negative")}

    def gap(pair: Dict[str, Dict[str, object]], key: str) -> float:
        return float(pair["positive"][key]) - float(pair["negative"][key])

    def zgap(pair: Dict[str, Dict[str, object]]) -> float:
        return float(pair["positive"]["z_retained"][0]) - float(pair["negative"]["z_retained"][0])

    sd = max(float(coupled["positive"]["predictive_sd"]), float(coupled["negative"]["predictive_sd"]))
    separation = gap(coupled, "cross_velocity")
    return {
        "apex_alpha": APEX_ALPHA,
        "loop_coupling": LOOP,
        "coupled": coupled,
        "independent_well": independent,
        "reset_memory": reset,
        "coupled_reading_gap": separation,
        "coupled_homodyne_gap": gap(coupled, "y_pred"),
        "coupled_z_gap": zgap(coupled),
        "independent_reading_gap": gap(independent, "cross_velocity"),
        "independent_z_gap": zgap(independent),
        "independent_homodyne_gap": gap(independent, "y_pred"),
        "reset_reading_gap": gap(reset, "cross_velocity"),
        "reset_homodyne_gap": gap(reset, "y_pred"),
        "confusion_probability": sequence_error(gap(coupled, "y_pred"), sd),
        "preparation_impulse": {
            "positive": coupled["positive"]["preparation_impulse"],
            "negative": coupled["negative"]["preparation_impulse"],
        },
        "probe_disturbance": {
            "positive": coupled["positive"]["probe_disturbance"],
            "negative": coupled["negative"]["probe_disturbance"],
        },
        "measurement_sd": sd,
    }


# A probe may shift a stored coordinate by at most this much after the field is returned and the
# memory has settled. The conditional gap is 0.049, and the context coordinate leaves its well once
# the lasting shift reaches a few tenths, so 0.02 keeps every history in the well that was written.
DISTURBANCE_LIMIT = 0.02
_PROBE_DT = 0.02
_SETTLE = 1.5


def _shots_for_error(separation: float, sd: float, error: float = 0.05) -> int:
    """How many i.i.d. readings make the midpoint test err at ``error``.

    One reading has standard deviation ``sd``. The mean of N readings has sd/sqrt(N).
    sequence_error(separation, sd/sqrt(N)) = error when separation / (2 sd/sqrt(N)) = Φ^{-1}(1 - error).
    """
    if separation <= 0.0:
        return 0
    z = math.sqrt(2.0) * float(erfcinv(2.0 * error))
    need = (2.0 * sd * z / separation) ** 2
    return int(math.ceil(need - 1e-12))


def _prepare_history(sector: str, loop_coupling: float):
    system = make_system(loop_coupling)
    system.set_gaussian_state(np.zeros(system.dim, dtype=complex), np.zeros_like(system.P_cl))
    system.z = np.zeros(len(system.pairs))
    H = _hamiltonian(system)
    system.evolve_for(4.0, 0.05, H=H, clamp=_targets(sector, 0.8))
    system.drive(-system.mean)
    system.evolve_for(3.0, 0.05, H=H)
    return {
        "system": system,
        "H": H,
        "G": system._drift_generator(system.z, H),
        "z": system.z.copy(),
        "preparation_impulse": float(system.drive_impulse),
    }


def _native_ports(system: ConstitutiveMemorySystem) -> list:
    ports = []
    for pair_index, (be, bf) in enumerate(system.ports):
        ports.append((pair_index, "e", be))
        ports.append((pair_index, "f", bf))
    return ports


def _optimal_write(history_pos, history_neg, port: np.ndarray, duration: float):
    """Unit displacement maximizing the port separation, and that separation at unit strength."""
    step_pos = expm(-_PROBE_DT * history_pos["G"])
    step_neg = expm(-_PROBE_DT * history_neg["G"])
    steps = int(round(duration / _PROBE_DT))
    wp = np.array(port, dtype=complex, copy=True)
    wn = np.array(port, dtype=complex, copy=True)
    Pi = history_pos["system"].Pi
    for _ in range(steps):
        wp = step_pos.conj().T @ wp
        wn = step_neg.conj().T @ wn
    direction = Pi @ (wp - wn)
    norm = float(np.linalg.norm(direction))
    if norm == 0.0:
        raise RuntimeError("the two histories have the same propagator on this port")
    # Passive homodyne at zeta = 0: the best phase extracts sqrt(2) times the amplitude gap.
    return direction / norm, math.sqrt(2.0) * norm


def _fire(history, direction, port, duration: float, strength: float, settle: float):
    """One probe. Returns the port amplitude, the homodyne variance, the lasting shift, and the impulse."""
    system, H, z_ref = history["system"], history["H"], history["z"]
    system.set_gaussian_state(np.zeros(system.dim, dtype=complex), np.zeros_like(system.P_cl))
    system.z = np.array(z_ref, dtype=float, copy=True)
    spent = float(system.drive_impulse)
    system.drive(strength * direction)
    system.evolve_for(duration, _PROBE_DT, H=H)
    amplitude = complex(np.vdot(port, system.mean))
    variance = float(system.predict_port_reading(port, 0.0, phase=0.0)["predictive_var"])
    system.drive(-system.mean)
    if settle > 0.0:
        system.evolve_for(settle, 0.05, H=H)
    lasting = system.z - z_ref
    return amplitude, variance, lasting, float(system.drive_impulse - spent)


def _pair_reading(pos, neg, direction, port, duration, strength):
    amp_pos, var_pos, shift_pos, cost_pos = _fire(pos, direction, port, duration, strength, _SETTLE)
    amp_neg, var_neg, shift_neg, cost_neg = _fire(neg, direction, port, duration, strength, _SETTLE)
    delta = amp_pos - amp_neg
    return {
        "separation": math.sqrt(2.0) * abs(delta),
        "phase": float(np.angle(delta)) if delta != 0 else 0.0,
        "variance": max(var_pos, var_neg),
        "lasting": float(max(np.max(np.abs(shift_pos)), np.max(np.abs(shift_neg)))),
        "probe_impulse": {"positive": cost_pos, "negative": cost_neg},
        "shift_positive": shift_pos,
        "shift_negative": shift_neg,
    }


def search_common_probe(error: float = 0.05, limit: float = DISTURBANCE_LIMIT) -> Dict[str, object]:
    """Strongest common probe of the two histories whose lasting memory shift stays within ``limit``.

    The write direction, the native port, the homodyne phase, and the wait are the combination that
    maximizes the one-shot separation per unit impulse. The strength is then the largest value on the
    searched line whose lasting shift, on the coupled histories and on the independent-well control,
    is at most ``limit`` after the field returns and the memory settles. One shot does not reach
    ``error``. The returned ``shots`` are re-reads of one preparation: at the chosen strength the
    lasting shift settles inside the limit instead of adding.
    """
    coupled = {name: _prepare_history(name, LOOP) for name in ("positive", "negative")}
    independent = {name: _prepare_history(name, 0.0) for name in ("positive", "negative")}
    ports = _native_ports(coupled["positive"]["system"])
    # Short waits: the field decays at rate kappa ≈ 0.6, and the separation peaks before 0.3.
    durations = tuple(round(0.04 * k, 2) for k in range(1, 9))
    ranked = []
    for pair_index, endpoint, port in ports:
        for duration in durations:
            direction, gain = _optimal_write(coupled["positive"], coupled["negative"], port, duration)
            ranked.append((gain, pair_index, endpoint, port, duration, direction))
    ranked.sort(key=lambda row: -row[0])
    _, pair_index, endpoint, port, duration, direction = ranked[0]

    # Separation grows with strength until a coordinate leaves its well, so the cheapest legal probe
    # is the strongest one still inside the limit. The preparation impulse dominates the probe impulse.
    lo, hi = 2.0, 5.0
    best = None
    for _ in range(8):
        strength = 0.5 * (lo + hi)
        reading = _pair_reading(coupled["positive"], coupled["negative"], direction, port, duration, strength)
        control = _pair_reading(
            independent["positive"], independent["negative"], direction, port, duration, strength
        )
        if max(reading["lasting"], control["lasting"]) <= limit + 1e-9:
            lo = strength
            best = {**reading, "strength": float(strength), "independent": control}
        else:
            hi = strength
    if best is None:
        raise RuntimeError("every strength on the line exceeds the disturbance limit")

    strength = best["strength"]
    sd = math.sqrt(best["variance"])
    shots = _shots_for_error(best["separation"], sd, error)
    one_shot_error = sequence_error(best["separation"], sd)
    repeated_error = sequence_error(best["separation"], sd / math.sqrt(shots))
    # Re-reads of one preparation. At this strength the shift settles instead of adding.
    for name in ("positive", "negative"):
        history = coupled[name]
        history["system"].set_gaussian_state(
            np.zeros(history["system"].dim, dtype=complex), np.zeros_like(history["system"].P_cl)
        )
        history["system"].z = np.array(history["z"], dtype=float, copy=True)
    reread_shift = 0.0
    reread_separation = 0.0
    for _ in range(4):
        amps = []
        for name in ("positive", "negative"):
            history = coupled[name]
            system, H = history["system"], history["H"]
            system.drive(-system.mean)
            system.drive(strength * direction)
            system.evolve_for(duration, _PROBE_DT, H=H)
            amps.append(complex(np.vdot(port, system.mean)))
            system.drive(-system.mean)
            system.evolve_for(_SETTLE, 0.05, H=H)
            reread_shift = max(reread_shift, float(np.max(np.abs(system.z - history["z"]))))
        reread_separation = math.sqrt(2.0) * abs(amps[0] - amps[1])

    ind = best["independent"]
    # Reset: both histories are put back to z = 0, so the generators agree and the probe must not separate them.
    reset_pos = {**coupled["positive"], "z": np.zeros(3)}
    reset_neg = {**coupled["negative"], "z": np.zeros(3)}
    reset = _pair_reading(reset_pos, reset_neg, direction, port, duration, strength)

    z_pos = coupled["positive"]["z"]
    z_neg = coupled["negative"]["z"]
    disagreed = int(np.argmax(np.abs(z_pos - z_neg)))
    prep = {
        "positive": coupled["positive"]["preparation_impulse"],
        "negative": coupled["negative"]["preparation_impulse"],
    }
    return {
        "apex_alpha": APEX_ALPHA,
        "loop_coupling": LOOP,
        "disturbance_limit": limit,
        "settle": _SETTLE,
        "pair_index": pair_index,
        "endpoint": endpoint,
        "disagreed_pair": disagreed,
        "duration": duration,
        "phase": best["phase"],
        "strength": strength,
        "separation": best["separation"],
        "measurement_sd": sd,
        "one_shot_error": one_shot_error,
        "shots": shots,
        "repeated_error": repeated_error,
        "lasting_disturbance": best["lasting"],
        "shift_positive": best["shift_positive"].tolist(),
        "shift_negative": best["shift_negative"].tolist(),
        "probe_impulse": best["probe_impulse"],
        "preparation_impulse": prep,
        "repeated_shift": reread_shift,
        "repeated_separation": reread_separation,
        "cost_for_error": {
            name: prep[name] + shots * best["probe_impulse"][name] for name in prep
        },
        "independent_separation": ind["separation"],
        "independent_one_shot_error": sequence_error(ind["separation"], math.sqrt(ind["variance"])),
        "independent_lasting": ind["lasting"],
        "reset_separation": reset["separation"],
        "z_positive": z_pos.tolist(),
        "z_negative": z_neg.tolist(),
        "readout": "direct-history",
    }


def _matched_edges(z_pos: np.ndarray, z_neg: np.ndarray) -> Tuple[int, ...]:
    """Edges whose stored signs agree. The opposite-sign edge is the direct-history readout."""
    same = [i for i in range(len(z_pos)) if np.sign(z_pos[i]) == np.sign(z_neg[i])]
    if not same:
        raise RuntimeError("the two histories disagree in sign on every edge")
    return tuple(same)


def _specific_direction(coupled, independent, port: np.ndarray, steps: int, propagators):
    """Unit write maximizing the matched-edge separation after the independent-well difference is removed."""
    w = {key: np.array(port, dtype=complex, copy=True) for key in propagators}
    for _ in range(steps):
        for key in propagators:
            w[key] = propagators[key].conj().T @ w[key]
    Pi = coupled["positive"]["system"].Pi
    coupled_gap = Pi @ (w[("c", "positive")] - w[("c", "negative")])
    independent_gap = Pi @ (w[("i", "positive")] - w[("i", "negative")])
    scale = float(np.real(np.vdot(independent_gap, independent_gap)))
    if scale > 0.0:
        coupled_gap = coupled_gap - independent_gap * (np.vdot(independent_gap, coupled_gap) / scale)
    norm = float(np.linalg.norm(coupled_gap))
    if norm == 0.0:
        raise RuntimeError("removing the independent-well difference leaves no probe")
    return coupled_gap / norm, math.sqrt(2.0) * norm


def _information_reads(separations: Sequence[float], variances: Sequence[float], threshold: float) -> int:
    """Smallest N whose sequential Gaussian likelihood-ratio test errs at or below 5%.

    The measured reads are used as they occurred. Further reads keep the settled gap and variance.
    """
    z = math.sqrt(2.0) * float(erfcinv(2.0 * threshold))
    settled_sep = float(separations[-1])
    settled_var = float(variances[-1])
    acc = 0.0
    n = 0
    while acc < z * z:
        if n < len(separations):
            sep, var = float(separations[n]), float(variances[n])
        else:
            sep, var = settled_sep, settled_var
        acc += (sep * sep) / (4.0 * var)
        n += 1
        if n > 5_000_000:
            raise RuntimeError("the conditional probe does not reach 5% within five million reads")
    return n


def search_conditional_probe(limit: float = DISTURBANCE_LIMIT) -> Dict[str, object]:
    """Probe of an edge both histories write with the same sign.

    The write is orthogonal to the independent-well difference, so a separation that comes from the
    other edge's opposite stored signs is removed before the strength is chosen. The shot count is
    the sequential likelihood-ratio test on the measured re-read trajectory, not an i.i.d. formula
    applied to the first shot.
    """
    coupled = {name: _prepare_history(name, LOOP) for name in ("positive", "negative")}
    independent = {name: _prepare_history(name, 0.0) for name in ("positive", "negative")}
    propagators = {
        ("c", name): expm(-_PROBE_DT * coupled[name]["G"]) for name in coupled
    }
    propagators.update({
        ("i", name): expm(-_PROBE_DT * independent[name]["G"]) for name in independent
    })
    z_pos = coupled["positive"]["z"]
    z_neg = coupled["negative"]["z"]
    matched = _matched_edges(z_pos, z_neg)
    ports = [
        (pair, endpoint, port)
        for pair, endpoint, port in _native_ports(coupled["positive"]["system"])
        if pair in matched
    ]
    ranked = []
    for pair, endpoint, port in ports:
        for steps in range(4, 13):
            direction, gain = _specific_direction(coupled, independent, port, steps, propagators)
            ranked.append((gain, pair, endpoint, port, steps, direction))
    ranked.sort(key=lambda row: -row[0])

    def cycle(history, direction, port, steps, strength, restore):
        system, H, z_ref = history["system"], history["H"], history["z"]
        if restore:
            system.set_gaussian_state(np.zeros(system.dim, dtype=complex), np.zeros_like(system.P_cl))
            system.z = np.array(z_ref, dtype=float, copy=True)
        spent = float(system.drive_impulse)
        system.drive(-system.mean)
        system.drive(strength * direction)
        system.evolve_for(steps * _PROBE_DT, _PROBE_DT, H=H)
        phase_amp = complex(np.vdot(port, system.mean))
        variance = float(system.predict_port_reading(port, 0.0, phase=0.0)["predictive_var"])
        system.drive(-system.mean)
        system.evolve_for(_SETTLE, 0.05, H=H)
        return phase_amp, variance, float(np.max(np.abs(system.z - z_ref))), float(system.drive_impulse - spent)

    def trajectory(direction, port, steps, strength, reads: int):
        for name in ("positive", "negative"):
            history = coupled[name]
            history["system"].set_gaussian_state(
                np.zeros(history["system"].dim, dtype=complex), np.zeros_like(history["system"].P_cl)
            )
            history["system"].z = np.array(history["z"], dtype=float, copy=True)
        separations = []
        variances = []
        costs = {"positive": [], "negative": []}
        lasting = 0.0
        phase = 0.0
        for _ in range(reads):
            amps = {}
            vars_ = {}
            for name in ("positive", "negative"):
                amp, var, shift, cost = cycle(coupled[name], direction, port, steps, strength, False)
                amps[name] = amp
                vars_[name] = var
                costs[name].append(cost)
                lasting = max(lasting, shift)
            delta = amps["positive"] - amps["negative"]
            if not separations:
                phase = float(np.angle(delta)) if delta != 0 else 0.0
            gap = math.sqrt(2.0) * float(np.real(np.exp(-1j * phase) * delta))
            separations.append(gap)
            variances.append(max(vars_.values()))
        return {
            "separations": separations,
            "variances": variances,
            "lasting": lasting,
            "phase": phase,
            "impulse": {name: float(np.mean(costs[name])) for name in costs},
        }

    best = None
    # The linear winner's neighborhood. Strength is cheap to compare once the direction is fixed,
    # and the cost is not monotone in it: the gap stops growing before the disturbance limit binds.
    for _, pair, endpoint, port, steps, direction in ranked[:2]:
        for strength in (2.0, 2.5, 3.0, 4.0):
            track = trajectory(direction, port, steps, strength, 6)
            if track["lasting"] > limit + 1e-9:
                continue
            shots = _information_reads(track["separations"], track["variances"], 0.05)
            prep = {
                "positive": coupled["positive"]["preparation_impulse"],
                "negative": coupled["negative"]["preparation_impulse"],
            }
            cost = {
                name: prep[name] + shots * track["impulse"][name] for name in prep
            }
            score = max(cost.values())
            if best is None or score < best["score"]:
                best = {
                    "score": score,
                    "pair": pair,
                    "endpoint": endpoint,
                    "port": port,
                    "steps": steps,
                    "direction": direction,
                    "strength": float(strength),
                    "track": track,
                    "shots": shots,
                    "cost": cost,
                    "prep": prep,
                }
    if best is None:
        raise RuntimeError("every conditional probe exceeds the disturbance limit")

    ind_amps = []
    ind_lasting = 0.0
    for name in ("positive", "negative"):
        amp, _, shift, _ = cycle(
            independent[name], best["direction"], best["port"], best["steps"], best["strength"], True
        )
        ind_amps.append(amp)
        ind_lasting = max(ind_lasting, shift)
    ind_sep = math.sqrt(2.0) * abs(ind_amps[0] - ind_amps[1])
    reset_pos = {**coupled["positive"], "z": np.zeros(len(z_pos))}
    reset_neg = {**coupled["negative"], "z": np.zeros(len(z_neg))}
    reset_amps = []
    for history in (reset_pos, reset_neg):
        amp, _, _, _ = cycle(history, best["direction"], best["port"], best["steps"], best["strength"], True)
        reset_amps.append(amp)
    reset_sep = math.sqrt(2.0) * abs(reset_amps[0] - reset_amps[1])

    seps = best["track"]["separations"]
    variances = best["track"]["variances"]
    per_read = (seps[-1] ** 2) / (2.0 * variances[-1])
    cumulative = 0.0
    for i in range(best["shots"]):
        sep = seps[i] if i < len(seps) else seps[-1]
        var = variances[i] if i < len(variances) else variances[-1]
        cumulative += (sep * sep) / (2.0 * var)
    sd = math.sqrt(variances[-1])
    settled = seps[-1]
    evidence = 0.0
    for i in range(best["shots"]):
        sep = seps[i] if i < len(seps) else seps[-1]
        var = variances[i] if i < len(variances) else variances[-1]
        evidence += (sep * sep) / (4.0 * var)
    repeated_error = 0.5 * math.erfc(math.sqrt(evidence) / math.sqrt(2.0))
    return {
        "apex_alpha": APEX_ALPHA,
        "loop_coupling": LOOP,
        "disturbance_limit": limit,
        "readout": "conditional-memory",
        "pair_index": best["pair"],
        "endpoint": best["endpoint"],
        "duration": best["steps"] * _PROBE_DT,
        "phase": best["track"]["phase"],
        "strength": best["strength"],
        "separation": seps[0],
        "settled_separation": settled,
        "measurement_sd": sd,
        "one_shot_error": sequence_error(seps[0], sd),
        "shots": best["shots"],
        "repeated_error": repeated_error,
        "tail_assumption": "hold the last measured gap fixed",
        "uniform_certificate_established": False,
        "per_read_log_likelihood_ratio": per_read,
        "sequential_log_likelihood_ratio": cumulative,
        "separations": seps,
        "lasting_disturbance": best["track"]["lasting"],
        "probe_impulse": best["track"]["impulse"],
        "preparation_impulse": best["prep"],
        "cost_for_error": best["cost"],
        "independent_separation": ind_sep,
        "independent_lasting": ind_lasting,
        "reset_separation": reset_sep,
        "z_positive": z_pos.tolist(),
        "z_negative": z_neg.tolist(),
    }


# Recorded conditional-memory benchmark (the return-drive sequential estimate of §6).
BENCHMARK_SHOTS = 344748


def _observe_update(system, H, direction, port, steps: int, strength: float, phase: float,
                    z: Optional[np.ndarray] = None,
                    mean: Optional[np.ndarray] = None) -> Dict[str, object]:
    """One same-memory cycle: probe write, evolve, homodyne update, then quiet settle.

    The homodyne is the legal passive tap at the predictive mean. It updates the field.
    No later drive puts the mean back by hand. Passing ``z`` starts from covariance zero.
    """
    if z is not None:
        start = np.zeros(system.dim, dtype=complex) if mean is None else np.array(mean, dtype=complex)
        system.set_gaussian_state(start, np.zeros_like(system.P_cl))
        system.z = np.array(z, dtype=float, copy=True)
    spent = float(system.drive_impulse)
    covariance = [float(np.linalg.norm(system.P_cl))]
    system.drive(strength * direction)
    covariance.append(float(np.linalg.norm(system.P_cl)))
    system.evolve_for(steps * _PROBE_DT, _PROBE_DT, H=H)
    covariance.append(float(np.linalg.norm(system.P_cl)))
    field_before_tap = float(np.linalg.norm(system.mean))
    pred = system.predict_port_reading(port, 0.0, phase=phase)
    obs = system.passive_port_observe(port, pred["y_pred"], zeta=0.0, phase=phase)
    covariance.append(float(np.linalg.norm(system.P_cl)))
    port_left = float(abs(np.vdot(system._port_direction(port), system.mean)))
    system.evolve_for(_SETTLE, 0.05, H=H)
    covariance.append(float(np.linalg.norm(system.P_cl)))
    return {
        "y": float(pred["y_pred"]),
        "variance": float(pred["predictive_var"]),
        "log_likelihood": float(obs["log_likelihood"]),
        "port_after_update": port_left,
        "impulse": float(system.drive_impulse - spent),
        "field_before_tap": field_before_tap,
        "mean_norm": float(np.linalg.norm(system.mean)),
        "covariance_norms": covariance,
        "z": system.z.copy(),
    }


def _jacobian(history, z_point, direction, port, steps, strength, phase) -> np.ndarray:
    """Derivative of the observe-settle map at ``z_point``."""
    step = 1e-4
    columns = []
    for i in range(len(z_point)):
        plus, minus = np.array(z_point, copy=True), np.array(z_point, copy=True)
        plus[i] += step
        minus[i] -= step
        zp = _observe_update(history["system"], history["H"], direction, port, steps, strength, phase, plus)["z"]
        zm = _observe_update(history["system"], history["H"], direction, port, steps, strength, phase, minus)["z"]
        columns.append((zp - zm) / (2.0 * step))
    return np.column_stack(columns)


def _gradient_y(history, z_point, direction, port, steps, strength, phase) -> np.ndarray:
    step = 1e-4
    base = _observe_update(history["system"], history["H"], direction, port, steps, strength, phase, z_point)["y"]
    grad = np.zeros(len(z_point))
    for i in range(len(z_point)):
        moved = np.array(z_point, copy=True)
        moved[i] += step
        grad[i] = (
            _observe_update(history["system"], history["H"], direction, port, steps, strength, phase, moved)["y"]
            - base
        ) / step
    return grad


def _field_decay_rates(system, z: np.ndarray, port: np.ndarray) -> Tuple[float, float]:
    """Smallest Rayleigh quotient of K(z), on the whole space and on the port's complement.

    The Hermitian part of K is affine in tanh(z_p), and the minimum eigenvalue of an affine
    family is concave in those parameters, so on a product box the minimum sits at a corner.
    """
    generator = system.generator(z)
    hermitian = 0.5 * (generator + generator.conj().T)
    full = float(np.linalg.eigvalsh(np.real(hermitian))[0])
    mode = system._port_direction(port)
    complement = np.eye(system.dim, dtype=complex) - np.outer(mode, mode.conj())
    compressed = complement.conj().T @ hermitian @ complement
    compressed = 0.5 * (compressed + compressed.conj().T)
    spectrum = np.linalg.eigvalsh(np.real(compressed))
    perp = min(float(value) for value in spectrum if value > 1e-8)
    return full, perp


def justify_conditional_acquisition(limit: float = DISTURBANCE_LIMIT) -> Dict[str, object]:
    """Measure the observe cycle and extrapolate under a sampled tail estimate."""
    coupled = {name: _prepare_history(name, LOOP) for name in ("positive", "negative")}
    independent = {name: _prepare_history(name, 0.0) for name in ("positive", "negative")}
    propagators = {("c", name): expm(-_PROBE_DT * coupled[name]["G"]) for name in coupled}
    propagators.update({("i", name): expm(-_PROBE_DT * independent[name]["G"]) for name in independent})
    port = next(
        vector for pair, endpoint, vector in _native_ports(coupled["positive"]["system"])
        if pair == 0 and endpoint == "f"
    )
    direction, _ = _specific_direction(coupled, independent, port, 8, propagators)
    written = {name: coupled[name]["z"].copy() for name in coupled}
    phase = 0.0

    def orbit(strength: float, steps: int, rounds: int, step_direction):
        for name in coupled:
            system = coupled[name]["system"]
            system.set_gaussian_state(np.zeros(system.dim, dtype=complex), np.zeros_like(system.P_cl))
            system.z = written[name].copy()
        rows = []
        for _ in range(rounds):
            out = {}
            for name in ("positive", "negative"):
                out[name] = _observe_update(
                    coupled[name]["system"], coupled[name]["H"], step_direction, port, steps, strength, phase
                )
            sep = out["positive"]["y"] - out["negative"]["y"]
            disturb = max(
                float(np.max(np.abs(out[name]["z"] - written[name]))) for name in out
            )
            rows.append({
                "separation": float(sep),
                "disturbance": disturb,
                "impulse": {name: out[name]["impulse"] for name in out},
                "variance": max(out[name]["variance"] for name in out),
                "log_likelihood": {name: out[name]["log_likelihood"] for name in out},
                "port_after_update": max(out[name]["port_after_update"] for name in out),
                "covariance": max(max(out[name]["covariance_norms"]) for name in out),
                "field_before_tap": {name: out[name]["field_before_tap"] for name in out},
                "mean_norm": {name: out[name]["mean_norm"] for name in out},
                "z": {name: out[name]["z"] for name in out},
            })
        return rows

    # Strength and wait, with the write rebuilt for that wait. Information per impulse
    # peaks before the disturbance cap binds.
    candidates = []
    for steps in (6, 8, 10):
        step_direction, _ = _specific_direction(coupled, independent, port, steps, propagators)
        for strength in (2.0, 2.5, 3.0):
            rows = orbit(strength, steps, 4, step_direction)
            if rows[-1]["disturbance"] > limit + 1e-9:
                continue
            info = (rows[-1]["separation"] ** 2) / (2.0 * rows[-1]["variance"])
            cost = max(rows[-1]["impulse"].values())
            candidates.append((info / cost, steps, strength, rows, step_direction))
    if not candidates:
        raise RuntimeError("no observe-cycle probe stays inside the disturbance cap")
    candidates.sort(key=lambda item: -item[0])
    benchmark_rows = orbit(2.5, 8, 6, direction)

    fixed = {name: benchmark_rows[-1]["z"][name].copy() for name in ("positive", "negative")}
    # One more application at the apparent fixed point, from a quiet field, is the residual.
    residuals = {}
    for name in ("positive", "negative"):
        image = _observe_update(
            coupled[name]["system"], coupled[name]["H"], direction, port, 8, 2.5, phase, fixed[name]
        )["z"]
        residuals[name] = float(np.linalg.norm(image - fixed[name]))
    fixed_point_residual = max(residuals.values())
    radii = [
        float(np.linalg.norm(benchmark_rows[0]["z"][name] - fixed[name]))
        for name in ("positive", "negative")
    ]
    # The region is the Euclidean ball around each fixed point that contains the first-read state.
    # Its radius also has to absorb the fixed-point residual under the contraction.
    region_radius = {}
    jacobians = {}
    gradients = {}
    for index, name in enumerate(("positive", "negative")):
        center = fixed[name]
        # Tail region: the ball that already contains the state after the first read.
        # The written memory is the measured initial condition, not a point of this ball.
        radius = max(radii[index], fixed_point_residual / 0.5, 1e-8)
        # The cube contains the Euclidean ball. A 3-by-3-by-3 grid includes every mixed corner.
        # Use adjacent secants to estimate the Jacobian's variation over half a cell diagonal.
        # The factor two is a heuristic allowance for variation between the grid samples.
        coords = np.linspace(-radius, radius, 3)
        shifts = np.array(np.meshgrid(coords, coords, coords, indexing="ij")).reshape(3, -1).T
        samples = [center + shift for shift in shifts]
        jac_at = []
        grad_at = []
        for point in samples:
            jac = _jacobian(coupled[name], point, direction, port, 8, 2.5, phase)
            jac_at.append(jac)
            grad_at.append(_gradient_y(coupled[name], point, direction, port, 8, 2.5, phase))
        cell = radius
        half_diagonal = 0.5 * math.sqrt(3.0) * cell
        neighbor_j = []
        neighbor_g = []
        for left in range(len(samples)):
            for right in range(left + 1, len(samples)):
                distance = float(np.linalg.norm(samples[left] - samples[right]))
                if distance <= 0.0 or distance > cell * math.sqrt(3.0) + 1e-15:
                    continue
                neighbor_j.append(float(np.linalg.norm(jac_at[left] - jac_at[right])) / distance)
                neighbor_g.append(float(np.linalg.norm(grad_at[left] - grad_at[right])) / distance)
        lipschitz_j = max(neighbor_j) if neighbor_j else 0.0
        lipschitz_g = max(neighbor_g) if neighbor_g else 0.0
        kappa_name = max(float(np.linalg.svd(jac, compute_uv=False)[0]) for jac in jac_at)
        kappa_name += 2.0 * lipschitz_j * half_diagonal
        gradient_bound = max(float(np.linalg.norm(grad)) for grad in grad_at)
        gradient_bound += 2.0 * lipschitz_g * half_diagonal
        jacobians[name] = kappa_name
        gradients[name] = gradient_bound
        region_radius[name] = radius
    kappa = max(jacobians.values())
    if not kappa < 1.0:
        raise RuntimeError("the sampled contraction estimate is not below one")
    if fixed_point_residual > (1.0 - kappa) * min(region_radius.values()):
        raise RuntimeError("the fixed-point residual exceeds the allowance from the sampled estimate")
    # Field decay sampled at the corners of a padded box around the measured memory states.
    pad = 0.05
    decay_full = []
    decay_perp = []
    for name in ("positive", "negative"):
        lo = np.minimum(written[name], fixed[name]) - pad
        hi = np.maximum(written[name], fixed[name]) + pad
        for signs in np.array(np.meshgrid(*([[0.0, 1.0]] * 3), indexing="ij")).reshape(3, -1).T:
            corner = lo + signs * (hi - lo)
            full, perp = _field_decay_rates(coupled[name]["system"], corner, port)
            decay_full.append(full)
            decay_perp.append(perp)
    lambda_full = min(decay_full)
    lambda_perp = min(decay_perp)
    if lambda_full <= 0.0 or lambda_perp <= 0.0:
        raise RuntimeError("the sampled field decay rate is not positive")
    read_time = 8 * _PROBE_DT
    mean_contraction = math.exp(-lambda_full * read_time) * math.exp(-lambda_perp * _SETTLE)
    # The scalar decay estimate gives a radius around zero. Also measure the frozen-generator
    # return at the apparent fixed point as a separate diagnostic.
    mean_law_radius = mean_contraction * 2.5 / (1.0 - mean_contraction)
    mean_gap_gain = math.sqrt(2.0) * math.exp(-lambda_full * read_time)
    mean_deviation = max(
        abs(benchmark_rows[0]["mean_norm"][name] - benchmark_rows[-1]["mean_norm"][name])
        for name in ("positive", "negative")
    )
    mean_return_norms = []
    for name in ("positive", "negative"):
        for point in (fixed[name],):
            mode = coupled[name]["system"]._port_direction(port)
            tap = np.eye(coupled[name]["system"].dim, dtype=complex) - np.outer(mode, mode.conj())
            generator = coupled[name]["system"]._drift_generator(point, coupled[name]["H"])
            composed = expm(-_SETTLE * generator) @ tap @ expm(-read_time * generator)
            mean_return_norms.append(float(np.linalg.svd(composed, compute_uv=False)[0]))
    mean_return_norm = max(mean_return_norms)
    if not mean_return_norm < 1.0:
        raise RuntimeError("the frozen-generator mean-return norm is not below one")
    mean_radius = max(mean_deviation, 1e-8)
    gap_slip = (
        gradients["positive"] * region_radius["positive"]
        + gradients["negative"] * region_radius["negative"]
        + 2.0 * mean_gap_gain * mean_radius
    )
    settled_gap = float(benchmark_rows[-1]["separation"])
    floor = settled_gap - gap_slip
    gap_ceiling = settled_gap + gap_slip
    fixed_disturb = max(float(np.max(np.abs(fixed[name] - written[name]))) for name in fixed)
    disturbance_ceiling = fixed_disturb + max(region_radius.values())
    if floor <= 0.0 or disturbance_ceiling > limit + 1e-9:
        raise RuntimeError("the sampled estimate does not keep a positive gap inside the cap")
    for row in benchmark_rows[1:]:
        if row["separation"] + 1e-9 < floor or row["disturbance"] - 1e-9 > disturbance_ceiling:
            raise RuntimeError("a measured tail read falls outside the sampled estimate")
    variance = float(benchmark_rows[-1]["variance"])
    z_thresh = math.sqrt(2.0) * float(erfcinv(0.1))
    evidence = (benchmark_rows[0]["separation"] ** 2) / (4.0 * benchmark_rows[0]["variance"])
    shots = 1
    while evidence < z_thresh * z_thresh:
        evidence += (floor * floor) / (4.0 * variance)
        shots += 1
        if shots > 5_000_000:
            raise RuntimeError("the floored gap does not reach 5% error")

    def gap_of(z_a, z_b) -> float:
        ya = _observe_update(
            coupled["positive"]["system"], coupled["positive"]["H"], direction, port, 8, 2.5, phase, z_a
        )["y"]
        yb = _observe_update(
            coupled["negative"]["system"], coupled["negative"]["H"], direction, port, 8, 2.5, phase, z_b
        )["y"]
        return float(ya - yb)

    retained_pos = written["positive"].copy()
    retained_neg = written["positive"].copy()
    retained_neg[0] = written["negative"][0]
    transmitted_pos = written["positive"].copy()
    transmitted_neg = written["negative"].copy()
    transmitted_neg[0] = written["positive"][0]
    retained_gap = gap_of(retained_pos, retained_neg)
    transmitted_gap = gap_of(transmitted_pos, transmitted_neg)

    ind_gap = float(
        _observe_update(
            independent["positive"]["system"], independent["positive"]["H"], direction, port, 8, 2.5, phase,
            independent["positive"]["z"],
        )["y"]
        - _observe_update(
            independent["negative"]["system"], independent["negative"]["H"], direction, port, 8, 2.5, phase,
            independent["negative"]["z"],
        )["y"]
    )
    reset_gap = gap_of(np.zeros(3), np.zeros(3))
    opt_rows = candidates[0][3]
    opt_info = (float(opt_rows[-1]["separation"]) ** 2) / (2.0 * float(opt_rows[-1]["variance"]))
    return {
        "benchmark_shots": BENCHMARK_SHOTS,
        "conditional_shots": shots,
        # 27-point grid + zero-mean slice is a sampled extrapolation, not a uniform coupled self-map.
        "uniform_certificate_established": False,
        "sampled_extrapolation": True,
        "contraction": kappa,
        "fixed_point_residual": fixed_point_residual,
        "region_radius": region_radius,
        "mean_radius": mean_radius,
        "mean_law_radius": mean_law_radius,
        "mean_return_norm": mean_return_norm,
        "field_decay_rate": lambda_full,
        "post_tap_decay_rate": lambda_perp,
        "separation_floor": floor,
        "separation_ceiling": gap_ceiling,
        "settled_separation": settled_gap,
        "disturbance_ceiling": disturbance_ceiling,
        "disturbance_limit": limit,
        "gap_slip": gap_slip,
        "covariance_max_abs": max(row["covariance"] for row in benchmark_rows),
        "optimization_scope": (
            "nine evaluations on the benchmark family only: pair 0, endpoint f, "
            "the conditional-specific write rebuilt at each wait; waits 0.12, 0.16 and 0.20; "
            "strengths 2, 2.5 and 3. Not a search over ports, phases, or other directions."
        ),
        "read_cost_ledger": {
            "probe_impulse": 2.5,
            "field_before_tap": max(benchmark_rows[-1]["field_before_tap"].values()),
            "observe_cycle": max(benchmark_rows[-1]["impulse"].values()),
            "hand_return_ledger": 2.5 + max(benchmark_rows[-1]["field_before_tap"].values()),
        },
        "measured_separations": [row["separation"] for row in benchmark_rows],
        "measured_disturbances": [row["disturbance"] for row in benchmark_rows],
        "port_after_update": max(row["port_after_update"] for row in benchmark_rows),
        "observation_log_likelihood": benchmark_rows[-1]["log_likelihood"],
        "retained_separation": retained_gap,
        "transmitted_separation": transmitted_gap,
        "independent_separation": ind_gap,
        "reset_separation": reset_gap,
        "optimized_strength": float(candidates[0][2]),
        "optimized_steps": int(candidates[0][1]),
        "optimized_duration": candidates[0][1] * _PROBE_DT,
        "optimized_separation": float(candidates[0][3][-1]["separation"]),
        "optimized_impulse": float(max(candidates[0][3][-1]["impulse"].values())),
        "optimized_disturbance": float(candidates[0][3][-1]["disturbance"]),
        "information_per_cost": float(candidates[0][0]),
        "per_read_log_likelihood_ratio": opt_info,
    }
