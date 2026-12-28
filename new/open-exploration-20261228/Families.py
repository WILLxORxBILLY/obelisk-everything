"""Test pair preservation on the Shifts quartet. Generate a native table."""
from itertools import combinations
from pathlib import Path
from signed import graph

states, incoming, _ = graph(3)
signs = [dict(s) for s in states]
steps = [dict() for _ in states]
for y, letters in incoming.items():
    for letter, sources in letters.items():
        for x in sources:
            steps[x][letter] = y


def find(row):
    obs = {(1 if a in '+-' else 8) << i: int(a in '1-') for i, a in enumerate(row)}
    x, = [j for j, s in enumerate(signs) if obs.items() <= s.items()]
    return x


def conflicts(i, j):
    a, b = signs[i], signs[j]
    return {v for v in a.keys() & b.keys() if a[v] != b[v]}


def B(a,b):
    return (((a >> 3) & b).bit_count() + ((b >> 3) & a).bit_count()) % 2


def column(name, xs):
    return 'read ' + name + ' = ' + str(xs)


def main():
    rows = [find(row) for row in ('01+', '1+0', '+01', '---')]
    questions = sorted({c for c,r in steps[0]})
    assert len(questions) == 35
    lines = ['# Rows are the 35 nonzero singular charges in ascending (z << 3) | x order.',
             '# Each lost column reports a previously distinguishable pair with a',
             '# common reply that leaves compatible signs. Source order 01+,1+0,+01,---.',
             'model Quartet { case 35 }', column('chargeid', questions),
             column('zeroes', [0]*35)]
    names = []
    hits = []
    for a,b in combinations(range(4), 2):
        i,j = rows[a],rows[b]
        witness, = conflicts(i,j)
        print(a,b,'opposite on',witness)
        lost = [int(any((c,r) in steps[i] and (c,r) in steps[j] and
                        not conflicts(steps[i][c,r], steps[j][c,r]) for r in (0,1)))
                for c in questions]
        assert lost == [B(c,witness) for c in questions]
        name = 'lost'+str(a)+str(b)
        lines.append(column(name,lost))
        names.append(name)
        hits.append(lost)
    assert all(map(any, zip(*hits)))
    lines.append('prove covers(['+', '.join(names)+'],chargeid)')
    for omit in range(6):
        lines.append('refute covers(['+', '.join(n for i,n in enumerate(names) if i!=omit)+'],chargeid)')
    union = names[0]
    for i,v in enumerate(names[1:]):
        lines.append(f'read union{i} = other(other({union},{v}),change({union},{v}))')
        union = f'union{i}'
    lines.append(f'prove force(zeroes,0,{union},1)')
    contents = '\n'.join(lines)+'\n'
    assert Path('Quartet.obl').read_text() == contents
    print('35 first questions, 210 pair checks, no safe first question')


if __name__ == '__main__':
    main()
