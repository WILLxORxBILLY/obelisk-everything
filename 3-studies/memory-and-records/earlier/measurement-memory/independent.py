"""Independent integer audit of Controls/points.json. Python 3.9+, no dependencies.

Run python3 -B independent.py. No generator or checker is imported. The
JSON is read only after reconstructing the words and computing the counts.
"""
from collections import Counter
from itertools import combinations, product
import json
from math import gcd
from pathlib import Path

if not __debug__:
    raise RuntimeError("Enable assertions")

N = 33
DEN = 3**N - 1
UNITS = [a for a in range(N) if gcd(a, N) == 1]
TIMES = {(a, b): tuple((a * i + b) % N for i in range(N))
         for a, b in product(UNITS, range(N))}
TARGETS = [(0, 1), (0, 1, 3), (0, 1, 12)]


def report_word(row, tag):
    # Zero in the eighth row, otherwise distance to each position on a 7-cycle.
    bins = [0 if row == 7 else abs((row - j + 3) % 7 - 3) for j in range(7)]
    digits = []
    for number in bins + [tag]:
        digits.extend((1, 0, *divmod(number, 3)))
    digits.append(sum(digits) % 2)
    assert len(digits) == N and sum(digits) % 2 == 0
    numerator = sum(d * 3**i for i, d in enumerate(reversed(digits)))
    assert 0 < numerator < DEN and numerator % 2 == 0
    states = []
    word = []
    for i in range(N):
        # Reading slot i advances the periodic ternary expansion by 2(i+1) digits.
        shift = 2 * (i + 1) % N
        y = (numerator * 9**(i + 1)) % DEN
        assert 9 * y // DEN == 3 * digits[shift] + digits[(shift + 1) % N]
        states.append(y)
        wires = (y, y + DEN // 2, -y, DEN // 2 - y)
        word.append(tuple(9 * (v % DEN) // DEN for v in wires))
    assert len(set(states)) == N and states[-1] == numerator
    assert word[:14:2] == [(b, b + 4, 8 - b, 4 - b) for b in bins]
    return numerator, tuple(word)


def canonical(shape):
    # Normalize one member to zero. Any lexicographically least image has
    # zero as its first entry, so only these translations can attain it.
    return min(tuple(sorted(a * (x - origin) % N for x in shape))
               for origin in shape for a in UNITS)


def shape_catalogue():
    assert len(TIMES) == len(set(TIMES.values())) == 660
    assert all(sorted(h) == list(range(N)) for h in TIMES.values())
    sizes = Counter(canonical(shape) for length in (2, 3)
                    for shape in combinations(range(N), length))
    assert Counter(map(len, sizes)) == {2: 3, 3: 12}
    stabilizers = {}
    for shape in sorted(sizes, key=lambda s: (len(s), s)):
        stab = sum(tuple(sorted(h[x] for x in shape)) == shape for h in TIMES.values())
        assert stab * sizes[shape] == len(TIMES)
        stabilizers[shape] = stab
    assert all(shape in stabilizers for shape in TARGETS)
    return stabilizers


def transformed_count(word, shape, stabilizer):
    # Count the maps directly, including repeated images, then divide by
    # the number of maps that carry the original unordered set to itself.
    i, j, l = shape if len(shape) == 3 else (*shape, shape[-1])
    ordered = sum(word[h[i]] == word[h[j]] == word[h[l]] for h in TIMES.values())
    assert ordered % stabilizer == 0
    return ordered // stabilizer


def progression_count(word):
    # Every ordered pair of different endpoints has a unique midpoint mod 33.
    inv_two = pow(2, -1, N)
    return sum(word[i] == word[j] == word[(i + j) * inv_two % N]
               for i, j in product(range(N), repeat=2) if i != j)


def verify_table(words, stabilizers):
    vectors = {key: tuple(transformed_count(w, shape, n) for shape, n in stabilizers.items())
               for key, w in words.items()}
    paths = list(stabilizers)
    indices = [paths.index(s) for s in TARGETS]
    actual = []
    for (row, tag), vec in vectors.items():
        x, y, z = (vec[j] for j in indices)
        actual.append(dict(row=row, tag=tag, x=x, y=y, z=z, T=progression_count(words[row, tag])))
    data = json.loads(Path(__file__).with_name("Controls").joinpath("points.json").read_text())
    assert actual == sorted(data, key=lambda item: (item["row"], item["tag"]))
    assert len({tuple(v[j] for j in indices) for v in vectors.values()}) == 72
    print("Compared every row, tag, x, y, z and T with Controls/points.json. All 72 match.")
    print("Shapes (representative, stabilizer, number of distinct unordered images):")
    for s, stab in stabilizers.items():
        print(" ", s, stab, len(TIMES) // stab)
    print("15 counts. Coordinate indices below start at zero in the order above.")
    for length in (1, 2, 3):
        row_hits = []
        full_hits = []
        tested = 0
        for subset in combinations(range(15), length):
            tested += 1
            signatures = {key: tuple(v[j] for j in subset) for key, v in vectors.items()}
            n = len(set(signatures.values()))
            if n == len({(key[0], value) for key, value in signatures.items()}):
                row_hits.append(subset)
            if n == len(words):
                full_hits.append(subset)
        assert (tested, len(row_hits), len(full_hits)) == {1: (15, 0, 0), 2: (105, 0, 0),
                                                          3: (455, 68, 8)}[length]
        print(" ", length, "counts. Tested", tested, "separate rows", len(row_hits),
              "separate (row,tag)", len(full_hits))
        if length == 3:
            print("  All successful triples for (row,tag):", full_hits)


def equality_code(word, times):
    # Distance to the previous identical report, or zero on a new report.
    # Prefixes of this code are identical exactly for equal report partitions.
    previous = {}
    output = []
    for pos, t in enumerate(times):
        report = word[t]
        output.append(pos - previous.get(report, pos))
        previous[report] = pos
    return bytes(output)


def row_partition(groups):
    """Minimum fixed row-only labels by DP over all induced row subsets.

    An admissible single label contains at most one row from every set of
    rows that can produce the same prefix. Try every such subset containing
    the lowest remaining row. The rest is a smaller problem already solved.
    """
    forbidden = {pair for group in groups for pair in combinations(sorted(group), 2)}
    valid = [mask for mask in range(1, 256)
             if all(not (mask & (1 << i) and mask & (1 << j)) for i, j in forbidden)]
    best = [()]
    for rest in range(1, 256):
        first = rest & -rest
        best.append(min(((take,) + best[rest ^ take] for take in valid
                         if take & first and take & rest == take), key=len))
    labels = tuple(next(j for j, group in enumerate(best[-1]) if (1 << i) & group)
                   for i in range(8))
    assert all(labels[i] != labels[j] for i, j in forbidden)
    return len(best[-1]), labels


def prefixes(words):
    trials = [(equality_code(w, times), (r, t, a, b)) for (r, t), w in words.items()
              for (a, b), times in TIMES.items()]
    print("Prefix experiment: (row,tag,stride,phase), i -> stride*i+phase modulo 33.")
    print("One unknown bijection on whole report names. Trials:", len(trials))
    print("Code entry = distance to prior identical report, or zero for first occurrence.")
    assert len(trials) == 47520
    for size, label in ((1, "row"), (2, "(row,tag)"), (4, "all four parameters")):
        def collision(length):
            seen = {}
            for code, trial in trials:
                short = code[:length]
                old = seen.setdefault(short, trial)
                if old[:size] != trial[:size]:
                    return old, trial, list(short)
            return None
        # A longer prefix can only refine the equality partition of trials.
        length = next((j for j in range(1, N + 1) if collision(j) is None), None)
        witness = collision(length - 1 if length is not None else N)
        assert witness and length == {1: 31, 2: 33, 4: None}[size]
        # Direct pair comparisons independently verify the ambiguity witness.
        def equalities(trial):
            row, tag, stride, phase = trial
            z = [words[row, tag][i] for i in TIMES[stride, phase]]
            return {(i, j) for i, j in combinations(range(len(witness[2])), 2) if z[i] == z[j]}
        assert equalities(witness[0]) == equalities(witness[1])
        print(" ", label, "minimum prefix", length if length else "never (periodic ambiguity)")
        print("  Last ambiguous prefix:", witness)
    print("Prefix length, distinct codes, codes ambiguous for row / (row,tag):")
    amounts = []
    labelings = []
    for j in range(N + 1):
        table = {}
        for code, trial in trials:
            table.setdefault(code[:j], set()).add(trial[:2])
        groups = [{row for row, tag in group} for group in table.values()]
        if j >= 29:
            print(" ", j, len(table), sum(len(g) > 1 for g in groups),
                  sum(len(g) > 1 for g in table.values()))
        amount, labels = row_partition({tuple(sorted(g)) for g in groups})
        amounts.append(amount)
        labelings.append(labels)
    assert amounts == [8] * 14 + [7] * 6 + [6] * 2 + [5] + [4] * 3 + [3] * 2 + [2] * 3 + [1] * 3
    print("Fixed row-only label, simultaneous over all tags and clock changes.")
    print("From length, minimum labels, fixed bits, assignment in row order:")
    for j, n in enumerate(amounts):
        if not j or amounts[j - 1] != n:
            print(" ", j, n, (n - 1).bit_length(), labelings[j])
    print("Scope: these 72 ternary starts, equality of whole reports and unit strides modulo 33.")


def main():
    raw = {key: report_word(*key) for key in product(range(8), range(9))}
    assert len({start for start, w in raw.values()}) == len(raw) == 72
    words = {key: word for key, (start, word) in raw.items()}
    print("Independent replay: python3 -B independent.py")
    print("Reconstructed 8 rows x tags 0..8, 33 ternary digits with final parity.")
    print("All 72 starts distinct. Each orbit has 33 states and returns to its start.")
    print("All 504 designated reports matched the four-wire formula for every tag.")
    verify_table(words, shape_catalogue())
    prefixes(words)


if __name__ == "__main__":
    main()
