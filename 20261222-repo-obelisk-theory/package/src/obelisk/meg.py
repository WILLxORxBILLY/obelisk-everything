# SPDX-License-Identifier: MIT
"""ERA: not-settled. The record does not settle what this module rests on: whether goal-directedness toward a
declared utility is activation as the record defines it: W-082 defines activation by how strongly the actors
across the system recognize or observe A as a guiding reference, W-083 says it is system-general and that
coupling, regulation or rule use is not thereby activation, W-077 approves no particular measurement method,
and L2 stays supplied (W-055). No ruling says MEG is, or is not, a measure of that. Agent-written 2026-11-14
(tracker #231); it adopts and retires nothing. The current model is stated in theory/CURRENT-POSITION.md
(theory/current.md opens with it in plain words); this module's group and evidence are in package/ERAS.json.

Maximum entropy goal-directedness (MEG) for a finite deterministic MDP.

Source: MacDermott, Fox, Belardinelli and Everitt, "Measuring
Goal-Directedness" (arXiv 2412.04758), Definitions 3.2, 5.1, 5.2 and
Theorem 5.1. This is an L2 instrument an application may declare
(theory/THEORY.md section 5: the theory receives L2 and never computes it).

Declared choices (application level, not from the paper's defaults):

- Utility is earned on the state a decision produces: U_t = u(S_{t+1}).
  With the paper's U_t = u(S_t) the last decision of a finite window would be
  uninformative. This is a CID in which Pa(U_t) = {S_{t+1}}; the soft
  Q-recursion below is the Definition 5.2 recursion for that diagram.
- The window's decisions are scored by the trajectory average, which the
  paper states is an unbiased estimate of the policy expectation.
- The signed variant from the paper's footnote 4 is used: a window whose
  best rationality parameter is negative (behaviour explained by pessimising
  u) gets a negative signed value. The L2 map clips to [0, 1].
- The normalised value divides by log|D|, the per-decision upper bound from
  Proposition 3.2, so the result lies in [0, 1].

The module needs numpy (optional extra ``worlds``).
"""
from __future__ import annotations

import math
from dataclasses import dataclass

try:
    import numpy as np
except ImportError as exc:  # pragma: no cover
    raise ImportError("obelisk.meg needs numpy: install the 'worlds' extra.") from exc


@dataclass(frozen=True)
class FiniteMDP:
    """States 0..n_states-1, actions 0..n_actions-1, deterministic successor table."""

    successor: "np.ndarray"  # shape (n_states, n_actions), int
    utility: "np.ndarray"  # shape (n_states,), float: u(s)

    @property
    def n_states(self) -> int:
        return int(self.successor.shape[0])

    @property
    def n_actions(self) -> int:
        return int(self.successor.shape[1])


def soft_policy_logits(mdp: FiniteMDP, beta: float, horizon: int) -> list["np.ndarray"]:
    """Log of the soft-optimal policy at each step t = 0..horizon-1.

    Q_t(s, d) = u(succ(s, d)) + (1/beta) logsumexp_d' beta Q_{t+1}(succ(s, d), d')
    for t < horizon-1, and Q_{horizon-1}(s, d) = u(succ(s, d)).
    beta = 0 gives the uniform policy (Theorem 5.1).
    """
    next_u = mdp.utility[mdp.successor]  # (S, A)
    logs: list[np.ndarray] = []
    if beta == 0.0:
        uniform = np.full((mdp.n_states, mdp.n_actions), -math.log(mdp.n_actions))
        return [uniform] * horizon
    q_next = None
    for _ in range(horizon):
        if q_next is None:
            q = next_u.copy()
        else:
            soft_v = _logsumexp(beta * q_next, axis=1) / beta  # (S,)
            q = next_u + soft_v[mdp.successor]
        logits = beta * q
        log_pi = logits - _logsumexp(logits, axis=1)[:, None]
        logs.append(log_pi)
        q_next = q
    logs.reverse()  # logs[0] is the first decision of the window
    return logs


def _logsumexp(x: "np.ndarray", axis: int) -> "np.ndarray":
    m = x.max(axis=axis, keepdims=True)
    return (m + np.log(np.exp(x - m).sum(axis=axis, keepdims=True))).squeeze(axis)


def window_log_score(mdp: FiniteMDP, beta: float, states: list[int], actions: list[int]) -> float:
    """Mean log-probability the soft policy with this beta assigns to the window's decisions."""
    horizon = len(actions)
    logs = soft_policy_logits(mdp, beta, horizon)
    total = 0.0
    for t, (s, a) in enumerate(zip(states, actions)):
        total += float(logs[t][s, a])
    return total / horizon


