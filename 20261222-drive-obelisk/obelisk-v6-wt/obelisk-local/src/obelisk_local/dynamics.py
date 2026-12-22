"""Exact finite read processes, adapted from v6 engine/dynamics/divider.py.

All maps act on column vectors. Stochasticity, inversion, rank and witnesses
are checked over the rationals. Native hosts use the original conductances.
"""

import re
from fractions import Fraction as F
from math import lcm

from .boundary import Invalid
from .dynamics_arena import PREPARATIONS, compare
from .dynamics_hosts import HOSTS, READINGS, generator, hmax, is_stochastic, step_table

_SCALAR_PATTERN = r"^(?:0|[1-9][0-9]{0,5})(?:/[1-9][0-9]{0,5})?$"
_SCALAR = {
    "anyOf": [
        {"type": "integer", "minimum": 0, "maximum": 999999},
        {"type": "string", "maxLength": 13, "pattern": _SCALAR_PATTERN},
    ]
}
_VECTOR = {"type": "array", "minItems": 1, "maxItems": 12, "items": _SCALAR}
_MATRIX = {"type": "array", "minItems": 1, "maxItems": 12, "items": _VECTOR}
_TIMES = {
    "s": {"type": "integer", "minimum": 0, "maximum": 63},
    "t": {"type": "integer", "minimum": 1, "maximum": 64},
}
_CUSTOM = {
    "type": "object",
    "additionalProperties": False,
    "required": ["transition", "s", "t"],
    "properties": {
        **_TIMES,
        "transition": {**_MATRIX, "description": "Square column-stochastic hidden step P."},
        "read": {**_MATRIX, "description": "Optional m by n observation R, supplied with lift."},
        "lift": {**_MATRIX, "description": "Optional n by m preparation J satisfying R J = I."},
        "initial": {**_VECTOR, "description": "Optional n-element hidden probability vector."},
    },
}
_NATIVE = {
    "type": "object",
    "additionalProperties": False,
    "required": ["host", "n", "reading", "h", "s", "t"],
    "properties": {
        **_TIMES,
        "host": {"type": "string", "enum": list(HOSTS)},
        "n": {
            "type": "integer",
            "minimum": 2,
            "maximum": 8,
            "description": "Bins per side. Fold accepts 2 to 5, pooled 2 to 8.",
        },
        "reading": {"type": "string", "enum": list(READINGS)},
        "h": {**_SCALAR, "description": "Positive rational heat step, e.g. 1/8."},
        "controls": {
            "type": "boolean",
            "default": True,
            "description": "Also run all other v6 hosts at identical settings.",
        },
    },
}


def _fraction(x):
    if type(x) is int and 0 <= x <= 999999:
        return F(x)
    if type(x) is str and len(x) <= 13 and re.fullmatch(_SCALAR_PATTERN, x):
        return F(x)
    raise Invalid("Use nonnegative integers or rational strings such as '2/3' (six digits per part).")


def _times(req, spec):
    if (
        type(req) is not dict
        or set(req) - spec["properties"].keys()
        or not set(spec["required"]).issubset(req)
    ):
        raise Invalid("Invalid dynamics fields.")
    s, t = req["s"], req["t"]
    if type(s) is not int or type(t) is not int or not 0 <= s < t <= 64:
        raise Invalid("Require integer times 0 <= s < t <= 64.")
    return s, t


def _length(v):
    if type(v) is not list or not 1 <= len(v) <= 12:
        raise Invalid("Each custom vector or matrix axis must have 1 to 12 entries.")
    return len(v)


def _matrix(rows, nrows, ncols):
    if _length(rows) != nrows or any(_length(row) != ncols for row in rows):
        raise Invalid("Matrix dimensions do not match.")
    result = [[_fraction(x) for x in row] for row in rows]
    if not is_stochastic(result):
        raise Invalid("All maps and preparations must be column-stochastic. Each column sums to 1.")
    if _scale(result).bit_length() > 128:
        raise Invalid("Matrix common denominator exceeds 128 bits.")
    return result


def _identity(n):
    return [[F(int(i == j)) for j in range(n)] for i in range(n)]


def _scale(a):
    return lcm(*(x.denominator for row in a for x in row))


