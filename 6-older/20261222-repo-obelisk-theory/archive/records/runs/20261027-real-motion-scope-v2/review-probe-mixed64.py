# Starscream review of tracker #64: mixed populations (true movers + straight drifters) under PB and PS,
# from the stands scored by repro64.py with the committed pilot64.py functions (unchanged). Also the noise-free
# per-stand G1 noncentrality, to see whether PB's x1.25 gate can ever name the tent as N grows.
import math, os, pickle, random, sys
W = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468"
sys.path.insert(0, W + "/records/runs/20261027-real-motion-scope-v2")
import pilot64 as P
OUTD = sys.argv[1]
z = pickle.load(open(os.path.join(OUTD, "repro64.pkl"), "rb"))
gen, scores, adv = z["gen"], z["scores"], z["adv"]
D = P.D
sg = 0.01; sc = 1.25 * sg; n = 3; N = 20
mv = {i: {tr: P.stand_stats(scores[sg][i][tr], n, sc, "gauss") for tr in D} for i in range(1000)}
dr = {j: {k: P.stand_stats(adv[j][k], n, sc, "gauss") for k in ("drift_dd", "drift_in", "drift_down", "decel_dd")}
      for j in range(1000, 2000)}
print("mixed populations, D pool, gauss 0.01, three windows, x1.25, N = 20, 200 batches per cell")
print("truth  drifter     movers  PB named [tent,sector,sweep]   PS named [tent,sector,sweep]")
for tr in D:
    for k in ("drift_in", "drift_down", "drift_dd", "decel_dd"):
        for m in (0, 1, 2, 4, 10, 20):
            rng = random.Random(f"starscream64|{tr}|{k}|{m}")
            out = {}
            for fam in ("PB", "PS"):
                conf = [0, 0, 0]; named = 0
                rng = random.Random(f"starscream64|{tr}|{k}|{m}")
                for b in range(200):
                    ms = rng.sample(range(1000), m); ds = rng.sample(range(1000, 2000), N - m)
                    sts = [mv[i][tr] for i in ms] + [dr[j][k] for j in ds]
                    oc, it, ir, info = P.decide_batch(sts, n, sc, "gauss", fam, "all", N, f"ss|{tr}|{k}|{m}|{b}")
                    if oc == "named":
                        named += 1; conf[it] += 1
                out[fam] = (named, conf)
            print(f"{tr:6s} {k:11s} {m:3d}     {out['PB'][0]:3d}/200 {out['PB'][1]}        {out['PS'][0]:3d}/200 {out['PS'][1]}", flush=True)
print()
print("noise-free per-stand G1 noncentrality lambda = line SSE in (height, departure) / sigma^2, four looks, D pool")
for s in (0.01, 0.03):
    for tr in D:
        lam = []
        for i in range(2000):
            pts = [P.hd(p) for p in gen[i]["recs"][tr][:4]]
            lam.append(P.line_sse_hd(pts) / (s * s))
        lam.sort()
        mean = sum(lam) / len(lam)
        print(f"sigma {s} {tr:6s}: mean {mean:8.2f}  median {lam[1000]:8.2f}  share < 2.25: {sum(l < 2.25 for l in lam) / 20:.1f}%")
print("PB's pooled G1 at check factor f names (asymptotically in N) only if mean lambda > 4 (f^2 - 1): "
      + ", ".join(f"f={f}: {4 * (f * f - 1):.2f}" for f in (1.0, 1.1, 1.25, 1.5)))
