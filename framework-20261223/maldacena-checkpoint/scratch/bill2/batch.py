import json, random, sys, time, signal
import inst, xag
seed, kind, count, out = int(sys.argv[1]), sys.argv[2], int(sys.argv[3]), sys.argv[4]
rng = random.Random(seed); res = []
plans = {"7": [(7, 2), (8, 3), (9, 4), (9, 2)], "8": [(8, 2)]}[kind]
want = 7 if kind == "7" else 8
tries = 0
while len(res) < count:
    T_total, u = plans[tries % len(plans)]; tries += 1
    st = rng.getstate()
    P, Q, N, tt = inst.make(T_total, u, rng)
    if N != want or inst.degree(N, tt) <= 1: continue
    t = time.time(); c = xag.synth(N, tt, T_total, budget=None if kind == "7" else 2000000)
    res.append({"turns": T_total, "uses": u, "N": N, "P": repr(P), "Q": repr(Q), "tt": tt, "degree": inst.degree(N, tt),
                "circuit": None if c in (None, "unknown") else [[list(map(lambda z: z if not isinstance(z, bool) else int(z), [A[0]])) + [A[1], A[2]], [int(Bq[0]), Bq[1], Bq[2]]] for A, Bq in c[0]],
                "out": None if c in (None, "unknown") else [int(c[1][0]), c[1][1], c[1][2]], "status": "found" if c not in (None, "unknown") else str(c), "secs": round(time.time() - t, 1)})
    json.dump(res, open(out, "w")); print(len(res), res[-1]["status"], res[-1]["degree"], res[-1]["secs"], flush=True)
