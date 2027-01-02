# Pure host constructors, generator and readout functions adapted from
# obelisk-v6 b52ee004, engine/arena/{hosts,evaluate}.py and engine/dynamics/divider.py.
# Omit all CLI, imports via sys.path, certificate I/O, and unrelated probes.
"""The hosts a candidate law is run on. Standard library only; every number is an exact Fraction.

A host is a finite set of sites. Each site carries
  x, y     the bins of its two setpoint depths (x: radial setpoint, y: vertical setpoint),
  vol      its measure,
  links    symmetric conductances to neighbouring sites,
  partner  its mirror partner, on hosts that have a mirror (None otherwise),
  seed     the weight used to spread a preparation over a block of sites.

Lattice convention, shared by every host: n bins a side, radius index i, depth index j.
Ring weight of radius bin k is r_k = (2k+1)/(2n); the face between radius bins k and k+1 has
radius (k+1)/n. A site with i > j is exterior and i < j interior. Cone3D splits the ring
weight equally across the diagonal. Cone3DExactArea integrates radius over each triangle.
"""

import hashlib
import json
from fractions import Fraction as F

from .boundary import Invalid


class Host:
    def __init__(self, name, n, what, has_partner, diagonal="unspecified"):
        self.name, self.n, self.what, self.has_partner = name, n, what, has_partner
        self.diagonal = diagonal
        self.sites, self.vol, self.seed, self.x, self.y = [], {}, {}, {}, {}
        self._position = {}
        self.links, self.partner = {}, {}

    def add(self, s, vol, i, j, seed=None):
        self._position[s] = len(self.sites)
        self.sites.append(s)
        self.vol[s], self.y[s], self.x[s] = F(vol), i, j
        self.seed[s] = F(vol) if seed is None else F(seed)

    def link(self, a, b, c):
        if c:
            k = (a, b) if self._position[a] < self._position[b] else (b, a)
            self.links[k] = self.links.get(k, F(0)) + F(c)

    def block(self, depth_bin, radius_bin, bins=4):
        """Sites of the exterior block (depth bin, radius bin) on a `bins`-bin coarse grid."""
        m = self.n // bins
        return [
            s
            for s in self.sites
            if self.x[s] // m == depth_bin and self.y[s] // m == radius_bin and (len(s) == 2 or s[0] == "E")
        ]

    def geometry(self):
        """Unordered, undirected transport graph before any partner exchange is added."""
        sites = [
            (s, self.x[s], self.y[s], str(self.vol[s]), str(self.seed[s]), self.partner.get(s))
            for s in sorted(self.sites)
        ]
        links = sorted((min(a, b), max(a, b), str(c)) for (a, b), c in self.links.items())
        state = json.dumps([sites, links], separators=(",", ":")).encode()
        return {
            "sites": len(sites),
            "links": len(links),
            "total_volume": str(sum(self.vol.values())),
            "total_conductance": str(sum(self.links.values())),
            "diagonal": self.diagonal,
            "has_partner": self.has_partner,
            "sha256": hashlib.sha256(state).hexdigest(),
        }


def rings(n):
    return [F(2 * k + 1, 2 * n) for k in range(n)], [F(k + 1, n) for k in range(n - 1)]


def _two_sided(name, n, ring, what, linked=True, exact_area=False):
    r, rh = rings(n)
    w = (lambda k: r[k]) if ring else (lambda k: F(1))
    h = Host(name, n, what, True, "ring-weighted triangle integrals" if exact_area else "equal halves")
    for i in range(n):
        for j in range(n):
            if i > j:
                h.add(("E", i, j), w(i), i, j)
            if i < j:
                h.add(("I", i, j), w(i), i, j)
    for k in range(n):
        # The exterior triangle spans depth 0..u at local radial coordinate u in [0,1].
        # Its normalized volume is integral_0^1 (k+u)*u/n du = (3k+2)/(6n).
        ext = F(3 * k + 2, 6 * n) if exact_area else w(k) / 2
        h.add(("E", k, k), ext, k, k)
        h.add(("I", k, k), w(k) - ext, k, k)
    side = lambda i, j: "I" if i < j else "E"
    if linked:
        for i in range(n):
            for j in range(n):
                if i + 1 < n:  # radial neighbour, staying on one side of the surface
                    a = side(i, j) if i != j else "E"
                    h.link((a, i, j), (a, i + 1, j), rh[i] if ring else 1)
                if j + 1 < n:  # vertical neighbour
                    a = side(i, j) if i != j else "I"
                    h.link((a, i, j), (a, i, j + 1), w(i))
    for s in h.sites:
        h.partner[s] = ("I" if s[0] == "E" else "E", s[2], s[1])
    return h


