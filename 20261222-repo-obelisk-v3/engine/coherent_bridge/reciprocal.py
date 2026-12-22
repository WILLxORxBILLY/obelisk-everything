"""Reciprocal observation interface: prediction and correction through the same footprints.

For real footprint columns B (phi_i = sqrt(p_i)), G = B^T B, S = sqrt(G), Q = B G^{-1/2}.
The exterior keeps one complex amplitude vector a; the paired interior is x = Q a and the
native return is r = B^T x = S a. An event observes the real returns of a subset M of cells:

    forecast   y_hat = M Re(S a_-)
    innovation nu    = y - y_hat
    dual       v     = (R + eta M G M^T)^{-1} nu
    update     a_+   = a_- + eta S M^T v,    hence    delta x = Q delta a = eta B M^T v.

So an observed cell's corrected mismatch writes back into the interior through that cell's own
footprint. a_+ is the unique minimizer of
    (1 / 2 eta) |a - a_-|^2 + (1/2) |y - M Re(S a)|^2_{R^-1},
the imaginary quadrature is untouched (S is real), and the linear part of the update on Re a is
(I + eta S M^T R^-1 M S)^{-1}, so the correction is nonexpansive. A missing reading is an
empty mask, not a zero.

Provenance: the reciprocal interface of the shared conversation chatgpt:6b02e6bd and its bundle
(obelisk_symbiotic_interface, symbiotic_interface.py: ring-specialized, banded solve). This module
is the general-G version, so it runs on any Gram matrix, including density_pyramid's.
NumPy required. Theory: theory/dynamics/reciprocal-observer.md.
"""
from __future__ import annotations

import math
from typing import Dict, Hashable, Optional, Sequence

import numpy as np


class ReciprocalObserver:
    """Causal observer on a real footprint Gram matrix G (no qubits; classical software).

    State a is complex and never renormalized (magnitude can carry information).
    Between events it evolves under the coherent bridge, a -> exp((-damping - i omega sqrt(G)) dt) a.
    With `hamiltonian` H (Hermitian, compressed to supp(G)) it evolves as a -> exp(-damping dt - i H dt) a
    instead: the pairing-preserving generator K_H keeps the interior at x = Q a exactly
    (theory/dynamics/learned-hamiltonian-and-roughness.md section 1), so prediction and correction
    through the same footprints are unchanged.
    """

    def __init__(self, g: "np.ndarray", eta: float = 0.02, omega: float = 1.0, damping: float = 0.0,
                 tol: float = 1e-12, hamiltonian: Optional["np.ndarray"] = None) -> None:
        g = np.asarray(g, dtype=float)
        if g.ndim != 2 or g.shape[0] != g.shape[1] or not np.allclose(g, g.T, atol=1e-12):
            raise ValueError("G must be a real symmetric square matrix")
        w, v = np.linalg.eigh(0.5 * (g + g.T))
        if w.min() < -1e-10:
            raise ValueError("G must be positive semidefinite")
        w = np.clip(w, 0.0, None)
        self.g = 0.5 * (g + g.T)
        self.vecs = v
        self.active = w > tol
        # round-off eigenvalues (~1e-16) must not leak through S: inactive directions get exactly 0
        self.sqrt_vals = np.where(self.active, np.sqrt(w), 0.0)
        self.s = (v * self.sqrt_vals) @ v.T
        self.m = g.shape[0]
        self.eta, self.omega, self.damping = float(eta), float(omega), float(damping)
        self.state = np.zeros(self.m, dtype=complex)
        self.time: Optional[float] = None
        self.events: set = set()
        self.h_vals = None
        self.h_vecs = None
        if hamiltonian is not None:
            h = np.asarray(hamiltonian, dtype=complex)
            if h.shape != (self.m, self.m) or not np.allclose(h, h.conj().T, atol=1e-10):
                raise ValueError("the Hamiltonian must be Hermitian and match G")
            proj = (v * self.active) @ v.T
            h = proj @ (0.5 * (h + h.conj().T)) @ proj
            self.h_vals, self.h_vecs = np.linalg.eigh(h)

    # -- operators -------------------------------------------------------------------------

    def propagate(self, a: "np.ndarray", dt: float) -> "np.ndarray":
        if dt < 0 or self.damping < 0:
            raise ValueError("elapsed time and damping must be nonnegative")
        if dt == 0.0:
            return np.array(a, dtype=complex, copy=True)  # no elapsed time: exactly unchanged
        if self.h_vals is not None:
            phase = np.exp((-self.damping - 1j * self.h_vals) * dt)
            return self.h_vecs @ (phase * (self.h_vecs.conj().T @ a))
        phase = np.exp((-self.damping - 1j * self.omega * self.sqrt_vals) * dt)
        return self.vecs @ (phase * (self.vecs.T @ a))

    def real_returns(self, a: "np.ndarray") -> "np.ndarray":
        return (self.s @ a).real

    def g_inv_sqrt(self) -> "np.ndarray":
        inv = np.where(self.active, 1.0 / np.where(self.active, self.sqrt_vals, 1.0), 0.0)
        return (self.vecs * inv) @ self.vecs.T

    # -- one correction ---------------------------------------------------------------------

    def assimilate(self, prior: "np.ndarray", indices: Sequence[int], values: Sequence[float],
                   variance) -> Dict[str, "np.ndarray"]:
        idx = np.asarray(indices, dtype=int)
        y = np.asarray(values, dtype=float)
        var = np.broadcast_to(np.asarray(variance, dtype=float), idx.shape).copy()
        if self.eta <= 0 or np.any(var <= 0):
            raise ValueError("trust eta and reliability variances must be positive")
        if len(idx) != len(y) or len(np.unique(idx)) != len(idx) or np.any(idx < 0) or np.any(idx >= self.m):
            raise ValueError("each observed cell must appear once, with one value")
        if np.any(~np.isfinite(y)) or np.any(~np.isfinite(var)):
            raise ValueError("omit a missing reading from the mask; never encode it as a number")
        forecast = self.real_returns(prior)
        if len(idx) == 0:
            return {"posterior": np.array(prior, copy=True), "forecast": forecast, "indices": idx,
                    "innovation": np.empty(0), "dual": np.empty(0), "delta": np.zeros(self.m)}
        innovation = y - forecast[idx]
        system = np.diag(var) + self.eta * self.g[np.ix_(idx, idx)]
        dual = np.linalg.solve(system, innovation)
        delta = self.eta * self.s[:, idx] @ dual
        posterior = np.asarray(prior) + delta
        return {"posterior": posterior, "forecast": forecast, "indices": idx,
                "innovation": innovation, "dual": dual, "delta": delta}

    def interior_write(self, b: "np.ndarray", indices: Sequence[int], dual: "np.ndarray") -> "np.ndarray":
        """delta x = eta B M^T v: the correction written through the observed cells' own footprints."""
        return self.eta * np.asarray(b)[:, np.asarray(indices, dtype=int)] @ dual

    # -- timestamped events (staged, then committed) -----------------------------------------

    def prepare(self, time: float, indices, values, variance, event_id: Optional[Hashable] = None) -> Dict:
        if event_id is not None and event_id in self.events:
            raise ValueError("this event was already assimilated")
        t = float(time)
        if not math.isfinite(t):
            raise ValueError("event time must be finite")
        dt = 0.0 if self.time is None else t - self.time
        if dt < 0:
            raise ValueError("events must arrive in time order")
        prior = self.propagate(self.state, dt)
        out = self.assimilate(prior, indices, values, variance)
        if np.any(~np.isfinite(out["posterior"])):
            raise ValueError("non-finite update")
        out["time"] = t
        out["event_id"] = event_id
        return out

    def commit(self, prepared: Dict) -> Dict:
        self.state = prepared["posterior"]
        self.time = prepared["time"]
        if prepared["event_id"] is not None:
            self.events.add(prepared["event_id"])
        return prepared

    def update(self, time: float, indices, values, variance, event_id: Optional[Hashable] = None) -> Dict:
        return self.commit(self.prepare(time, indices, values, variance, event_id))


