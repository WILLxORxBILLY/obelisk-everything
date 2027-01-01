"""What the order of acts does to the shares. Own code, Python 3 standard library, exact integers of any size. Writes data/shares.js.

The start is the one of the framework lane's steps 294 to 314: five things, two pairs that are other, linked by a fifth. Their sums give 15 meanings.
Two meanings are other when the comparison is odd. Then an act makes their sum. Every new thing stays and can act. Each ordered pair acts once.

Two questions are put to every thing: is it other to A, is it other to B? A and B are the first linked pair. A thing gives one of four answers. So the
four shares are the place of a point in a tetrahedron, and each corner means that all things give that answer. The map is linear. So limits go to
limits, and the set of limit points goes to the set of limit points.

What decides the order of the acts is supplied in every case:
  rounds   every ready pair acts, then the next round                                                       entropy Report 37 (R17-01)
  single   one act at a time. A target says what is asked for, and the oldest waiting pair serves it        entropy Report 37, Height.md B.3 (R17-05)
  levels   level by level, the pairs of unequal depth first. Inside a level the order is free               entropy Growth.md (R29-22)
  rule     a rule for all acts: by the shapes of their pasts (R32-05), or by a line (R31-03)                framework steps 302 and 294
  lot      each act is drawn by lot from all pairs that wait                                                supplied chance (R32-08, R14-32)
Then the table of step 306: how far must a rule look back, so that no large part of the acts is left in a free order? And a control, found by a referee:
a rule that ranks the same shapes otherwise looks back to the start too, and it does not keep the shares near equal.

The 1,000 simulated runs are kept in data/lots.tsv. 'python3 tools/shares.py --lots' makes that file again (about 20 seconds on four cores), and
tools/check.py runs some of its seeds again."""
import math, os, random, sys
from fractions import Fraction as F
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *

ANDS = [(0, 1), (1, 0), (2, 3), (3, 2)]                                       # the comparison: two pairs of bits
B = lambda a, b: sum((a >> i & 1) * (b >> j & 1) for i, j in ANDS) % 2
START = [1, 2, 4, 8, 5]                                                       # 1 and 2 are other, 4 and 8 are other, and 5 is other to 2 and to 8
K = 15
MEAN = range(1, K + 1)
OTHER = [[u for u in MEAN if B(u, w)] for w in range(K + 1)]                     # the meanings that are other to w. For an output w: u and u + w make it
QA, QB = 1, 2                                                                 # the two things that every thing is compared with
ANSWER = [2 * B(v, QA) + B(v, QB) for v in range(K + 1)]                        # 0 other to neither, 1 to B only, 2 to A only, 3 to both
SIZE = [sum(ANSWER[v] == a for v in MEAN) for a in range(4)]
EQUAL = [F(s, K) for s in SIZE]
assert B(QA, QB) == 1 and all(len(OTHER[w]) == 8 for w in MEAN) and SIZE == [3, 4, 4, 4]

counts = lambda things: [0] + [sum(t == v for t in things) for v in MEAN]
plus = lambda a, b: [p + q for p, q in zip(a, b)]
minus = lambda a, b: [p - q for p, q in zip(a, b)]
group = lambda c: [sum(c[v] for v in MEAN if ANSWER[v] == a) for a in range(4)]     # how many things give each answer
share = lambda h: [F(v, sum(h)) for v in h]
point = lambda h: [*(round(float(s), 6) for s in share(h)), round(math.log10(sum(h)), 6)]  # the four shares, and the number of things by its digits
off = lambda h: float(max(abs(a - b) for a, b in zip(share(h), EQUAL)))
uneven = lambda c: float(max(abs(F(K * c[v], sum(c)) - 1) for v in MEAN))         # how far the share of any one meaning is from even, as a part of even


def pairs(c, d=None):
    """how many ordered pairs, one thing from c and one from d, make each meaning"""
    d = c if d is None else d
    return [0] + [sum(c[u] * d[u ^ w] for u in OTHER[w]) for w in MEAN]


def rounds(start, n):
    """the things after 0, 1, ..., n complete rounds"""
    b, x, out = start, start, [start]
    for _ in range(n):
        x = plus(b, pairs(x))
        out.append(x)
    return out


