"""Variable bar cochains, finite-group resolutions and Q8 twists, b52ee004."""

from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import prod

from .input_research_chain import Map, contraction, mul, qmul, transpose
from .input_research_common import integer, obj, require, vector
from .snapshot import schema

# Original Q8 fundamental cycle and swap extension from OmegaExtension.lean
CYCLE = [
    [-1, 0, 0, 2],
    [-1, 1, 0, 0],
    [-1, 1, 1, 2],
    [1, 1, 2, 1],
    [-1, 1, 2, 2],
    [-1, 1, 3, 2],
    [-1, 1, 4, 2],
    [-1, 1, 5, 2],
    [-1, 1, 6, 2],
    [1, 2, 1, 2],
    [1, 2, 3, 1],
]
SWAP = (0, 2, 1, 7, 4, 6, 5, 3)
CBAR = 0x7C7C1616ECECC2C20404A2A2F2F21010E2E20606FAFA3C3C12125C5C6C6C00007C7C1616ECECC2C20404A2A2F2F21010E2E20606FAFA3C3C12125C5C6C6C0000D6D616164646C2C2AEAEA2A2585810102E2E060636363C3CDEDE5C5CA0A00000D6D616164646C2C2AEAEA2A2585810102E2E060636363C3CDEDE5C5CA0A000007C7C1616ECECC2C20404A2A2F2F21010E2E20606FAFA3C3C12125C5C6C6C00007C7C1616ECECC2C20404A2A2F2F21010E2E20606FAFA3C3C12125C5C6C6C0000D6D616164646C2C2AEAEA2A2585810102E2E060636363C3CDEDE5C5CA0A00000D6D616164646C2C2AEAEA2A2585810102E2E060636363C3CDEDE5C5CA0A00000CCCCCCCC00000000CCCCCCCC00000000AAAAAAAA00000000AAAAAAAA00000000CCCCCCCC00000000CCCCCCCC00000000AAAAAAAA00000000AAAAAAAA0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000CCCCCCCC00000000CCCCCCCC00000000AAAAAAAA00000000AAAAAAAA00000000CCCCCCCC00000000CCCCCCCC00000000AAAAAAAA00000000AAAAAAAA0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000


def _table(data):
    table = data["table"]
    n = len(table)
    require(
        all(len(row) == n and min(row) == 0 and max(row) < n and len(set(row)) == n for row in table),
        "Expected a square multiplication table with permutation rows.",
    )
    require(
        all(table[i][0] == i == table[0][i] and len({r[i] for r in table}) == n for i in range(n)),
        "Identity must be zero and columns permutations.",
    )
    require(
        all(table[table[i][j]][k] == table[i][table[j][k]] for i, j, k in product(range(n), repeat=3)),
        "Nonassociative multiplication.",
    )
    return table


