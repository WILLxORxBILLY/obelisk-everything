"""Both sides pay: two walks with paid turns on each side, 7 answers. For each comparing, look for a circuit with at most turns products:
first the shaped search (every product's first input is one paid step's own question, in four orders), then the unconstrained one."""
import json, random, sys, time
import walks, tmpl, xag, linchain
m = walks
seed, count, out = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3]
rng = random.Random(seed); res = []
splits = [(4, 3), (5, 2), (3, 4), (2, 5), (4, 2), (3, 3)]
n = 0
while len(res) < count:
    p, q = splits[n % len(splits)]; n += 1
    fP = fQ = 0
    if p + q < 7: fP = 7 - p - q          # fill to 7 answers with fixed turns
    P, Q, N, tt = walks.make(p, q, fP, fQ, rng); turns = p + q + fP + fQ
    bas = walks.basis_of([s for _, s in P + Q]); xs = {}
    for x in range(1 << m.DIM):
        y = sum(m.B(b, x) << i for i, b in enumerate(bas)); xs.setdefault(y, x)
    def tab(fn): return sum(fn(xs[y]) << y for y in range(1 << N))
    def aff(fn):
        v0 = fn(xs[0]); co = [fn(xs[1 << k]) ^ v0 for k in range(N)]; return (v0, [k for k in range(N) if co[k]])
    def cond(W, idx):
        paid = [i for i, (kd, s) in enumerate(W) if kd == "paid"]; i = paid[idx]
        def f(x):
            node = x
            for kind, s in W[:i]: node = walks.T(s, node) if kind == "fix" else node ^ s
            return m.B(node, W[i][1])
        return f
    a = [aff(cond(P, i)) for i in range(p)]; b = [aff(cond(Q, j)) for j in range(q)]
    orders = {"PQ": list(reversed(a)) + list(reversed(b)), "QP": list(reversed(b)) + list(reversed(a)),
              "P out-in, Q": a + list(reversed(b)), "Q out-in, P": b + list(reversed(a))}
    d = walks.degree(N, tt); t0 = time.time(); got = None
    for name, firsts in orders.items():
        if len(firsts) < turns: firsts = firsts + [(0, [])] * 0
        r = tmpl.synth_t(N, tt, firsts, budget=200000)
        if r not in (None, "unknown"):
            # as a full circuit: gate i = first_i * second_i; pad to turns with nothing
            circ = [[[int(f[0]), f[1], []], [int(s[0]), s[1], s[2]]] for f, s in zip(firsts, r[0])]
            got = {"how": "shaped " + name, "circuit": circ, "out": [int(r[1][0]), r[1][1], r[1][2]]}; break
    if got is None:
        r = xag.synth(N, tt, turns, budget=400000)
        if r not in (None, "unknown"):
            got = {"how": "unconstrained", "circuit": [[[int(A[0]), A[1], A[2]], [int(B[0]), B[1], B[2]]] for A, B in r[0]], "out": [int(r[1][0]), r[1][1], r[1][2]]}
    res.append({"seed": seed, "n": len(res) + 1, "p": p, "q": q, "fP": fP, "fQ": fQ, "turns": turns, "N": N, "degree": d, "P": P, "Q": Q, "tt": tt,
                "circuit": got["circuit"] if got else None, "out": got["out"] if got else None, "how": got["how"] if got else "not settled", "secs": round(time.time() - t0, 1)})
    json.dump(res, open(out, "w")); print(len(res), p, q, d, res[-1]["how"], res[-1]["secs"], flush=True)
