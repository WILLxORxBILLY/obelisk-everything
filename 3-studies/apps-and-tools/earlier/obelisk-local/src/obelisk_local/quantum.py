"""Bounded finite quantum experiments. No files, executable expressions or callbacks."""

from __future__ import annotations

from fractions import Fraction
from itertools import combinations
from math import comb, isfinite, pi

import numpy as np

from .boundary import Invalid
from .recovery import recover


def _obj(properties, *required):
    return {
        "type": "object",
        "properties": properties,
        "required": list(required),
        "additionalProperties": False,
    }


def _number(lo, hi, kind="number"):
    return {"type": kind, "minimum": lo, "maximum": hi}


def _list(items, lo, hi):
    return {"type": "array", "items": items, "minItems": lo, "maxItems": hi}


def _bounded(x, low, high):
    if type(x) not in (float, int) or not low <= x <= high or not isfinite(x):
        raise Invalid("Expected a finite number within the declared range")
    return float(x)


def _int(x, low, high):
    if type(x) is not int or not low <= x <= high:
        raise Invalid("Expected an integer within the declared range")
    return x


def _items(x, low, high):
    if type(x) is not list or not low <= len(x) <= high:
        raise Invalid(f"Expected a list of length {low} to {high}")
    return x


def _scalar(x):
    if type(x) is list:
        re, im = _items(x, 2, 2)
        return complex(_bounded(re, -100, 100), _bounded(im, -100, 100))
    return _bounded(x, -100, 100)


_D = 16
_TOL = 1e-10
_REAL = _number(-100, 100)
_ENTRY = {"anyOf": [_REAL, _list(_REAL, 2, 2)]}
_MATRIX = _list(_list(_ENTRY, 1, _D), 1, _D)
_STEP = {
    "anyOf": [
        _obj({"unitary": _MATRIX}, "unitary"),
        _obj({"kraus": _list(_MATRIX, 1, 8)}, "kraus"),
        _obj({"fold": _MATRIX}, "fold"),
        _obj({"hamiltonian": _MATRIX, "time": _number(-100, 100)}, "hamiltonian", "time"),
    ]
}
_LABEL = {
    "anyOf": [
        {"type": "string", "minLength": 1, "maxLength": 80},
        _number(-(2**53 - 1), 2**53 - 1, "integer"),
        {"type": "boolean"},
    ]
}
_QUANTUM = _obj(
    {
        "states": {
            **_list(_MATRIX, 1, 16),
            "description": "Trace-one density matrices. Entries are numbers or [real,imag].",
        },
        "targets": {
            **_list(_LABEL, 1, 16),
            "description": "One target label per state. Default is a unique label per state.",
        },
        "probes": {**_list(_MATRIX, 1, 16), "description": "Separate binary effects E with 0 <= E <= I."},
        "steps": {
            **_list(_STEP, 0, 12),
            "description": "Unitary, Kraus channel, involution fold, or Hamiltonian and time.",
        },
        "digits": {
            **_number(0, 9, "integer"),
            "description": "Decimal places retained for probability records, default 8.",
        },
        "return_states": {
            "type": "boolean",
            "description": "Include final matrices, up to 512 total entries.",
        },
    },
    "states",
    "probes",
)


def _matrix(data, dim=None):
    n = len(_items(data, 1, _D))
    if dim is not None and n != dim:
        raise Invalid("All matrix dimensions must match")
    return np.array([[_scalar(x) for x in _items(row, n, n)] for row in data], dtype=complex)


def _small(x):
    return float(np.linalg.norm(x, ord=2)) <= _TOL


def _hermitian(x):
    if not _small(x - x.conj().T):
        raise Invalid("Expected a Hermitian matrix")
    return (x + x.conj().T) / 2


