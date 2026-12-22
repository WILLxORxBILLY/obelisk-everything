"""Complete-state saving, loading and continuation for ObeliskSystem, ConstitutiveMemorySystem and
ConstitutiveCoherentMixture (JSON-compatible dicts).

A saved state is the complete state X of canon fields_and_state 4.4 as this engine represents it:
the field moments (m, P_cl) on the WHOLE state space (cells and, with the apex realization, the interior-only
directions, cross-covariances included), plus the retained constitutive state (z, its extremes, step and
drive ledgers, declared re-attachments and interventions) and, for a mixture, every component's weight,
mean and covariance. The construction (cells, weights, quadrature, A reference) is saved too, and loading
REBUILDS it and refuses a mismatch: the reference fingerprint, the state dimension and the cell set must
agree. Nothing is projected away or re-normalized. Format tag: ``obelisk_state/1``. NumPy required.
"""
from __future__ import annotations

import json
import math
from typing import Dict, Optional

import numpy as np

FORMAT = "obelisk_state/1"


def _c(arr) -> Dict[str, list]:
    a = np.asarray(arr, dtype=complex)
    return {"re": a.real.tolist(), "im": a.imag.tolist()}


def _uc(d) -> np.ndarray:
    return np.asarray(d["re"], dtype=float) + 1j * np.asarray(d["im"], dtype=float)


def _noise_dict(pn) -> Optional[Dict[str, object]]:
    if pn is None:
        return None
    out: Dict[str, object] = {"source_kind": pn.source_kind, "label": pn.label}
    if pn.B_in is not None:
        out["B_in"] = _c(pn.B_in)
        out["rates"] = np.asarray(pn.rates, dtype=float).tolist()
    if pn.scalar_q is not None:
        out["scalar_q"] = float(pn.scalar_q)
    if pn.D_complex is not None:
        out["D_complex"] = _c(pn.D_complex)
    if pn.D_real is not None:
        out["D_real"] = np.asarray(pn.D_real, dtype=float).tolist()
    return out


def _noise_from(d):
    from .obelisk_system import ProcessNoise
    if d is None:
        return None
    kind = d["source_kind"]
    if kind == "declared_sources":
        return ProcessNoise.from_sources(_uc(d["B_in"]), d["rates"], label=d.get("label", ""))
    if kind == "distributed_innovation_prior":
        return ProcessNoise.distributed(float(d["scalar_q"]), label=d.get("label", "distributed_innovation_prior"))
    if kind == "complex_matrix":
        return ProcessNoise.from_complex_diffusion(_uc(d["D_complex"]), label=d.get("label", ""))
    if kind == "real_matrix":
        return ProcessNoise.from_real_diffusion(np.asarray(d["D_real"], float), label=d.get("label", ""))
    raise ValueError(f"unknown ProcessNoise kind {kind!r}")


def _construction(system) -> Dict[str, object]:
    ref = system.reference
    return {
        "axiom": system.axiom,
        "cells": [[c.a, c.b, c.theta, c.tangent_width, c.azimuth_width, c.inward_floor, c.inward_ratio]
                  for c in system.cells],
        "cell_weights": np.asarray(system.cell_weights, float).tolist(),
        "orders": list(system.orders),
        "coalesced_policy": system.coalesced_policy,
        "placement_source": system.placement_source,
        "tol": system.tol,
        "activation_tol": system.activation_tol,
        "excitation_capacity": system.excitation_capacity,
        "roughness_scale": system.roughness_scale,
        "reference": None if ref is None else ref.as_dict(),
        "reference_fingerprint": None if ref is None else ref.fingerprint(),
        "a_realization": system.telemetry.a_realization,
        "dim": system.dim,
    }


def _rebuild_kwargs(d: Dict[str, object]) -> Dict[str, object]:
    from .apex_engine import ApexReference
    from .smooth_profiles import SmoothCell
    ref = None
    if d["reference"] is not None:
        r = dict(d["reference"])
        r["apex_alpha"] = math.inf if r["apex_alpha"] == "inf" else float(r["apex_alpha"])
        r["resolution"] = tuple(r["resolution"])
        r["cutoff"] = tuple(r["cutoff"])
        r["quadrature"] = tuple(r["quadrature"])
        ref = ApexReference(**r)
        if ref.fingerprint() != d["reference_fingerprint"]:
            raise ValueError("saved reference fingerprint does not match its declaration")
    rs = d["roughness_scale"]
    return {
        "axiom": d["axiom"],
        "cells": [SmoothCell(a=c[0], b=c[1], theta=c[2], tangent_width=c[3], azimuth_width=c[4],
                             inward_floor=c[5], inward_ratio=c[6]) for c in d["cells"]],
        "cell_weights": d["cell_weights"],
        "orders": tuple(d["orders"]),
        "coalesced_policy": d["coalesced_policy"],
        "placement_source": d["placement_source"],
        "tol": d["tol"],
        "activation_tol": d["activation_tol"],
        "excitation_capacity": d.get("excitation_capacity"),
        "roughness_scale": rs,
        "reference": ref,
    }


def _check_rebuilt(system, d: Dict[str, object]) -> None:
    if system.dim != int(d["dim"]):
        raise ValueError(f"rebuilt state dimension {system.dim} != saved {d['dim']}: different representation")
    if system.telemetry.a_realization != d["a_realization"]:
        raise ValueError("rebuilt A realization differs from the saved one")


def system_state(system) -> Dict[str, object]:
    return {"format": FORMAT, "kind": "ObeliskSystem", "construction": _construction(system),
            "mean": _c(system.mean), "P_cl": np.asarray(system.P_cl, float).tolist(),
            "running_H": _c(system._running_H)}


