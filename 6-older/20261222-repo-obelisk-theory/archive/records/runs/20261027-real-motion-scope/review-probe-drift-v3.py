"""Starscream final recheck probe (tracker #43): drifts that are not straight-at-constant-speed, against
guard G of timescale_check_v3.py. Scratch, not part of the scope.
  decel_dd / decel_in / decel_down : a straight path that slows (step w = s0 * q**w, q = 0.6), in the
      three directions of the earlier probe (a reader whose date-linked drift saturates);
  twoseg  : a two-segment line, mostly inward for three steps then mostly downward for two;
  bend    : constant step length 0.035, direction turning steadily from mostly inward to mostly downward.
Usage: python3 review-probe-drift-v3.py CACHE.json"""
import sys, math, multiprocessing as mp
HERE = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-real-motion-scope"
sys.path.insert(0, HERE)
import timescale_check_v3 as G
V, T, lik = G.V, G.T, G.lik

def path(rec0, steps):
    r, th, h = lik.to_rh(rec0)
    out = [lik.to_xyz(r, th, h)]
    for dr, dh in steps:
        r, h = r - dr, h - dh
        out.append(lik.to_xyz(r, th, h))
    return out

def unit(a, b):
    n = math.hypot(a, b); return a / n, b / n

KINDS = {}
for name, (a, b) in (("decel_dd", (1, 1)), ("decel_in", (3, 1)), ("decel_down", (1, 3))):
    ua, ub = unit(a, b)
    KINDS[name] = [(0.06 * 0.6 ** w * ua, 0.06 * 0.6 ** w * ub) for w in range(5)]
ia, ib = unit(3, 1); da, db = unit(1, 3)
KINDS["twoseg"] = [(0.03 * ia, 0.03 * ib)] * 3 + [(0.03 * da, 0.03 * db)] * 2
KINDS["bend"] = []
for w in range(5):
    ang = math.atan2(1, 3) + (math.atan2(3, 1) - math.atan2(1, 3)) * w / 4
    KINDS["bend"].append((0.035 * math.cos(ang), 0.035 * math.sin(ang)))

def main():
    cache = sys.argv[1]
    with mp.Pool(6, initializer=T._init, initargs=(cache,)) as pool:
        base = pool.map(T.truth, [(s, "tent") for s in T.SEEDS])
        worlds = {k: {} for k in KINDS}
        for s, _, recs in base:
            for k, st in KINDS.items():
                p = path(recs[0], st)
                worlds[k][s] = {x: p for x in T.D}
        outs = {k: pool.map(V.job, [(s, sg, j, worlds[k][s]) for sg in T.SIGMAS for s in T.SEEDS for j in range(T.DRAWS)], chunksize=4)
                for k in KINDS}
    for k in KINDS:
        print(f"# {k}: steps (axis distance, height) " + ", ".join(f"({a:.3f},{b:.3f})" for a, b in KINDS[k]))
        for sg in T.SIGMAS:
            rows = [o for o in outs[k] if o[1] == sg]
            for n in G.NS:
                for fac in G.SIGMA_FACTORS:
                    for line in G.tally(rows, sg, n, fac, k):
                        print(line)

if __name__ == "__main__":
    main()
