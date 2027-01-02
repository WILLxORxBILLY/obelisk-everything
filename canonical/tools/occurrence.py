"""Check what a complete count meter forgets in the anonymous cube model."""
import sys
from collections import Counter
from itertools import combinations, permutations
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from receivers import CUBE, cube_pair, cube_turn, cube_charge

A = (255, 1, 8, 32, 254, 223, 41, 222)
B = (246, 8, 1, 41, 254, 223, 32, 215)


def trace(word, x):
    history = [x]
    for actor in word:
        history.append(cube_turn(actor, history[-1]))
    return history


def signature(words):
    return (tuple(map(cube_charge, words)),
            tuple(cube_pair(i, j) for i, j in combinations(words, 2)))


def twins():
    counts = []
    for x in range(256):
        a, b = (trace(word, x) for word in (A, B))
        assert a[-1] == b[-1] == x
        ka, kb = (sum(i != j for i, j in zip(t, t[1:])) for t in (a, b))
        assert ka == kb
        counts.append(ka)
        if ka == 8:
            assert len(set(a)) == len(set(b)) == 8
            assert signature(A + tuple(a)) == signature(B + tuple(b))
    assert counts.count(8) == 16
    inverse = {}
    for actor in range(1, 256):
        total = sum(h * (-1)**cube_pair(actor, x) for x, h in enumerate(counts))
        assert total % 128 == 0
        if total:
            inverse[actor] = -total // 128
    assert inverse == Counter([215, 222, 223, 246, 247, 247, 254, 255])
    assert trace(A, 1)[1] == 254 and trace(B, 1)[1] == 247
    print('Complete counts', sorted(Counter(counts).items()), 'Inverse', inverse)


def layers():
    group = [p for p in permutations(range(8))
             if all(CUBE[i] >> j & 1 == CUBE[p[i]] >> p[j] & 1
                    for i, j in combinations(range(8), 2))]
    remaining = set(range(1, 256))
    choices = [()]
    while remaining:
        x = min(remaining)
        orbit = {sum(1 << p[i] for i in range(8) if x >> i & 1) for p in group}
        remaining -= orbit
        choices += [w + tuple(sorted(orbit)) for w in choices
                    if all(not cube_pair(i, j) for i, j in combinations((*w, *orbit), 2))]
    maps = [tuple(trace(w, x)[-1] for x in range(256)) for w in choices]
    target = tuple(cube_turn(255, x) for x in range(256))
    assert (len(group), len(choices), len(set(maps))) == (48, 32, 6)
    assert maps.count(target) == maps.count(tuple(range(256))) == 8
    alternatives = [w for w, m in zip(choices, maps) if 255 not in w and m == target]
    shortest = min(map(len, alternatives))
    assert [sorted(w) for w in alternatives if len(w) == shortest] == [[60,90,102,153,165,195]]
    print('Anonymous replacements without 255', len(alternatives), 'minimum', shortest)


if __name__ == '__main__':
    layers()
    twins()