def spans(seeds):
    got = set(seeds)
    grow = list(got)
    while grow:
        a = grow.pop()
        new = {a ^ b for b in got if B(a, b)} - got
        got |= new
        grow += new
    return got


def many_starts(n=64, steps=12):
    """the start of the lanes, and more starts that reach all 15 meanings. Some hold one meaning many times, so that the starts lie all over"""
    r, out = random.Random(20270101), [('five things, two linked pairs', rounds(counts(START), steps))]
    while len(out) < n:
        s = r.sample(list(MEAN), r.choice((5, 6, 7)))
        if len(spans(s)) < K:
            continue
        b = counts(s)
        for v in r.sample(s, r.choice((1, 1, 1, 2))):
            b[v] += r.choice((3, 6, 12))
        out.append(('%d things' % sum(b), rounds(b, steps)))
    return out


def swing(steps=12):
    """only three meanings, each two of them other: the rounds do not settle"""
    b = counts([1] * 6 + [2, 3])
    assert spans([1, 2, 3]) == {1, 2, 3}
    return rounds(b, steps)


# ------------------------------------------------------------------------------------------------ one act at a time
BLOCKS = [1, 2, 3, 4, 6, 8, 12, 16, 24, 32, 48, 64, 96, 128, 192, 256, 384, 512, 768, 1024, 1536, 2048, 3072, 4096]


def ask(law, warm, used):
    """In block k each meaning is asked for k times, and then the target for k squared more acts. So each pair is served at some point, for its meaning is
    asked for again and again. The counts follow from the requests. That a pair waits for each request is shown with room to spare: what has acted by
    the end of a stage is less than what was ready at its beginning. Returns the counts after each stage, and the least spare part"""
    c, out, spare = warm, [warm], 1
    for k in BLOCKS:
        lin, sq = k * (k + 1) // 2, k * (k + 1) * (2 * k + 1) // 6
        n = [0] + [warm[v] + lin + int(law[v] * sq) for v in MEAN]
        ready = pairs(c)
        for w in MEAN:
            acted = used[w] + n[w] - warm[w]
            assert acted < ready[w], 'no pair waits for this request'
            spare = min(spare, 1 - F(acted, ready[w]))
        c = n
        out.append(c)
    return out, float(spare)


def targets():
    """the targets, as weights in whole numbers"""
    T = [('all things give one answer', [int(a == b) for b in range(4)]) for a in range(4)]
    T += [('two answers, half each', [int(c in (a, b)) for c in range(4)]) for a in range(4) for b in range(a)]
    T += [('three answers, a third each', [int(c != a) for c in range(4)]) for a in range(4)]
    return T + [('equal shares', SIZE)]


def single():
    R = rounds(counts(START), 3)
    warm, used = R[3], minus(R[3], R[0])
    out = []
    for name, weights in targets():
        t = share(weights)
        law = [F(0)] + [t[ANSWER[v]] / SIZE[ANSWER[v]] for v in MEAN]
        path, spare = ask(law, warm, used)
        out.append(dict(name=name, weights=weights, target=t, path=path, spare=spare))
    return out, warm, used


# ------------------------------------------------------------------------------------------------ level by level, with a free order inside
def levels(top=10):
    """for each level: the things before it, the things after its pairs of unequal depth, and how many free acts there are for each answer"""
    x = new = counts(START)
    old = [0] * (K + 1)
    out = []
    for d in range(1, top + 1):
        mixed, free = [2 * v for v in pairs(new, old)], pairs(new)
        T = plus(x, mixed)
        end = plus(T, free)
        out.append(dict(level=d, before=x, mixed=T, free=free, after=end))
        old, new, x = x, minus(end, x), end
    return out


def walk(L, stops):
    """Use the free acts of one level so that the shares visit all stops, in order, and then finish the level. From p to the stop w: act for the point of
    the boundary that lies beyond w on the line from p. The shares move on that line, and no other choice gets there with fewer acts"""
    h, left, path = group(L['mixed']), group(L['free']), []
    path.append(h)
    for w in stops:
        p = share(h)
        s = min([p[a] / (p[a] - w[a]) for a in range(4) if w[a] < p[a]], default=None)      # where the line leaves the tetrahedron, as a multiple of the way
        if s is None:
            continue
        far = [p[a] + s * (w[a] - p[a]) for a in range(4)]
        n = F(sum(h)) / (s - 1)
        add = [int(f * n) for f in far]
        if any(a > b for a, b in zip(add, left)):
            return None
        h, left = plus(h, add), minus(left, add)
        path.append(h)
    return path, float(F(sum(h) - sum(L['mixed']), sum(L['free'])))


