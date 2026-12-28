"""Data-only heat comparisons and synthesis based on v6 clock.py, all_time.py and fitted.py."""

import itertools
from decimal import Decimal as D
from decimal import localcontext
from fractions import Fraction as F

import numpy as np

from .input_arena_heat import NETWORK, model, thermal
from .input_arena_types import Q as rational
from .input_arena_types import array, integer, need, obj, out, vector

BITS = 60
Q = 1 << BITS


def poisson(mean):
    """Lower bounds for Poisson weights, scaled by Q, using rational arithmetic."""
    # A geometric bound on the positive Taylor tail bounds exp(mean) from above.
    total = term = F(1)
    k = 0
    while True:
        k += 1
        term *= mean / k
        total += term
        if k > mean and term < F(1, Q**2):
            next_term = term * mean / (k + 1)
            upper = total + next_term / (1 - mean / (k + 2))
            break
    weight = 1 / upper
    weights = [int(Q * weight)]
    retained = weights[0]
    while Q - retained > 128:
        weight *= mean / len(weights)
        value = int(Q * weight)
        if value == 0 and len(weights) > mean:
            raise ArithmeticError("Poisson weight budget exhausted")
        weights.append(value)
        retained += value
    return weights


NET = obj(
    {
        k: NETWORK["properties"][k]
        for k in ("host", "n", "contact", "exchange", "volume", "conductance", "drive")
    },
    "drive",
)
BOUND = obj(
    {"left": NET, "right": NET, "dt": rational, "steps": integer(1, 512), "tolerance": rational},
    "left",
    "right",
    "dt",
    "steps",
    "tolerance",
)
EXAMPLE = {
    "left": {"volume": [1, 1], "conductance": [[0, 1], [1, 0]], "drive": [1, 0]},
    "right": {"volume": [2, 2], "conductance": [[0, 2], [2, 0]], "drive": [1, 0]},
    "dt": "1/16",
    "steps": 64,
    "tolerance": "1/100",
}


def curve(d, dt, steps):
    vol, law, _, _, _ = model(d)
    n = len(law)
    f = array([d["drive"]], n)[0]
    need(min(f) >= 0 and max(f) > 0, "Supply a nonzero nonnegative drive.")
    norm = vol @ (f * f)
    receiver = vol * f / norm
    eq = thermal(vol, law, f, f, [0], 1, 0.5)["equilibrium"]
    v = law.T @ f
    curv = vol @ (v * v) / norm
    rate = max(-law.diagonal()) or F(1)
    need(rate * dt <= 8 and steps * n * n <= 150000, "Lower the time step or number of samples.")
    trans = np.eye(n, dtype=object) + law.T / rate
    rows = [[(j, int(Q * q)) for j, q in enumerate(row) if q] for row in trans]
    defect = max(Q - sum(w for _, w in row) for row in rows)
    weights = poisson(dt * rate)
    ceiling = max(f)
    loss = (len(weights) - 1) * (ceiling * defect + 1) / Q + (ceiling * (Q - sum(weights)) + 1) / Q
    state = [int(Q * x) for x in f]
    intervals = [(F(1), F(1))]
    error = F(1, Q)
    for _ in range(steps):
        power = state
        mix = [weights[0] * v for v in power]
        for w in weights[1:]:
            power = [sum(q * power[j] for j, q in row) >> BITS for row in rows]
            mix = [x + w * y for x, y in zip(mix, power)]
        state = [x >> BITS for x in mix]
        error += loss
        lo = sum(x * y for x, y in zip(receiver, state)) / Q
        intervals.append((lo, lo + sum(receiver) * error))
    return intervals, eq, curv


def compare(d):
    dt, eps = F(d["dt"]), F(d["tolerance"])
    need(dt > 0 and eps >= 0, "Require positive time step and nonnegative tolerance.")
    left, e1, c1 = curve(d["left"], dt, d["steps"])
    right, e2, c2 = curve(d["right"], dt, d["steps"])
    lower = max(max(a - d, c - b, 0) for (a, b), (c, d) in zip(left, right))
    upper = max(max(b - c, d - a) for (a, b), (c, d) in zip(left, right))
    interior = upper + max(c1, c2) * dt**2 / 8
    tail = max(left[-1][1] - e2, right[-1][1] - e1)
    lower = max(lower, abs(e1 - e2))
    total = max(interior, tail)
    return out(
        {
            "lower": lower,
            "upper": total,
            "tail_bound": tail,
            "grid_upper": upper,
            "horizon": dt * d["steps"],
            "equilibria": [e1, e2],
            "verdict": "fits" if total <= eps else "fails" if lower > eps else "undetermined",
            "scope": "Rational bounds on supremum gap for normalized collocated returns via downward Poisson iteration, curvature between samples and monotone tails.",
        }
    )


def decimal(x):
    return D(x.numerator) / D(x.denominator)


def inner_by_moments(p, r, moments):
    return sum(a * b * moments[i + j] for i, a in enumerate(p) for j, b in enumerate(r))


