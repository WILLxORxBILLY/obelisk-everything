"""Subgroup restrictions of a binary four-cocycle lifted to Q/Z by halving.

The quotient uses the cyclic loop tests and conjugation correction of
engine/sandwich/gapped_boundaries.py. The integer elimination below derives
primitives from the given table instead of assuming a stored certificate.
"""

from fractions import Fraction as F
from itertools import product
from math import prod

from .boundary import Invalid
from .science import _faces


def _echelon(g, tuples, support):
    # Integer row operations preserve the equations modulo one. Right sides
    # are bits in the subgroup {0,1/2}. A pivot may be nonunit since Q/Z is
    # divisible. Only a zero row with nonzero right side is inconsistent.
    pivots = {}
    for t in tuples:
        row, rhs = {}, int(t in support)
        for k, face in enumerate(_faces(t, g)):
            row[face] = row.get(face, 0) + (-1) ** k
        row = {i: x for i, x in row.items() if x}
        while row:
            p = max(row)
            if p not in pivots:
                pivots[p] = (row, rhs)
                break
            base, bit = pivots[p]
            q = row[p] // base[p]
            for i, v in base.items():
                x = row.get(i, 0) - q * v
                if x.bit_length() > 512:
                    raise Invalid("Integer elimination exceeded the coefficient budget.")
                if x:
                    row[i] = x
                else:
                    row.pop(i, None)
            rhs ^= bit & (q & 1)
            if p in row:
                pivots[p], (row, rhs) = (row, rhs), (base, bit)
        if not row and rhs:
            return None
    return pivots


def _primitive(pivots):
    answer = {}
    for p, (row, rhs) in sorted(pivots.items()):
        rem = F(rhs, 2) - sum(v * answer.get(i, 0) for i, v in row.items())
        val = (rem / row[p]) % 1
        if val.denominator.bit_length() > 512:
            raise Invalid("Primitive exceeded the rational coefficient budget.")
        if val:
            answer[p] = val
    return answer


def _whole_group_classes(g, pivots):
    # Degree-three integral homology is ker(d3)/im(d4). Project to the
    # pivot triple coordinates of d4. This is injective on ker(d3) because
    # rational homology in positive degree vanishes for a finite group.
    # Its projected image has index [im(d3):d3(nonpivot triples)] in the
    # pivot coordinate lattice, by the first isomorphism theorem. Hence
    # the quotient order is the index of projected d4 divided by that index.
    # Pontryagin duality gives the same order for H^3(G,Q/Z).
    ids = range(len(g))
    triples = list(product(ids, repeat=3))
    all_rows = _echelon(g, triples, set())
    free_rows = _echelon(g, (t for t in triples if t not in pivots), set())

    def determinant(rows):
        return prod(abs(row[key]) for key, (row, _) in rows.items())

    if all_rows.keys() != free_rows.keys() or len(all_rows) + len(pivots) != len(triples):
        raise Invalid("Boundary lattice rank mismatch.")
    count, rem = divmod(determinant(pivots) * determinant(all_rows), determinant(free_rows))
    if rem:
        raise Invalid("Non-integral homology index.")
    return count


def _classes(g, ids, normalizer, psi, support):
    # On groups of order <=4, cyclic loop sums identify a class up to
    # coboundary. For C_m include all m possible shifts. On C2 x C2 the
    # three order-two subgroups give independent half-unit shifts.
    def powers(h):
        out = [0]
        while h:
            out.append(h)
            h = g[out[1]][h]
        return out

    loops = {h: powers(h) for h in ids}
    m = len(ids)
    base = {h: sum(psi.get((h, x, h), 0) for x in loops[h]) % 1 for h in ids}
    generator = next((row for row in loops.values() if len(row) == m), None)
    if generator is None:
        shifts = [{0: 0, **dict(zip(ids[1:], s))} for s in product((0, F(1, 2)), repeat=3)]
    else:
        shifts = [{h: F(j * t * t, m) for t, h in enumerate(generator)} for j in range(m)]

    signatures = {tuple((base[h] + s[h]) % 1 for h in ids) for s in shifts}
    orbits = set()
    for sig in signatures:
        images = []
        for u, map_u in normalizer:
            target = {}
            for h, val in zip(ids, sig):
                a = map_u[h]
                # Slant correction Omega_u(h,x,h). Signs coincide on half units.
                corr = sum(
                    t in support
                    for x in loops[h]
                    for t in [(a, map_u[x], u, h), (u, h, x, h), (a, map_u[x], a, u), (a, u, x, h)]
                )
                target[a] = (val + F(corr, 2)) % 1
            image = tuple(target[h] for h in ids)
            if image not in signatures:
                raise Invalid("Conjugation failed the cyclic loop consistency test.")
            images.append(image)
        orbits.add(min(images))
    return len(signatures), len(orbits)


def classify(g, groups, ones):
    support = {tuple(t) for t in ones}
    permutations = [[g[row[x]][row.index(0)] for x in range(len(g))] for row in g]
    free_classes = set()
    total = orbits = 0
    small = 0
    for group in groups:
        ids = group["elements"]
        mask = sum(1 << x for x in ids)
        conjugates = [sum(1 << f[x] for x in ids) for f in permutations]
        rep = min(conjugates)
        group["conjugacy_representative_mask"] = rep
        pivots = _echelon(g, product(ids, repeat=4), support)
        group["trivializes_mod_one"] = pivots is not None
        if pivots is None:
            continue
        free_classes.add(rep)
        if len(ids) > 4:
            # By Lagrange this must be the entire group (ambient order <=8).
            # Subtract the global primitive. Its conjugation change is Omega
            # modulo a coboundary by the bar homotopy. Inner automorphisms
            # then act trivially on the remaining ordinary H^3 classes.
            if len(ids) != len(g):
                raise Invalid("Large subgroup must be the entire table.")
            count = quotient = _whole_group_classes(g, pivots)
        else:
            normalizer = [(u, permutations[u]) for u, m in enumerate(conjugates) if m == mask]
            count, quotient = _classes(g, ids, normalizer, _primitive(pivots), support)
            if rep == mask:
                small += quotient
        total += count
        if rep == mask:
            orbits += quotient
    return {
        "free_subgroup_classes_mod_one": len(free_classes),
        "trivialization_classes_before_conjugation": total,
        "minimal_boundaries": orbits,
        "minimal_boundaries_through_order_four": small,
    }
