# Ellis's test for "shares" (run 88 part 3): under "all of it" a line branches; u's weight is divided among what is made of it.
# One round: every pair that is other acts once, both orders. A made thing [a, b] goes on a's line, with a's way.
# Rule A: u's weight is divided evenly among ALL things made of it ([u, v] and [v, u]). Rule B: only among those made with u FIRST ([u, v]).
# Is the weight kept, and the sum of weight x way? Exact fractions, random nets of partners, ways in one direction.
import random; from fractions import Fraction as F
random.seed(90)
bad = {'A weight': 0, 'A way': 0, 'B weight': 0, 'B way': 0}; N = 2000
for _ in range(N):
    n = random.randint(2, 6); way = [random.randint(-3, 3) for _ in range(n)]
    pairs = [(i, j) for i in range(n) for j in range(n) if i != j and random.random() < 0.5 and True]
    pairs = [(i, j) for (i, j) in pairs if (j, i) in pairs or True]
    und = {frozenset(p) for p in pairs}; made = [(i, j) for p in und for (i, j) in (tuple(p), tuple(p)[::-1])]
    if not made: continue
    for rule in 'AB':
        w = {m: F(0) for m in made}
        for u in range(n):
            mine = [m for m in made if u in m] if rule == 'A' else [m for m in made if m[0] == u]
            for m in mine: w[m] += F(1, len(mine))
        acting = {u for m in made for u in m}
        bad[rule + ' weight'] += sum(w.values()) != len(acting)
        bad[rule + ' way'] += sum(w[m] * way[m[0]] for m in made) != sum(way[u] for u in acting)
print(f'{N} random one-round nets: broken in ' + ', '.join(f'{k} {v}' for k, v in bad.items()))
