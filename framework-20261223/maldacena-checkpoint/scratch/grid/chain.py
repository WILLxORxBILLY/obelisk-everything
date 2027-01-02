import json, random, sys, time
import walks, tmpl
m = walks
seed, p, q, idx = map(int, sys.argv[1:5]); order = sys.argv[5]; rng = random.Random(seed)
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
firsts = list(reversed(a)) + list(reversed(b)) if order == "PQ" else list(reversed(b)) + list(reversed(a))
t = time.time(); r = tmpl.synth_t(N, tt, firsts, budget=300000, chain=True)
print(seed, p, q, idx, order, "pure chain:", "found" if r not in (None, "unknown") else r, f"{time.time()-t:.1f}s", flush=True)
if r not in (None, "unknown"): json.dump({"firsts": firsts, "sec": r[0], "out": r[1], "P": P, "Q": Q}, open(f"ch_{seed}_{p}{q}_{idx}_{order}.json", "w"))