def _mm(a, b):
    # divider.mm with a Fraction zero even if every product is zero.
    bt = list(zip(*b))
    return [[sum((x * y for x, y in zip(row, col) if x and y), F(0)) for col in bt] for row in a]


def _steps(p, v, times):
    """Sparse integer propagation with exact common denominators."""
    dp, dv = _scale(p), _scale(v)
    sparse = [[(k, int(x * dp)) for k, x in enumerate(row) if x] for row in p]
    cur = [[int(x * dv) for x in row] for row in v]
    out = {}
    for k in range(max(times) + 1):
        if k in times:
            out[k] = [[F(x, dv) for x in row] for row in cur]
        if k < max(times):
            old = list(zip(*cur))
            cur = [[sum(x * col[i] for i, x in row) for col in old] for row in sparse]
            dv *= dp
    return out


def _pivot(rows, r, col):
    scale = rows[r][col]
    rows[r] = [x / scale for x in rows[r]]
    for i, row in enumerate(rows):
        if i != r and (factor := row[col]):
            rows[i] = [a - factor * b for a, b in zip(row, rows[r])]


def _reduce(rows, width):
    """Gauss-Jordan elimination, keeping free columns for collision certificates."""
    rows = [list(row) for row in rows]
    pivots = []
    for c in range(width):
        r = len(pivots)
        p = next((k for k in range(r, len(rows)) if rows[k][c]), None)
        if p is not None:
            rows[p], rows[r] = rows[r], rows[p]
            _pivot(rows, r, c)
            pivots.append(c)
    return rows[: len(pivots)], pivots


def _kernel(rows, pivots, n):
    for j in range(n):
        if j not in pivots:
            v = [F(0)] * n
            v[j] = F(1)
            for row, p in zip(rows, pivots):
                v[p] = -row[j]
            yield v


def _split(v):
    # A vector in the kernel of a stochastic matrix has total mass zero.
    mass = sum(x for x in v if x > 0)
    return [[max(F(0), sign * x) / mass for x in v] for sign in (1, -1)]


def _observability(p, r):
    """Exact rational version of arena/observe.py's growing Krylov row space."""
    n = len(p)
    basis, pivots = _reduce(r, n)
    ranks = [len(basis)]
    while len(basis) < n:
        basis, pivots = _reduce(basis + _mm(basis, p), n)
        if len(basis) == ranks[-1]:
            break
        ranks.append(len(basis))
    result = {"ranks_by_step": ranks, "blind_dimension": n - len(basis)}
    if len(basis) < n:
        pair = _split(next(_kernel(basis, pivots, n)))
        _include(result, {"indistinguishable_hidden_distributions": pair}, 14000)
    return result


def _size(values):
    # Safe upper bound on printed rational lengths, including separators.
    return sum(
        8 + (x.numerator.bit_length() + x.denominator.bit_length()) * 31 // 100 for row in values for x in row
    )


def _include(out, matrices, budget):
    if sum(_size(a) for a in matrices.values()) <= budget and all(
        max(x.numerator.bit_length(), x.denominator.bit_length()) <= 12800
        for a in matrices.values()
        for row in a
        for x in row
    ):
        out.update({name: [list(map(str, row)) for row in a] for name, a in matrices.items()})
    else:
        out.setdefault("omitted_for_size", []).extend(matrices)


def _phase_one(a, b):
    """Find X >= 0 with X A = B and unit column sums, or an exact dual witness.

    Bland's pivot rule on a phase-I tableau. The block at the artificial
    columns is the current inverse basis. A hard pivot budget returns unknown.
    """
    m = len(a)
    n = m * m
    count = n + m
    zero, one = F(0), F(1)
    constraints = []
    target = []
    for i in range(m):
        for j in range(m):
            row = [zero] * n
            row[i * m : (i + 1) * m] = [a[k][j] for k in range(m)]
            constraints.append(row)
            target.append(b[i][j])
    for j in range(m):
        constraints.append([one if k % m == j else zero for k in range(n)])
        target.append(one)
    tableau = [row + extra + [y] for row, extra, y in zip(constraints, _identity(count), target)]
    basis = list(range(n, n + count))
    for _ in range(128):
        artificial = [row for i, row in enumerate(tableau) if basis[i] >= n]
        loss = sum(row[-1] for row in artificial)
        if not loss:
            x = [zero] * n
            for i, k in enumerate(basis):
                if k < n:
                    x[k] = tableau[i][-1]
            return [x[i : i + m] for i in range(0, n, m)], None
        entering = next(
            (j for j in range(n + count) if sum(row[j] for row in artificial) > int(j >= n)), None
        )
        if entering is None:
            y = [sum(row[j] for row in artificial) for j in range(n, n + count)]
            if any(v > 0 for v in _mm([y], constraints)[0]) or sum(u * v for u, v in zip(y, target)) <= 0:
                raise ArithmeticError("Invalid dual certificate.")
            return None, y
        _, _, leaving = min(
            (row[-1] / row[entering], basis[i], i) for i, row in enumerate(tableau) if row[entering] > 0
        )
        _pivot(tableau, leaving, entering)
        basis[leaving] = entering
    return None, None


