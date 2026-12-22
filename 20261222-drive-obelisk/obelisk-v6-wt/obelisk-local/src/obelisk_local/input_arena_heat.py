"""Transport, folds and setpoint order. Conventions follow engine/arena at b52ee004."""

import math
from fractions import Fraction as F

import numpy as np
from scipy.linalg import expm
from scipy.optimize import brentq

from .dynamics_arena import _add
from .dynamics_hosts import ARENA, fine_pooled, generator
from .input_arena_types import TIME, Q, array, choice, integer, matrix, need, obj, out, vector


def interval(d):
    table = array(d["table"], len(d["table"]))
    n = len(table)
    need(not np.any(np.tril(table, -1)), "Only entries x <= y are allowed.")
    bands = np.cumsum(np.cumsum(table[::-1], axis=0)[::-1], axis=1)
    padded = np.pad(bands, ((0, 1), (1, 0)))
    inverse = padded[:-1, 1:] - padded[1:, 1:] - padded[:-1, :-1] + padded[1:, :-1]
    return out(
        {
            "bands": bands,
            "recovered": inverse,
            "left": table.sum(axis=1),
            "right": table.sum(axis=0),
            "cuts": [table[: k + 1, k + 1 :].sum() for k in range(n)],
            "endpoint_rank": 2 * n - 1,
            "internal_bands_needed": (n - 1) * (n - 2) // 2,
        }
    )


def ranks(read, law):
    # Fraction-free rows, with denominators cleared once per operator.
    n = len(law)
    den = math.lcm(*(v.denominator for v in law.flat))
    need(den.bit_length() <= 96, "Generator denominator exceeds exact rank budget.")
    cols = [[(i, int(v * den)) for i, v in enumerate(c) if v] for c in law.T]
    rows = []
    for row in read:
        scale = math.lcm(*(v.denominator for v in row))
        rows.append([int(scale * q) for q in row])
    basis = []
    history = []
    for _ in range(n):
        fresh = []
        for row in rows:
            original = row.copy()
            count = len(basis)
            _add(row, basis)
            if count != len(basis):
                fresh.append(original)
        if not fresh:
            break
        history.append(len(basis))
        if len(basis) == n:
            break
        rows = [[sum(r[j] * q for j, q in c) for c in cols] for r in fresh]
    return history or [0]


def model(d):
    if "volume" in d:
        need(
            "conductance" in d and not ({"host", "n", "exchange", "contact"} & d.keys()),
            "For a custom network give volume and conductance only, with optional sensor, mirror or drive.",
        )
        vol = array([d["volume"]])[0]
        n = len(vol)
        c = array(d["conductance"], n, n)
        need(
            min(vol) > 0 and np.all(c >= 0) and not np.any(c.diagonal()) and np.array_equal(c, c.T),
            "Expected positive volume and symmetric nonnegative conductance with zero diagonal.",
        )
        law = (c - np.diag(c.sum(axis=0))) / vol
        read = np.eye(n, dtype=int).astype(object) * F(1)
        partner = None
        cells = list(range(n))
    else:
        need(
            "host" in d and "n" in d and "conductance" not in d,
            "Supply host and n, or custom volume and conductance.",
        )
        h = ARENA[d["host"]](d["n"])
        cells = h.sites
        n = len(cells)
        vol = np.array([h.vol[s] for s in cells], dtype=object)
        g = F(d.get("exchange", 0))
        rate = F(d.get("contact", 0))
        need(
            g >= 0 and rate >= 0 and (h.has_partner or not (rate or g)),
            "Use nonnegative rates on a paired host.",
        )
        law = np.array(generator(h, g), dtype=object)
        partner = [cells.index(h.partner[s]) for s in cells] if h.has_partner else None
        if rate:
            for k in range(h.n):
                a, b = cells.index(("E", k, k)), cells.index(("I", k, k))
                need(vol[a] == vol[b], "Symmetric contact requires equal diagonal halves.")
                law[a, a] -= rate
                law[b, b] -= rate
                law[a, b] += rate
                law[b, a] += rate
        read = np.array(fine_pooled(h), dtype=object)
    if "read" in d:
        read = array(d["read"], n)
    if "mirror" in d:
        partner = d["mirror"]
        need(
            sorted(partner) == list(range(n)) and all(partner[partner[j]] == j for j in range(n)),
            "Mirror must be an involutive permutation.",
        )
    return vol, law, read, partner, cells


