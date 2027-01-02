"""Audit 3, part 2, own code. Wider search on one pair from {is, isnt}: laws that read the count pattern (actor, target, third) exactly up to 5 items."""
import itertools
from order1 import *
def ends1(law, cap, beyond, stop_at=2):            # one act at a time is enough to find two different endings
    ends = set(); seen = {START}; todo = [START]
    while todo and len(ends) < stop_at:
        X = todo.pop(); A = allowed(X, law)
        if not A: ends.add(X); continue
        if beyond and len(X) >= cap: ends.add('goes on'); continue
        for s in A:
            Y = X | {s}
            if Y not in seen: seen.add(Y); todo.append(Y)
    return ends
k4 = [(1, 1, 2), (1, 2, 1), (2, 1, 1)]
print('V. Patterns that can occur with 3 or 4 items: (1,1,1), (1,1,2), (1,2,1), (2,1,1). Allow all from 5 items on:')
for bits in itertools.product((0, 1), repeat=4):
    T = dict(zip([(1, 1, 1)] + k4, bits)); e = ends1(lambda a, t, o: T.get((a, t, o), 1), 5, 1, 99)
    print('  ', {k: v for k, v in T.items()}, 'endings', len(e), '| one result' if e == {'goes on'} else '')
k5 = [p for p in ((a, t, 5 - a - t) for a in range(1, 4) for t in range(1, 5 - a)) if min(p) >= 1]
print('W. Patterns with 5 items:', k5)
for beyond in (0, 1):
    n = one = stops = 0
    for bits in itertools.product((0, 1), repeat=len(k4) + len(k5)):
        T = dict(zip(k4 + k5, bits)); e = ends1(lambda a, t, o: T.get((a, t, o), 1 if a + t + o < 4 else beyond), 6, beyond); n += 1
        one += len(e) == 1; stops += len(e) == 1 and 'goes on' not in e
    print(f'   beyond 5 items {"allow" if beyond else "forbid"} everything: {n} laws; one ending in every order {one}; and that ending is a stop {stops}')
