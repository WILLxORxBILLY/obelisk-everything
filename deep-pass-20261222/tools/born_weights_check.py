"""One input of the tie route to the qubit Born rule (3-studies/memory-and-records/earlier/minimum-recovery/
from-otherness/README.md): the sampling weights a, b, c of the three charges X, Y, Z. The tie requirement forces them to
1/3 (and is equivalent to the Born rule itself, as the study says). Here: (1) at rank 2 the full family is the three
charges, and the bare process (decisions 1 to 4, reading I) from one item per charge keeps their weights at 1/3 every
round; (2) from F2's minimal start (two charges) it does not; (3) the study's algebra: with a = b = c = 1/3,
d = (s.n)/3, and p = (1 + s.n)/2 is the same as p = 2 - 3q. Own code, Python 3, exact fractions."""
from fractions import Fraction as Fr
import random
random.seed(7)
def B(u, v): return ((u & 1) & (v >> 1)) ^ ((u >> 1) & (v & 1))
nz = [1, 2, 3]
ok = True
def check(name, c):
    global ok
    ok &= c; print(('PASS ' if c else 'FAIL ') + name)
def run(start, rounds):
    prev = {w: 0 for w in nz}; cur = {w: start.count(w) for w in nz}; out = []
    for r in range(rounds):
        nxt = dict(cur)
        for u in nz:
            for v in nz:
                if B(u, v): nxt[u ^ v] += cur[u] * cur[v] - prev[u] * prev[v]
        prev, cur = cur, nxt
        tot = sum(cur.values()); out.append(tuple(Fr(cur[w], tot) for w in nz))
    return out
full = run([1, 2, 3], 8)
check(' 1 rank 2, one item per charge: weights (1/3, 1/3, 1/3) after every round', all(x == (Fr(1, 3),) * 3 for x in full))
minimal = run([1, 2], 8)
check(' 2 rank 2, the minimal start (two charges): weights never (1/3, 1/3, 1/3), last %s' % [round(float(x), 4) for x in minimal[-1]],
      all(x != (Fr(1, 3),) * 3 for x in minimal))
# 3. the study's counting with a = b = c = 1/3, on random preparations s and sharp tests n (unit vectors with rational coordinates)
good = True
for _ in range(200):
    s = [Fr(random.randint(-6, 6), 6) for _ in range(3)]
    n = random.choice([(1, 0, 0), (0, 1, 0), (0, 0, 1), (Fr(3, 5), Fr(4, 5), 0), (0, Fr(-4, 5), Fr(3, 5))])
    q = sum(Fr(1, 3) * ((1 + si) * (1 - ni) + (1 - si) * (1 + ni)) / 4 for si, ni in zip(s, n))
    d = 1 - 2 * q
    sn = sum(si * ni for si, ni in zip(s, n))
    good &= (d == sn / 3) and ((1 + sn) / 2 == 2 - 3 * q)
check(' 3 with weights 1/3 the study\'s counting gives d = (s.n)/3, and the Born rule p = (1 + s.n)/2 is the same as p = 2 - 3q', good)
print('ALL PASS' if ok else 'SOME FAIL')
