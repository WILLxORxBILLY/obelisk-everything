"""Check agreement of published search logs for K30. Does not enumerate lifts."""
import json
from pathlib import Path

from intake import PINS, git


def check():
    source = json.loads((PINS/'sources.json').read_bytes())['anchors']['K30']
    folder = Path(source['path']).parent

    def rows(file):
        return [line.split() for line in git('show', source['commit']+':'+str(folder/file)).decode().splitlines()]

    wave = rows('deep.txt')
    joined = rows('fused143.txt')
    needs = [(int(i), int(k)) for tag, i, k in (r for r in wave if r[:1] == ['need'])]
    layers = [tuple(map(int, r[1:])) for r in joined if r[:1] == ['layer']]
    if [i for i, *_ in layers] != list(range(73)) or needs[::-1] != [r[:2] for r in layers]:
        raise ValueError('Requested and joined layers differ')
    if any(not (0 < keys <= count <= keys * width) for _, keys, count, width in layers):
        raise ValueError('Inconsistent lift multiplicity')
    if (sum(r[1] for r in layers), sum(r[2] for r in layers)) != (232529578, 1013184693):
        raise ValueError('Aggregate layer counts')
    if joined[-1] != 'complete 143 7250706 310235099 85 169 26'.split():
        raise ValueError('Reported terminal costs')
    history = [tuple(map(int, r[1:])) for r in joined if r[:1] == ['progress']]
    if [r[0] for r in history] != list(range(10000, 7250707, 10000)):
        raise ValueError('Missing joint search checkpoint')
    history.append(tuple(map(int, joined[-1][2:6])))
    for a, b in zip(history, history[1:]):
        if a[1] > b[1] or a[2] > b[2] or a[3] < b[3]:
            raise ValueError('Inconsistent cumulative search record')
    print('PASS 73 layer counts and', len(history)-1, 'progress checkpoints. Log consistency only.')


if __name__ == '__main__':
    check()
