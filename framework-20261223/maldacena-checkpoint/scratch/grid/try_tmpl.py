import json, random, sys, time, itertools
import walks, tmpl
m = walks
seed, p, q, idx = map(int, sys.argv[1:5]); rng = random.Random(seed)
for _ in range(idx + 1): P, Q, N, tt = walks.make(p, q, 0, 0, rng)
bas = walks.basis_of([s for _, s in P + Q]); xs = {}
for x in range(1 << m.DIM):
    y = sum(m.B(b, x) << i for i, b in enumerate(bas)); xs.setdefault(y, x)
def aff(fn):
    v0 = fn(xs[0]); co = [fn(xs[1 << k]) ^ v0 for k in range(N)]
    assert all(fn(xs[y]) == (v0 ^ (sum(co[k] & (y >> k) for k in range(N)) & 1)) for y in xs); return (v0, [k for k in range(N) if co[k]])
def cond(W, i):
    def f(x):
        node = x
        for kind, s in W[:i]: node = node ^ s
        return m.B(node, W[i][1])
    return f
a = [aff(cond(P, i)) for i in range(p)]; b = [aff(cond(Q, j)) for j in range(q)]
orders = {"P inside out, then Q": list(reversed(a)) + list(reversed(b)), "Q first, then P inside out": list(reversed(b)) + list(reversed(a)),
          "P outside in, then Q": a + b, "interleaved": [x for pair in itertools.zip_longest(reversed(a), reversed(b)) for x in pair if x is not None]}
for name, firsts in orders.items():
    t = time.time(); r = tmpl.synth_t(N, tt, firsts, budget=300000)
    print(name, ":", "found" if r not in (None, "unknown") else r, f"{time.time()-t:.1f}s", flush=True)
    if r not in (None, "unknown"): json.dump({"order": name, "firsts": firsts, "sec": r[0], "out": r[1]}, open(f"t_{seed}_{p}{q}_{idx}.json", "w")); break
