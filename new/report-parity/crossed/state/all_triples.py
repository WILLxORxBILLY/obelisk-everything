"""All triples, retaining preparation even when the last comparison is silent."""
from itertools import product
from census import LABELS, B, masks, turn, successors

cases = []
for x, y, a in product(LABELS, repeat=3):
    e = turn(turn(x, y), a)
    u, v = turn(x, a), turn(y, a)
    assert e == turn(u, v)
    cases.append((masks([x, y, a]), masks([turn(x, y), e]), masks([u, v, e]), B(y, a)))

passed = 0
for w in range(1 << len(LABELS)):
    all_ok = cross_ok = True
    for need, left, right, positive in cases:
        if w & need == need and w | left != w | right:
            all_ok = False
            if positive:
                cross_ok = False
                break
    closed = not (successors(w) - {w})
    assert all_ok == cross_ok == (closed or w.bit_count() <= 2), w
    passed += all_ok
assert passed == 263
print(len(cases), "triples including silent inputs")
print(passed, "of 32768 sets pass both tests, exactly the closed sets and sets of size at most two")
print("PASS")
