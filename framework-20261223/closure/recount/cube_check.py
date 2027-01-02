"""Own recount of the Finster session's answer to Pusey after step 598 (framework session, Jan 2, 2027), from its message alone.
The least world with records: meanings GF(2)^6 with the charge q = x1 x2 + x3 x4 + x5^2 + x5 x6 + x6^2 (36 made, q = 1; 27 not made).
Two meanings are other when B(x, y) = q(x + y) + q(x) + q(y) is 1. A full record is a set of seven meanings, silent to each other, closed
under sums (135 of them); in each, four are made and they add up to nothing. A writer c "wrote" a record when its four made facts are
all other to c. Then f and f + c for the four f are eight made things, said to be the corners of a cube."""
import itertools
def q(x):
    b = [(x >> i) & 1 for i in range(6)]
    return (b[0] * b[1] + b[2] * b[3] + b[4] + b[4] * b[5] + b[5]) % 2
def B(x, y): return (q(x ^ y) + q(x) + q(y)) % 2
V = range(1, 64)
made = [x for x in V if q(x)]
print('made', len(made), 'not made', 63 - len(made))
records = set()
for a, b_, c_ in itertools.combinations(V, 3):
    if B(a, b_) or B(a, c_) or B(b_, c_): continue
    span = frozenset({a, b_, c_, a ^ b_, a ^ c_, b_ ^ c_, a ^ b_ ^ c_})
    if 0 in span or len(span) != 7: continue
    records.add(span)
print('full records', len(records), '; made in each:', sorted({sum(q(x) for x in R) for R in records}))
total = 0; good = 0; per = []
for c in made:
    n = 0
    for R in records:
        F = [x for x in R if q(x)]
        if not all(B(c, f) for f in F): continue
        n += 1; total += 1
        Fc = [f ^ c for f in F]; eight = F + Fc
        ok = all(q(x) for x in eight)                                           # all eight made
        ok &= all(not B(x, y) for x, y in itertools.combinations(F, 2))         # one four silent within
        ok &= all(not B(x, y) for x, y in itertools.combinations(Fc, 2))        # the other four silent within
        ok &= all(B(x, y) for x in F for y in Fc)                               # other across
        ok &= (F[0] ^ F[1] ^ F[2] ^ F[3]) == 0                                  # the four add up to nothing
        edges = [(F[a], Fc[b]) for a in range(4) for b in range(4) if a != b]   # unlike copies
        dirs = {x ^ y for x, y in edges}
        ok &= len(edges) == 12 and len(dirs) == 3 and all(sum(1 for x, y in edges if x ^ y == d) == 4 for d in dirs)
        e = sorted(dirs); ok &= (e[0] ^ e[1] ^ e[2]) == c and all(q(d) for d in dirs)  # three made directions adding to c
        ok &= all((f ^ (f ^ c)) == c for f in F)                                # each body diagonal is c
        good += ok
    per.append(n)
print('records written, for each writer:', sorted(set(per)), '; in all', total, '; with every cube property', good, 'of', total)