def _positive(x, *, trace_one):
    x = _hermitian(x)
    spectrum = np.linalg.eigvalsh(x)
    if spectrum[0] < -_TOL or spectrum[-1] > 1 + _TOL:
        raise Invalid("State and effect spectra must lie in [0,1]")
    if trace_one and abs(x.trace() - 1) > _TOL:
        raise Invalid("Density matrix must have trace one")
    return x


def _channel(step, dim):
    eye = np.eye(dim)
    if step.keys() == {"unitary"}:
        ops = [_matrix(step["unitary"], dim)]
    elif step.keys() == {"kraus"}:
        ops = [_matrix(k, dim) for k in _items(step["kraus"], 1, 8)]
    elif step.keys() == {"fold"}:
        v = _hermitian(_matrix(step["fold"], dim))
        if not _small(v @ v - eye):
            raise Invalid("The folding operator must be an involution")
        # Keep the exact half outside the products so 0.5 stays on its bin edge.
        return [eye, v], 0.5
    elif step.keys() == {"hamiltonian", "time"}:
        energy, basis = np.linalg.eigh(_hermitian(_matrix(step["hamiltonian"], dim)))
        t = _bounded(step["time"], -100, 100)
        ops = [(basis * np.exp(-1j * t * energy)) @ basis.conj().T]
    else:
        raise Invalid("Unknown channel or mixed channel types")
    if not _small(sum(k.conj().T @ k for k in ops) - eye):
        raise Invalid("Expected a unitary or trace-preserving Kraus operators")
    return ops, 1.0


def _entropy(spectrum):
    p = np.clip(spectrum, 0.0, 1.0)
    p = p[p > 0]
    return float(-p @ np.log2(p))


def _binary_entropy(values):
    # Compute in nats, converting the difference to bits in _stage.
    x = np.clip(values, 0.0, 1.0)
    y = 1 - x
    return -(x * np.log(np.maximum(x, 1e-300)) + y * np.log(np.maximum(y, 1e-300)))


def _recovery(states, probabilities, labels, digits):
    # A declared quantizer defines an equivalence relation. Pairwise closeness
    # would not be transitive, so it cannot define a decoder on record classes.
    scale = 10**digits
    records = np.floor(probabilities * scale + 0.5).astype(np.int64)
    out = recover({"records": records.tolist(), "targets": labels})
    out["records"] = records.tolist()
    out["min_cross_target_probability_gap_linf"] = min(
        (
            float(np.max(np.abs(probabilities[i] - probabilities[j])))
            for i, j in combinations(range(len(labels)), 2)
            if out["target_ids"][i] != out["target_ids"][j]
        ),
        default=None,
    )
    out["min_distance_to_rounding_boundary"] = float(
        np.min(np.abs((probabilities * scale) % 1 - 0.5)) / scale
    )
    if out["collision"] is not None:
        a, b = out["collision"]
        out["witness_trace_distance"] = float(np.sum(np.abs(np.linalg.eigvalsh(states[a] - states[b]))) / 2)
    return out


def _single_copy(states, target_ids):
    # For any perfectly separating POVM, each state lies in the 1-eigenspace
    # of its target effect and the kernel of every other target effect.
    # Conversely orthogonal target supports admit projectors onto their spans.
    overlap = np.einsum("aij,bji->ab", states, states).real
    candidates = [
        (float(overlap[i, j]), i, j)
        for i, j in combinations(range(len(states)), 2)
        if target_ids[i] != target_ids[j]
    ]
    value, i, j = max(candidates, default=(0.0, None, None))
    result = {
        "max_cross_target_overlap": value,
        "pair": [i, j] if i is not None else None,
        "orthogonal_supports_within_tolerance": value <= _TOL,
        "tolerance": _TOL,
    }
    if len(set(target_ids)) == 2:
        # Uniform prior over supplied preparations. For effect E the gain over
        # always choosing target 1 is tr(E delta), maximized on positive modes.
        signs = np.where(np.asarray(target_ids) == 0, 1.0, -1.0)
        delta = np.einsum("a,aij->ij", signs, states) / len(states)
        result["optimal_binary_success_probability"] = min(
            1.0, float((1.0 + np.sum(np.abs(np.linalg.eigvalsh(delta)))) / 2)
        )
    return result


