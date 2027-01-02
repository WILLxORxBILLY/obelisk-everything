from itertools import combinations, product
from pathlib import Path
import json

root = Path(__file__).resolve().parents[2]
source = root / "cut-recovery/signed/plucker/obelisk-k11-reduction/universal/overlap/five-walk/synthesis/eight.json"
evidence = json.loads(source.read_text())

def echelon(rows):
    pivots = {}
    for row in rows:
        for bit in sorted(pivots, reverse=True):
            if (row >> bit) & 1:
                row ^= pivots[bit]
        if row:
            pivots[row.bit_length() - 1] = row
    return pivots

def reduce_row(row, pivots):
    for bit in sorted(pivots, reverse=True):
        if (row >> bit) & 1:
            row ^= pivots[bit]
    return row

basis = echelon(evidence["rows"])
assert len(basis) == 31
for left in combinations(range(11), 5):
    left = set(left)
    crossing = sum(1 << index for index, (u, v) in enumerate(evidence["order"]) if (u in left) != (v in left))
    assert len(echelon(row & crossing for row in evidence["rows"])) == 30
all_classes = set()
for triangle, origin in zip(evidence["triangles"], evidence["origins"]):
    edge_bits = [1 << bit for bit in range(55) if (triangle >> bit) & 1]
    assert len(edge_bits) == 3
    eight = {reduce_row(origin ^ sum(part), basis) for size in range(4) for part in combinations(edge_bits, size)}
    assert len(eight) == 8 and not all_classes.intersection(eight)
    all_classes.update(eight)
assert len(all_classes) == 1320
print("Cut witness: 462 projection ranks and 1320 pairwise distinct quotient classes")

def scanner(word):
    return ''.join(a for a, b in zip(word[::2], word[1::2]) if a != b), word[-1:] if len(word) % 2 else '', len(word) > 1 and word[0] != word[1]

for depth in range(1, 4):
    choices = list(product(('', 'A', 'B'), (False, True)))
    for tape in product(choices, repeat=depth):
        word = 'AB'
        for remainder, decision in reversed(tape):
            encoded = ''.join('AB' if c == 'A' else 'BA' for c in word)
            word = (encoded + 'AA' if decision else 'AA' + encoded) + remainder
        for digit in tape:
            word, remainder, decision = scanner(word)
            assert (remainder, decision) == digit
        assert word == 'AB'
print("Scanner: all jointly prescribed tapes through depth 3 over the final word AB")

def one_update(rows):
    next_rows = [dict(), dict()]
    for row_index, row in enumerate(rows):
        for ix, (b, c, left, tip) in row.items():
            if ix not in rows[1 - row_index] or (not left and ix - 1 not in row) or (not tip and ix + 1 not in row):
                continue
            carried = row.get(ix - 1, (0, 0, 0, 0))
            birth = tip and b and c
            next_rows[row_index][ix] = (b ^ c, int(left or (carried[0] and carried[1])), left, tip ^ birth)
            if birth:
                next_rows[row_index][ix + 1] = (0, 1, 0, 1)
    return next_rows

for width in range(1, 6):
    age = 2**width - 1
    start = [{0:(0,1,1,1)}, {0:(0,1,1,1)}]
    for _ in range(age):
        start = one_update(start)
    assert len(start[0]) == width and start[0] == start[1]
    for a, b in product(range(2**width), repeat=2):
        rows = [{i:(v[0] & (1 ^ ((mask >> i) & 1)), *v[1:]) for i,v in row.items()} for mask,row in zip((a,b),start)]
        timeout = 2*width + 2 + min(a, b)
        for elapsed in range(1, timeout + 1):
            rows = one_update(rows)
            if not any(rows):
                break
        assert bool(any(rows)) == (a == b)
        if a != b:
            assert elapsed == timeout
print("Ladder: all erasure pairs at widths 1–5, exact extinction times")

for slots, target in ((4, 50), (6, 26282)):
    pairs = list(combinations(range(slots), 2))
    pair_index = {pair: i for i, pair in enumerate(pairs)}
    masks = []
    for a in range(slots - 1):
        vectors = [{i} for i in range(slots)]
        vectors[a], vectors[a + 1] = {a, a + 1}, {a}
        changed = []
        for i, j in pairs:
            mask = 0
            for x, y in product(vectors[i], vectors[j]):
                if x != y:
                    mask ^= 1 << pair_index[tuple(sorted((x, y)))]
            changed.append(mask)
        masks.append((1 << pair_index[(a, a + 1)], changed))
    transitions = [
        tuple(sum((bin(state & mask).count("1") % 2) << i for i, mask in enumerate(changed)) if (state & allowed) else -1 for allowed, changed in masks)
        for state in range(1 << len(pairs))
    ]
    classes = [0] * len(transitions)
    for depth in range(1, 100):
        labels = {}
        updated = [labels.setdefault(tuple(classes[end] if end >= 0 else -1 for end in row), len(labels)) for row in transitions]
        if updated == classes:
            break
        if slots == 6 and depth in (14, 15):
            assert (updated[712] != updated[728]) == (depth == 15)
        classes = updated
    assert max(classes) + 1 == target
    if slots == 6:
        assert depth == 16
    print("Guarded crossing:", slots, "slots,", target, "classes,", depth - 1, "maximum separating depth")

visible_steps = {
    "A": dict(z="z", a="a", b="c", c="b"),
    "B": dict(z="c", a="c", b="b", c="a"),
    "C": dict(z="b", a="b", b="a", c="c"),
}
for horizon in range(1, 61):
    top = (horizon + 1) // 2
    z = ("z", 0)
    bases = [z]
    for level in range(top):
        bases.append(("c", level))
        if level < horizon // 2:
            bases.append(("a", level))
    states = set(bases) | {("b", index) for index in range(top)}
    assert len(states) == 1 + horizon + top
    a = {state: (("c" if state[0] == "b" else "b"), state[1]) if state[0] in ("b", "c") else state for state in states}
    b = dict(zip(bases, bases[1:] + bases[:1]))
    b.update({state: state for state in states if state[0] == "b"})
    c = {state: a[b[a[state]]] for state in states}
    for op in (a, b, c):
        assert set(op) == set(op.values()) == states
    front = {(z, "z")}
    for layer in range(horizon + 1):
        assert all(state[0] == label for state, label in front)
        front = set((op[state], visible_steps[name][label]) for state, label in front for name, op in zip("ABC", (a,b,c)))
print("D10: independent matching permutations and every mixed-word layer for depths 1–60")