def Cone3D(n):
    return _two_sided(
        "Cone3D", n, True, "exterior and interior of the round cone, ring weight r, mirror partners"
    )


def Cone3DExactArea(n):
    return _two_sided(
        "Cone3DExactArea",
        n,
        True,
        "round cone with each diagonal triangle weighted "
        "by its integrated ring volume, same transport links as Cone3D",
        exact_area=True,
    )


def FlatMeridian(n):
    return _two_sided(
        "FlatMeridian", n, False, "the same two triangles as a flat slice, every weight 1, mirror partners"
    )


def _ordered_table(n, name, diagonal_weight):
    h = Host(
        name,
        n,
        f"ordered pairs with unit links and unit site weights off the diagonal, "
        f"diagonal weight {diagonal_weight}",
        False,
        f"weight {diagonal_weight}",
    )
    for i in range(n):
        for j in range(i + 1):
            h.add((i, j), diagonal_weight if i == j else 1, i, j)
    for i, j in list(h.sites):
        if i + 1 < n:
            h.link((i, j), (i + 1, j), 1)
        if j + 1 <= i:
            h.link((i, j), (i, j + 1), 1)
    return h


def OrderedTableHalfDiagonal(n):
    return _ordered_table(n, "OrderedTableHalfDiagonal", F(1, 2))


def MatchedCylinder(n):
    r, rh = rings(n)
    h = Host(
        "MatchedCylinder",
        n,
        "ring weight r on the full rectangle, no 45-degree surface, no mirror",
        False,
        "whole rectangular cells",
    )
    for i in range(n):
        for j in range(n):
            h.add((i, j), r[i], i, j)
    for i, j in list(h.sites):
        if i + 1 < n:
            h.link((i, j), (i + 1, j), rh[i])
        if j + 1 < n:
            h.link((i, j), (i, j + 1), r[i])
    return h


def WeightedTable(n):
    """One field on one table of pairs. Off the surface, cell (i, j) weighs r_i + r_j, which is
    x + y; a surface cell (k, k) weighs r_k, its own ring weight.

    The weights and links are the round cone's, folded across the mirror: this is the cone in the
    limit of strong exchange between partners (see `lumping_certificate`). Matching this host says
    a result does not need two fields. It does not say the result is independent of the cone.
    Preparations are spread with seed r_i, the amount the cone's exterior block holds, so that
    they are the cone's preparations folded."""
    r, rh = rings(n)
    h = Host(
        "WeightedTable",
        n,
        "ONE field on one table of pairs; weights and links are the cone's folded across the mirror (x + y off the surface); no second field",
        False,
        "folded ring weight",
    )
    for i in range(n):
        for j in range(i + 1):
            h.add((i, j), r[i] if i == j else r[i] + r[j], i, j, seed=r[i])
    for i, j in list(h.sites):
        if i + 1 < n:
            h.link((i, j), (i + 1, j), rh[i] + r[j])
        if j + 1 <= i:
            h.link((i, j), (i, j + 1), r[i] + rh[j])
    return h


def generator(h, g=F(0), transport=True):
    """L with du/dt = L u for amounts u: L[a][b] is the rate into a from b."""
    ix = {s: a for a, s in enumerate(h.sites)}
    N = len(ix)
    C = [[F(0)] * N for _ in range(N)]
    if transport:
        for (a, b), c in h.links.items():
            C[ix[a]][ix[b]] += c
            C[ix[b]][ix[a]] += c
    if g:
        for s in h.sites:
            p = h.partner[s]
            if ix[s] < ix[p]:
                c = g * (h.vol[s] + h.vol[p]) / 2
                C[ix[s]][ix[p]] += c
                C[ix[p]][ix[s]] += c
    col = [sum(C[a][b] for a in range(N)) for b in range(N)]
    V = [h.vol[s] for s in h.sites]
    return [[(C[a][b] - (col[b] if a == b else 0)) / V[b] for b in range(N)] for a in range(N)]