def _stage(states, probes, labels, digits):
    ps = np.clip(np.einsum("sij,pji->sp", states, probes).real, 0.0, 1.0)
    entropies = [_entropy(np.linalg.eigvalsh(rho)) for rho in states]
    mean_entropy = _entropy(np.linalg.eigvalsh(states.mean(axis=0)))
    probe_info = (_binary_entropy(ps.mean(axis=0)) - _binary_entropy(ps).mean(axis=0)) / np.log(2.0)
    audit = _recovery(states, ps, labels, digits)
    return {
        "probabilities": ps.tolist(),
        "state_entropy_bits": entropies,
        "holevo_bits": float(mean_entropy - np.mean(entropies)),
        "binary_probe_information_bits": probe_info.tolist(),
        "recovery": audit,
        "single_copy": _single_copy(states, audit["target_ids"]),
    }


def quantum(data):
    raw = _items(data["states"], 1, 16)
    n = len(_items(raw[0], 1, _D))
    digits = _int(data.get("digits", 8), 0, 9)
    targets = _items(data.get("targets", [str(i) for i in range(len(raw))]), len(raw), len(raw))
    if not all(
        (type(t) is str and 1 <= len(t) <= 80) or (type(t) is int and abs(t) < 2**53) or type(t) is bool
        for t in targets
    ):
        raise Invalid("Targets must be short strings, safe integers or booleans")
    if data.get("return_states") and len(raw) * n * n > 512:
        raise Invalid("At most 512 final matrix entries can be returned")
    steps = _items(data.get("steps", []), 0, 12)
    effects = _items(data["probes"], 1, 16)
    if len(raw) * len(effects) * (len(steps) + 1) > 1024:
        raise Invalid("At most 1024 state-probe-stage combinations")
    states = np.array([_positive(_matrix(s, n), trace_one=True) for s in raw])
    probes = np.array([_positive(_matrix(e, n), trace_one=False) for e in effects])
    stages = [_stage(states, probes, targets, digits)]
    for step in steps:
        ops, factor = _channel(step, n)
        states = factor * sum(k @ states @ k.conj().T for k in ops)
        stages.append(_stage(states, probes, targets, digits))
    result = {
        "dimension": n,
        "uniform_prior": True,
        "digits": digits,
        "stages": stages,
        "scope": "Numerical recovery of target labels from rounded ensemble probabilities on supplied states.",
    }
    if data.get("return_states"):
        result["final_states"] = np.stack((states.real, states.imag), axis=-1).tolist()
    return result


_LOOP = {
    **_list(_MATRIX, 1, 96),
    "description": "Equal-rank orthogonal projectors, starting at the base. Closure added automatically.",
}
_HOLONOMY = _obj({"loop": _LOOP, "second_loop": _LOOP}, "loop")


def _projector(data, dim=None):
    p = _hermitian(_matrix(data, dim))
    if not _small(p @ p - p) or p.trace().real < 0.5:
        raise Invalid("Expected a nonzero orthogonal projector")
    return p


def _transport(loop, base, frame):
    if not _small(_projector(loop[0], len(base)) - base):
        raise Invalid("Both loops must begin at the same projector")
    f = frame
    minimum = 1.0
    # engine/unitary/wilczek_zee_holonomy.py, holonomy_loop. A singular
    # overlap has no unique polar transporter, so refuse that input.
    for raw in loop[1:] + [loop[0]]:
        p = _projector(raw, len(base))
        if round(p.trace().real) != frame.shape[1]:
            raise Invalid("Projector rank changed along the loop")
        u, s, vh = np.linalg.svd(p @ f, full_matrices=False)
        minimum = min(minimum, float(s[-1]))
        if minimum <= 1e-7:
            raise Invalid("Singular or ill-conditioned transport. Refine the path")
        f = u @ vh
    w = frame.conj().T @ f
    return w, {
        "eigenphases_radians": sorted(np.angle(np.linalg.eigvals(w)).tolist()),
        "min_overlap_singular_value": minimum,
        "unitarity_error": float(np.linalg.norm(w.conj().T @ w - np.eye(len(w)), 2)),
    }


