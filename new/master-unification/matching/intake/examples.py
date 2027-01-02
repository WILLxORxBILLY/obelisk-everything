"""Finite cross-checks on J8, using numbers extracted from pinned source text only."""
from itertools import product
from json import loads
from pathlib import Path
from re import findall
from subprocess import check_output

if not __debug__:
    raise SystemExit("Use python3 -B examples.py with assertions enabled")


def passage(key):
    pin, = (p for p in loads(Path("pins.json").read_bytes()) if p["key"] == key)
    blob = check_output(["git", "--no-lazy-fetch", "--no-replace-objects", "cat-file",
                         "blob", pin["commit"] + ":" + pin["path"]]).decode()
    return "\n".join(blob.splitlines()[pin["first"]-1:pin["last"]])


def numbers(text):
    return tuple(int(x) for x in findall(r"\d+", text))


# The chart and refinement in the present-actor proof, with p0 as the low bit.
charged = passage("charged")
rows, U = map(numbers, findall(r"\(([\d,]+)\)", charged))
assert rows == numbers(findall(r"row masks \(([\d,]+)\)", passage("monitor"))[0])
E = tuple(1 << i for i in range(8))
V = range(256)


def polar(x):
    y = 0
    for bit, mask in zip(E, rows):
        if x & bit:
            y ^= mask
    return y


def charge(x):
    return (x.bit_count() + sum((mask & x & (bit-1)).bit_count()
                                for bit, mask in zip(E, rows) if x & bit)) % 2


B = [[(polar(x) & y).bit_count() % 2 for y in V] for x in V]
Q = list(map(charge, V))
R = {x for x in V if Q[x]}
assert len(R) == 120 and len(set(map(polar, V))) == 256
assert all(B[x][y] == Q[x] ^ Q[y] ^ Q[x ^ y] for x, y in product(V, repeat=2))


def turn(a, x):
    return x ^ a if B[a][x] else x


# Recover the unrestricted inverse relation by grouping actual transitions.
inverse = [set() for _ in V]
for a, x in product(V, repeat=2):
    if B[a][x]:
        inverse[turn(a, x)].add((a, x))
for y in V:
    assert inverse[y] == {(a, y ^ a) for a in V if B[a][y]}
    assert len(inverse[y]) == (128 if y else 0)
    if y in R:
        assert len({a for a, x in inverse[y] if a in R and x in R}) == 56

expected = {(a, x) for a in R for x in R if B[a][x]}
assert len(expected) == 6720
for frame in (E, U):
    stack = [frame[:2]]
    seen = set(stack)
    while stack:
        a, x = stack.pop()
        for g in frame:
            pair = turn(g, a), turn(g, x)
            if pair not in seen:
                seen.add(pair)
                stack.append(pair)
    assert seen == expected
print("Positive inverse fibres 128 unrestricted, 56 charged. Both E and U reach 6720 charged pairs.")

# The four operations act on the current target. Retain the intermediate value
# to count failures if a caller stops prematurely after the first two.
failures = 0
for a, x, b in product(V, V, (0, 1)):
    work = b ^ B[a][x]
    y = x ^ (a if work else 0)
    failures += y != turn(a, x)
    work ^= B[a][y]
    y ^= a if work else 0
    assert (y, work) == (turn(a, x), b)
assert failures == 65280
print("KWKW restored 131072 inputs. KW gave", failures, "incorrect targets.")


def span(generators):
    result = {0}
    for g in generators:
        result |= {x ^ g for x in result}
    return result


# Recover the held plane, two words, held input and probe directly from XCV.
monitor = passage("monitor")
W = numbers(findall(r"W=\[([\d,]+)\]", monitor)[0])
assert len(span(W)) == 16 and not any(Q[x] for x in span(W))
words = findall(r"word \[([\d,]+)\], (?:held grade )?k=(\d+), (?:fixed comparison )?p=(\d+), trace ([\d,]+)", monitor)
assert len(words) == 2
for r, (raw, k, p, trace) in zip((2, 4), words):
    word, k, p = numbers(raw), int(k), int(p)
    assert k in span(W) and all(a in R for a in word)
    image = list(V)
    pulses, ranks = [], []
    for i in range(len(word)+1):
        if i:
            image = [turn(word[i-1], x) for x in image]
        pulses.append(B[p][image[k]] ^ B[p][k])
        ranks.append(len(span(image[x] ^ x for x in W)).bit_length() - 1)
    assert tuple(pulses) == numbers(trace) and pulses == ranks
    assert all(image[x] == x for x in span(W))
    assert len({x ^ image[x] for x in V}) == 1 << r
    assert sum(ranks) == (3 if r == 2 else 6)
    print("Rank", r, "held displacement ranks and monitor", pulses, "sum", sum(ranks))

# Check the two hidden-actor examples on the complete launch set and compare
# each internal Gram matrix directly. A basis probe can still split histories.
A, C = map(numbers, findall(r"\| [AB] \| ([^|]+)\|", passage("twins")))
assert 255 in A and 255 not in C and len(set(A)) == len(set(C)) == 8


def states(word, initial):
    result = [initial]
    for actor in word:
        result.append(turn(actor, result[-1]))
    return tuple(result)


def hits(path):
    return sum(x != y for x, y in zip(path, path[1:]))


def data(labels):
    return tuple(Q[x] for x in labels), tuple(B[x][y] for x in labels for y in labels)


hot = []
separators = set(E)
for x in V:
    first, second = states(A, x), states(C, x)
    assert first[-1] == second[-1] == x and hits(first) == hits(second)
    if hits(first) == 8:
        assert len(set(first)) == len(set(second)) == 8
        assert data(A + first) == data(C + second)
        separators &= {p for p in E if B[p][first[1]] != B[p][second[1]]}
        hot.append(x)
assert len(hot) == 16 and separators == {16, 128}
print("Twin returns agree on all 256 counts and", len(hot),
      "fully moving internal tables. Fixed basis probes 16 and 128 each separate all 16 at cut one.")