def _solve(a, b, labels, closed, step, gap, detail):
    """Certify a single pair of times. Never infer failure from singularity."""
    m = len(a)
    rows, pivots = _reduce([r + u for r, u in zip(a, _identity(m))], m)
    result = {"earlier_rank": len(pivots), "closed_on_readings": closed}
    if detail:
        result["labels"] = labels
        _include(result, {"G_s": a, "G_t": b}, 12000)
    if len(pivots) == m:
        x = _mm(b, [row[m:] for row in rows])
        result["method"] = "unique_divider"
    elif closed:
        x = _steps(step, _identity(m), (gap,))[gap]
        result["method"] = "closed_read_step"
    elif a == b:
        x = _identity(m)
        result["method"] = "identity"
    else:
        for v in _kernel(rows, pivots, m):
            if any(_mm([v], list(zip(*b)))[0]):
                result.update(verdict="indivisible", method="kernel_collision")
                if detail:
                    _include(result, {"initial_reading_distributions": _split(v)}, 14000)
                return result
        x, dual = None, None
        if m <= 4 and max(_scale(a).bit_length(), _scale(b).bit_length()) <= 256:
            x, dual = _phase_one(a, b)
        if dual is not None:
            result.update(verdict="indivisible", method="dual_certificate")
            if detail:
                _include(result, {"dual_weights": [dual]}, 20000)
            return result
        if x is None:
            return dict(result, verdict="undetermined", method="singular_feasibility_budget")
        result["method"] = "stochastic_feasibility"
    if _mm(x, a) != b or any(sum(c) != 1 for c in zip(*x)):
        raise ArithmeticError("Invalid divider.")
    entry, i, j = min((val, i, j) for i, row in enumerate(x) for j, val in enumerate(row))
    if entry < 0 and len(pivots) < m:
        raise ArithmeticError("Infeasible singular divider.")
    result.update(
        verdict="divisible" if entry >= 0 else "indivisible", min_entry=str(entry), at=[labels[i], labels[j]]
    )
    if detail:
        if _size(x) <= 16000:
            result["divider"] = [list(map(str, row)) for row in x]
        else:
            result.setdefault("omitted_for_size", []).append("divider")
    return result


def _process(p, r, j, labels, s, t, detail=True):
    m = len(r)
    if not all(map(is_stochastic, (p, r, j))) or _mm(r, j) != _identity(m):
        raise Invalid("Require stochastic P, R and J with R J = identity.")
    # A column of G(k) has mass one. Hadamard's bound after clearing
    # denominators controls the size of every determinant in the divider.
    dp = (_scale(p) - 1).bit_length()
    base = (_scale(r) * _scale(j)).bit_length()
    if base + t * dp > 2600 or m * (base + s * dp) + base + t * dp > 12800:
        raise Invalid("Rational work limit. Reduce times, dimensions or denominators.")
    hidden = _steps(p, j, (s, t))
    a, b = _mm(r, hidden[s]), _mm(r, hidden[t])
    rp = _mm(r, p)
    step = _mm(rp, j)
    closed = rp == _mm(step, r)
    return _solve(a, b, labels, closed, step, t - s, detail)