def holonomy(data):
    loop = _items(data["loop"], 1, 96)
    base = _projector(loop[0])
    e, v = np.linalg.eigh(base)
    frame = v[:, e > 0.5]
    w, first = _transport(loop, base, frame)
    _, control = _transport([loop[0]], base, frame)
    result = {
        "rank": frame.shape[1],
        "loop": first,
        "constant_projector_control": control,
        "scope": "Discrete SVD polar transport on supplied subspaces. No continuum or spectral-gap claim.",
    }
    if "second_loop" in data:
        w2, second = _transport(_items(data["second_loop"], 1, 96), base, frame)
        result["second_loop"] = second
        result["commutator_norm"] = float(np.linalg.norm(w @ w2 - w2 @ w, 2))
    return result


_RETENTION = _obj({"d": _number(1, 14, "integer"), "k": _number(0, 14, "integer")}, "d", "k")


def retention(data):
    """Integer-grid optimization of engine/information/clifford_retention.py."""
    d = _int(data["d"], 1, 14)
    k = _int(data["k"], 0, d)
    grid = list(range(-d, d + 1, 2))
    weights = [comb(d, j) for j in range(d + 1)]
    best = None
    for roots in combinations(grid, k):
        values = [1] * (d + 1)
        for r in roots:
            values = [v * (t - r) for t, v in zip(grid, values)]
        if max(values) <= 0:
            values = [-v for v in values]
        if min(values) < 0:
            continue
        mass = [v * weight for v, weight in zip(values, weights)]
        score = Fraction(sum(t * m for t, m in zip(grid, mass)), d * sum(mass))
        if best is None or score > best[0]:
            best = score, roots, mass
    if best is None:
        raise Invalid("No admissible grid vertex")
    score, roots, mass = best
    m = d // 2
    defect = (Fraction((2 * m + 1) * comb(2 * m, m), 4**m) - 1) / 2
    return {
        "d": d,
        "k": k,
        "max_visibility": str(score),
        "roots": list(roots),
        "grid": grid,
        "grid_probabilities": [str(Fraction(x, sum(mass))) for x in mass],
        "first_order_forgetting_defect": str(defect),
        "scope": "Exact Clifford sign-grid k-root optimization. The defect is for first-order forgetting.",
    }


_SEAM = _obj(
    {
        "bond": _number(0.0, 1.0),
        "left_temperature": _number(0.125, 100.0),
        "right_temperature": _number(0.125, 100.0),
        "modes": _number(64, 16384, "integer"),
    },
    "bond",
    "left_temperature",
    "right_temperature",
)


def seam(data):
    from ._native.seam.tunnelling_controls import seam_observables

    bond = _bounded(data["bond"], 0, 1)
    left = _bounded(data["left_temperature"], 0.125, 100)
    right = _bounded(data["right_temperature"], 0.125, 100)
    n = _int(data.get("modes", 1024), 64, 16384)
    k = (np.arange(n) + 0.5) * pi / n
    numer = 4 * bond**2 * np.sin(k) ** 2
    transmission = numer / ((1 - bond**2) ** 2 + numer)
    # Independent complex wave amplitude and a deterministic gauge phase.
    z = np.exp(2j * k)
    amp = bond * (1 - z) / (1 - bond**2 * z)
    gauge = np.exp(1j * 0.375)
    current, sigma, info, err, _, _ = seam_observables(transmission, k, left, right)
    eq = seam_observables(transmission, k, left, left)
    return {
        "modes": n,
        "mean_transmission": float(np.mean(transmission)),
        "heat_current": current,
        "entropy_production": sigma,
        "mutual_information_rate": info,
        "max_splitting_error": float(err),
        "thermal_identity_error": abs(sigma - (1 / right - 1 / left) * current),
        "gauge_transmission_error": float(np.max(np.abs(np.abs(gauge * amp) ** 2 - transmission))),
        "equal_temperature_control": {
            "heat_current": eq[0],
            "entropy_production": eq[1],
            "mutual_information_rate": eq[2],
        },
        "scope": "Numerical weak-bond free-fermion scattering, midpoint quadrature. Entropy in nats.",
    }


