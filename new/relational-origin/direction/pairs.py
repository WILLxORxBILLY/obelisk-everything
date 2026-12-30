"""Finite F19 audit and generated native equalities. Run from the report root."""
from pathlib import Path
from collections import Counter

def B(i,j):
    return ((((i&5)<<1 | (i&10)>>1)&j).bit_count() & 1)

def turn(i, j):
    return j ^ i if B(i,j) else j

def orbit(i,j):
    pairs = []
    while (i,j) not in pairs:
        pairs.append((i,j))
        i,j = turn(i,j),i
    assert pairs[0] == (i,j)
    return pairs

def run():
    header = Path('Respell.obl').read_text().splitlines()[:17]
    header[0] = 'model PairOrbits {'
    names = header[-1].split('[')[1].strip(']').split(',')
    counts = Counter()
    actual,expect = [],[]
    for i in range(1,16):
        for j in range(1,16):
            C = orbit(i,j)
            k = len(C) if len(C)>1 else 0
            assert k == (0 if i==j else 2+B(i,j))
            counts[k] += 1
            state = list(range(16))
            for m in range(1,len(C)+1):
                state = [turn(i,turn(j,x)) for x in state]
                assert (state == list(range(16))) == (m==len(C))
            for (a,b),(c,d) in zip(C,C[1:]+C[:1]):
                assert a == d
                actual.append(f'turn({names[a]},{names[b]})')
                expect.append(names[c])
    print('pairs per support',sorted(counts.items()),'arrows',len(actual))
    # One canonical test per ordered pair suffices. All follow-up steps are in the set.
    by_key = dict(zip(actual,expect))
    assert len(by_key)==225
    header += ['case actual = ['+','.join(by_key)+']',
               'case target = ['+','.join(by_key.values())+']',
               'read zero = other(compare(a,actual),compare(a,actual))']
    for x in 'abcd':
        header.append(f'prove force(zero,0,other(compare({x},actual),compare({x},target)),0)')
    Path('direction/Orbit.obl').write_text('\n'.join(header)+'\n')
if __name__ == '__main__':
    run()
