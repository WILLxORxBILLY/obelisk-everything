"""Sparse rational scattering on the v6 registered host family, adapted from write_reset/propagation."""

from fractions import Fraction as Q
from itertools import combinations, pairwise
from math import gcd, lcm

from .dynamics_hosts import ARENA
from .input_arena_types import choice, integer, need, obj, vector
from .input_arena_types import out as serialize
from .input_arena_write import signature

PAIR = vector(integer(0, 4), 2, 2)
SCHEMA = obj(
    {
        "host": choice(*ARENA),
        "n": integer(3, 5),
        "sectors": integer(3, 6),
        "delayed": {"type": "boolean"},
        "launches": vector(PAIR, 4, 4),
        "quartet": vector(vector(integer(0, 12), 4, 4), 4, 4),
        "write_ticks": integer(1, 8),
        "intervene": vector(PAIR, 8),
    },
    "host",
    "n",
    "launches",
    "quartet",
)
EXAMPLE = {
    "host": "Cone3D",
    "n": 4,
    "launches": [[0, 2], [1, 3], [0, 3], [1, 2]],
    "quartet": [[1, 0, 0, 1], [1, 0, 2, 3], [1, 1, 0, 1], [1, 1, 2, 3]],
}


def solve(matrix, rhs):
    """Gauss–Jordan over Q. Used for the four endpoint equations."""
    rows = [[Q(x) for x in row] + [Q(y)] for row, y in zip(matrix, rhs)]
    for k in range(len(rows)):
        pivot = next(j for j in range(k, len(rows)) if rows[j][k])
        rows[k], rows[pivot] = rows[pivot], rows[k]
        rows[k] = [x / rows[k][k] for x in rows[k]]
        for j, row in enumerate(rows):
            if j != k and row[k]:
                rows[j] = [x - row[k] * y for x, y in zip(row, rows[k])]
    return [row[-1] for row in rows]


def contact(pairs, exterior, interior):
    """Solve the midpoint equations e'-e=-Bᵀ(i+i')/2, i'-i=B(e+e')/2."""
    n = len(interior)
    incident = [[int(j in pair) for pair in pairs] for j in range(n)]
    gram = [[Q(sum(x * y for x, y in zip(a, b)), 4) for b in incident] for a in incident]
    system = [[int(k == j) + g for j, g in enumerate(row)] for k, row in enumerate(gram)]
    rhs = [
        interior[k]
        - sum(g * x for g, x in zip(row, interior))
        + sum(x * y for x, y in zip(incident[k], exterior))
        for k, row in enumerate(gram)
    ]
    after = solve(system, rhs)
    outward = [v - sum(interior[k] + after[k] for k in pair) / 2 for pair, v in zip(pairs, exterior)]
    return outward, after


def basis(n, j):
    return tuple(Q(int(i == j)) for i in range(n))