_APEX = _obj(
    {
        "alpha": {"anyOf": [_number(-20.0, 20.0), {"type": "string", "enum": ["friedrichs"]}]},
        "cells": {
            **_list(_list(_number(-7.0, 7.0), 3, 3), 1, 16),
            "description": "Native cell triples [a,b,theta_radians], 0 <= b < a < 1.",
        },
        "prepare": _number(0, 15, "integer"),
        "times": _list(_number(0.0, 10.0), 1, 16),
        "theta_flow": _number(-10.0, 10.0),
    },
    "alpha",
    "cells",
    "prepare",
    "times",
)


def apex(data):
    from ._native.unitary.apex_engine import ApexReference
    from ._native.unitary.obelisk_system import ObeliskSystem
    from ._native.unitary.smooth_profiles import SmoothCell

    cells = []
    for triple in _items(data["cells"], 1, 16):
        a, b, theta = _items(triple, 3, 3)
        a = _bounded(a, 0, 1)
        b = _bounded(b, 0, 1)
        if not b < a < 1 or a - b <= 1e-12:
            raise Invalid("Native cells require 0 <= b < a < 1 with a-b > 1e-12")
        cells.append(SmoothCell(a, b, _bounded(theta, -7, 7)))
    port = _int(data["prepare"], 0, len(cells) - 1)
    times = [_bounded(t, 0, 10) for t in _items(data["times"], 1, 16)]
    theta_flow = _bounded(data.get("theta_flow", 0), -10, 10)
    finite = data["alpha"] != "friedrichs"
    alpha = _bounded(data["alpha"], -20, 20) if finite else float("inf")
    # Match the resolved representation used for the v6 holonomy probe.
    ref = ApexReference(alpha, "explicit local input", resolution=(4, 6), window=80)
    try:
        system = ObeliskSystem("A", cells, reference=ref)
        h = system.build_hamiltonian(theta_flow=theta_flow)
        energy, basis = np.linalg.eigh(h)
        ports = np.stack([system.native_port(i) for i in range(len(cells))])
        initial = basis.conj().T @ ports[port]
        states = basis @ (initial[:, None] * np.exp(-1j * np.outer(energy, times)))
        rows = np.abs(ports.conj() @ states).T ** 2
        interior = np.sum(abs(states[len(cells) :]) ** 2, axis=0)
        norm_errors = np.abs(np.sum(abs(states) ** 2, axis=0) - 1.0)
    except (np.linalg.LinAlgError, ArithmeticError, ValueError) as exc:
        raise Invalid("Apex representation failed numerical checks for these cells") from exc
    if not np.isfinite(rows).all() or not np.isfinite(interior).all() or max(norm_errors) > 1e-8:
        raise Invalid("Apex evolution failed numerical checks")
    return {
        "alpha": data["alpha"],
        "resolution": [4, 6],
        "window": 80,
        "dimension": system.dim,
        "times": times,
        "native_port_probabilities": np.clip(rows, 0.0, 1.0).tolist(),
        "interior_only_probability": np.clip(interior, 0.0, 1.0).tolist(),
        "orthonormality_error": system.apex.reduction["orthonormality_defect"],
        "max_norm_error": float(max(norm_errors)),
        "scope": "Numerical ApexReference Hamiltonian. Each port is a separate, possibly overlapping binary probe.",
    }


