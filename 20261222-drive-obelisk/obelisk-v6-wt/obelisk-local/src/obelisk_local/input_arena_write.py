"""Write/reset scattering with an arbitrary weighted port and orthogonal routing."""

from fractions import Fraction as F
from itertools import combinations

import numpy as np

from .input_arena_types import PAIR, Q, array, integer, matrix, need, obj, out, vector

SCHEMA = obj(
    {
        "incidence": matrix(Q, 10),
        "routing": matrix(Q, 20),
        "inputs": matrix(Q, 10),
        "receiver": integer(0, 19),
        "first": PAIR,
        "second": PAIR,
        "write_ticks": integer(1, 12),
        "return_ticks": integer(1, 12),
        "intervene": vector(integer(0, 19), 20),
        "quartet": vector(PAIR, 4, 4),
    },
    "incidence",
    "first",
    "second",
)
EXAMPLE = {
    "incidence": [[1, 0, 1, 0], [0, 1, 0, 1], [1, 0, 0, 1], [0, 1, 1, 0]],
    "first": [0, 1],
    "second": [2, 3],
    "return_ticks": 3,
    "quartet": [[0, 4], [0, 5], [1, 0], [2, 0]],
}


def signature(rows):
    def det(a, b):
        return a[0] * b[1] - a[1] * b[0]

    representatives = []
    pattern = ""
    for u in rows:
        if not any(u):
            pattern += "0"
            continue
        i = next((i for i, v in enumerate(representatives) if not det(u, v)), len(representatives))
        if i == len(representatives):
            representatives.append(u)
        pattern += "ABCD"[i]
    a, b, c, d = rows
    return {
        "pattern": pattern,
        "cross_ratio": det(a, c) * det(b, d) / (det(a, d) * det(b, c)) if len(representatives) == 4 else None,
    }


def scattering(d):
    import sympy as sp

    B = array(d["incidence"])
    m, n = B.shape
    total = m + n
    k = sp.zeros(total)
    k[n:, :n] = sp.Matrix(B.tolist())
    k[:n, n:] = -k[n:, :n].T
    unit = sp.eye(total)
    cayley = (unit - k / 2).inv() * (unit + k / 2)
    step = np.array([[F(q) for q in row] for row in cayley.tolist()], dtype=object)
    if "routing" in d:
        routing = array(d["routing"], total, total)
        need(np.array_equal(routing.T @ routing, np.eye(total)), "Routing after contact must be orthogonal.")
        step = routing @ step
    need(
        max(v.denominator.bit_length() for v in step.flat)
        * (d.get("write_ticks", 1) + d.get("return_ticks", 1))
        < 1900,
        "Reduce denominator complexity or tick count.",
    )
    launch = array(d["inputs"], n) if "inputs" in d else np.eye(n, dtype=int).astype(object) * F(1)
    r = len(launch)
    need(max(*d["first"], *d["second"]) < r, "Launch index outside inputs.")
    states = np.vstack([launch.T, np.zeros((m, r), dtype=object)])
    start = states.T @ states
    for _ in range(d.get("write_ticks", 1)):
        states = step @ states
    need(np.array_equal(start, states.T @ states), "Port energy balance failed.")
    states[:n] = F(0)
    stored = (states.T @ states).diagonal()
    for i in d.get("intervene", []):
        need(i < total, "Invalid intervention slot.")
        states[i] = 0
    tmax = d.get("return_ticks", 1)
    j = d.get("receiver", 0)
    need(j < total, "Invalid receiver slot.")

    def powers(i, pair):
        a, b = states[i, pair]
        return ((a + b) ** 2 / 2, (a * a + b * b) / 2)

    table = []
    samples = {}
    for t in range(tmax + 1):
        if t:
            states = step @ states
        table.append(
            {
                "tick": t,
                "receiver": states[j],
                "first": powers(j, d["first"]),
                "second": powers(j, d["second"]),
            }
        )
        for a, b in d.get("quartet", []):
            need(a <= tmax and b < total, "Quartet must select [tick,slot] within the walk.")
            if a == t:
                samples[a, b] = (powers(b, d["first"])[1], powers(b, d["second"])[1])
    result = {
        "times": table,
        "retained_energy": stored,
        "scope": "Exact lossless contact followed by routing at every tick. Exterior slots are reset once. Each power pair is [coherent,mixture] for the chosen input rows.",
    }
    if "quartet" in d:
        result["quartet"] = signature([samples[tuple(x)] for x in d["quartet"]])
    return out(result)


BAND = obj({"powers": matrix(Q, 8), "strip_weights": vector(Q, 7)}, "powers")
BAND_EXAMPLE = {"powers": [[0, 1, 4], [1, 0, 1], [4, 1, 0]]}


def bands(d):
    import sympy as sp

    n = len(d["powers"])
    need(n > 1, "Give two or more addresses.")
    a = array(d["powers"], n)
    need(
        np.array_equal(a, a.T) and np.all(a >= 0) and not np.any(a.diagonal()),
        "Expected symmetric nonnegative powers with zero diagonal.",
    )
    if "strip_weights" in d:
        w = array([d["strip_weights"]], n - 1)[0]
        need(min(w) > 0, "Strip weights must be positive.")
        for i, j in combinations(range(n), 2):
            a[i, j] = a[j, i] = a[i, j] * sum(w[i:j])
    gram = (a[:-1, 1:] + a[1:, :-1] - a[:-1, :-1] - a[1:, 1:]) / 2
    g = sp.Matrix(gram.tolist())
    negative = None
    for k in range(1, n):
        for indices in combinations(range(n - 1), k):
            det = g[list(indices), list(indices)].det(method="domain-ge")
            if det < 0:
                negative = {"indices": list(indices), "determinant": str(det)}
                break
        if negative:
            break
    return out(
        {
            "incremental_gram": gram,
            "positive_semidefinite": negative is None,
            "negative_minor": negative,
            "rank": g.rank(),
            "scope": "Exact additive band realization test for input squared distances.",
        }
    )
