# SPDX-License-Identifier: MIT
"""Likelihood-side forward model and decision rules for the identifiability protocol (tracker #27).

The *generating* side of the protocol is the package (obelisk.flow.run through
obelisk.worlds.flow_world.generate_flow_world), pinned by blob id. This module is the
*observer's* model: it predicts, from a noisy place, where a lone cell would be under each
hypothesised drawing, and scores the noisy records against those predictions. It never sees the
generating drawing, the un-noised places or the world object; its inputs are noisy places,
the declared blur sigma and the declared record interval.

A lone cell's law is a two-variable flow in (r, h) (its azimuth is conserved exactly by the
package's lone-cell branch), so the forward model integrates in (r, h) with the package's own
arithmetic: the lone-cell central difference of ``regions.gap_one_cell`` (step 1e-6), the
explicit midpoint step, ``max_step`` 0.005, ``surface_fraction`` 0.1, the floor and ``h_max``
rules, the per-step move bound (shorten dt until the midpoint velocity's move is within the reach,
up to 30 times) and the landing interpolation, copied from obelisk.flow at blob 694ee7f4f492.

One declared substitution (PROTOCOL §5.2): under the sector, wherever any of the four difference
points lies beyond distance sqrt(2) from the top point (where the package falls back to quadrature,
about 1.6 ms per evaluation), the gradient is read from a precomputed grid of the package's own
gradient, in coordinates (q, h) with q = sqrt(departure), interpolated by tensor-product cubic
Lagrange on the four nearest nodes. Everywhere else the gradient is the package's closed form.

Standard library only (/usr/bin/python3 3.9).
"""
from __future__ import annotations

import bisect
import json
import math
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "20261023-flow-tent-default"))
import _load  # noqa: F401,E402
from obelisk.regions import gap_one_cell  # noqa: E402

FD = 1e-6            # the package's lone-cell difference step (flow.gradient, fd_step None)
MAX_STEP = 0.005     # FlowSetting default
SURFACE_FRACTION = 0.1
LAND_TOL = 1e-9
H_MAX = 0.999
SQRT2 = math.sqrt(2.0)
STEP_BOUND_ITERATIONS = 30   # flow.STEP_BOUND_ITERATIONS
DRAWINGS = ("tent", "sector", "sweep")


# ---- gradient ------------------------------------------------------------------

def exact_grad(r: float, h: float, drawing: str) -> tuple[float, float]:
    """The package's lone-cell gradient (flow.gradient, lone branch), in (r, h)."""
    step = FD
    h_hi, h_lo = min(H_MAX, h + step), max(0.0, h - step)
    r_lo = max(r - step, 1.0 - h)
    gr = (gap_one_cell(r + step, h, drawing) - gap_one_cell(r_lo, h, drawing)) / (r + step - r_lo)
    gh = ((gap_one_cell(max(r, 1.0 - h_hi), h_hi, drawing) - gap_one_cell(r, h_lo, drawing))
          / (h_hi - h_lo)) if h_hi > h_lo else 0.0
    return gr, gh


def needs_quadrature(r: float, h: float) -> bool:
    """True if some difference point of exact_grad(r, h, 'sector') lies beyond sqrt(2)."""
    return math.hypot(r + FD, 1.0 - max(0.0, h - FD)) > SQRT2


def _lagrange_weights(nodes: list[float], x: float) -> tuple[int, list[float]]:
    n = len(nodes)
    k = bisect.bisect_right(nodes, x) - 1
    lo = min(max(k - 1, 0), n - 4)
    xs = nodes[lo:lo + 4]
    w = []
    for i in range(4):
        num = den = 1.0
        for j in range(4):
            if j != i:
                num *= x - xs[j]
                den *= xs[i] - xs[j]
        w.append(num / den)
    return lo, w