toward = lambda p, k: [(1 - k) * a + k * b for a, b in zip(p, EQUAL)]                          # a little way from p to equal shares, so that a stop never lies on the boundary
CORNER = [[F(a == b) for b in range(4)] for a in range(4)]
TOUR = [0, 1, 2, 0, 3, 1, 3, 2, 0]                                                            # along all six edges, from corner 0 and back to it


def lattice(n):
    """all points of the tetrahedron with shares that are whole parts of n, row by row, so that neighbours are close"""
    out = []
    for a in range(n + 1):
        rows = []
        for b in range(n - a + 1):
            row = [[F(v, n) for v in (a, b, c, n - a - b - c)] for c in range(n - a - b + 1)]
            rows += row if b % 2 == 0 else row[::-1]
        out += rows if a % 2 == 0 else rows[::-1]
    return out


CUT = math.sqrt(8) / 3
PLACE = [(0.0, 1.0, 0.0), (0.0, -1 / 3, CUT), (CUT * math.sqrt(3) / 2, -1 / 3, -CUT / 2), (-CUT * math.sqrt(3) / 2, -1 / 3, -CUT / 2)]   # the four corners, for a radius of one


def knot(n=96):
    """a trefoil round the point of equal shares, in rational shares; and the spoke that joins it to that point, for a set of limits must hold it"""
    c, out = [sum(float(EQUAL[a]) * PLACE[a][k] for a in range(4)) for k in range(3)], []
    for i in range(n + 1):
        t = 2 * math.pi * i / n
        v = [c[0] + .135 * (math.sin(t) + 2 * math.sin(2 * t)), c[1] - .04 - .16 * math.sin(3 * t), c[2] - .135 * (math.cos(t) - 2 * math.cos(2 * t))]
        q = [round(20000 * (1 + 3 * sum(v[k] * PLACE[a][k] for k in range(3))) / 4) for a in range(4)]
        q[0] += 20000 - sum(q)
        out.append([F(x, 20000) for x in q])
    assert out[0] == out[-1] and min(map(min, out)) > F(1, 50)
    return out


def sets(L):
    """four sets of limits. Each level walks through its set again, in the closest way of its kind that the free acts of that level allow"""
    near, K_ = lambda k: F(1, k), knot()
    frame = [('a frame smaller by one part in %s' % format(k, ','), [toward(CORNER[i], near(k)) for i in TOUR]) for e in range(0, 40) for k in (10 ** e, 2 * 10 ** e, 5 * 10 ** e) if k >= 5]
    grids = [('a grid with %d steps to an edge' % n, [toward(p, near(4 * n)) for p in lattice(n)]) for n in range(2, 13)]
    kinds = {'point': [], 'knot': [('once round the knot', K_)], 'edges': frame, 'all': grids}
    out = {}
    for name, ways in kinds.items():
        runs, k = [], 0
        for l in L:
            best = (None, ('an even order', []))
            while k < len(ways) and l['level'] > 4:                                             # a later level has more free acts, so it starts from the way that the last one used
                got = walk(l, ways[k][1])
                if not got:
                    break
                best = (got, ways[k])
                if k == len(ways) - 1:
                    break
                k += 1
            path, used = best[0] or ([group(l['mixed'])], 0.0)
            runs.append(dict(level=l['level'], what=best[1][0], path=[group(l['before'])] + path + [group(l['after'])], used=used, stops=len(best[1][1])))
        out[name] = runs
    return out