TOOLS = {
    "quantum": (
        "Evolve density matrices through channels. Test target recovery from rounded Born probabilities and compute entropy, probe information and Holevo information.",
        _QUANTUM,
        quantum,
    ),
    "quantum_holonomy": (
        "Transport a frame around one or two projector loops and measure the commutator. Entries are real or [real,imag].",
        _HOLONOMY,
        holonomy,
    ),
    "quantum_retention": (
        "Optimize exact Clifford sign-grid visibility with d generators and retention order k <= d.",
        _RETENTION,
        retention,
    ),
    "quantum_seam": (
        "Compute weak-bond quantum transport, entropy splitting, and equilibrium controls.",
        _SEAM,
        seam,
    ),
    "quantum_apex": (
        "Evolve a native Obelisk port on the resolved cone with an explicit apex boundary condition. Cell indices start at zero.",
        _APEX,
        apex,
    ),
}


_SHADOW = _obj(
    {"hamiltonian": _MATRIX, "start": _number(0, 100), "end": _number(0, 100)}, "hamiltonian", "start", "end"
)


def shadow(data):
    from ._native.unitary.stochastic_kw import stochastic_map

    h = _hermitian(_matrix(data["hamiltonian"]))
    t1 = _bounded(data["start"], 0, 100)
    t2 = _bounded(data["end"], t1, 100)
    earlier = stochastic_map(t1, h)
    later = stochastic_map(t2, h)
    ratio = np.linalg.cond(earlier)
    result = {
        "earlier_shadow": earlier.tolist(),
        "later_shadow": later.tolist(),
        "scope": "Numerical factorization of two column-stochastic shadows of one Hamiltonian.",
    }
    if not isfinite(ratio) or ratio > 1e7:
        result["verdict"] = "inconclusive"
        result["reason"] = "Earlier shadow is singular or poorly conditioned"
        return result
    divider = np.linalg.solve(earlier.T, later.T).T
    i, j = np.unravel_index(np.argmin(divider), divider.shape)
    tolerance = max(1e-9, float(ratio) * 1e-12)
    column_error = float(np.max(np.abs(divider.sum(axis=0) - 1.0)))
    error = float(np.max(np.abs(divider @ earlier - later)))
    if max(error, column_error) > tolerance:
        verdict = "inconclusive"
    elif divider[i, j] < -tolerance:
        verdict = "negative_entry"
    else:
        verdict = "stochastic_within_tolerance"
    result.update(
        verdict=verdict,
        divider=divider.tolist(),
        min_entry=float(divider[i, j]),
        min_entry_index=[int(i), int(j)],
        tolerance=tolerance,
        condition_number=float(ratio),
        max_column_sum_error=column_error,
        max_composition_error=error,
    )
    return result


_ISING = _obj({"sites": _number(2, 6, "integer")}, "sites")


def ising(data):
    from ._native.unitary import stochastic_kw as kw

    n = _int(data["sites"], 2, 6)
    d = kw.kramers_wannier(n)
    h = kw.critical_ising(n)
    parity = np.eye(2**n) + kw.eta(n)
    return {
        "sites": n,
        "dimension": 2**n,
        "defect_rank": int(np.linalg.matrix_rank(d)),
        "shadow_rank": int(np.linalg.matrix_rank(np.abs(d) ** 2)),
        "uniform_shadow_error": float(np.max(abs(np.abs(d) ** 2 - 2.0 ** (-n)))),
        "hamiltonian_commutator_error": float(np.max(abs(h @ d - d @ h))),
        "fusion_error": float(np.max(abs(d.conj().T @ d - parity))),
        "translated_square_error": float(np.max(abs(d @ d - parity @ kw.translation(n)))),
        "scope": "Numerical periodic critical Ising chain and Kramers-Wannier defect.",
    }