def dynamics(req):
    """Evaluate an arbitrary finite stochastic read process."""
    s, t = _times(req, _CUSTOM)
    n = _length(req["transition"])
    p = _matrix(req["transition"], n, n)
    if ("read" in req) != ("lift" in req):
        raise Invalid("Supply both read and lift, or omit both for full observation.")
    if "read" in req:
        m = _length(req["read"])
        r = _matrix(req["read"], m, n)
        j = _matrix(req["lift"], n, m)
    else:
        m = n
        r = j = _identity(n)
    initial = None
    if "initial" in req:
        if _length(req["initial"]) != n:
            raise Invalid("Wrong hidden initial vector length.")
        initial = _matrix([[x] for x in req["initial"]], n, 1)
    result = _process(p, r, j, list(map(str, range(m))), s, t)
    result.update(s=s, t=t, scope="specified pair of times", observability=_observability(p, r))
    if initial is not None:
        hidden = _steps(p, initial, (s, t))
        observed = [_mm(r, hidden[k]) for k in (s, t)]
        _include(result, {"observed_at_s_and_t": [[row[0] for row in v] for v in observed]}, 18000)
    return result


def dynamics_host(req):
    """Run native v6 heat-law hosts and matched controls at g=0."""
    s, t = _times(req, _NATIVE)
    name, reading, n = req["host"], req["reading"], req["n"]
    if type(name) is not str or name not in HOSTS or type(reading) is not str or reading not in READINGS:
        raise Invalid("Unknown native host or reading.")
    if type(n) is not int or not 2 <= n <= (5 if reading == "fold" else 8):
        raise Invalid("Require 2 to 5 bins for fold or 2 to 8 bins for pooled.")
    controls = req.get("controls", True)
    if type(controls) is not bool:
        raise Invalid("controls must be boolean.")
    h = _fraction(req["h"])
    if h <= 0:
        raise Invalid("Heat step h must be positive.")

    def run(which):
        host = HOSTS[which](n)
        law = generator(host)
        bound = hmax(law)
        if h > bound:
            if which == name:
                raise Invalid(f"Heat step exceeds this host's stochastic bound {bound}.")
            return {"verdict": "inapplicable", "h_max": str(bound)}
        r, j, labels = READINGS[reading](host)
        try:
            cert = _process(step_table(law, h), r, j, labels, s, t, which == name)
        except ValueError as exc:
            if which == name:
                raise
            return {"verdict": "inapplicable", "reason": str(exc)}
        return dict(cert, h_max=str(bound), sites=len(host.sites))

    result = dict(
        run(name), host=name, n=n, reading=reading, h=str(h), s=s, t=t, g="0", scope="specified pair of times"
    )
    if controls:
        result["controls"] = {other: run(other) for other in HOSTS if other != name}
    return result


_ARENA = {
    "type": "object",
    "additionalProperties": False,
    "required": ["n", "g"],
    "properties": {
        "n": {"type": "integer", "enum": [4, 8]},
        "g": {**_SCALAR, "description": "Nonnegative physical mirror exchange strength. Also runs g=0."},
        "preparations": PREPARATIONS,
    },
}


def dynamics_arena(req):
    if type(req) is not dict or set(req) - _ARENA["properties"].keys() or not {"n", "g"}.issubset(req):
        raise Invalid("Supply arena n, g, and optionally preparations.")
    return compare(
        req["n"], _fraction(req["g"]), req.get("preparations", [[[0, 2], [1, 3]], [[0, 3], [1, 2]]])
    )


TOOLS = {
    "dynamics_arena": (
        "Compare exact v6 transport, fine observability and pooled separation across eight native hosts. Try n=4, g='1/4'. Includes zero exchange and the folded cone check.",
        _ARENA,
        dynamics_arena,
    ),
    "dynamics": (
        (
            "Exact finite Markov process. Test G(t) = X G(s) for a stochastic divider X and compute "
            "all-time observability. Column-stochastic matrices, optional read and lift with R J = I. "
            "Use integer or 'a/b' entries. Require s < t."
        ),
        _CUSTOM,
        dynamics,
    ),
    "dynamics_host": (
        (
            "Run the v6 heat law at g=0 with pooled or folded readings and matched rivals. "
            "Test a single pair s < t for exact stochastic divisibility. Try Cone3D, n=4, "
            "pooled, h='1/8', s=1, t=2."
        ),
        _NATIVE,
        dynamics_host,
    ),
}