class SectorCache:
    """The package's sector gradient on a grid in (q, h), q = sqrt(departure)."""

    def __init__(self, dq: float, dh: float, q_max: float):
        self.dq, self.dh, self.q_max = dq, dh, q_max
        self.q = [i * dq for i in range(int(round(q_max / dq)) + 1)]
        hs = [j * dh for j in range(int(math.floor(0.98 / dh + 1e-9)) + 1)]
        if hs[-1] < H_MAX:
            hs.append(H_MAX)
        self.h = hs
        self.gr: list[list[float]] = []
        self.gh: list[list[float]] = []

    def node_points(self):
        for i, q in enumerate(self.q):
            for j, h in enumerate(self.h):
                yield i, j, (1.0 - h) + q * q, h

    def fill(self, values: dict) -> None:
        self.gr = [[values[(i, j)][0] for j in range(len(self.h))] for i in range(len(self.q))]
        self.gh = [[values[(i, j)][1] for j in range(len(self.h))] for i in range(len(self.q))]

    def covers(self, r: float, h: float) -> bool:
        d = r - (1.0 - h)
        return d >= 0.0 and math.sqrt(d) <= self.q[-1] and 0.0 <= h <= H_MAX

    def grad(self, r: float, h: float) -> tuple[float, float]:
        q = math.sqrt(max(0.0, r - (1.0 - h)))
        i0, wq = _lagrange_weights(self.q, q)
        j0, wh = _lagrange_weights(self.h, h)
        gr = gh = 0.0
        for a in range(4):
            rowr, rowh = self.gr[i0 + a], self.gh[i0 + a]
            sr = sh = 0.0
            for b in range(4):
                sr += wh[b] * rowr[j0 + b]
                sh += wh[b] * rowh[j0 + b]
            gr += wq[a] * sr
            gh += wq[a] * sh
        return gr, gh

    def dump(self, path: str) -> None:
        with open(path, "w") as f:
            json.dump({"dq": self.dq, "dh": self.dh, "q_max": self.q_max, "q": self.q, "h": self.h,
                       "gr": self.gr, "gh": self.gh}, f)

    @classmethod
    def load(cls, path: str) -> "SectorCache":
        with open(path) as f:
            d = json.load(f)
        c = cls(d["dq"], d["dh"], d["q_max"])
        assert c.q == d["q"] and c.h == d["h"]
        c.gr, c.gh = d["gr"], d["gh"]
        return c


class Model:
    """Gradient source: package closed forms, and the sector cache where the package uses quadrature.
    ``cache=None`` means exact (package quadrature) everywhere: the reference for validation."""

    def __init__(self, cache: SectorCache | None):
        self.cache = cache
        self.quadrature_calls = 0
        self.outside_cache = 0

    def grad(self, r: float, h: float, drawing: str) -> tuple[float, float]:
        if drawing == "sector" and needs_quadrature(r, h):
            if self.cache is not None and self.cache.covers(r, h):
                return self.cache.grad(r, h)
            if self.cache is not None:
                self.outside_cache += 1
            self.quadrature_calls += 1
        return exact_grad(r, h, drawing)


# ---- the lone-cell flow in (r, h), the package's integrator ---------------------

def _vel(model: Model, r: float, h: float, drawing: str, speed_law: str) -> tuple[float, float]:
    gr, gh = model.grad(r, h, drawing)
    dep = r - (1.0 - h)
    speed = max(0.0, dep) if speed_law == "gradient_x_departure" else 1.0
    vr, vh = -speed * gr, -speed * gh
    if h <= 0.0 and vh < 0.0:
        vh = 0.0
    if h >= H_MAX and vh > 0.0:
        vh = 0.0
    return vr, vh


def onto_domain(r: float, h: float) -> tuple[float, float, bool]:
    """Declared projection of a noisy place onto the law's domain (PROTOCOL §5.1): height clipped to
    [0, h_max]; a place on or inside the cone is put on the surface along its radius and is landed."""
    h = min(H_MAX, max(0.0, h))
    if r - (1.0 - h) <= LAND_TOL:
        return 1.0 - h, h, True
    return r, h, False


bound_exhausted = [0]   # steps where the move bound's shortenings ran out (counted, as flow.FlowRun does)
bound_shortened = [0]   # steps whose dt the move bound shortened at least once (a diagnostic; memo hits
#                         are not recounted)

# Step memo (PROTOCOL §5.2, v3). A full (unclipped) step is a pure function of the state (r, h), the
# hypothesis and the speed law: its v0, reach, initial dt and the move bound's result. The clock
# prediction, the route and the landing forecast from the same noisy start under the same hypothesis
# and speed law walk the same full steps until the clock's last, clipped step, so they share them
# through this memo. Results are bit-identical with and without it (USE_MEMO = False recomputes);
# score_windows clears it per world.
USE_MEMO = True
_MEMO: dict = {}


def _bounded(model, r, h, drawing, speed_law, v0, reach, dt):
    for k in range(STEP_BOUND_ITERATIONS):
        mr, mh = r + 0.5 * dt * v0[0], min(H_MAX, max(0.0, h + 0.5 * dt * v0[1]))
        v1 = v0 if mr - (1.0 - mh) <= 0.0 else _vel(model, mr, mh, drawing, speed_law)
        sp1 = math.hypot(*v1)   # the package's per-step move bound (flow.run, tracker #28)
        if sp1 == 0.0 or dt <= reach / sp1:
            break
        if k == 0:
            bound_shortened[0] += 1
        dt = reach / sp1
    else:
        bound_exhausted[0] += 1
    return dt, v1