def resolution(data):
    table = _table(data)
    n = len(table)

    def act(h, v):
        row = [0] * len(v)
        for i, val in enumerate(v):
            row[i // n * n + table[h][i % n]] = val
        return row

    prev = [[1] * n]
    ranks = [1]
    aug = []
    for _ in range(data["degree"]):
        kernel = Map(prev).kernel()
        span = []
        chosen = []
        for v in kernel:
            if span and Map(transpose(span)).solve(v) is not None:
                continue
            require(len(span) + n <= 112, "Resolution rank budget exceeded.")
            chosen.append(v)
            span.extend(act(h, v) for h in range(n))
            op = Map(transpose(span))
            if all(op.solve(t) is not None for t in kernel):
                break
        require(
            bool(span) and all(op.solve(t) is not None for t in kernel),
            "Image did not span the integral kernel.",
        )
        aug.append([[str(sum(v[j : j + n])) for j in range(0, len(v), n)] for v in chosen])
        ranks.append(len(chosen))
        prev = transpose(span)
    return {"ranks": ranks, "augmented_coboundaries": aug, "exact_through": len(aug) - 1}


def _word(t, word):
    return prod((z >> (0 if c == "x" else 1 if c == "y" else 3)) & 1 for z, c in zip(t, word))


def compare(data):
    PHI, cob, psi, _, _, _, r, _ = contraction()
    d = data["degree"]
    words = data["words"]
    require(all(len(w) == d for w in words), "Cup word length must equal cochain degree.")

    def val(t):
        return sum(_word(t, w) for w in words) % 2

    bar = data.get("bar_values", [])
    require(
        all(len(row) == d + 1 and min(row[1:]) >= 0 and max(row[1:]) < 16 for row in bar),
        "Supply [value,g1,...,gd] with group elements 0..15.",
    )
    edits = {tuple(t): k for k, *t in bar}
    require(len(edits) == len(bar), "Specify each bar value once.")
    modulus = data.get("modulus", 2)
    require(not words or modulus % 2 == 0, "Cup sums require an even modulus.")

    def coeff(t):
        return edits.get(t, val(t) * (modulus // 2))

    pull = [sum(c * coeff(t) for c, g, t in chain) % modulus for chain in PHI[d]]
    supplied = data.get("resolution_values", pull)
    require(len(supplied) == r[d], "Wrong number of resolution coefficients.")
    delta = cob(d)
    prev = Map(cob(d - 1))
    invariants = [abs(prev.D[i][i]) for i in range(prev.rank) if abs(prev.D[i][i]) > 1]
    extra = {}
    if "subgroup" in data:
        subgroup = data["subgroup"]
        require(
            len(set(subgroup)) == len(subgroup)
            and all(mul(i, j) in subgroup for i in subgroup for j in subgroup),
            "Provide a subgroup of Q8 x C2, each element once.",
        )
        require(len(subgroup) ** (d + 1) <= 32768, "Subgroup too large for exhaustive bar differential.")
        vals = {t: sum(c * supplied[i] for c, g, i in psi(t)) % modulus for t in product(subgroup, repeat=d)}

        def diff(t):
            v = vals[t[1:]] + (-1) ** (d + 1) * vals[t[:-1]]
            for i in range(d):
                v += (-1) ** (i + 1) * vals[t[:i] + (mul(t[i], t[i + 1]),) + t[i + 2 :]]
            return v % modulus

        extra["subgroup_cocycle_failures"] = sum(bool(diff(t)) for t in product(subgroup, repeat=d + 1))
        extra["subgroup_values"] = list(vals.values())
    if "chain" in data:
        chain = data["chain"]
        require(
            all(len(row) == d + 1 and min(row[1:]) >= 0 and max(row[1:]) < 16 for row in chain),
            "Supply [coefficient,g1,...,gd] with labels 0..15.",
        )
        extra["bar_pairing"] = sum(k * coeff(tuple(t)) for k, *t in chain) % modulus
        extra["resolution_pairing"] = (
            sum(k * c * supplied[i] for k, *t in chain for c, g, i in psi(tuple(t))) % modulus
        )
    rem = [sum(c * v for c, v in zip(row, supplied)) % modulus for row in delta]
    probes = []
    for t in data.get("probes", []):
        require(len(t) == d, "Probe length must equal degree.")
        a = sum(c * supplied[i] for c, g, i in psi(tuple(t))) % modulus
        probes.append({"resolution_to_bar": a, "input_bar": coeff(tuple(t)) % modulus})
    return {
        **extra,
        "integral_free_rank": r[d] - Map(delta).rank - prev.rank,
        "integral_torsion_diagonal": invariants,
        "ranks": r,
        "bar_to_resolution": pull,
        "coboundary": delta,
        "residues": rem,
        "resolution_cocycle": not any(rem),
        "probes": probes,
        "modulus": modulus,
    }


def _swap(u, v):
    g = v % 16
    if u >= 16:
        g = (g & 8) + SWAP[g % 8]
    return ((u ^ v) & 16) + mul(u % 16, g)


def _valid_cycle(cycle):
    bd = Counter()
    for c, g, h, k in cycle:
        require(0 <= min(g, h, k) and max(g, h, k) < 8, "Use Q8 labels 0..7 for cycle entries.")
        bd[h, k] += c
        bd[qmul(g, h), k] -= c
        bd[g, qmul(h, k)] += c
        bd[g, h] -= c
    require(not any(bd.values()), "Bar chain must be a closed integral 3-cycle.")


def _homs(n, times):
    for a, b in product(range(n), repeat=2):
        m = times(a, a)
        k = times(a, b)
        f = [0, a, b, k, m, times(m, a), times(m, b), times(m, k)]
        if all(f[qmul(x, y)] == times(f[x], f[y]) for x, y in product(range(8), repeat=2)):
            yield f


def boundary(data):
    cycle = data.get("cycle", CYCLE)
    _valid_cycle(cycle)
    eta = data["eta"]
    beta = data["beta"]
    values = []
    for f in _homs(8, qmul):
        b = (-1) ** (sum(c * _word((f[g], f[h], f[k]), w) for c, g, h, k in cycle for w in beta) % 2)
        W = 0
        for a in range(4):
            W += (-1) ** (
                sum(
                    c * ((g & a).bit_count() % 2) * _word((f[h], f[k]), w)
                    for c, g, h, k in cycle
                    for w in eta
                )
                % 2
            )
        values.append((b, W, len(set(f))))
    whole = sum(w for b, w, _ in values)
    twist = sum(b * w for b, w, _ in values)
    trace = sum(b for b, w, _ in values)
    return {
        "homs": len(values),
        "beta_sum": trace,
        "untwisted_boundary": [2 * len(values), 2 * trace],
        "twisted_boundary": [len(values) + trace] * 2,
        "untwisted_set": 2 * whole,
        "twisted_set": whole + twist,
        "abelian_image_sum": sum(w for b, w, n in values if n < 8),
        "connected_sum": [2 * whole**2, whole**2 + twist**2],
    }


def partition(data, swap):
    cycle = data.get("cycle", CYCLE)
    _valid_cycle(cycle)
    n = 32 if swap else 16
    times = _swap if swap else mul
    inv = [next(g for g in range(n) if not times(x, g)) for x in range(n)]
    words = data["words"]
    dirs = data.get("directions", [])

    def cbar(a, b, c):
        i, j, k = [8 * (g // 16) + g % 8 for g in (a, b, c)]
        return (CBAR >> (256 * i + 16 * j + k)) & 1

    def val(t, w):
        if not swap:
            return _word(t, w)
        if w == "omega":
            return cbar(*t[:3]) * ((t[3] >> 3) & 1)
        if w == "iso":
            return (t[0] >> 4) * cbar(*t[1:])
        if w == "osi":
            return cbar(*t[:3]) * (t[3] >> 4)
        return prod(
            (v >> 4 if x == "s" else (v >> 3) & 1 if x == "a" else (v & 3).bit_count() % 2)
            for v, x in zip(t, w)
        )

    def slant(g, h, k, l):
        t = h, k, l
        return tuple(t[:i] + (g,) + t[i:] for i in range(4))

    def evaluation(f, g):
        out = 0
        for c, a, b, h in cycle:
            if not c % 2:
                continue
            for t in slant(g, f[a], f[b], f[h]):
                out ^= sum(val(t, w) for w in words) % 2
                for i, w in enumerate(dirs, 1):
                    out ^= val(t, w) << i
        return out

    homs = list(_homs(n, times))
    orbit = {}
    counts = Counter()
    even = 0
    for f in homs:
        image = set(f)
        cent = [g for g in range(n) if all(times(g, h) == times(h, g) for h in image)]
        bits = [evaluation(f, g) for g in cent]
        counts.update(bits)
        even += sum(1 - 2 * (u & 1) for g, u in zip(cent, bits) if g < 16 and max(image) < 16)
        key = min((times(times(x, f[1]), inv[x]), times(times(x, f[2]), inv[x])) for x in range(n))
        orbit.setdefault(key, [len(image), len(cent), str(F(sum(1 - 2 * (u & 1) for u in bits), len(cent)))])
    # Keep the original masks for short lists. For full swap kernels, quotient
    # duplicate evaluations first and enumerate a basis of the detected span.
    pivots = {}
    independent = []
    for j in range(len(dirs)):
        col = sum(((v >> (j + 1)) & 1) << i for i, v in enumerate(counts))
        while col and col.bit_length() in pivots:
            col ^= pivots[col.bit_length()]
        if col:
            independent.append(j)
            pivots[col.bit_length()] = col
    axes = list(range(len(dirs))) if len(dirs) <= 6 else independent
    require(len(axes) <= 10, "Coset rank exceeds 10 independent columns.")
    coset = []
    for choice in range(1 << len(axes)):
        mask = sum(1 << j for i, j in enumerate(axes) if choice >> i & 1)
        s = sum(count * (1 - 2 * ((v & (1 + 2 * mask)).bit_count() % 2)) for v, count in counts.items())
        coset.append(str(F(s, n)))
    out = {
        "homomorphisms": len(homs),
        "partition": coset[0],
        "conjugacy_orbits": [[i, j, *r] for (i, j), r in sorted(orbit.items())],
        "coset_by_mask": coset,
        "independent_direction_indices": independent,
        "mask_direction_indices": axes,
        "even_contribution": str(F(even, n)),
    }
    if not swap:
        m = data.get("lens_order", 4)
        z = 0
        for h in range(n):
            powers = [0]
            for _ in range(m):
                powers.append(times(powers[-1], h))
            if powers[-1]:
                continue
            for g in range(n):
                if times(g, h) != times(h, g):
                    continue
                z += (-1) ** (
                    sum(val(t, w) for p in powers[:-1] for t in slant(g, h, p, h) for w in words) % 2
                )
        out["lens"] = str(F(z, n))

        def parity(g, chain):
            return sum(c * val(t, w) for c, i, j, k in chain for t in slant(g, i, j, k) for w in words) % 2

        lens_cycle = [[1, 8, 8, 8], [1, 8, 0, 8]]
        out["pairing_mod2"] = [parity(8, cycle), parity(1, lens_cycle), parity(2, lens_cycle)]
        # A four-fold determinant in a space of three characters vanishes modulo 2.
        count = sum(
            1
            for t in product(range(n), repeat=4)
            if all(times(t[i], t[j]) == times(t[j], t[i]) for i in range(4) for j in range(i))
        )
        out["torus"] = str(F(count, n))
    return out


def _words(pattern, count=8):
    return vector(
        {"type": "string", "minLength": 2, "maxLength": 5, "pattern": pattern + r"(?![\s\S])"}, 0, count
    )


cycle_schema = vector(vector(integer(-100, 100), 4), 1, 24)
cochain = schema(
    {
        "degree": integer(2, 4),
        "words": _words(r"^[xya]{2,4}$"),
        "bar_values": vector(vector(integer(-1000, 1000), 3, 5), 0, 512),
        "resolution_values": vector(integer(-1000, 1000), 5, 7),
        "modulus": integer(2, 1024),
        "subgroup": vector(integer(0, 15), 1, 16),
        "chain": vector(vector(integer(-1000, 1000), 3, 5), 1, 128),
        "probes": vector(vector(integer(0, 15), 2, 4), 0, 128),
    },
    "degree",
    "words",
)
ROUTES = {}
for suffix in ("comparison_certificate", "comparison_sha_exact", "resolution_q8res"):
    ex = {"degree": 4, "words": ["xxya"], "probes": [[1, 2, 3, 8]]}
    if suffix != "comparison_certificate":
        ex = {
            "degree": 3,
            "words": ["xxy"],
            "resolution_values": [0, 0, 0, 0, 0, 1],
            "modulus": 8,
            "probes": [[1, 1, 2]],
            "subgroup": list(range(8)),
            "chain": [[1, 1, g, 1] for g in (0, 1, 4, 5)],
        }
    ROUTES["abelian_blind_twist_" + suffix] = (
        "quaternion_comparison",
        "Compare arbitrary bar values or cup words with cochains on the periodic Q8 x C2 resolution. Degree 2, 3, 4 requires 5, 6, 7 entries respectively.",
        cochain,
        compare,
        ex,
    )
ROUTES["abelian_blind_twist_resolution_res"] = (
    "group_resolution",
    "Construct an integral free resolution for a group with supplied multiplication table, identity zero.",
    obj(table=vector(vector(integer(0, 15), 2, 16), 2, 16), degree=integer(1, 3)),
    resolution,
    {"table": [[0, 1], [1, 0]], "degree": 3},
)
for suffix in ("boundaries", "set_boundaries"):
    ROUTES["abelian_blind_twist_" + suffix] = (
        "quaternion_boundary",
        "Boundary and connected sum tests. Give mod-two sums of length-2 eta and length-3 beta cup words in x,y. Optional signed Q8 bar cycle.",
        schema(
            {"eta": _words("^[xy]{2}$"), "beta": _words("^[xy]{3}$"), "cycle": cycle_schema}, "eta", "beta"
        ),
        boundary,
        {"eta": ["xy"], "beta": ["xxy"]},
    )


def route(swap):
    pattern = "^([say]{4}|omega|iso|osi)$" if swap else "^[xya]{4}$"
    props = {"cycle": cycle_schema, "words": _words(pattern), "directions": _words(pattern, 32)}
    if not swap:
        props["lens_order"] = integer(2, 16)
    return (
        "swap_partition" if swap else "quaternion_partition",
        "Partition, centralizer projections and coset. Cup alphabet "
        + ("s,a,y (swap, nappe, x+y), plus omega, iso, osi." if swap else "x,y,a on Q8 x C2.")
        + " Optional signed 3-cycle [coefficient,g,h,k] rows.",
        schema(props, "words"),
        lambda data: partition(data, swap),
        {"words": ["omega" if swap else "xxya"], "directions": ["osi" if swap else "xaaa"]},
    )


for suffix in ("partition", "q8xz2", "state_space", "swap_partition", "swap_coset"):
    ROUTES["abelian_blind_twist_" + suffix] = route(suffix.startswith("swap"))
