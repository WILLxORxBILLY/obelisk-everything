# random tables on 7 to 9 things: same two checks as claim1() in check.py
import random, itertools, sys
sys.argv = ['x']
exec(open('check.py').read().split('if __name__')[0])
rnd = random.Random(7); total = bad = bad2 = 0
for t in range(1500):
    n = rnd.randint(7, 9); p = rnd.random()
    rows = from_edges(n, [e for e in itertools.combinations(range(n), 2) if rnd.random() < p])
    have, av = made_closure(rows)
    kernel = {v for v in range(1 << n) if av(v) == 0}
    lasting = {v for v in range(1 << n) if all(parity(v & av(m)) == 0 for m in have)}
    total += 1; bad += (lasting != kernel or len(kernel) != 2 ** nullity(rows))
    bad2 += (have & kernel) != {1 << i for i in range(n) if rows[i] == 0}
print(f"random n=7..9: {total-bad} of {total} fit claim 1; made-things-in-kernel side fact holds in {total-bad2} of {total}")
