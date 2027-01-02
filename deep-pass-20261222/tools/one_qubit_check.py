"""One qubit: the start is remembered, and how. At rank 2 the three meanings x, y, z each come from exactly one positive
pair (z from x, y; x from y, z; y from x, z). With the newest items dominating, the new share of each meaning is
proportional to the product of the other two, i.e. to (product of all three) / (its own share). So each round sends the
shares to their normalised reciprocals: an exact involution. Claims checked here, exactly where possible:
 1. the map p -> (bc, ac, ab)/(bc+ac+ab) equals p -> (1/a, 1/b, 1/c) normalised, and two steps of the map give back the same shares (for shares all positive; the process's own start is not returned to);
 2. in the exact process (reading I, one trace per pair) from several one-qubit starts, the shares two rounds apart
    agree ever more closely, and the product of the shares in two successive rounds is the same for every meaning, so
    the geometric mean of the two phases is exactly the equal split 1/3, 1/3, 1/3.
Own code, Python 3, exact fractions."""
from fractions import Fraction as Fr
import random, math
ok = True
def check(name, c):
    global ok
    ok &= c; print(('PASS ' if c else 'FAIL ') + name)
f = lambda a, b, c: (b * c / (b * c + a * c + a * b), a * c / (b * c + a * c + a * b), a * b / (b * c + a * c + a * b))
inv = lambda a, b, c: tuple(x / (1 / a + 1 / b + 1 / c) for x in (1 / a, 1 / b, 1 / c))
random.seed(1)
pts = [tuple(Fr(random.randint(1, 99)) for _ in range(3)) for _ in range(200)]
pts = [tuple(x / sum(p) for x in p) for p in pts]
check('1 the one-qubit share map is reciprocal-and-normalise, and twice is the identity (200 random points, exact)',
      all(f(*p) == inv(*p) and f(*f(*p)) == p for p in pts))
def run(start, rounds):
    # meanings x=1, y=2, z=3; every pair of distinct meanings compares positive at rank 2
    prev = {1: 0, 2: 0, 3: 0}; cur = {m: start.count(m) for m in (1, 2, 3)}; hist = [dict(cur)]
    for _ in range(rounds):
        nxt = dict(cur)
        for u, v in ((1, 2), (1, 3), (2, 3)):
            nxt[u ^ v] += cur[u] * cur[v] - prev[u] * prev[v]
        prev, cur = cur, nxt; hist.append(dict(cur))
    return hist
for start in ([1, 2], [1, 1, 2], [1, 1, 1, 2, 3], [1, 2, 2, 2, 3, 3]):
    h = run(start, 16)
    sh = [{m: Fr(x[m], sum(x.values())) for m in (1, 2, 3)} for x in h]
    two = max(abs(sh[-1][m] - sh[-3][m]) for m in (1, 2, 3))
    prods = [sh[-1][m] * sh[-2][m] for m in (1, 2, 3)]
    spread = (max(prods) - min(prods)) / max(prods)
    gm = [float(p) ** 0.5 for p in prods]; gm = [g / sum(gm) for g in gm]
    lg = lambda x: '0 exactly' if x == 0 else '10^%.0f' % (math.log10(x.numerator) - math.log10(x.denominator))
    check('2 start %s: shares two rounds apart differ by about %s; products of successive shares agree to about %s; geometric mean of the phases %s'
          % (start, lg(two), lg(spread), ' '.join('%.6f' % g for g in gm)), two < Fr(1, 10 ** 6) and spread < Fr(1, 10 ** 6))
print('ALL PASS' if ok else 'SOME FAIL')
