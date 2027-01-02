import random, sys
from gen import W, Gen, nturns, ev, rand_tree
m = int(sys.argv[1]); trials = int(sys.argv[2]); umax = int(sys.argv[3]); kmax = int(sys.argv[4]); seed = int(sys.argv[5])
w = W(m); rng = random.Random(seed); rows = []
for _ in range(trials):
    u = rng.randint(2, umax); ua = rng.randint(0, u)
    a = rand_tree(w, rng, rng.randint(0, kmax), ua); b = rand_tree(w, rng, rng.randint(0, kmax), u - ua)
    g = Gen(w); out = g.pair(a, b, w.I())
    assert g.reg.inspan(out) and out == w.tt(lambda x: w.B(ev(w, a, x), ev(w, b, x)))
    rows.append((u, nturns(a) + nturns(b), g.reg.ands))
by_t = {}
for u, t, n in rows:
    k = (t // 5) * 5; by_t.setdefault(k, []).append(n / max(t, 1))
print(f"m={m} seed={seed}: by turns (bucket of 5): max products/turns", {k: round(max(v), 2) for k, v in sorted(by_t.items())})
by_u = {}
for u, t, n in rows: by_u.setdefault(u, []).append(n / max(t, 1))
print("   by uses: max products/turns", {k: round(max(v), 2) for k, v in sorted(by_u.items())}, " overall max", round(max(n / max(t, 1) for u, t, n in rows), 2))
