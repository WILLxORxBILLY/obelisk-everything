import random, sys
from gen import W, Gen, nturns, ev
m = int(sys.argv[1]); seed = int(sys.argv[2]); w = W(m); rng = random.Random(seed)
def walk(base, k, paid=float(sys.argv[3])):
    t = base
    for _ in range(k):
        f = ("f", rng.randrange(1, w.N))
        t = ("t", t, f) if rng.random() < paid else ("t", f, t)
    return t
res = []
for shape in ("caterpillar", "balanced"):
    for u in range(2, 11):
        for L in (1, 2, 3):
            for rep in range(3):
                if shape == "caterpillar":
                    cur = walk("x", L)
                    for i in range(u - 1):
                        other = walk("x", L)
                        cur = ("t", cur, other) if rng.random() < 0.5 else ("t", other, cur)
                        cur = walk(cur, L)
                else:
                    items = [walk("x", L) for _ in range(u)]
                    while len(items) > 1:
                        a, b = items.pop(0), items.pop(0); items.append(walk(("t", a, b), L))
                    cur = items[0]
                b = ("f", rng.randrange(1, w.N))
                g = Gen(w); out = g.pair(cur, b, w.I())
                assert g.reg.inspan(out) and out == w.tt(lambda x: w.B(ev(w, cur, x), ev(w, b, x)))
                t = nturns(cur); res.append((shape, u, L, t, g.reg.ands))
for shape in ("caterpillar", "balanced"):
    print(shape)
    for u in range(2, 11):
        rs = [r for r in res if r[0] == shape and r[1] == u]
        print(f"  uses {u:2d}: turns {min(r[3] for r in rs)}..{max(r[3] for r in rs)}; max products/turns {max(r[4]/r[3] for r in rs):.2f};"
              f" max products/(u turns) {max(r[4]/(u*r[3]) for r in rs):.2f}")
