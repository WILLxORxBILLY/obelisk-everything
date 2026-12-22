"""v6 transport and observability, with no external files or dynamic imports."""

from fractions import Fraction as F
from math import gcd, lcm

from .boundary import Invalid
from .dynamics_hosts import (
    ARENA,
    fine_pooled,
    generator,
    lumping_certificate,
    mm,
    monotone_null,
    mv,
    pooled,
    prepare,
    rank,
    ties_at_every_strength,
)

_BLOCK = {
    "type": "array",
    "minItems": 2,
    "maxItems": 2,
    "items": {"type": "integer", "minimum": 0, "maximum": 3},
}
_PAIR = {"type": "array", "minItems": 2, "maxItems": 2, "items": _BLOCK}
PREPARATIONS = {
    "type": "array",
    "minItems": 2,
    "maxItems": 2,
    "items": _PAIR,
    "description": "Two half-and-half preparations, each two [depth, radius] blocks. Require 0 <= depth <= radius <= 3.",
}


def _add(row, basis):
    """Fraction-free rational elimination. Primitive integer rows limit growth."""
    for j, u in basis:
        if row[j]:
            x, y = row[j], u[j]
            common = gcd(x, y)
            x, y = x // common, y // common
            row = [y * a - x * b for a, b in zip(row, u)]
            scale = gcd(*row)
            if not scale:
                return
            if scale > 1:
                row = [a // scale for a in row]
    j = next((k for k, x in enumerate(row) if x), None)
    if j is not None:
        basis.append((j, row))


def _fine_ranks(law, sensor):
    """Rank [R; RL; ...] over Q. Stop at full span or an invariant row space."""
    n = len(law)
    den = lcm(*(x.denominator for r in law for x in r))
    columns = [[(i, int(x * den)) for i, x in enumerate(col) if x] for col in zip(*law)]
    rows = [[int(x * 2) for x in row] for row in sensor]
    basis, ranks = [], []
    while True:
        size = len(basis)
        fresh = []
        for row in rows:
            before = len(basis)
            _add(row, basis)
            if len(basis) > before:
                fresh.append(row)
        if len(basis) == size:
            break
        ranks.append(len(basis))
        if len(basis) == n:
            break
        rows = [[sum(row[i] * x for i, x in col) for col in columns] for row in fresh]
    return {"ranks_by_derivative": ranks, "blind_dimension": n - len(basis)}


def _run(host, strength, first, second):
    """Use the arena's physical scaling and report the generator-time derivative."""
    if strength and not host.has_partner:
        return {"verdict": "n/a"}
    g = strength / F(host.n, 4) ** 2
    law = generator(host, g, transport=bool(host.links))
    q = pooled(host)
    d = [a - b for a, b in zip(prepare(host, first), prepare(host, second))]
    out = {
        "same_start": not any(mv(q, d)),
        "zero_generator": not any(any(r) for r in law),
        "reading_evolves_on_its_own": rank(q + mm(q, law)) == rank(q),
        "fine_observability": _fine_ranks(law, fine_pooled(host)),
        "generator_g": str(g),
    }
    for k in range(len(law)):
        value = mv(q, d)
        if any(value):
            out.update(verdict="separates", first_order=k, first_coefficient=list(map(str, value)))
            return out
        d = mv(law, d)
    out["verdict"] = "tie"
    return out


def compare(n, g, preparations):
    if type(n) is not int or n not in (4, 8):
        raise Invalid("Arena n must be 4 or 8.")

    def pair(x):
        return type(x) is list and len(x) == 2

    if not pair(preparations) or any(
        not pair(p)
        or any(
            not pair(block) or any(type(v) is not int for v in block) or not 0 <= block[0] <= block[1] <= 3
            for block in p
        )
        for p in preparations
    ):
        raise Invalid("Give two preparations with two [depth,radius] blocks each, 0 <= depth <= radius <= 3.")
    first, second = preparations
    strengths = [F(0), g] if g else [F(0)]
    out = {
        "lattice": n,
        "g": str(g),
        "preparations": preparations,
        "scope": "Exact generator derivatives and ranks at this lattice. Each preparation uses two equal masses.",
        "hosts": {},
        "lumping": lumping_certificate(n, first, second),
        "monotone_null": monotone_null(n),
    }
    for name, make in ARENA.items():
        host = make(n)
        out["hosts"][name] = {
            "geometry": host.geometry(),
            "ties_at_every_strength": ties_at_every_strength(host, first, second),
            "runs": {str(s): _run(host, s, first, second) for s in strengths},
        }
    return out
