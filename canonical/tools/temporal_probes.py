"""Independent finite check of the four-hit J8 experiment. No repository inputs."""
from functools import lru_cache

def neighbors(x):
    for i in range(7):
        if ((x >> i) & 3) in (1, 2):
            yield x ^ (3 << i)

def response(x, y):
    return sum((u ^ v).bit_count() % 4 in (1, 2) for u, v in zip(x,y)) % 2

def main():
    paths = [(a,b,c) for a in neighbors(85) for b in neighbors(a)
             for c in neighbors(b) if 85 in neighbors(c)]
    assert len(paths) == len(set(paths)) == 109
    table = [tuple(response(x,y) for y in paths) for x in paths]
    fixed = (10,43,27,55,35,42,96,49)
    def signatures(cols):
        return len({tuple(row[i] for i in cols) for row in table})
    assert signatures(fixed) == 109
    assert all(signatures(fixed[:i]+fixed[i+1:]) < 109 for i in range(8))

    # In seven fixed bits a cell at depth d may contain at most 2^(7-d)
    # signals. Column order is immaterial so keep increasing prefixes only.
    columns = [sum(row[i] << j for j,row in enumerate(table)) for i in range(109)]
    whole = (1 << 109) - 1
    eligible = [c for c in columns if max(c.bit_count(),109-c.bit_count()) <= 64]
    assert len(eligible) == 30
    def split(cell,c):
        return cell & ~c, cell & c
    level = [(0,[whole])]
    counts = [1]
    for depth in range(1,8):
        nxt = []
        for first,cells in level:
            for i in range(first,len(eligible)-(7-depth)):
                parts = [p for x in cells for p in split(x,eligible[i]) if p]
                if max(map(int.bit_count,parts)) <= 1 << (7-depth):
                    nxt.append((i+1,parts))
        level = nxt
        counts.append(len(level))
        if not level:
            break
    assert counts == [1,24,128,22,0]

    # Synthesize an adaptive tree without importing the supplied tree.
    choices = {}
    @lru_cache(None)
    def possible(cell, left):
        n = cell.bit_count()
        if n <= 1:
            return True
        if n > 1 << left:
            return False
        for i in sorted(range(109),key=lambda j:abs(2*(cell & columns[j]).bit_count()-n)):
            a,b = split(cell,columns[i])
            if max(a.bit_count(),b.bit_count()) > (1 << (left-1)):
                break
            if possible(a,left-1) and possible(b,left-1):
                choices[cell,left] = i
                return True
        return False
    assert not possible(whole,6) and possible(whole,7)
    for index,row in enumerate(table):
        cell = whole
        for left in range(7,0,-1):
            if cell.bit_count() == 1:
                break
            probe = choices[cell,left]
            cell = split(cell,columns[probe])[row[probe]]
        assert cell == 1 << index
    print('PASS 109 returns, fixed 8, adaptive 7, surviving prefixes',counts)

if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    main()