# ------------------------------------------------------------------------------------------------ a rule for all acts
def shapes(rounds_=6):
    """The rule by shape: things whose pasts have one shape make a level. The acts of level i on level j, with j at most i, are the next level, in the
    order (i, j). Returns the levels of all rounds but the last, and the things at the end of each row i of all rounds"""
    V, who, first = [counts(START)], [None], [0, 1]                                            # first[r]: the first level of round r
    cum = [V[0]]
    path = [V[0]]
    for r in range(1, rounds_ + 1):
        lo, hi = first[r - 1], first[r]
        at = cum[-1]
        for i in range(lo, hi):
            before = cum[i - 1] if i else [0] * (K + 1)
            row = plus([2 * v for v in pairs(V[i], before)], pairs(V[i]))                       # all levels (i, j) with j at most i
            at = plus(at, row)
            path.append(at)
            if r < rounds_:
                for j in range(i + 1):
                    V.append([(1 if i == j else 2) * v for v in pairs(V[i], V[j])])
                    who.append((i, j))
                    cum.append(plus(cum[-1], V[-1]))
        first.append(len(V))
    return V, who, first, path


def look(V, who, first, deep=5):
    """How large is the largest level of each round, as a part of all there is at its end, when a rule looks k steps back and there sees the depth only?
    And when it looks at the whole past? A level is a set of acts that the rule cannot tell apart, so inside it every order is allowed.
    A view is a number: two levels have the same number when the rule sees the same. The rule puts [s, t] and [t, s] in one level, so what it sees of
    the two makers is a pair without an order. (Until atlas 9 this function kept an order here, as the log of step 306 does. That split two groups)"""
    depth = []
    for r in range(len(first) - 1):
        depth += [r] * (first[r + 1] - first[r])
    see, name = [depth], [dict() for _ in range(deep)]
    both = lambda k, a, b: name[k].setdefault((min(a, b), max(a, b)), len(name[k]))             # the number of what the rule sees of two makers
    for k in range(1, deep):
        see.append([both(k, see[k - 1][w[0]], see[k - 1][w[1]]) if w else -1 for w in who])
    N = [[sum(V[j][u ^ w] for w in OTHER[u]) for u in range(K + 1)] for j in range(len(V))]      # N[j][u]: the things of level j that are other to u
    weight = [sum(v) for v in V]
    total, last, out = rounds(counts(START), 6), {}, [[] for _ in range(deep + 1)]
    upto = [dict() for _ in range(deep)]                                                       # for each look: the things seen alike so far
    i0 = 0
    for r in range(1, 7):
        size, best = [dict() for _ in range(deep)], 0
        size[0][r] = sum(total[r]) - sum(total[r - 1])
        for i in range(first[r - 1], first[r]):
            for k in range(deep - 1):
                s = upto[k].setdefault(see[k][i], [0] * (K + 1))
                for u in MEAN:
                    s[u] += V[i][u]
            own = sum(V[i][u] * N[i][u] for u in MEAN)
            for k in range(1, deep):
                for y, s in upto[k - 1].items():
                    n = 2 * sum(s[u] * N[i][u] for u in MEAN if V[i][u] or s[u]) - (own if y == see[k - 1][i] else 0)
                    q = (min(see[k - 1][i], y), max(see[k - 1][i], y))
                    size[k][q] = size[k].get(q, 0) + n
            best = max(best, own)
            for j in range(i - 1, -1, -1):                                                     # no level (i, j) is larger than twice the product of its makers
                if 2 * weight[i] * weight[j] > best:
                    best = max(best, 2 * sum(a * b for a, b in zip(V[j], N[i])))
        for k in range(deep):
            out[k].append(F(max(size[k].values()), sum(total[r])))
        out[deep].append(F(best, sum(total[r])))
    return out


def least(back, r):
    """A lower bound for the largest level of round r, when a rule looks 'back' steps back and there sees the depth only: the acts whose makers, and their
    makers, and so on for 'back' steps, are all as deep as they can be. The rule cannot tell two of them apart"""
    R = rounds(counts(START), r)
    c = minus(R[r - back], R[r - back - 1])
    for _ in range(back):
        c = pairs(c)
    return F(sum(c), sum(R[r]))


def otherwise(n=10):
    """The same shapes, ranked otherwise: in each round the acts with the oldest partner come first. So all new things first meet the start things. Returns
    the states: after each complete round, and when all new things of that round have met the start things"""
    R = rounds(counts(START), n)
    out = [R[0]]
    for r in range(1, n):
        new = minus(R[r], R[r - 1])
        out += [R[r], plus(R[r], [2 * v for v in pairs(new, R[0])])]
    return out + [R[n]]


