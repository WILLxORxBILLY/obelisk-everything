"""Every world with up to six things: all 202 tables of otherness with at least one pair that is other, and where each of them ends. Own code, standard library
only, written apart from the census programs of the deep pass (tools/whole_fibre_check.py, sequential_forcing_check.py), so that it is a second count of the same thing.

A table of otherness on n things is a graph. The meaning of a thing is its row (F7). Meanings add, and the comparison is the one of F8. Every meaning gets a place in
a cube of 4 x 4 x 4: on each axis it is silent (0) or one of three that are other to each other (1, 2, 3, and 1 + 2 = 3). Two meanings are other if an odd number
of axes has two that are other. So a place is a number from 0 to 63, two bits for each axis, and the sum of two meanings is their exclusive or.
Writes data/worlds.js."""
import itertools, math
from collections import Counter
from fractions import Fraction
from common import *

AX = [[c >> 2 * k & 3 for k in range(3)] for c in range(64)]
OTHER = [[sum(1 for a, b in zip(AX[u], AX[v]) if a and b and a != b) & 1 for v in range(64)] for u in range(64)]
awake = lambda c: sum(1 for a in AX[c] if a)


def closure(S):
    """all meanings that can come if two that are other make their sum"""
    S = set(S) - {0}
    while True:
        new = {u ^ v for u in S for v in S if OTHER[u][v]} - S
        if not new:
            return frozenset(S)
        S |= new


def pieces(S):
    """parts of a set of meanings that no comparison joins"""
    left, out = set(S), []
    while left:
        part, go = set(), [min(left)]
        while go:
            x = go.pop()
            if x not in part:
                part.add(x)
                go += [y for y in left if OTHER[x][y] and y not in part]
        out.append(frozenset(part))
        left -= part
    return sorted(out, key=lambda p: (len(p), sorted(p)))


pairs_of = lambda marks: frozenset(a ^ b for a, b in itertools.combinations(marks, 2))
# where each world ends: the same places for every world that ends there. With three axes the sets are taken so that the axes can trade places
LINE = frozenset((1, 2, 3))
SHEET10 = pairs_of((4, 8, 13, 14, 15))                                               # five, each other to each. In the sheet they make a block of nine and one corner
CUBE21 = pairs_of((21, 6, 24, 33, 7, 28, 49))                                          # (1,1,1), (2,1,0) and its turns, (3,1,0) and its turns: seven, each other to each
ENDS = [
    dict(id='m3', places=LINE, axes=1, marks=3),
    dict(id='m10', places=SHEET10, axes=2, marks=5),
    dict(id='m15', places=frozenset(range(1, 16)), axes=2, marks=6),
    dict(id='m21', places=CUBE21, axes=3, marks=7),
    dict(id='m36', places=frozenset(c for c in range(64) if awake(c) % 2), axes=3, marks=0),
    dict(id='m3+3', places=frozenset(c for c in range(16) if awake(c) == 1), axes=2, marks=0),
    dict(id='m3+3+3', places=frozenset(c for c in range(64) if awake(c) == 1), axes=3, marks=0),
    dict(id='m3+10', places=LINE | frozenset(c << 2 for c in SHEET10), axes=3, marks=0)]