def fold(d, vol, law, drive):
    n = len(vol)
    labels = d.get("fold", list(range(n)))
    need(len(labels) == n, "One fold label per site is required.")
    keys = sorted(set(labels))
    e = np.array([[F(l == k) for k in keys] for l in labels], dtype=object)
    heat = law.T @ e
    mean = (e.T * vol) / (vol @ e)[:, None]
    reduced = mean @ heat
    defect = heat - e @ reduced
    visible = e @ reduced @ (mean @ drive)
    hidden = defect @ (mean @ drive)
    return {
        "labels": keys,
        "visible_energy": vol @ (visible * visible),
        "hidden_energy": vol @ (hidden * hidden),
        "closed": not np.any(defect),
        "defect_rank": ranks(defect, np.zeros((len(keys), len(keys)), dtype=object))[0],
        "scope": "Volume-average the drive on each fiber before taking derivatives.",
    }


def thermal(vol, law, drive, alternate, times, order, threshold):
    n = len(vol)
    norm = vol @ (drive * drive)
    need(norm > 0, "Drive must be nonzero.")
    remaining = set(range(n))
    eq = F(0)
    while remaining:
        todo = [remaining.pop()]
        component = []
        while todo:
            i = todo.pop()
            component.append(i)
            visit = {j for j in remaining if law[i, j]}
            remaining -= visit
            todo.extend(visit)
        eq += (vol[component] @ drive[component]) ** 2 / sum(vol[component])
    eq /= norm
    # Temperature generator L^T is symmetric in the volume metric.
    w = np.sqrt(vol.astype(float))
    a = law.astype(float).T * w[:, None] / w
    levels, vectors = np.linalg.eigh(a)
    levels = np.minimum(levels, 0.0)
    f = drive.astype(float) * w / np.sqrt(float(norm))
    b = alternate.astype(float) * w / np.sqrt(float(norm))
    coeff = vectors.T @ f
    weights = coeff**2

    def ret(t):
        return float(weights @ np.exp(t * levels))

    clock = None
    if float(eq) < threshold < 1 and ret(100) < threshold:
        clock = brentq(lambda t: ret(t) - threshold, 0, 100)
    # Collocated moments determine the Jacobi compression via Lanczos.
    basis = []
    x = f.copy()
    for _ in range(min(n, order)):
        basis.append(x)
        x = a @ x
        u = np.array(basis)
        x -= u.T @ (u @ x)
        if np.linalg.norm(x) < 1e-11 * max(1, np.linalg.norm(a)):
            break
        x = x / np.linalg.norm(x)
    u = np.array(basis)
    jac = u @ a @ u.T
    fit = [float(expm(jac * t)[0, 0]) for t in times]
    returns = [ret(t) for t in times]
    return {
        "order_ranks": ranks(drive[None, :], law),
        "equilibrium": eq,
        "clock": clock,
        "normalized_return": returns,
        "cross_return": [float((vectors.T @ b) @ (np.exp(t * levels) * coeff)) for t in times],
        "rates": -levels,
        "weights": weights,
        "jacobi": jac,
        "fit": fit,
        "max_sample_error": max(abs(x - y) for x, y in zip(returns, fit)),
        "scope": "Exact collocated order and equilibrium. Numerical spectral and Lanczos data. Null clock means no interior crossing detected on [0,100].",
    }