def fine_pooled(h):
    """The pooled reading on all n bins (the four-bin reading is a sum of its rows)."""
    Q = [[F(0)] * len(h.sites) for _ in range(h.n)]
    for a, s in enumerate(h.sites):
        Q[h.y[s]][a] += F(1, 2)
        Q[h.x[s]][a] += F(1, 2)
    return Q


def is_stochastic(A):
    cols = list(zip(*A))
    return all(x >= 0 for r in A for x in r) and all(sum(c) == 1 for c in cols)


def hmax(L):
    return min(-1 / L[a][a] for a in range(len(L)) if L[a][a] != 0)


def step_table(L, h):
    N = len(L)
    return [[F(int(a == b)) + h * L[a][b] for b in range(N)] for a in range(N)]


def pooled_reading(host):
    n = host.n
    R = fine_pooled(host)
    ix = {s: a for a, s in enumerate(host.sites)}
    J = [[F(0)] * n for _ in host.sites]
    for k in range(n):
        diag = [s for s in host.sites if host.x[s] == k and host.y[s] == k]
        tv = sum(host.vol[s] for s in diag)
        for s in diag:
            J[ix[s]][k] = host.vol[s] / tv
    return R, J, [str(k) for k in range(n)]


def fold_reading(host):
    def pair(s):
        return (min(host.x[s], host.y[s]), max(host.x[s], host.y[s]))

    pairs = sorted({pair(s) for s in host.sites})
    pi = {p: a for a, p in enumerate(pairs)}
    R = [[F(0)] * len(host.sites) for _ in pairs]
    for a, s in enumerate(host.sites):
        R[pi[pair(s)]][a] = F(1)
    tot = {p: F(0) for p in pairs}
    for s in host.sites:
        tot[pair(s)] += host.vol[s]
    J = [[F(0)] * len(pairs) for _ in host.sites]
    for a, s in enumerate(host.sites):
        J[a][pi[pair(s)]] = host.vol[s] / tot[pair(s)]
    return R, J, [f"{i}{j}" for i, j in pairs]


READINGS = {"pooled": pooled_reading, "fold": fold_reading}
HOSTS = {
    "FlatMeridian": FlatMeridian,
    "Cone3D": Cone3D,
    "Cone3DExactArea": Cone3DExactArea,
    "MatchedCylinder": MatchedCylinder,
    "OrderedTableHalfDiagonal": OrderedTableHalfDiagonal,
    "WeightedTable": WeightedTable,
}


def MonotoneNull(n):
    return _two_sided(
        "MonotoneNull", n, True, "the round cone's sites with no transport at all", linked=False
    )


def OrderedTable(n):
    return _ordered_table(n, "OrderedTable", F(1))


ARENA = {**HOSTS, "MonotoneNull": MonotoneNull, "OrderedTable": OrderedTable}

BINS = 4


