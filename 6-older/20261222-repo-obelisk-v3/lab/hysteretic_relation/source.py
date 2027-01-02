"""Independent source: a 6-mass chain whose (2, 3) link is a Bouc-Wen hysteretic element.

Not generated from G, the profiles, or ConstitutiveMemorySystem's potential. Standard structural-dynamics
hysteresis (Bouc 1967, Wen 1976):

    F_23 = k_c [alpha_bw D + (1 - alpha_bw) h],   D = x_3 - x_2,
    dh/dt = A dD/dt - beta |dD/dt| |h|^(n-1) h - gamma dD/dt |h|^n.

After a large one-sided loading h stays near +-A/(beta + gamma). A small probe then sees a tangent link
stiffness that depends on h and on the probe's direction, so the cross-response from one side of the link
to the other carries the loading history. NumPy only.
"""
from __future__ import annotations

from dataclasses import dataclass, field

import numpy as np

N_MASS = 6
DRIVES = (1, 4)            # velocity-kick actuators, one on each side of the hysteretic link
SENSORS = (0, 2, 3, 5)     # velocity sensors (at rest they read 0 whatever the history: memory shows only under probing)
SIGMA = 0.02               # sensor noise sd
DT_OBS = 0.3               # time between observation steps
SUB = 30                   # RK4 substeps per observation step


@dataclass
class Params:
    # Fixed by the source-only identifiability gate (gate.py), before any model existed.
    k_ground: float = 0.1
    k_link: float = 1.0
    c_damp: float = 0.4
    k_c: float = 1.0
    alpha_bw: float = 0.05
    A: float = 1.0
    beta: float = 0.9
    gamma: float = 0.5
    n: float = 1.0


@dataclass
class State:
    x: np.ndarray = field(default_factory=lambda: np.zeros(N_MASS))
    v: np.ndarray = field(default_factory=lambda: np.zeros(N_MASS))
    h: float = 0.0


def _rhs(x, v, h, p: Params, force):
    f = -p.k_ground * x - p.c_damp * v + force
    for i in range(N_MASS - 1):
        if i == 2:
            d = x[3] - x[2]
            fl = p.k_c * (p.alpha_bw * d + (1 - p.alpha_bw) * h)
        else:
            fl = p.k_link * (x[i + 1] - x[i])
        f[i] += fl
        f[i + 1] -= fl
    dd = v[3] - v[2]
    ah = abs(h)
    dh = p.A * dd - p.beta * abs(dd) * ah ** (p.n - 1) * h - p.gamma * dd * ah ** p.n
    return v, f, dh


def advance(s: State, p: Params, duration: float, force=None, sub_dt: float = DT_OBS / SUB) -> State:
    force = np.zeros(N_MASS) if force is None else np.asarray(force, float)
    steps = max(1, int(round(duration / sub_dt)))
    dt = duration / steps
    x, v, h = s.x.copy(), s.v.copy(), float(s.h)
    for _ in range(steps):
        k1 = _rhs(x, v, h, p, force)
        k2 = _rhs(x + 0.5 * dt * k1[0], v + 0.5 * dt * k1[1], h + 0.5 * dt * k1[2], p, force)
        k3 = _rhs(x + 0.5 * dt * k2[0], v + 0.5 * dt * k2[1], h + 0.5 * dt * k2[2], p, force)
        k4 = _rhs(x + dt * k3[0], v + dt * k3[1], h + dt * k3[2], p, force)
        x = x + dt / 6 * (k1[0] + 2 * k2[0] + 2 * k3[0] + k4[0])
        v = v + dt / 6 * (k1[1] + 2 * k2[1] + 2 * k3[1] + k4[1])
        h = h + dt / 6 * (k1[2] + 2 * k2[2] + 2 * k3[2] + k4[2])
    return State(x, v, h)


def kick(s: State, drive: int, u: float) -> State:
    v = s.v.copy()
    v[DRIVES[drive]] += u
    return State(s.x.copy(), v, s.h)


def condition(s: State, p: Params, amplitude: float, side: int, ramp: float = 15.0, hold: float = 10.0,
              settle: float = 60.0, n_ramp: int = 60) -> State:
    """Hidden conditioning: a force on one drive mass ramped up quasi-statically, held, ramped back down,
    then a passive settle. Slow unloading avoids the ringing that would wipe the hysteresis variable."""
    force = np.zeros(N_MASS)
    for k in range(1, n_ramp + 1):
        force[DRIVES[side]] = amplitude * k / n_ramp
        s = advance(s, p, ramp / n_ramp, force)
    s = advance(s, p, hold, force)
    for k in range(n_ramp - 1, -1, -1):
        force[DRIVES[side]] = amplitude * k / n_ramp
        s = advance(s, p, ramp / n_ramp, force)
    return advance(s, p, settle)


def read(s: State, rng=None) -> np.ndarray:
    y = s.v[list(SENSORS)].copy()
    return y if rng is None else y + rng.normal(scale=SIGMA, size=len(SENSORS))


def probe_response(s: State, p: Params, drive: int, u: float, window: int = 5, rng=None):
    """Kick one drive, then read every sensor for `window` observation steps; returns (window, 4) and the state."""
    s = kick(s, drive, u)
    out = []
    for _ in range(window):
        s = advance(s, p, DT_OBS)
        out.append(read(s, rng))
    return np.array(out), s