def _full_step(model, r, h, drawing, speed_law):
    """(v0, reach, dt_full, dt, v1) of the unclipped step from (r, h), or None if the cell is still."""
    key = (r, h, drawing, speed_law)
    if USE_MEMO and key in _MEMO:
        return _MEMO[key]
    dep = r - (1.0 - h)
    v0 = _vel(model, r, h, drawing, speed_law)
    sp = math.hypot(*v0)
    if sp == 0.0:
        out = None
    else:
        reach = min(MAX_STEP, max(SURFACE_FRACTION * dep, LAND_TOL))
        dt_full = reach / sp
        dt, v1 = _bounded(model, r, h, drawing, speed_law, v0, reach, dt_full)
        out = (v0, reach, dt_full, dt, v1)
    if USE_MEMO:
        _MEMO[key] = out
    return out


def flow(model: Model, r: float, h: float, drawing: str, speed_law: str = "gradient",
         max_time: float = math.inf, max_arc: float = math.inf, max_steps: int = 20000):
    """Integrate a lone cell from (r, h) (already on the domain). Returns (path, landed_at, status);
    path rows are (time, r, h). Stops at max_time, at landing, or once the path's arc length reaches
    max_arc (the clock-free route)."""
    path = [(0.0, r, h)]
    t, steps, arc, landed_at = 0.0, 0, 0.0, None
    if r - (1.0 - h) <= LAND_TOL:
        return path, 0.0, "landed"
    status = "steps"
    while steps < max_steps:
        dep = r - (1.0 - h)
        full = _full_step(model, r, h, drawing, speed_law)
        if full is None:
            status = "still"
            break
        v0, reach, dt, dt_b, v1 = full
        if t + dt > max_time:   # the clipped last step: computed here, never memoised
            dt = max_time - t
            if dt <= 0.0:
                status = "time"
                break
            dt, v1 = _bounded(model, r, h, drawing, speed_law, v0, reach, dt)
        else:
            dt = dt_b
        nr, nh = r + dt * v1[0], min(H_MAX, max(0.0, h + dt * v1[1]))
        steps += 1
        nd = nr - (1.0 - nh)
        if nd <= LAND_TOL:
            f = 1.0 if dep - nd <= 0.0 else min(1.0, max(0.0, dep / (dep - nd)))
            lr, lh = r + f * (nr - r), h + f * (nh - h)
            lh = min(H_MAX, max(0.0, lh))
            lr = 1.0 - lh   # onto the surface along the radius
            arc += math.hypot(lr - r, lh - h)
            landed_at = t + f * dt
            t += dt
            path.append((landed_at, lr, lh))
            status = "landed"
            break
        arc += math.hypot(nr - r, nh - h)
        r, h, t = nr, nh, t + dt
        path.append((t, r, h))
        if t >= max_time:
            status = "time"
            break
        if arc >= max_arc:
            status = "arc"
            break
    return path, landed_at, status


# ---- places, noise and scores ------------------------------------------------------

def to_rh(p):
    x, y, h = p
    return math.hypot(x, y), math.atan2(y, x), h


def to_xyz(r, th, h):
    return (r * math.cos(th), r * math.sin(th), h)


def _seg_dist(p, a, b):
    ab = [b[i] - a[i] for i in range(3)]
    ap = [p[i] - a[i] for i in range(3)]
    L2 = sum(c * c for c in ab)
    u = 0.0 if L2 == 0.0 else max(0.0, min(1.0, sum(ab[i] * ap[i] for i in range(3)) / L2))
    return math.dist(p, [a[i] + u * ab[i] for i in range(3)])


def predict_end(model, start_xyz, drawing, dt, speed_law="gradient"):
    """Plug-in prediction: the end place after dt from the noisy start taken as exact."""
    r, th, h = to_rh(start_xyz)
    r, h, landed = onto_domain(r, h)
    if landed:
        return to_xyz(r, th, h)
    path, _, _ = flow(model, r, h, drawing, speed_law, max_time=dt)
    _, er, eh = path[-1]
    return to_xyz(er, th, eh)


ROUTE_MAX_STEPS = 20000   # the route's total step budget over all its pieces (as flow's max_steps)