def line(turns=20000):
    """The rule by a line: things stand in a line, the start first. Each in turn meets all that stand before it and are other to it, both ways. What they make
    goes to the end of the line"""
    q, c, have, path = START[:], [0] * (K + 1), counts(START), []
    path.append(have[:])
    marks = {int(1.13 ** k) for k in range(1, 90)} | {turns}
    for i in range(turns):
        m = q[i]
        if len(q) < turns:
            for p in q[:i]:
                if B(p, m):
                    q += [p ^ m, p ^ m]
        for u in OTHER[m]:
            have[u ^ m] += 2 * c[u]
        c[m] += 1
        if i + 1 in marks and have != path[-1]:
            path.append(have[:])
    return path


def lot(seed, acts=30000):
    """each act is drawn by lot from all pairs that wait, each with the same chance. Returns the path, and the pairs that still wait at the end"""
    r, c = random.Random(seed), counts(START)
    ready, path, marks = pairs(c), [c[:]], {int(1.16 ** k) for k in range(1, 70)} | {acts}
    for t in range(1, acts + 1):
        k, w = r.randrange(sum(ready)), 1
        while k >= ready[w]:
            k -= ready[w]
            w += 1
        ready[w] -= 1
        for u in OTHER[w]:
            ready[u ^ w] += 2 * c[u]
        c[w] += 1
        if t in marks:
            path.append(c[:])
    return path, sum(ready)


LOTS = os.path.join(ATLAS, 'data', 'lots.tsv')
MARKS = [0, 1, 2, 5, 10, 20, 50, 100, 200, 500, 1000, 2000, 5000, 10000, 20000, 30000]          # the numbers of acts at which the 1,000 runs are counted


def counted(seed):
    """one simulated run, with the four answers counted at each mark"""
    r, c = random.Random(seed), counts(START)
    ready, out, marks = pairs(c), [group(c)], set(MARKS[1:])
    for t in range(1, MARKS[-1] + 1):
        k, w = r.randrange(sum(ready)), 1
        while k >= ready[w]:
            k -= ready[w]
            w += 1
        ready[w] -= 1
        for u in OTHER[w]:
            ready[u ^ w] += 2 * c[u]
        c[w] += 1
        if t in marks:
            out.append(group(c))
    return out


def lots(write=False, n=1000):
    """the 1,000 runs: for each seed the four counts at each mark"""
    if write:
        from multiprocessing import Pool
        with Pool(min(4, os.cpu_count() or 1)) as pool:
            got = pool.map(counted, range(1, n + 1), 25)
        with open(LOTS, 'w', encoding='utf8') as f:
            f.write('# %d simulated runs of tools/shares.py counted(), seeds 1 to %d. After %s acts: the numbers of things that are other to neither, to B only, to A only, to both\n' % (n, n, ', '.join(map(str, MARKS))))
            for i, g in enumerate(got):
                f.write('%d\t%s\n' % (i + 1, ' '.join(str(v) for h in g for v in h)))
    rows = [l.split('\t') for l in read(LOTS).splitlines() if not l.startswith('#')]
    return {int(a): [list(map(int, b.split()))[i:i + 4] for i in range(0, 4 * len(MARKS), 4)] for a, b in rows}


# ------------------------------------------------------------------------------------------------ everything
def make():
    L = levels()
    V, who, first, shape = shapes()
    one, warm, used = single()
    return dict(rounds=many_starts(), swing=swing(), single=one, warm=warm, used=used, levels=L, sets=sets(L), shape=shape, V=V, who=who, first=first, look=look(V, who, first), line=line(), lot=[lot(s) for s in (1, 2, 3)], lots=lots(), otherwise=otherwise(), least=[[least(k, r) for r in (7, 8)] for k in range(5)])


def thin(path, least=.02):
    """leave out points that are closer to the last one than 'least' on the scale of the chart. The first and the last stay"""
    out, at = [], None
    for i, h in enumerate(path):
        x = math.log2(max(.6, math.log10(sum(h))))
        if at is None or x - at >= least or i == len(path) - 1:
            out.append(h)
            at = x
    return out


