"""Random-restart search for the largest sampling overhead L(g) at fixed controls.

Supports the numerical statements in theory/acquisition/coactivity-overhead-bound.md. A search can
only give lower bounds on a supremum: a value above the two-mode law is a counterexample to it,
a value equal to it is evidence, not proof.

Run:  .venv/bin/python lab/coactivity_overhead_search/run.py      (about three minutes)
"""
from __future__ import annotations

import json
import math
import sys
from pathlib import Path

import numpy as np
from scipy.linalg import expm
from scipy.optimize import minimize

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))

from engine.coherent_bridge import coactivity_overhead as co  # noqa: E402


def _pair_from(x: np.ndarray, n: int) -> tuple:
    M = (x[:2 * n] + 1j * x[2 * n:4 * n]).reshape(n, 2)
    Q, _ = np.linalg.qr(M)
    return Q[:, 0], Q[:, 1]


def zero_coupling_search(eta: float, n: int, restarts: int, rng: np.random.Generator) -> float:
    """Maximize L(0) over levels in [-eta, eta] (two pinned at the ends) and orthonormal e, f."""

    def value(x: np.ndarray) -> float:
        levels = np.concatenate(([-eta], eta * np.tanh(x[:n - 2]), [eta]))
        e, f = _pair_from(x[n - 2:], n)
        return co.overhead_at_zero(levels, e, f)

    best = 0.0
    for r in range(restarts):
        x0 = rng.normal(size=5 * n - 2)
        if r % 2 == 0:  # structured start: near the two-mode optimum with small tails
            x0[:n - 2] = np.arctanh(np.linspace(-0.9, 0.9, n - 2)) if n > 2 else x0[:0]
            M = 0.2 * (rng.normal(size=(n, 2)) + 1j * rng.normal(size=(n, 2)))
            M[0, 0] += 1.0
            M[-1, 1] += 1.0
            x0[n - 2:] = np.concatenate([M.real.ravel(), M.imag.ravel()])
        res = minimize(lambda x: -value(x), x0, method="L-BFGS-B",
                       options=dict(maxiter=3000, maxfun=10 ** 6, ftol=1e-15, gtol=1e-10))
        best = max(best, -float(res.fun))
    return best


def general_search(g: float, eta: float, mu: float, n: int, restarts: int, rng: np.random.Generator) -> float:
    """Maximize L(g) over Hermitian H with spectrum inside [-eta, eta]; e, f are the first two axes."""
    e = np.zeros(n, dtype=complex)
    f = np.zeros(n, dtype=complex)
    e[0], f[1] = 1.0, 1.0
    iu = np.triu_indices(n, 1)
    m = len(iu[0])

    def value(x: np.ndarray) -> float:
        Z = np.zeros((n, n), dtype=complex)
        Z[iu] = x[n:n + m] + 1j * x[n + m:]
        U = expm(Z - Z.conj().T)
        H = (U * (eta * np.tanh(x[:n]))) @ U.conj().T
        return co.overhead(H, g, e, f, nu=mu)["L"]

    best = 0.0
    for _ in range(restarts):
        x0 = rng.normal(size=n + 2 * m) * (0.3 + 1.5 * rng.random())
        res = minimize(lambda x: -value(x), x0, method="L-BFGS-B", options=dict(maxiter=600))
        best = max(best, -float(res.fun))
    return best


def main() -> None:
    rng = np.random.default_rng(20261123)
    out = {"zero_coupling": [], "general": []}

    print("g = 0:  eta | best L/(1+eta^2) for n = 3, 4, 6 | U/(1+eta^2)")
    for eta in (1.0, 2.0, 2.5, 2.8, 2.9, 3.2, 5.0, 10.0, 30.0):
        s = 1.0 + eta * eta
        row = {"eta": eta, "upper_over_s": co.zero_coupling_upper(eta) / s, "best_over_s": {}}
        for n in (3, 4, 6):
            row["best_over_s"][str(n)] = zero_coupling_search(eta, n, 6, rng) / s
        out["zero_coupling"].append(row)
        print(f"  {eta:5.1f} | " + "  ".join(f"{row['best_over_s'][k]:.6f}" for k in ("3", "4", "6"))
              + f" | {row['upper_over_s']:.4f}", flush=True)

    print("g != 0 (n = 4):  g eta mu | best L | two-mode law | ancilla | best / two-mode")
    for g in (0.3, 0.6, 0.9):
        for eta in (0.3, 1.0, 3.0):
            for mu in (0.01, 1.0, 100.0):
                best = general_search(g, eta, mu, 4, 4, rng)
                law = co.two_mode_law(g, eta, mu)
                H, e, f = co.ancilla_family(eta)
                anc = co.overhead(H, g, e, f, nu=mu)["L"]
                out["general"].append({"g": g, "eta": eta, "mu": mu, "best": best, "two_mode_law": law,
                                       "ancilla": anc, "ratio": best / law})
                print(f"  {g} {eta} {mu} | {best:.5f} | {law:.5f} | {anc:.5f} | {best / law:.5f}", flush=True)

    out["constants"] = {"C_INF": co.C_INF, "ETA_CRIT": co.ETA_CRIT}
    (Path(__file__).parent / "results.json").write_text(json.dumps(out, indent=1) + "\n", encoding="utf-8")
    worst = max(r["ratio"] for r in out["general"])
    print(f"largest excess over the two-mode law on the g != 0 grid: {worst:.4f}")
    print(f"C_INF = {co.C_INF:.6f}, sqrt-threshold eta = {co.ETA_CRIT:.6f} = {math.sqrt(8):.6f}")


if __name__ == "__main__":
    main()
