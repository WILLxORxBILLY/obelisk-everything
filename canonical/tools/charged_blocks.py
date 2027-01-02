"""Compare unrestricted and charged J8 turn orbits for five held records."""
from collections import Counter, defaultdict
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
from refinements import base, pairing


def partition(held, charged):
    grades = range(256)
    actors = [a for a in grades if all(not pairing(a, k) for k in held)
              and (not charged or (base(a) ^ (a.bit_count() & 1)))]
    # Union the two ends of every positive turn. Only the identity is idle
    # on all grades. The zero actor has no positive entries.
    parent = list(grades)

    def find(x):
        while parent[x] != x:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x

    for a in actors:
        for x in grades:
            if pairing(x, a):
                parent[find(x)] = find(x ^ a)
    parts = defaultdict(list)
    for x in grades:
        parts[find(x)].append(x)
    by_reading = defaultdict(list)
    for group in parts.values():
        readings = {tuple(pairing(x, k) for k in held) for x in group}
        assert len(readings) == 1
        by_reading[readings.pop()].append(len(group))
    return len(actors), Counter(tuple(sorted(row)) for row in by_reading.values())


def main():
    for held, count, expected in [
        ((), 120, {(1,120,135): 1}),
        ((1,2,6,33), 10, {(1,5,10): 16}),
        ((9,18,97,134), 10, {(1,5,10): 16}),
        ((3,80,83), 36, {(1,27,36): 4}),
        ((1,), 64, {(1,1,63,63): 1, (56,72): 1}),
    ]:
        actors, profile = partition(held, True)
        print(held, actors, dict(profile))
        assert actors == count and profile == expected
        if len(held) == 4:
            assert partition(held, False)[1] == {(1,15): 16}


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    main()