def transport(d):
    vol, law, read, partner, cells = model(d)
    n = len(vol)
    vec = lambda key, j: array([d.get(key, [int(i == j) for i in range(n)])], n)[0]
    u, v, drive, alt = vec("first", 0), vec("second", n - 1), vec("drive", 0), vec("other_drive", n - 1)
    times = d.get("times", [0, 0.25, 1])
    need(max(abs(float(x)) for x in law.flat) <= 1e6, "Generator magnitude too large.")
    hist = ranks(read, law)
    gap = u - v
    witness = None
    for k in range(n):
        coefficient = read @ gap
        if np.any(coefficient):
            witness = {"order": k, "value": coefficient}
            break
        gap = law @ gap
    data = {
        "site_order": cells,
        "volume": vol,
        "observability": hist,
        "blind_dimension": n - hist[-1],
        "first_derivative_difference": witness,
        "detailed_balance": np.array_equal(law * vol, (law * vol).T),
        "stationary": not np.any(law @ vol),
        "times": times,
        "fold": fold(d, vol, law, drive),
        "heat": thermal(vol, law, drive, alt, times, d.get("order", 4), d.get("threshold", 0.5)),
    }
    if n <= 12:
        data["generator"] = law
    if partner is not None:
        pi = vol.astype(float) / float(sum(vol))
        data["mirror"] = {
            "commutes": np.array_equal(law[np.ix_(partner, partner)], law),
            "preserves_volume": np.array_equal(vol[partner], vol),
            "jeffreys": float((pi - pi[partner]) @ np.log(pi / pi[partner])),
        }
    a = law.astype(float)
    r = read.astype(float)
    u, v = u.astype(float), v.astype(float)
    eigen, vecs = np.linalg.eigh(a / np.sqrt(vol.astype(float))[:, None] * np.sqrt(vol.astype(float)))
    data["mode_values"] = eigen
    data["mode_visibility"] = np.linalg.norm((r * np.sqrt(vol.astype(float))) @ vecs, axis=0)
    curves = []
    for t in times:
        p = expm(a * t)
        x, y = p @ u, p @ v
        item = {"first": r @ x, "second": r @ y, "l1_gap": float(np.linalg.norm(r @ (x - y), 1))}
        if min(x) > 0 and min(y) > 0 and abs(sum(x) - 1) < 1e-8 and abs(sum(y) - 1) < 1e-8:
            mid = (x + y) / 2
            item["jensen_shannon_nats"] = float((x @ np.log(x / mid) + y @ np.log(y / mid)) / 2)
        curves.append(item)
    data["readings"] = curves
    if "lift" in d:
        lift = array(d["lift"], len(r), n)
        need(np.array_equal(read @ lift, np.eye(len(r))), "Require read times lift equal to identity.")
        need(len(times) > 1 and times[0] < times[1], "Supply increasing first two times for divider.")
        g = lambda t: r @ expm(t * a) @ lift.astype(float)
        s, t = times[:2]
        gs, gt = g(s), g(t)
        cond = float(np.linalg.cond(gs))
        data["divider"] = {
            "condition": cond if math.isfinite(cond) else None,
            "minimum": float(np.min(np.linalg.solve(gs.T, gt.T))) if cond < 1e8 else None,
            "semigroup_gap": float(np.max(abs(gt - g(t - s) @ gs))),
        }
    if "switched" in d:
        c = array(d["switched"], n, n)
        need(
            np.array_equal(c, c.T) and np.all(c >= 0) and not np.any(c.diagonal()),
            "Expected symmetric switched conductance.",
        )
        p = expm(a * times[0])
        q = expm(((c - np.diag(c.sum(axis=0))) / vol).astype(float) * times[-1])
        data["order_contrast"] = r @ (q @ p - p @ q) @ u
    data["scope"] = (
        "Exact ranks, stationary checks, derivative witness and fold energies. Matrix exponentials, modes, clock, divider and fitted model use floating point."
    )
    return out(data)


V = vector(Q, 32)
NETWORK = obj(
    {
        "host": choice(*ARENA),
        "n": integer(2, 5),
        "exchange": Q,
        "contact": Q,
        "volume": V,
        "conductance": matrix(Q, 32),
        "mirror": vector(integer(0, 31), 32),
        "read": vector(V, 12),
        "first": V,
        "second": V,
        "drive": V,
        "other_drive": V,
        "times": vector(TIME, 10),
        "order": integer(1, 12),
        "threshold": {"type": "number", "minimum": 0, "maximum": 1},
        "fold": vector(integer(0, 31), 32),
        "lift": matrix(Q, 32),
        "switched": matrix(Q, 32),
    }
)
SAMPLE = {
    "volume": [1, 2, 1],
    "conductance": [[0, 1, 0], [1, 0, 3], [0, 3, 0]],
    "read": [[1, 0, 1], [0, 1, 0]],
    "first": [1, 0, 0],
    "second": [0, 0, 1],
    "drive": [1, 0, 1],
    "fold": [0, 1, 0],
    "mirror": [2, 1, 0],
    "lift": [[1, 0], [0, 1], [0, 0]],
    "times": [0.1, 0.3],
    "switched": [[0, 4, 1], [4, 0, 0], [1, 0, 0]],
}