def graphs(n):
    """one table for each kind: all 2^(n(n-1)/2) tables, sorted into classes by renaming the things. In each class the one that is easiest to draw on a circle"""
    E = list(itertools.combinations(range(n), 2))
    at = {e: i for i, e in enumerate(E)}
    perms = [[at[tuple(sorted((p[a], p[b])))] for a, b in E] for p in itertools.permutations(range(n))]
    cross = [sum(1 << j for j, (c, d) in enumerate(E) if a < c < b < d or c < a < d < b) for a, b in E]
    length = [min(b - a, n - b + a) for a, b in E]
    bits = lambda m: [i for i in range(len(E)) if m >> i & 1]
    looks = lambda m: (sum(bin(m & cross[i]).count('1') for i in bits(m)) // 2, sum(length[i] for i in bits(m)), m)
    seen, out = bytearray(1 << len(E)), []
    for m in range(1, 1 << len(E)):
        if seen[m]:
            continue
        b = bits(m)
        kind = Counter(sum(1 << p[i] for i in b) for p in perms)
        for k in kind:
            seen[k] = 1
        best = min(kind, key=looks)
        out.append(dict(n=n, mask=best, pairs=[E[i] for i in bits(best)], same=kind[best]))   # same: how many renamings change nothing
    return out


def place(w):
    """gives every thing its place, so that the comparisons are those of the table and the world ends in one of the standard sets. The first such choice in a fixed
    order: as few awake axes as possible, then the smallest numbers. Another choice only changes the names of the places"""
    n = w['n']
    other = [[0] * n for _ in range(n)]
    for a, b in w['pairs']:
        other[a][b] = other[b][a] = 1
    todo = [i for i in range(n) if any(other[i])]
    for k, end in enumerate(ENDS):
        cand, got = sorted(end['places'], key=lambda c: (awake(c), c)), {}

        def go(j):
            if j == len(todo):
                return closure(got.values()) == end['places']
            for c in cand:
                if all(OTHER[c][got[i]] == other[todo[j]][i] for i in todo[:j]):
                    got[todo[j]] = c
                    if go(j + 1):
                        return True
                    del got[todo[j]]
            return False
        if go(0):
            return k, [got.get(i, 0) for i in range(n)]
    raise SystemExit('a world that ends in none of the sets: %s' % w)


def rounds(codes, many, law='once'):
    """exact numbers of things for each meaning, after each round. In a round all acts that the law owes are done at once. Four laws, each of them supplied:
    once: every pair of things that is other acts once, new things too (premises S0 to S5 of the ledger; contract K3). both: the same, but x with y and y with x are two acts,
    as on the page Shares and in RESULTS.md. again: every such pair acts in every round (the repeat
    rounds of ENLISTMENT.md). meanings: every pair of meanings that is other acts once (contract K4). first: only the pairs of the things of the start, once (contract K2)"""
    now = Counter(codes)
    was, seen, out = Counter(), set(), [dict(now)]
    for r in range(many):
        new = Counter(now)
        for u, v in itertools.combinations(sorted(now), 2):
            if OTHER[u][v]:
                if law == 'meanings':
                    n = (u, v) not in seen
                    seen.add((u, v))
                else:
                    n = (now[u] * now[v] - was[u] * was[v]) * (2 if law == 'both' else 1) if law in ('once', 'both') else now[u] * now[v] if law == 'again' or r == 0 else 0
                new[u ^ v] += int(n)
        was, now = now, Counter({c: n for c, n in new.items() if n})
        out.append(dict(now))
    return out


def even(x, part):
    """do the shares inside one part even out? Three meanings: each new number is the product of the other two, so equal numbers stay equal, and others turn into their
    reciprocals for ever. More than three: the map 'draw two that are other, take their sum' is run until nothing changes"""
    if len(part) == 3:
        return len({x[c] for c in part}) == 1
    top = max(x[c] for c in part)
    y = {c: float((x[c] << 60) // top) / 2 ** 60 for c in part}
    pairs = [(u, v) for u, v in itertools.combinations(sorted(part), 2) if OTHER[u][v]]
    for _ in range(400):
        z = dict.fromkeys(part, 0.0)
        for u, v in pairs:
            z[u ^ v] += y[u] * y[v]
        m = max(z.values())
        y = {c: v / m for c, v in z.items()}
    if min(y.values()) < 1 - 1e-9:
        raise SystemExit('the shares of a part with more than three meanings do not even out')
    return True


def fate(w, end, law='once'):
    """what the shares do in the long run when every pair acts once, in rounds. From exact numbers of the things that came in the last rounds, which soon are nearly all.
    Gives a word, and the widest gap that is left: the largest share divided by the smallest, in the part or the parts that lead"""
    run = rounds(w['codes'], 9, law)
    while set(run[-1]) - {0} != end['places'] or set(run[-2]) - {0} != end['places']:
        run = rounds(w['codes'], len(run) + 1, law)
    new, before = ({c: run[k][c] - run[k - 1].get(c, 0) for c in end['places']} for k in (-1, -2))
    parts = pieces(end['places'])
    size = [sum(new[c] for c in p) for p in parts]
    lead = [p for p, s in zip(parts, size) if s == max(size)]
    if any(s != max(size) and s * 1000 > max(size) for s in size):
        raise SystemExit('no part leads clearly yet: %s' % w)
    flat = [even(new, p) for p in lead]
    if len(set(flat)) > 1:
        raise SystemExit('two leading parts of one size that do not do the same: %s' % w)
    if not flat[0]:                                             # it swings: the gap is real, and two rounds later it is the same again
        for p in lead:
            a, b = min(p, key=new.get), max(p, key=new.get)
            if new[b] * 50 < new[a] * 51 or not 0.999 < (new[a] * before[a]) / (new[b] * before[b]) < 1.001:
                raise SystemExit('neither equal nor a swing between two settings: %s' % w)
    return ('one' if len(lead) < len(parts) else 'tie' if len(parts) > 1 else 'all') + ('/equal' if flat[0] else '/swing')


def alone(w):
    """the pairs of things that every renaming leaves in place, among the pairs that are other (the rule of premises S13, S14 and S16 asks for exactly one)"""
    n, P = w['n'], {tuple(p) for p in w['pairs']}
    keep = [p for p in itertools.permutations(range(n)) if all(tuple(sorted((p[a], p[b]))) in P for a, b in P)]
    return sum(all(tuple(sorted((p[a], p[b]))) == (a, b) for p in keep) for a, b in P), len(keep)


def graph(part):
    """the comparison inside one part: every meaning is other to k of the v - 1 rest; two that are other have l partners in common, two that are silent have m. Such a graph is
    called strongly regular. Near equal shares a round shrinks the gap by the largest eigenvalue beside k, divided by k / 2"""
    v, P = len(part), sorted(part)
    k = {sum(OTHER[a][b] for b in P) for a in P}
    both = lambda want: {sum(OTHER[a][c] & OTHER[b][c] for c in P) for a, b in itertools.combinations(P, 2) if OTHER[a][b] == want}
    l, m = both(1), both(0)
    if len(k) != 1 or len(l) != 1 or len(m) > 1:
        raise SystemExit('a part that is not strongly regular: %s' % P)
    k, l, m = k.pop(), l.pop(), (m or {0}).pop()
    if v == 3:
        return [3, 2, 1, 0], [1, 1]
    root = round(((l - m) ** 2 + 4 * (k - m)) ** 0.5)
    if root * root != (l - m) ** 2 + 4 * (k - m):
        raise SystemExit('the eigenvalues are not whole numbers')
    top = max(abs(l - m + root), abs(l - m - root)) // 2
    d = Fraction(2 * top, k)
    return [v, k, l, m], [d.numerator, d.denominator]


def solid():
    """the five families as one specification for tools/models.py, in millimetres: a ball at each place of the family, a ring at the silent place, and the lines of the cube as rods"""
    STEP, balls, rings, rods = 14.0, [], [], []
    for i, e in enumerate(e for e in ENDS if len(pieces(e['places'])) == 1):
        n, x0 = e['axes'], (i - 2) * 72.0
        at = lambda a, b=0, c=0: [x0 + (a - 1.5) * STEP, b * STEP, -(c - (1.5 if n > 2 else 0)) * STEP]
        balls += [[at(*AX[c]), [len(e['places'])] + AX[c]] for c in sorted(e['places'])]
        rings.append([at(0) + [1.0, 0.0, 0.0, 0.0, 1.0, 0.0, 3.1, 0.0, round(2 * math.pi, 6)], [len(e['places']), 0, 0, 0]])
        J, K = range(4 if n > 1 else 1), range(4 if n > 2 else 1)
        rods += [at(0, b, c) + at(3, b, c) for c in K for b in J] + ([at(a, 0, c) + at(a, 3, c) for c in K for a in range(4)] if n > 1 else []) + ([at(a, b, 0) + at(a, b, 3) for b in J for a in range(4)] if n > 2 else [])
    return dict(id='families', title='The five families of meanings in the cube of places: 3, 10, 15, 21 and 36', source='deep-pass-20261222/visual-atlas/tools/worlds.py', groups=[
        dict(kind='ball', mat='white', name='a meaning of the family (its size, then the place on each axis):', r=3.6, data=[b[0] for b in balls], tags=[b[1] for b in balls]),
        dict(kind='arc', mat='grey', name='the silent place of the family:', r=0.8, data=[r[0] for r in rings], tags=[r[1] for r in rings]),
        dict(kind='rod', mat='grey', name='places that differ on one axis only', r=0.8, data=rods, tags=[None] * len(rods))])


ASK = dict(one=lambda w: len(w['pairs']) == 1, alone=lambda w: w['alone'] == 1, equal=lambda w: w['fate'] in ('all/equal', 'tie/equal'), swing=lambda w: w['fate'].endswith('swing'), parts=lambda w: not w['fate'].startswith('all'))


def main():
    N = jload(os.path.join(HERE, 'worlds_notes.json'))
    W = [w for n in range(2, 7) for w in graphs(n)]
    for w in W:
        w['end'], w['codes'] = place(w)
        w['fate'], w['again'] = fate(w, ENDS[w['end']]), fate(w, ENDS[w['end']], 'again')
        w['alone'], same = alone(w)
        if same != w['same']:
            raise SystemExit('two counts of the renamings differ: %s' % w)
    W.sort(key=lambda w: (w['end'], w['n'], len(w['pairs']), w['mask']))
    ends = []
    for k, e in enumerate(ENDS):
        mine = [w for w in W if w['end'] == k]
        parts = pieces(e['places'])
        if closure(e['places']) != e['places'] or sorted(len(p) for p in parts) != [int(x) for x in e['id'][1:].split('+')]:
            raise SystemExit('the set %s is not closed or has other parts' % e['id'])
        regular = [graph(p) for p in parts]
        ends.append(dict(id=e['id'], axes=e['axes'], places=sorted(e['places']), parts=[sorted(p) for p in parts], worlds=len(mine), fates={f: sum(w['fate'] == f for w in mine) for f in sorted({w['fate'] for w in mine})}, again={f: sum(w['again'] == f for w in mine) for f in sorted({w['again'] for w in mine})}, regular=[r[0] for r in regular], shrink=[r[1] for r in regular], **N['ends'][e['id']]))
    worlds = [[w['n'], w['mask'], w['end'], w['codes'], w['fate'], w['alone'], w['same'], w['again']] for w in W]
    write_js('worlds.js', 'worlds', dict(ends=ends, fates=N['fates'], worlds=worlds, asks=[dict(a, worlds=sum(map(ASK[a['id']], W))) for a in N['asks']], refs=N['refs'], laws=N['laws'], solid=solid()), 'Every world with up to six things and where it ends, computed by tools/worlds.py with exact integers.')
    print('worlds: %d (%s); ends: %s; fates: %s; one act only: %d; pairs that no renaming moves, none, one, more: %s' % (len(W), ' '.join('%d:%d' % kv for kv in sorted(Counter(w['n'] for w in W).items())), ' '.join('%s:%d' % (e['id'][1:], e['worlds']) for e in ends), dict(Counter(w['fate'] for w in W)), sum(len(w['pairs']) == 1 for w in W), [sum(min(w['alone'], 2) == k for w in W) for k in range(3)]))


if __name__ == '__main__':
    main()
