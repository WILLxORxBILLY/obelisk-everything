"""Operable certified finite-model reduction for one fixed native A-configuration.

Binds the lab `CERTIFIED_FINITE_MODEL` verdict (N=96 → r=62, public horizon [0,1])
to a callable reduced trajectory whose public error budgets are the certified totals.

This is the operable floor: port mean / covariance / write / memory stay inside the
proved budgets relative to the fixed 96D finite model. Resolved-space / continuum
error remains separate (see lab results `with_resolved_space_error`).

The optional rank-60 chart replays the paired-witness certificate.
"""
from __future__ import annotations

import json
from dataclasses import dataclass
from operator import index
from pathlib import Path
from typing import Dict, Optional, Tuple

import numpy as np

REPO_ROOT = Path(__file__).resolve().parents[2]
LAB = REPO_ROOT / "lab" / "native_finite_model_certificate"
CERT_RESULTS = LAB / "results.json"
PAIRED_RESULTS = LAB / "paired_witness_62_to_60_results.json"


@dataclass(frozen=True)
class PublicErrorBudget:
    """Certified public-class error budgets on the declared horizon."""

    port_mean: float
    port_covariance: float
    write_statistic: float
    shared_memory: float
    conditional_KL_sum: float
    horizon: float
    status: str
    r: int
    N: int

    def as_dict(self) -> Dict[str, float]:
        return {
            "port_mean": self.port_mean,
            "port_covariance": self.port_covariance,
            "write_statistic": self.write_statistic,
            "shared_memory": self.shared_memory,
            "conditional_KL_sum": self.conditional_KL_sum,
        }

    def clears(self, tol: float = 1e-3, kl_tol: float = 1e-4) -> bool:
        return (
            self.status == "CERTIFIED_FINITE_MODEL"
            and self.port_mean <= tol
            and self.port_covariance <= tol
            and self.write_statistic <= tol
            and self.shared_memory <= tol
            and self.conditional_KL_sum <= kl_tol
        )


def _paired_budget(cert: dict) -> PublicErrorBudget:
    if cert["status"] != "CERTIFIED_FINITE_MODEL":
        raise RuntimeError("Rank-60 paired certificate has not cleared")
    bounds = {key: float(value["upper"])
              for key, value in cert["triangle_exact_models"].items()}
    return PublicErrorBudget(
        **bounds, conditional_KL_sum=float(cert["conditional_kl_96_to_60"]["upper"]),
        horizon=float(cert["witness_validation_by_rank"]["60"]["horizon"]),
        status=cert["status"], r=60, N=96,
    )


def load_certified_budget(path: Optional[Path] = None, *, rank: int = 62) -> PublicErrorBudget:
    """Load the certified public budgets for rank 62 or the paired rank-60 chart."""
    if rank == 60:
        return _paired_budget(json.loads((path or PAIRED_RESULTS).read_text()))
    if rank != 62:
        raise ValueError(f"Unsupported certified rank {rank}")
    data = json.loads((path or CERT_RESULTS).read_text())
    return _public_budget(data["validated_certificate_N96_to_r62"])


def _public_budget(cert: dict) -> PublicErrorBudget:
    if cert["status"] != "CERTIFIED_FINITE_MODEL":
        raise RuntimeError(f"Expected CERTIFIED_FINITE_MODEL, got {cert['status']}")
    pub = cert["public_total"]
    return PublicErrorBudget(
        port_mean=float(pub["port_mean"]["upper"]),
        port_covariance=float(pub["port_covariance"]["upper"]),
        write_statistic=float(pub["write_statistic"]["upper"]),
        shared_memory=float(pub["shared_memory"]["upper"]),
        conditional_KL_sum=float(cert["conditional_KL_sum"]["upper"]),
        horizon=float(cert["horizon"]),
        status=cert["status"],
        r=int(cert["dimensions"]["r_real"]),
        N=int(cert["dimensions"]["N_real"]),
    )


@dataclass
class CertifiedReducedTrajectory:
    """Reduced RK4 trajectory on the certified chart plus its public error budget."""

    t: np.ndarray
    port_mean: np.ndarray
    port_cov: np.ndarray
    write: np.ndarray
    memory: np.ndarray
    budget: PublicErrorBudget
    r: int
    meta: Dict[str, object]