_POLARITY = _obj(
    {"sectors": _number(3, 32, "integer"), "u": _number(0, 10), "v": _number(0.01, 10)}, "sectors", "u", "v"
)


def polarity(data):
    from ._native.unitary import topological_polarity as tp

    m = _int(data["sectors"], 3, 32)
    u = _bounded(data["u"], 0, 10)
    v = _bounded(data["v"], 0.01, 10)
    if v - u <= 1e-4 * v:
        raise Invalid("Require u < v and a resolved relative gap above 0.0001")
    phases = []
    q0 = g0 = None
    for sign in (0, 1, -1):
        bridge = tp.polarized_ring_bridge(m, u, v, sign)
        q, g = tp.polar_isometry(bridge)
        if sign == 0:
            q0, g0 = q, g
        forward = np.zeros_like(bridge)
        backward = np.zeros_like(bridge)
        forward[-1, 0], backward[0, -1] = bridge[-1, 0], bridge[0, -1]
        bridge[-1, 0] = bridge[0, -1] = 0.0
        winding = tp.companion_winding_number(bridge, forward, backward)
        contour = tp.contour_winding_number(bridge, forward, backward, grid=128)
        phases.append(
            {
                "polarity": sign,
                "winding": winding,
                "contour_winding": contour,
                "gram_difference": float(np.linalg.norm(g - g0)),
                "polar_difference": float(np.linalg.norm(q - q0)),
            }
        )
    return {
        "sectors": m,
        "phases": phases,
        "scope": "Numerical comparison of three bridge polarities with one overlap Gram matrix.",
    }


_BOUNDARY = _list(_number(-2, 2), 2, 25)
_WAVE = _obj(
    {
        "boundary_u": _BOUNDARY,
        "boundary_v": _BOUNDARY,
        "du": _number(0.001, 0.25),
        "dv": _number(0.001, 0.25),
        "mass_squared": _number(0, 4),
        "coupling": _number(0, 4),
    },
    "boundary_u",
    "boundary_v",
    "du",
    "dv",
)


def wave(data):
    from ._native.unitary import lightcone_phi4 as lc

    bu, bv = ([_bounded(x, -2, 2) for x in _items(data[key], 2, 25)] for key in ("boundary_u", "boundary_v"))
    if bu[0] != bv[0]:
        raise Invalid("Boundary values at the origin must coincide")
    step = (
        _bounded(data["du"], 0.001, 0.25),
        _bounded(data["dv"], 0.001, 0.25),
        _bounded(data.get("mass_squared", 1.0), 0, 4),
        _bounded(data.get("coupling", 0.5), 0, 4),
    )
    try:
        with np.errstate(over="raise", invalid="raise", divide="raise"):
            field = lc.solve(bv, bu, *step)
            residual = lc.scheme_residual(field, *step)
            energy = lc.stress_energy_residual(field, *step)
    except (FloatingPointError, RuntimeError) as exc:
        raise Invalid("Field solver did not converge within the numerical budget") from exc
    return {
        "field": field.tolist(),
        "max_discrete_residual": float(residual),
        "max_stress_energy_residual": float(energy),
        "scope": "Classical numerical phi^4 field on a null grid, indexed [u][v].",
    }


TOOLS.update(
    {
        "quantum_shadow": (
            "Test stochastic divisibility of the squared unitary entries at two times. Hamiltonian entries are real or [real,imag].",
            _SHADOW,
            shadow,
        ),
        "quantum_ising": (
            "Compare the native Kramers-Wannier defect and its phase-blind shadow on a periodic Ising chain.",
            _ISING,
            ising,
        ),
        "quantum_polarity": (
            "Test Gram blindness and winding on three polarized ring bridges with 0 <= u < v.",
            _POLARITY,
            polarity,
        ),
        "quantum_wave": (
            "Solve the native classical nonlinear phi^4 field on two supplied light-cone boundaries.",
            _WAVE,
            wave,
        ),
    }
)