def main():
    X, run = make(), lambda name, path, **k: dict(name=name, path=[point(h) for h in path], **k)
    of = lambda path: [group(c) for c in path]
    notes = {k: v for k, v in jload(os.path.join(HERE, 'shares_notes.json')).items() if not k.startswith('_')}
    data = dict(place=[[round(v, 8) for v in c] for c in PLACE], size=SIZE, meanings=K, start=START, sizes=[str(sum(c)) for c in X['rounds'][0][1]],
                rounds=[run(n, of(p), off=[round(uneven(c), 9) for c in p]) for n, p in X['rounds']], swing=run('three meanings', of(X['swing'])),
                single=[run(r['name'], of(r['path']), weights=r['weights'], target=[round(float(t), 6) for t in r['target']], spare=round(r['spare'], 4)) for r in X['single']],
                ask=dict(warm=X['warm'][1:], used=X['used'][1:], answer=ANSWER[1:], blocks=BLOCKS, other=[OTHER[w] for w in MEAN]),
                levels={k: [dict(level=r['level'], what=r['what'], used=r['used'], stops=r['stops'], path=[point(h) for h in r['path']]) for r in v] for k, v in X['sets'].items()},
                rule=[run('by the shape of each past', thin(of(X['shape'])), all=len(X['shape'])), run('by a line', thin(of(X['line'])), all=len(X['line']))],
                otherwise=run('the same shapes, ranked otherwise', of(X['otherwise']), low=[round(float(min(F(K * c[v], sum(c)) for v in MEAN)), 6) for c in X['otherwise']]),
                lot=[run('lot %d' % (i + 1), of(p), waits=str(w)) for i, (p, w) in enumerate(X['lot'])],
                lots=dict(acts=MARKS, start=len(START), runs=[[v for h in g for v in h[:3]] for _, g in sorted(X['lots'].items())]),     # the fourth count is what is left
                look=dict(rounds=list(range(1, 9)), rows=[dict(back=k if k < 5 else 'all', part=[round(float(v), 6) for v in r], least=[round(float(v), 6) for v in X['least'][k]] if k < 5 else []) for k, r in enumerate(X['look'])]), notes=notes)
    write_js('shares.js', 'shares', data, 'What the order of acts does to the shares, computed with exact integers by tools/shares.py.')
    print('rounds of the start:', data['sizes'][:5], '... %d digits after round 9' % len(data['sizes'][9]))
    print('rounds: %d starts, after 12 rounds the median start is off even by %.2g of even, the last one by %.2g; three meanings: %s' % (len(X['rounds']), sorted(uneven(p[-1]) for _, p in X['rounds'])[32], max(uneven(p[-1]) for _, p in X['rounds']), [point(h)[1] for h in of(X['swing'])[-4:]]))
    print('single: farthest from a target %.4f, least spare part %.3f' % (max(max(abs(float(a - b)) for a, b in zip(share(group(r['path'][-1])), r['target'])) for r in X['single']), min(r['spare'] for r in X['single'])))
    for k, v in X['sets'].items():
        print('  set %-5s' % k, [(r['level'], r['stops'], 'used %.0e' % r['used'], 'ends %.0e off' % off(r['path'][-1])) for r in v if r['stops']])
    print('rule: %d levels in 5 rounds; by shape off %.4f at the end, by a line off %.4f with %s things' % (len(X['V']), off(group(X['shape'][-1])), off(group(X['line'][-1])), format(sum(X['line'][-1]), ',')))
    print('lot: off by', ['%.4f' % off(group(p[-1])) for p, _ in X['lot']], 'and pairs that still wait:', [format(w, ',') for _, w in X['lot']])
    end = sorted(float(share(g[-1])[0]) for g in X['lots'].values())
    print('1,000 lots: after 30,000 acts the share of the answer "neither" has its middle half between %.3f and %.3f, and its middle nine tenths between %.3f and %.3f; equal is 0.2' % (end[250], end[749], end[50], end[949]))
    print('the same shapes, ranked otherwise: the least share of one meaning, as a part of even, when all new things have met the start:', [round(float(min(F(K * c[v], sum(c)) for v in MEAN)), 3) for c in X['otherwise'][2::2]])
    for k, r in enumerate(X['look']):
        print('  a rule that looks', k if k < 5 else 'all the way', 'back: largest level', [round(float(v), 4) for v in r], 'then at least', [round(float(v), 4) for v in X['least'][k]] if k < 5 else 'not computed')


if __name__ == '__main__':
    if '--lots' in sys.argv:
        lots(write=True)
    main()
