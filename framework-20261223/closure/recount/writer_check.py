"""Own recount for step 558, part 1 (framework session, Jan 2, 2027). Written from scratch; imports nothing from the step's scan.
Points 0..n-1 are single carriers; a word is a set of points (a bit mask). Two words are other (anticommute) when |A||B| + |A n B| is odd,
the rule for products of single carriers; for even words this is the parity of |A n B|, the rule the step's scan uses.
What is made from a set S: every word reached from S by taking the product with a word of S that it is other to (nested commutators).
A record, as the step defines it: a made c that is other to three made a, b, d that are silent to each other, such that a, b, d and
a.b.d answer the words of S in four different ways, and a.b.d is other to at least one word of S.
The step's scan tries one c of each size and at most 160 of its neighbours; here every c and every neighbour is tried."""
import itertools
one = lambda x: bin(x).count('1')
def other(a, b): return (one(a) * one(b) + one(a & b)) & 1
def made(S):
    got = set(S); new = set(S)
    while new:
        new = {x ^ y for x in new for y in S if other(x, y)} - got - {0}; got |= new
    return got
def records(W, S, first_only):
    sig = lambda x: tuple(other(x, s) for s in S)
    hits = 0
    for c in sorted(W):
        N = sorted(a for a in W if other(a, c))
        for a, b in itertools.combinations(N, 2):
            if other(a, b): continue
            for d in N:
                if d <= b or other(a, d) or other(b, d): continue
                e = a ^ b ^ d
                if len({sig(a), sig(b), sig(d), sig(e)}) == 4 and any(sig(e)):
                    hits += 1
                    if first_only: return c, (a, b, d)
    return hits if not first_only else None
for n in range(5, 10):
    links = [1 << i | 1 << j for i, j in itertools.combinations(range(n), 2)]
    for name, S in (('links alone', links), ('links and one act on four points', links + [0b1111])):
        W = made(S)
        even_all = sum(1 for x in range(1, 1 << n) if one(x) % 2 == 0) - (1 if n % 2 == 0 else 0)
        exhaustive = len(W) <= 40
        r = records(W, S, first_only=not exhaustive)
        if exhaustive: verdict = f'records (every c, every triple): {r}'
        else: verdict = 'a record: c = %s with a, b, d = %s' % (bin(r[0]), tuple(bin(x) for x in r[1])) if r else 'no record found'
        print(f'{n} points, {name}: made {len(W)}, sizes {sorted({one(x) for x in W})}, all even words but the centre: {even_all}, '
              f'equal: {len(W) == even_all}; {verdict}')
