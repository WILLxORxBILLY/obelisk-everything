import random, sys, time, json
import xag, walks
seed, p, q, idx, k = map(int, sys.argv[1:6])
rng = random.Random(seed)
for _ in range(idx + 1): P, Q, N, tt = walks.make(p, q, 0, 0, rng)
t = time.time(); r = xag.synth(N, tt, k)
print(json.dumps({"seed": seed, "idx": idx, "k": k, "degree": walks.degree(N, tt), "found": r is not None, "secs": round(time.time() - t, 1)}), flush=True)
if r: json.dump({"seed": seed, "idx": idx, "tt": tt, "N": N, "circuit": [[[int(A[0]), A[1], A[2]], [int(B[0]), B[1], B[2]]] for A, B in r[0]], "out": [int(r[1][0]), r[1][1], r[1][2]]}, open(f"c_{seed}_{idx}_{k}.json", "w"))