def value(p, x):
    v = D(0)
    for a in reversed(p):
        v = x * v + a
    return v


def multiply_linear(p, root):
    return [a - root * b for a, b in zip([D(0)] + p, p + [D(0)])]


def recurrence(p, previous, alpha, beta):
    following = multiply_linear(p, alpha)
    for i, coefficient in enumerate(previous):
        following[i] -= beta * coefficient
    return following


def radau(moments, left, dt):
    """Left Gauss–Radau for the decaying part in z=exp(-rate*dt)."""
    weighted = [b - left * a for a, b in itertools.pairwise(moments)]
    p, previous, previous_norm, roots = [D(1)], [], D(1), []
    for _ in range((len(moments) - 1) // 2):
        norm = inner_by_moments(p, p, weighted)
        alpha = inner_by_moments([D(0)] + p, p, weighted) / norm
        following = recurrence(p, previous, alpha, norm / previous_norm)
        bounds = [left] + roots + [D(1)]
        roots = []
        for lo, hi in itertools.pairwise(bounds):
            positive = value(following, lo) > 0
            need(positive != (value(following, hi) > 0), "No interlacing support found.")
            for _ in range(160):
                mid = (lo + hi) / 2
                if (value(following, mid) > 0) == positive:
                    lo = mid
                else:
                    hi = mid
            roots.append((lo + hi) / 2)
        previous, p, previous_norm = p, following, norm
    nodes = [left] + roots
    atoms = []
    for i, z in enumerate(nodes):
        cardinal = [D(1)]
        for j, other in enumerate(nodes):
            if i != j:
                cardinal = multiply_linear(cardinal, other)
        weight = inner_by_moments(cardinal, [D(1)], moments) / value(cardinal, z)
        need(weight > 0, "Expected a positive Radau measure.")
        atoms.append((-z.ln() / dt, weight))
    return atoms


def path_from_measure(atoms, pad_mass, clock):
    """Orthogonalize in decay rate; ground-state transform yields a conservative path."""

    def inner(p, r):
        return sum(w * value(p, x) * value(r, x) for x, w in atoms)

    p, previous, previous_norm = [D(1)], [], D(1)
    volumes, edges = [], []
    for k in range(len(atoms)):
        norm = inner(p, p)
        volumes.append(pad_mass * p[0] ** 2 / norm)
        if k:
            # Negative off-diagonal after alternation; divide by native clock N².
            edges.append(pad_mass * abs(previous[0] * p[0]) / previous_norm / clock)
        if k + 1 < len(atoms):
            alpha = inner([D(0)] + p, p) / norm
            following = recurrence(p, previous, alpha, norm / previous_norm)
            previous, p, previous_norm = p, following, norm
    return volumes, edges


DEC = {"type": "string", "maxLength": 42, "pattern": r"^0[.][0-9]{1,40}$"}
FIT = obj(
    {
        "returns": vector(DEC, 16, 2),
        "equilibrium": DEC,
        "pad_mass": rational,
        "left": DEC,
        "dt": rational,
        "clock_multiplier": integer(1, 10000),
    },
    "returns",
    "equilibrium",
    "pad_mass",
)
FIT_EXAMPLE = {
    "returns": [
        str(sum(D(z) ** k for z in ("1", "0.125", "0.25", "0.5", "0.625", "0.75")) / 6) for k in range(1, 9)
    ],
    "equilibrium": "0.1666666666666666666666666667",
    "pad_mass": 1,
}


def fit(d):
    with localcontext() as ctx:
        ctx.prec = 70
        eq = D(d["equilibrium"])
        mass = decimal(F(d["pad_mass"]))
        need(mass > 0 and eq > 0, "Supply positive equilibrium and pad mass.")
        dt = decimal(F(d.get("dt", "1/32")))
        clock = d.get("clock_multiplier", 16)
        left = D(d.get("left", "0.0009765625"))
        need(
            len(d["returns"]) % 2 == 0 and dt > 0 and 0 < left < 1,
            "Use an even number of samples, positive dt and a left node in (0,1).",
        )
        moments = [D(1) - eq] + [D(t) - eq for t in d["returns"]]
        try:
            atoms = [(D(0), eq)] + radau(moments, left, dt)
            vol, c = path_from_measure(atoms, mass, clock)
        except (ArithmeticError, AssertionError):
            need(False, "Radau fit failed. Verify support above the left node and sample precision.")
        check = [sum(w * (-x * k * dt).exp() for x, w in atoms) for k in range(1, len(moments))]
        return {
            "volume": list(map(str, vol)),
            "edges": list(map(str, c)),
            "clock_multiplier": clock,
            "dt": str(dt),
            "left": str(left),
            "rates": [str(x) for x, w in atoms],
            "weights": [str(w) for x, w in atoms],
            "max_moment_error": str(max(abs(a - D(b)) for a, b in zip(check, d["returns"]))),
            "scope": "Numerical Gauss-Radau path from equally spaced samples at k*dt and known equilibrium.",
        }
