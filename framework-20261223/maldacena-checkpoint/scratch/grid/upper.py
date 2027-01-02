import random, sys, time
import xag, walks
rng = random.Random(int(sys.argv[1])); p, q = int(sys.argv[2]), int(sys.argv[3])
for _ in range(int(sys.argv[4])):
    P, Q, N, tt = walks.make(p, q, 0, 0, rng); d = walks.degree(N, tt)
    out = []
    for k in range(p + q, 2 * (p + q) + 1):
        t = time.time(); r = xag.synth(N, tt, k, budget=300000); out.append((k, "found" if r not in (None, "unknown") else r, round(time.time() - t, 1)))
        if r not in (None, "unknown"): break
    print(f"degree {d}:", out, flush=True)
