"""Exact four-wire quantization and optimal label counts by direct coloring."""
from collections import defaultdict, Counter
from fractions import Fraction as Q
from itertools import combinations
from pathlib import Path
import json
import sys

if not __debug__:
    raise RuntimeError('Assertions required')


def ternary(x):
    return str(x//3) + str(x%3)


def build():
    # Each leading 10 is a ternary pair. The terminal tag distinguishes starts.
    starts = []
    for i in range(8):
        block = ''
        for j in range(7):
            k = 0 if i == 7 else min((i-j) % 7, (j-i) % 7)
            block += '10' + ternary(k)
        block += '10' + ternary(i)
        block += str(sum(map(int, block)) % 2)
        assert len(block) == 33 and int(block, 3) % 2 == 0
        x = Q(int(block, 3), 3**len(block)-1)
        assert x.denominator % 2 and x.denominator % 3
        starts.append(x)
    assert len(set(starts)) == 8
    times = []
    all_edges = []
    margin = Q(1)
    for j in range(7):
        n = 2 + 4*j
        classes = defaultdict(list)
        explicit = [(-3)**n * x % 1 for x in starts]
        assert len(set(explicit)) == 8
        for i, u in enumerate(explicit):
            wires = [u, (u+Q(1, 2)) % 1, -u % 1, (Q(1, 2)-u) % 1]
            sig = tuple(int(9*y) for y in wires)
            margin = min(margin, min(min(9*y%1, 1-9*y%1)/9 for y in wires))
            k = sig[0]
            assert sig == (k, k+4, 8-k, 4-k)
            assert Q(1, 3) < 9*u-k < Q(4, 9)
            classes[sig].append(i)
        edges = [classes[s] for s in sorted(classes)]
        assert edges == [[j, 7]] + [sorted([(j-a) % 7, (j+a) % 7]) for a in (1, 2, 3)]
        times.append(dict(n=n, pairs=edges, signatures=list(map(list, sorted(classes)))))
        all_edges.extend(tuple(e) for e in edges)
    assert sorted(all_edges) == list(combinations(range(8), 2))
    assert margin > Q(1, 162)
    # Exact coloring by restricted growth strings. The first occurrence of each
    # color takes the next unused name. Every unordered partition is visited.
    masks = []
    for mask in range(128):
        prior = [set() for _ in starts]
        for j, row in enumerate(times):
            if mask & (1 << j):
                for a, b in row['pairs']:
                    prior[b].add(a)

        def find(seq, used, k):
            v = len(seq)
            if v == 8:
                return seq
            forbidden = {seq[a] for a in prior[v]}
            for c in range(min(used+1, k)):
                if c not in forbidden:
                    sol = find(seq+[c], max(used, c+1), k)
                    if sol:
                        return sol
        for k in range(1, 9):
            answer = find([], 0, k)
            if answer:
                break
        assert len(set(answer)) == k and k <= bin(mask).count('1')+1
        for i, t in enumerate(times):
            if (mask >> i) & 1:
                assert all(answer[a] != answer[b] for a, b in t['pairs'])
        masks.append(dict(labels=k, bits=(k-1).bit_length(), coloring=answer))
    assert all(masks[1 << j]['labels'] == 2 for j in range(7))
    assert masks[-1]['labels'] == 8
    return dict(starts=[str(x) for x in starts], times=times, margin=str(margin), menus=masks)


if __name__ == '__main__':
    data = build()
    target = Path(__file__).with_name('precision.json')
    if sys.argv[1:] == ['--write']:
        with target.open('x') as f:
            json.dump(data, f, separators=(',', ':'))
    assert json.loads(target.read_text()) == data
    print('The Quantized Pairings Theorem. Eight starts, seven times, nine bins per wire.')
    print('56 distinct-within-time records. Checked all 224 wire bins with exact fractions.')
    print('Minimum distance to a boundary in units of pi:', data['margin'], '> 1/162.')
    for j in range(8):
        print(j, 'times. Label-count frequency:',
              dict(sorted(Counter(m['labels'] for i, m in enumerate(data['menus'])
                                  if bin(i).count('1') == j).items())))
    print('All 128 menus solved by finite coloring, all 28 pairs hidden once each.')
    print('One time needs 1 bit. All seven require 3 bits even with unlimited decoding.')
