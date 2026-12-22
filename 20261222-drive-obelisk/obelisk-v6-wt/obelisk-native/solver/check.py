"""Independent finite controls for fold.py. Run python3 -B check.py."""

from itertools import combinations, product

from fold import balanced, solve


def require(ok, reason):
    if not ok:
        raise AssertionError(reason)


def xor_span(vectors):
    # Deliberately enumerate the small span, independently of elimination.
    reached = {0}
    for vector in vectors:
        reached |= {x ^ vector for x in reached}
    return reached


def valid(colors, rows):
    return all({colors[i], colors[j], colors[k]} == {1, 2, 3} for i, j, k in rows)


def exhaustive():
    families = assignments = 0
    for n in range(3, 6):
        all_rows = list(combinations(range(n), 3))
        all_colors = list(product((1, 2, 3), repeat=n))
        for mask in range(1, 1 << len(all_rows)):
            rows = [t for i, t in enumerate(all_rows) if mask & (1 << i)]
            if len(set().union(*rows)) != n:
                continue
            actual = {c for c in all_colors if valid(c, rows)}
            families += 1
            assignments += len(all_colors)
            result = solve(n, rows)
            require(result.count == len(actual), "incorrect coloring count")
            require(result.max_states <= 3 ** result.width, "signature bound")
            if not actual:
                require(not result.samples and not result.span, "infeasible root")
                continue
            samples = {result.colors(s) for s in result.samples}
            require(samples <= actual, "not a real witness")
            require(len(samples) <= 2 * n + 1, "affine sample bound")
            expected = [sum(((c[i] >> bit) & 1) << i for i in range(n))
                        for c in actual for bit in (0, 1)]
            require(xor_span(expected) == xor_span(result.span), "covering span")
            base = result.samples[0]
            affine = xor_span(v ^ base for v in result.samples)
            for c in actual:
                word = sum((c[i] & 1) << i | (c[i] >> 1) << (i + n)
                           for i in range(n))
                require(word ^ base in affine, "affine hull lost an assignment")
            groups = result.classes()
            for i, j in combinations(range(n), 2):
                fixed = all(c[i] == c[j] for c in actual)
                witness = result.witness(i, j)
                require(fixed == any(i in g and j in g for g in groups), "partition")
                require(fixed == (witness is None), "universal agreement")
                if not fixed:
                    require(witness in actual and witness[i] != witness[j], "witness")
    print(f"Exhaustive on 3–5 labels    {families} covered triple families,"
          f" {assignments} direct assignments")


def cubic(step):
    edges = ([(i, (i + 1) % 5) for i in range(5)]
             + [(i + 5, 5 + (i + step) % 5) for i in range(5)]
             + [(i, i + 5) for i in range(5)])
    return [tuple(i for i, pair in enumerate(edges) if v in pair) for v in range(10)]


def checked(name, n, rows, count, tree=None):
    result = solve(n, rows, tree)
    require(result.count == count, name + " count")
    require(result.max_states <= 3 ** result.width, "cut rank bound")
    require(all(valid(result.colors(s), rows) for s in result.samples), name + " samples")
    exponent = (result.count & -result.count).bit_length() - 1
    shown = (str(result.count) if result.count.bit_length() < 100
             else f"{result.count >> exponent} * 2^{exponent}")
    print(f"{name}    labels={n} rows={len(rows)} width={result.width}"
          f" crossing={result.max_crossing} states={result.max_states}"
          f" nullity={n-result.rank} span={len(result.span)}"
          f" samples={len(result.samples)} total={shown}")
    return result


def controls():
    prism = checked("Prism", 15, cubic(1), 30)
    petersen = checked("Petersen", 15, cubic(2), 0)
    require(prism.rank == petersen.rank == 9, "matched binary ranks")
    checked("All triples on four labels", 4, list(combinations(range(4), 3)), 0)

    # A private third label for each edge of K4 minus edge 2--3.
    rows = [(0, 1, 4), (0, 2, 5), (0, 3, 6), (1, 2, 7), (1, 3, 8)]
    r = checked("Missing edge", 9, rows, 6)
    require(9 - r.rank == 4 and len(r.span) == 2, "ordinary vs covering span")
    require(r.witness(2, 3) is None, "missing edge must agree")
    separating = r.witness(2, 1)
    require(valid(separating, rows) and separating[2] != separating[1], "separation")
    print(f"  Forced classes {r.classes()}    witness separating 2 and 1 {separating}")

    chain = [(2*i, 2*i + 1, 2*i + 2) for i in range(512)]
    small = checked("Short chain", 9, chain[:4], 48)
    reverse = (balanced(range(0, 9, 2)), balanced(range(1, 9, 2)))
    wide = checked("Same chain, even labels first", 9, chain[:4], 48, reverse)
    require(wide.width > small.width and small.classes() == wide.classes(), "order")
    long = checked("Long chain", 1025, chain, 3 * 2**512)
    require(long.width == 2 and len(long.classes()) == 1025, "long chain")
    fan = [(0, 1, i) for i in range(2, 1026)]
    narrow = checked("Shared pair", 1026, fan, 6)
    require(narrow.width == 1 and narrow.max_crossing == 1024, "wide but dependent")
    require(narrow.classes() == [[0], [1], list(range(2, 1026))], "shared pair")


if __name__ == "__main__":
    exhaustive()
    controls()
    print("All checks passed.")