def _operate_rank60(horizon: float, n_steps: int) -> CertifiedReducedTrajectory:
    cert = json.loads(PAIRED_RESULTS.read_text())
    budget = _paired_budget(cert)
    if not budget.clears():
        raise RuntimeError("Rank-60 certificate exceeds the public tolerances")
    if horizon != budget.horizon or n_steps != cert["witness_validation_by_rank"]["60"]["steps"]:
        raise ValueError("Rank 60 requires the certified horizon and step schedule")

    import run_native_verification as nv
    from run_paired_witness_62_to_60 import identity_chart, witness_sha256
    from run_spectral_62_to_60 import build_composed_62_to_60

    if (nv.sha256_file(nv.PKG_ZIP) != cert["package_zip_sha256"]
            or nv.sha256_file(CERT_RESULTS) != cert["parent_results_sha256"]):
        raise RuntimeError("Rank-60 certificate inputs changed")
    _, _, model = build_composed_62_to_60()
    W = model["W_full"]
    chart = identity_chart(model, model["J_r"], model["V_r"],
                           W.T @ model["mean0"], W.T @ model["F0"])
    witness, _ = nv.generate_proposal_and_diagnostic_full(
        chart, observations=np.array(cert["observation_values"]))
    if witness_sha256(witness) != cert["witness_sha256_by_rank"]["60"]:
        raise RuntimeError("Rank-60 replay differs from the validated witness")
    return CertifiedReducedTrajectory(
        t=witness["t"], port_mean=witness["ms"], port_cov=witness["Ps"],
        write=witness["q"], memory=witness["z"], budget=budget, r=60,
        meta={
            "certificate": str(PAIRED_RESULTS), "status": budget.status, "N": budget.N,
            "public_error_budget": budget.as_dict(), "operable": True,
            "theory": "theory/dynamics/port-supported-finite-model.md",
        },
    )


def operate_certified_native(
    horizon: float = 1.0,
    n_steps: int = 200,
    *,
    rank: int = 62,
) -> CertifiedReducedTrajectory:
    """Run a certified reduced native model and attach proved public budgets.

    Builds the same fixed ConstitutiveMemorySystem / ApexReference configuration
    used by the lab certificate, evolves the reduced chart, and returns port
    observables together with the CERTIFIED_FINITE_MODEL error budget.

    The budget is a proved bound on the public output difference from the 96D model
    on [0,1] with the certificate's observation schedule. It is not re-proved here;
    this function *operates* the certified object.
    """
    n_steps = index(n_steps)
    if rank == 60:
        import sys
        if str(LAB) not in sys.path:
            sys.path.insert(0, str(LAB))
        return _operate_rank60(horizon, n_steps)
    if rank != 62:
        raise ValueError(f"Unsupported certified rank {rank}")
    data = json.loads(CERT_RESULTS.read_text())
    cert = data["validated_certificate_N96_to_r62"]
    budget = _public_budget(cert)
    if horizon != budget.horizon or n_steps != cert["steps"]:
        raise ValueError(
            "Rank 62 requires the certified horizon and step schedule "
            f"({budget.horizon}, {cert['steps']} steps)"
        )
    if not budget.clears():
        raise RuntimeError("Certified budget does not clear public tolerances")

    from lab.native_finite_model_certificate import run_native_verification as nv

    model = nv.extract_native_finite_model(nv.build_native_system())
    if model["r"] != budget.r:
        raise RuntimeError("Reduced model rank differs from the certificate")

    # Replay the certified observations through the same reduced RK4 path the checker used.
    observations = data["diagnostic_full_96D_vs_reduced_62D"]["event_y"]
    witness, _ = nv.generate_proposal_and_diagnostic_full(model, observations=observations)
    event_times = [event["time"] for event in cert["events"]]
    if not np.array_equal(witness["t"], np.linspace(0.0, horizon, n_steps + 1)):
        raise RuntimeError("Replay partition differs from the certified partition")
    if not np.array_equal(witness["event_times"], event_times):
        raise RuntimeError("Replay observations differ from the certified schedule")

    return CertifiedReducedTrajectory(
        t=witness["t"],
        port_mean=witness["ms"],
        port_cov=witness["Ps"],
        write=witness["q"],
        memory=witness["z"],
        budget=budget,
        r=budget.r,
        meta={
            "certificate": str(CERT_RESULTS),
            "status": budget.status,
            "N": budget.N,
            "public_error_budget": budget.as_dict(),
            "operable": True,
            "observation_times": event_times,
            "sharper_r60_certificate": str(PAIRED_RESULTS),
            "theory": "theory/dynamics/port-supported-finite-model.md",
        },
    )


def smoke_operate() -> Tuple[bool, Dict[str, object]]:
    """Fast operable smoke: budget clears and reduced trajectory runs."""
    traj = operate_certified_native()
    budget = traj.budget
    ok = budget.clears() and traj.port_mean.shape[0] == 201 and traj.r == 62
    return ok, {
        "budget": budget.as_dict(),
        "clears_1e-3": budget.clears(),
        "r": traj.r,
        "n_samples": int(traj.t.size),
        "final_memory": float(traj.memory[-1]),
        "meta": traj.meta,
    }