def route_distance(model, start_xyz, end_xyz, drawing, sigma, speed_law="gradient"):
    """Clock-free: distance from the noisy end to the hypothesis's route from the noisy start.

    PROTOCOL v4 §5.3. With m = 3 sigma + 0.01, the route is followed (a) at least to arc length
    |end - start| + m, and then (b) on, in pieces of arc length m, until it has receded from the end:
    its last point is at least m farther from the end than its closest point so far. It also stops at
    landing, when still, or after ROUTE_MAX_STEPS steps. (v1-v3 used (a) alone, which cut off a
    route that turns at the floor before it reached the end: tracker #29.)"""
    r, th, h = to_rh(start_xyz)
    r, h, landed = onto_domain(r, h)
    s0 = to_xyz(r, th, h)
    if landed:
        return math.dist(end_xyz, s0)
    m = 3.0 * sigma + 0.01
    path, _, status = flow(model, r, h, drawing, speed_law, max_arc=math.dist(end_xyz, s0) + m)
    pts = [to_xyz(pr, th, ph) for _, pr, ph in path]
    best = math.dist(end_xyz, pts[0])
    for a, b in zip(pts, pts[1:]):
        best = min(best, _seg_dist(end_xyz, a, b))
    steps = len(pts) - 1
    while status == "arc" and steps < ROUTE_MAX_STEPS and math.dist(end_xyz, pts[-1]) < best + m:
        _, pr, ph = path[-1]
        path, _, status = flow(model, pr, ph, drawing, speed_law, max_arc=m,
                               max_steps=ROUTE_MAX_STEPS - steps)
        more = [to_xyz(qr, th, qh) for _, qr, qh in path[1:]]
        for a, b in zip([pts[-1]] + more, more):
            best = min(best, _seg_dist(end_xyz, a, b))
        pts.extend(more)
        steps += len(more)
    return best


def predict_landing(model, start_xyz, drawing, max_time=50.0, max_steps=200000):
    r, th, h = to_rh(start_xyz)
    r, h, landed = onto_domain(r, h)
    if landed:
        return to_xyz(r, th, h), "landed"
    path, _, status = flow(model, r, h, drawing, "gradient", max_time=max_time, max_steps=max_steps)
    _, er, eh = path[-1]
    return to_xyz(er, th, eh), status


# ---- per-world scores (the decision rule's only inputs are noisy places, sigma and dt) -------

ARMS = ("clock", "route", "clock_dep", "route_dep")


def score_windows(model, recs, sigma, dt, arms=ARMS):
    """Scores of every window of one noisy world, per arm and hypothesis (lower is better).

    recs: the noisy places (x, y, h) at records 0..K. Window w uses recs[w] as its start and
    recs[w + 1] as its end. clock / clock_dep: squared distance from the noisy end to the plug-in
    prediction under speed law gradient / gradient_x_departure. route / route_dep: squared
    distance from the noisy end to the hypothesis's route (clock-free; route_distance). start_only: squared length
    of the clock prediction's displacement from record 0 (uses record 0 only; needs the clock arm).
    """
    _MEMO.clear()
    out = {a: [] for a in arms}
    out["start_only"] = None
    for w in range(len(recs) - 1):
        s, e = recs[w], recs[w + 1]
        for a in arms:
            row = []
            for d in DRAWINGS:
                if a == "clock":
                    p = predict_end(model, s, d, dt)
                    if w == 0:   # the start-only canary: a function of record 0 alone (PROTOCOL §5.3)
                        out["start_only"] = (out["start_only"] or []) + [math.dist(s, p) ** 2]
                    row.append(math.dist(e, p) ** 2)
                elif a == "clock_dep":
                    row.append(math.dist(e, predict_end(model, s, d, dt, "gradient_x_departure")) ** 2)
                elif a == "route":
                    row.append(route_distance(model, s, e, d, sigma) ** 2)
                else:
                    row.append(route_distance(model, s, e, d, sigma, "gradient_x_departure") ** 2)
            out[a].append(row)
    return out


def score_landing(model, start, landing):
    """Landing-height-only arm: squared distance from the noisy landing place to the landing place
    predicted from the noisy start, per hypothesis. Returns (scores, statuses)."""
    sc, st = [], []
    for d in DRAWINGS:
        p, status = predict_landing(model, start, d)
        sc.append(math.dist(landing, p) ** 2)
        st.append(status)
    return sc, st


def decide(rows, tie_key):
    """argmin of the summed scores over the given windows; exact ties broken by a generator seeded
    with tie_key (PROTOCOL §5.4: the SHA-256 hex digest of the noise key, then "|arm|n|pair"; it never
    contains the true drawing)."""
    import random
    tot = [sum(r[k] for r in rows) for k in range(3)]
    best = min(tot)
    tied = [k for k in range(3) if tot[k] == best]
    return DRAWINGS[tied[0] if len(tied) == 1 else random.Random(tie_key).choice(tied)], len(tied) > 1