def _restore_running_hamiltonian(system, state: Dict[str, object]) -> None:
    if "running_H" not in state:
        return  # Earlier obelisk_state/1 files used the construction default.
    saved = state["running_H"]
    real = np.asarray(saved["re"], dtype=float)
    imaginary = np.asarray(saved["im"], dtype=float)
    shape = (system.dim, system.dim)
    if real.shape != shape or imaginary.shape != shape:
        raise ValueError("saved running_H must match the rebuilt representation")
    h = real + 1j * imaginary
    if not np.isfinite(h).all() or not np.allclose(h, h.conj().T, rtol=1e-12, atol=1e-12):
        raise ValueError("saved running_H must be a finite Hermitian matrix")
    system._running_H = h


def load_system(d: Dict[str, object]):
    from .obelisk_system import ObeliskSystem
    if d.get("format") != FORMAT or d.get("kind") != "ObeliskSystem":
        raise ValueError("not an ObeliskSystem state")
    s = ObeliskSystem(**_rebuild_kwargs(d["construction"]))
    _check_rebuilt(s, d["construction"])
    s.set_gaussian_state(_uc(d["mean"]), np.asarray(d["P_cl"], float))
    _restore_running_hamiltonian(s, d)
    return s


def memory_state(system) -> Dict[str, object]:
    out = system_state(system)
    out["kind"] = "ConstitutiveMemorySystem"
    out["memory"] = {
        "pairs": [[p.e, p.f] for p in system.pairs], "k0": system.k0, "memory_coupling": system.memory_coupling,
        "k_perp": system.k_perp, "loop_coupling": system.loop_coupling, "port_basis": system.port_basis,
        "R_bg": None if system.R_bg is None else _c(system.R_bg),
        "noise_reference": _noise_dict(system.noise_reference),
        "reference_H": None if system.reference_H is None else _c(system.reference_H),
        "z": system.z.tolist(), "z_min": system.z_min.tolist(), "z_max": system.z_max.tolist(),
        "constitutive_steps": int(system.constitutive_steps),
        "drive_energy": system.drive_energy, "drive_impulse": system.drive_impulse,
        "drive_delta_eta": system.drive_delta_eta,
        "reattachments": json.loads(json.dumps(system.reattachments, default=float)),
        "interventions": json.loads(json.dumps(system.interventions, default=float)),
    }
    return out


def load_memory(d: Dict[str, object]):
    from .constitutive_memory import ConstitutiveMemorySystem
    if d.get("format") != FORMAT or d.get("kind") != "ConstitutiveMemorySystem":
        raise ValueError("not a ConstitutiveMemorySystem state")
    mem = d["memory"]
    s = ConstitutiveMemorySystem(
        pairs=[tuple(p) for p in mem["pairs"]], k0=mem["k0"], memory_coupling=mem["memory_coupling"],
        k_perp=mem["k_perp"], loop_coupling=float(mem.get("loop_coupling", 0.0)),
        port_basis=mem["port_basis"],
        R_bg=None if mem["R_bg"] is None else _uc(mem["R_bg"]),
        noise_reference=_noise_from(mem["noise_reference"]),
        reference_H=None if mem["reference_H"] is None else _uc(mem["reference_H"]),
        **_rebuild_kwargs(d["construction"]))
    _check_rebuilt(s, d["construction"])
    s.set_gaussian_state(_uc(d["mean"]), np.asarray(d["P_cl"], float))
    _restore_running_hamiltonian(s, d)
    s.z = np.asarray(mem["z"], float)
    s.z_min = np.asarray(mem["z_min"], float)
    s.z_max = np.asarray(mem["z_max"], float)
    s.constitutive_steps = int(mem["constitutive_steps"])
    s.drive_energy, s.drive_impulse, s.drive_delta_eta = (mem["drive_energy"], mem["drive_impulse"],
                                                          mem["drive_delta_eta"])
    s.reattachments = list(mem["reattachments"])
    s.interventions = list(mem["interventions"])
    return s


def mixture_state(mix) -> Dict[str, object]:
    comps = [{"label": repr(c.label), "log_weight": float(c.log_weight), "mean": _c(c.mean),
              "P_cl": np.asarray(c.P_cl, float).tolist()} for c in mix.mixture._comps]
    return {"format": FORMAT, "kind": "ConstitutiveCoherentMixture", "constitutive": memory_state(mix.constitutive),
            "components": comps}


def load_mixture(d: Dict[str, object]):
    from .constitutive_mixture import ConstitutiveCoherentMixture
    if d.get("format") != FORMAT or d.get("kind") != "ConstitutiveCoherentMixture":
        raise ValueError("not a ConstitutiveCoherentMixture state")
    cm = load_memory(d["constitutive"])
    comps = d["components"]
    lw = np.array([c["log_weight"] for c in comps], float)
    w = np.exp(lw - lw.max())
    w = w / w.sum()
    mix = ConstitutiveCoherentMixture(cm, weights=w.tolist(), means=[_uc(c["mean"]) for c in comps],
                                      covariances=[np.asarray(c["P_cl"], float) for c in comps],
                                      labels=[c["label"] for c in comps])
    for comp, c in zip(mix.mixture._comps, comps):  # exact log-weights, not the re-normalized floats
        comp.log_weight = float(c["log_weight"])
    mix._sync_constitutive_moments()
    mix.constitutive.z = cm.z.copy()
    return mix


def dumps(d: Dict[str, object]) -> str:
    return json.dumps(d)


def loads(text: str) -> Dict[str, object]:
    return json.loads(text)
