"""Own recount of the Finster session's "heavy" table after step 558 (framework session, Jan 2, 2027), written from its message alone.
Points 0..n-1 go: every link among them is an act. Then one act on four points is added: either four points that go, 0-1-2-3, or
three that go and one more point F that has no link of its own (it stays put). Words, the rule for other, what is made, and the test
for a record are those of writer_check.py (the step 558 definition), searched over every c and every triple when there are 40 made
words or fewer, else up to the first record found.
Also checked: with six that go and one that stays, what is made is just the 36 words that the Finster charge turned by the writer
c = the product of the six that go calls made, made'(v) = q(v) + other(c, v) with q(v) = |v|/2 (mod 2) the square charge."""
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
                    if first_only: return 1
    return hits
for n in range(5, 9):
    links = [1 << i | 1 << j for i, j in itertools.combinations(range(n), 2)]
    F = 1 << n
    row = []
    for name, act in (('all four go', 0b1111), ('one of the four stays put', 0b111 | F)):
        S = links + [act]; W = made(S)
        small = len(W) <= 40
        r = records(W, S, first_only=not small)
        row.append(f'{name}: made {len(W)}, ' + (f'records (every c, every triple) {r}' if small else ('a record found' if r else 'no record found')))
    print(f'{n} points that go | ' + ' | '.join(row))
n = 6; F = 1 << n; c = (1 << n) - 1
links = [1 << i | 1 << j for i, j in itertools.combinations(range(n), 2)]
W = made(links + [0b111 | F])
even = [v for v in range(1, 1 << (n + 1)) if one(v) % 2 == 0]
turned = {v for v in even if ((one(v) // 2) + other(c, v)) % 2 == 1}
print('six that go and one that stays: made', len(W), '; called made by the charge turned by c = the six that go:', len(turned),
      '; the same set:', W == turned, '; not made of the 63 even words:', len(even) - len(W))
six_links = [l for l in W if one(l) == 2 and not l & F]; with_F = [v for v in W if v & F]
print('c is silent to the', len(six_links), 'links of the six:', all(not other(c, l) for l in six_links),
      '; c is other to the', len(with_F), 'made acts that hold the point that stays:', all(other(c, v) for v in with_F))