def observation_rank(g: "np.ndarray", sensors: Sequence[int], stages: Sequence[float], omega: float = 1.0,
                     rel_tol: float = 1e-10) -> int:
    """Rank of the map from the real state (Re a, Im a) to every reading Re((S e^{-i s omega sqrt G} a)_j).

    If a symmetry of the layout commutes with G and fixes every sensor, its odd subspace never
    reaches the sensors: no amount of feedback reveals it (8-cell ring: one sensor, rank 10 of 16).
    """
    g = np.asarray(g, dtype=float)
    w, v = np.linalg.eigh(0.5 * (g + g.T))
    sq = np.sqrt(np.clip(w, 0.0, None))
    s = (v * sq) @ v.T
    rows = []
    for st in stages:
        u = (v * np.exp(-1j * omega * st * sq)) @ v.T
        ms = (s @ u)[list(sensors)]
        rows.append(np.hstack([ms.real, -ms.imag]))
    sv = np.linalg.svd(np.vstack(rows), compute_uv=False)
    return int(np.sum(sv > sv[0] * rel_tol))


def fixed_share_weights(weights: Sequence[float], losses: Sequence[float], rate: float,
                        exploration: float) -> "np.ndarray":
    """Exponential-weights update with a uniform share (Herbster-Warmuth fixed share).

    pi_h <- pi_h exp(-rate l_h) / sum_j pi_j exp(-rate l_j), then (1 - eps) pi + eps / H.
    Weights are ordinary probabilities over separate hypotheses, not coherent amplitudes.
    """
    w = np.asarray(weights, dtype=float)
    loss = np.asarray(losses, dtype=float)
    if w.ndim != 1 or w.shape != loss.shape or np.any(w < 0) or not np.isclose(w.sum(), 1.0):
        raise ValueError("weights must be a probability vector matching the losses")
    if not 0.0 <= exploration < 1.0 or rate < 0:
        raise ValueError("need rate >= 0 and exploration in [0, 1)")
    with np.errstate(divide="ignore"):
        logw = np.log(w) - rate * loss
    logw -= np.max(logw)
    new = np.exp(logw)
    new /= new.sum()
    return (1.0 - exploration) * new + exploration / len(new)