def pooled(h):
    m = h.n // BINS
    Q = [[F(0)] * len(h.sites) for _ in range(BINS)]
    for a, s in enumerate(h.sites):
        Q[h.y[s] // m][a] += F(1, 2)
        Q[h.x[s] // m][a] += F(1, 2)
    return Q


def prepare(h, cells):
    u = [F(0)] * len(h.sites)
    ix = {s: a for a, s in enumerate(h.sites)}
    for a, b in cells:
        blk = h.block(a, b, BINS)
        tot = sum(h.seed[s] for s in blk)
        if not tot:
            raise Invalid(f"{h.name}: preparation block {(a, b)} has no seed mass")
        for s in blk:
            u[ix[s]] += F(1, 2) * h.seed[s] / tot
    return u


def mv(A, v):
    return [sum(x * y for x, y in zip(row, v) if x and y) for row in A]


def mm(A, B):
    Bt = list(zip(*B))
    return [[sum(x * y for x, y in zip(row, col) if x and y) for col in Bt] for row in A]


def rank(rows):
    rows = [list(r) for r in rows]
    rk = 0
    for c in range(len(rows[0]) if rows else 0):
        p = next((i for i in range(rk, len(rows)) if rows[i][c]), None)
        if p is None:
            continue
        rows[rk], rows[p] = rows[p], rows[rk]
        for i in range(rk + 1, len(rows)):
            if rows[i][c]:
                f = rows[i][c] / rows[rk][c]
                rows[i] = [x - f * y for x, y in zip(rows[i], rows[rk])]
        rk += 1
    return rk


def ties_at_every_strength(h, prep_i, prep_ii):
    """Exact, for all g and all times at once. Write the generator as L0 + g L1. If the fine pooled
    reading R satisfies R L1 = 0 (exchange is invisible to it), R L0 = M R for some M (it evolves on
    its own under transport) and R d = 0 (equal starts), then R e^{t(L0 + g L1)} d = 0 for every g
    and t."""
    if not h.has_partner:
        return None
    L0, R = generator(h, F(0), transport=bool(h.links)), fine_pooled(h)
    L1 = [[x - y for x, y in zip(r1, r0)] for r1, r0 in zip(generator(h, F(1), transport=bool(h.links)), L0)]
    d = [a - b for a, b in zip(prepare(h, prep_i), prepare(h, prep_ii))]
    return (not any(any(r) for r in mm(R, L1))) and rank(R + mm(R, L0)) == rank(R) and not any(mv(R, d))


def lumping_certificate(n, prep_i, prep_ii):
    """What ties the round cone to the single weighted table, and what does not.

    S adds a site's amount to its partner's; E spreads a table amount over the two partners in
    proportion to volume (equal density). Exact checks:
      pair_averaged_generator_is_table   S L_cone E = L_table: the table's generator is the cone's,
                                         averaged over each partner pair. This is the generator of
                                         the cone in the limit of strong exchange, where partners
                                         are held at equal density.
      reading_agrees, preparations_agree the reading and both preparations correspond under S, E.
      equal_density_is_preserved         whether transport alone keeps partners at equal density.
                                         It does not, so at finite exchange strength the cone is
                                         NOT the table; only the limit is.
    """
    c, t = Cone3D(n), WeightedTable(n)
    ci = {s: a for a, s in enumerate(c.sites)}
    ti = {s: a for a, s in enumerate(t.sites)}
    key = lambda s: (max(s[1], s[2]), min(s[1], s[2]))
    S = [[F(0)] * len(ci) for _ in ti]
    E = [[F(0)] * len(ti) for _ in ci]
    for s in c.sites:
        S[ti[key(s)]][ci[s]] = F(1)
        E[ci[s]][ti[key(s)]] = c.vol[s] / (c.vol[s] + c.vol[c.partner[s]])
    Lc, Et = generator(c), [list(col) for col in zip(*E)]
    r, _ = rings(n)
    return {
        "pair_averaged_generator_is_table": mm(mm(S, Lc), E) == generator(t),
        "reading_agrees": mm(pooled(c), E) == pooled(t),
        "preparations_agree": mv(S, prepare(c, prep_i)) == prepare(t, prep_i)
        and mv(S, prepare(c, prep_ii)) == prepare(t, prep_ii),
        "equal_density_is_preserved": rank(Et + [list(col) for col in zip(*mm(Lc, E))]) == rank(Et),
        "table_weight_is_x_plus_y_off_surface": all(
            t.vol[(i, j)] == F(i + j + 1, n) for (i, j) in t.sites if i != j
        ),
        "surface_cell_weight_is_its_ring_weight": all(t.vol[(k, k)] == r[k] for k in range(n)),
    }


def monotone_null(n):
    """Pointwise checks from evaluate.monotone_null, independent of a field fit."""
    host = MonotoneNull(n)

    def field(k):
        return 1 / (1 + 2 * F(2 * k + 1, 2 * n) ** 2)

    diffs = {s: field(host.x[s]) - field(host.y[s]) for s in host.sites if s[0] == "E"}
    return {
        "null_positive_on_every_off_surface_cell": all(v > 0 for s, v in diffs.items() if s[1] != s[2]),
        "null_zero_on_every_surface_cell": all(v == 0 for s, v in diffs.items() if s[1] == s[2]),
    }