@dataclass(frozen=True)
class MegReading:
    beta: float
    mean_log_prob: float
    meg_per_decision: float  # mean_log_prob + log|D|, in [0, log|D|]
    normalised: float  # meg_per_decision / log|D|, in [0, 1]
    signed: float  # normalised * sign(beta)
    l2: float  # clip(signed, 0, 1)


def meg_window(
    mdp: FiniteMDP,
    states: list[int],
    actions: list[int],
    beta_max: float = 60.0,
    iterations: int = 60,
) -> MegReading:
    """Signed, normalised MEG of one window of (state, decision) pairs.

    The predictive accuracy is concave in beta (paper, Section 5), so a
    golden-section search over [-beta_max, beta_max] finds its maximum.
    """
    if len(states) != len(actions) or not actions:
        raise ValueError("A window needs equal, non-empty state and action lists.")
    score = lambda b: window_log_score(mdp, b, states, actions)  # noqa: E731
    lo, hi = -beta_max, beta_max
    inv_phi = (math.sqrt(5.0) - 1.0) / 2.0
    c = hi - inv_phi * (hi - lo)
    d = lo + inv_phi * (hi - lo)
    fc, fd = score(c), score(d)
    for _ in range(iterations):
        if fc < fd:
            lo, c, fc = c, d, fd
            d = lo + inv_phi * (hi - lo)
            fd = score(d)
        else:
            hi, d, fd = d, c, fc
            c = hi - inv_phi * (hi - lo)
            fc = score(c)
    beta = (lo + hi) / 2.0
    best = score(beta)
    zero = score(0.0)
    if zero >= best:
        beta, best = 0.0, zero
    return _reading(mdp, beta, best)


class MegGrid:
    """Soft policies precomputed on a beta grid for one MDP and horizon.

    Windows of the same MDP share the grid. The grid search picks the best
    beta; a short golden-section search between its neighbours refines it.
    """

    def __init__(self, mdp: FiniteMDP, horizon: int, beta_max: float = 60.0, n_per_side: int = 20):
        self.mdp = mdp
        self.horizon = horizon
        positive = np.geomspace(0.05, beta_max, n_per_side)
        self.betas = np.concatenate([-positive[::-1], [0.0], positive])
        self.logs = [soft_policy_logits(mdp, float(b), horizon) for b in self.betas]

    def grid_scores(self, states: list[int], actions: list[int]) -> "np.ndarray":
        h = len(actions)
        if h > self.horizon:
            raise ValueError("Window longer than the grid horizon.")
        scores = np.zeros(len(self.betas))
        for i, logs in enumerate(self.logs):
            # A shorter window uses the last h steps of the horizon-length plan.
            offset = self.horizon - h
            scores[i] = sum(float(logs[offset + t][s, a]) for t, (s, a) in enumerate(zip(states, actions))) / h
        return scores

    def read(self, states: list[int], actions: list[int], refine: int = 16) -> MegReading:
        if len(states) != len(actions) or not actions:
            raise ValueError("A window needs equal, non-empty state and action lists.")
        scores = self.grid_scores(states, actions)
        i = int(scores.argmax())
        lo = float(self.betas[max(0, i - 1)])
        hi = float(self.betas[min(len(self.betas) - 1, i + 1)])
        score = lambda b: window_log_score(self.mdp, b, states, actions)  # noqa: E731
        inv_phi = (math.sqrt(5.0) - 1.0) / 2.0
        c = hi - inv_phi * (hi - lo)
        d = lo + inv_phi * (hi - lo)
        fc, fd = score(c), score(d)
        for _ in range(refine):
            if fc < fd:
                lo, c, fc = c, d, fd
                d = lo + inv_phi * (hi - lo)
                fd = score(d)
            else:
                hi, d, fd = d, c, fc
                c = hi - inv_phi * (hi - lo)
                fc = score(c)
        beta = (lo + hi) / 2.0
        best = score(beta)
        if scores[i] >= best:
            beta, best = float(self.betas[i]), float(scores[i])
        zero = float(scores[len(self.betas) // 2])
        if zero >= best:
            beta, best = 0.0, zero
        return _reading(self.mdp, beta, best)


def _reading(mdp: FiniteMDP, beta: float, best: float) -> MegReading:
    log_d = math.log(mdp.n_actions)
    meg = max(0.0, best + log_d)
    normalised = min(1.0, meg / log_d)
    signed = normalised * (1.0 if beta > 0 else (-1.0 if beta < 0 else 0.0))
    return MegReading(beta, best, meg, normalised, signed, max(0.0, min(1.0, signed)))


__all__ = ["FiniteMDP", "MegGrid", "MegReading", "meg_window", "soft_policy_logits", "window_log_score"]