def walk(d):
    N = d["n"]
    PAIRS = tuple(combinations(range(N), 2))
    SECTORS = range(d.get("sectors", 4))
    BASE_PAIRS = list(map(tuple, d["launches"]))
    quartet = d["quartet"]
    need(all(v in PAIRS for v in BASE_PAIRS), "Launches require i < j < n.")
    need(all(sector in SECTORS and (i, j) in PAIRS for t, sector, i, j in quartet), "Invalid read slot.")

    def port_matrix():
        size = len(PAIRS) + N
        columns = []
        for j in range(size):
            v = basis(size, j)
            out, inside = contact(PAIRS, v[: len(PAIRS)], v[len(PAIRS) :])
            columns.append(out + inside)
        return list(zip(*columns))

    class IntegerRows:
        """A rational operator as integer rows over one common positive denominator."""

        def __init__(self, rows):
            self.den = lcm(*(v.denominator for row in rows for v in row.values()))
            self.rows = [[(j, int(v * self.den)) for j, v in row.items() if v] for row in rows]

        def apply(self, v):
            return [sum(c * v[j] for j, c in row) for row in self.rows]

    class Walk:
        def __init__(self, host, delayed):
            self.dwell, self.cells, self.lanes = {}, {}, {}
            self.size = 0

            def slot():
                i = self.size
                self.size += 1
                return i

            sites = [s for s in host.sites if len(s) == 2 or s[0] == "I"]
            medium = set(sites)
            edges = [(s, t, c) for (s, t), c in host.links.items() if s in medium and t in medium]
            cylinder = host.name == "MatchedCylinder"
            rounded = host.name in ("MatchedCylinder", "Cone3D", "Cone3DExactArea")
            coords = {(host.y[s], host.x[s]): s for s in sites}
            self.pads = {}
            for a in SECTORS:
                for pair in PAIRS:
                    i, j = pair
                    q = (j - i) if delayed else 0
                    lane = [slot() for _ in range(2 * q + 1)]
                    self.lanes[a, pair] = lane
                    self.cells[a, pair] = lane[q]
            self.exterior_size = self.size
            for a in SECTORS:
                for s in sites:
                    self.dwell[a, s] = slot()
                for k in range(N):
                    self.pads[a, k] = self.dwell[a, coords[N - 1 if cylinder else k, k]]
            ports = {v: [(d, d, Q(1))] for v, d in self.dwell.items()}

            def bond(u, v, c):
                i, j = slot(), slot()
                ports[u].append((i, j, c / host.vol[u[1]]))
                ports[v].append((j, i, c / host.vol[v[1]]))

            for a in SECTORS:
                for s, t, c in edges:
                    bond((a, s), (a, t), c)
                if host.name != "MonotoneNull":
                    for s in sites:
                        r = Q(2 * host.y[s] + 1, 2 * N) if rounded else Q(1)
                        bond((a, s), ((a + 1) % len(SECTORS), s), host.vol[s] / (2 * N * N * r * r))

            contact_rows = [{i: Q(1)} for i in range(self.size)]
            matrix = port_matrix()
            for a in SECTORS:
                starts = [self.lanes[a, p][0] for p in PAIRS]
                ends = [self.lanes[a, p][-1] for p in PAIRS]
                pads = [self.pads[a, k] for k in range(N)]
                for out, coefficients in zip(ends + pads, matrix):
                    contact_rows[out] = dict(zip(starts + pads, coefficients))
                for p in PAIRS:
                    lane = self.lanes[a, p]
                    for out, incoming in pairwise(lane):
                        contact_rows[out] = {incoming: Q(1)}
            self.contact = IntegerRows(contact_rows)

            scatter = [{i: Q(1)} for i in range(self.size)]
            for channels in ports.values():
                norm2 = sum(w * w for _, _, w in channels)
                for i, out, w in channels:
                    scatter[out] = {j: 2 * w * v / norm2 - int(i == j) for j, _, v in channels}
            self.scatter = IntegerRows(scatter)

        def launch(self):
            states = []
            for p in BASE_PAIRS:
                vector = [0] * self.size
                vector[self.cells[0, p]] = 1
                states.append(vector)
            return states

        def advance(self, states, denominator):
            evolved = [self.scatter.apply(self.contact.apply(v)) for v in states]
            denominator *= self.contact.den * self.scatter.den
            divisor = denominator
            for v in evolved:
                divisor = gcd(divisor, *v)
            return [[x // divisor for x in v] for v in evolved], denominator // divisor

    def powers(columns, i, j):
        """Numerators of uncentered second moments, common divisor 2*den²."""
        a, b, c, d = (v[i] for v in columns)
        e, f, g, h = (v[j] for v in columns)
        return ((a + b) * (e + f), (c + d) * (g + h)), (a * e + b * f, c * g + d * h)

    op = Walk(ARENA[d["host"]](N), d.get("delayed", False))
    states = op.launch()
    den = 1
    for _ in range(d.get("write_ticks", 4)):
        states, den = op.advance(states, den)
    stored = []
    for row in states:
        need(sum(x * x for x in row) == den * den, "Write energy check failed.")
        row[: op.exterior_size] = [0] * op.exterior_size
        for slot in d.get("intervene", []):
            need(tuple(slot) in op.pads, "Missing (sector,pad) intervention.")
            row[op.pads[tuple(slot)]] = 0
        stored.append(Q(sum(x * x for x in row), den * den))
    obs = [None] * 4
    for step in range(max(r[0] for r in quartet) + 1):
        if step:
            states, den = op.advance(states, den)
        for k, (tick, sector, i, j) in enumerate(quartet):
            if step != tick:
                continue
            slot = op.cells[sector, (i, j)]
            coh, mix = powers(states, slot, slot)
            obs[k] = {
                "coherent": [Q(x, 2 * den * den) for x in coh],
                "mixture": [Q(x, 2 * den * den) for x in mix],
            }
    return serialize(
        {
            "dimension": op.size,
            "retained": stored,
            "observations": obs,
            "signature": signature([r["mixture"] for r in obs]),
            "scope": "Exact finite scattering. Each read selects [return tick,sector,i,j]. Interventions zero the listed [sector,pad] slots immediately after reset.",
        }
    )
