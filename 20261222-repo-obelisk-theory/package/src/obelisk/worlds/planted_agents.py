# SPDX-License-Identifier: MIT
"""ERA: not-settled. The record does not settle what this module rests on: the same as meg.py (whether MEG
measures activation as W-082 defines it), and what an agent is in the fixed-place picture: the text says an
agent drives what is expressed across cells and is not itself a cell, and does not yet say what one agent
containing another means; this module's agent acts on the sorting array, which the sorting world maps to
moving cells. Agent-written 2026-11-14 (tracker #231); it adopts and retires nothing. The current model is
stated in theory/CURRENT-POSITION.md (theory/current.md opens with it in plain words); this module's group and
evidence are in package/ERAS.json.

World W3: planted agents with a known pull toward A, for L2 recovery (rung 2).

The environment is a finite deterministic MDP (here the intact sorting MDP,
obelisk.worlds.sorting.build_mdp). The agent is planted, not measured:

- a myopic softmax toward A: pi(d | s) ∝ exp(beta · u(succ(s, d))), with a
  planted rationality beta ≥ 0 and a planted utility u (A's utility, or a
  different A's utility for the wrong-A group);
- mixed with noise: with probability eps the decision is uniform at random.

beta = 0 or eps = 1 is a random walk. The planted agent is myopic (horizon 1)
on purpose: the MEG instrument plans over the window's horizon, so the
planted policy is not in the instrument's own model family. Recovery of the
rank order of beta is therefore a real test, not an identity.

Needs numpy (optional extra ``worlds``).
"""
from __future__ import annotations

from dataclasses import dataclass

try:
    import numpy as np
except ImportError as exc:  # pragma: no cover
    raise ImportError("obelisk.worlds.planted_agents needs numpy: install the 'worlds' extra.") from exc

from obelisk.meg import FiniteMDP


@dataclass(frozen=True)
class PlantedAgent:
    beta: float
    noise: float  # eps in [0, 1]
    utility: "np.ndarray"  # the utility this agent is pulled by (A's, or another A's)

    def policy(self, mdp: FiniteMDP, state: int) -> "np.ndarray":
        next_u = self.utility[mdp.successor[state]]
        if self.beta == 0.0:
            soft = np.full(mdp.n_actions, 1.0 / mdp.n_actions)
        else:
            logits = self.beta * next_u
            logits = logits - logits.max()
            soft = np.exp(logits)
            soft /= soft.sum()
        return (1.0 - self.noise) * soft + self.noise / mdp.n_actions


def simulate_agent(mdp: FiniteMDP, agent: PlantedAgent, start: int, steps: int, rng: "np.random.Generator") -> tuple[list[int], list[int]]:
    """States (length steps + 1) and decisions (length steps) of the planted agent."""
    states = [start]
    actions: list[int] = []
    s = start
    for _ in range(steps):
        a = int(rng.choice(mdp.n_actions, p=agent.policy(mdp, s)))
        actions.append(a)
        s = int(mdp.successor[s, a])
        states.append(s)
    return states, actions


__all__ = ["PlantedAgent", "simulate_agent"]
