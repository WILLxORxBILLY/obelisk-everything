"""Starscream recheck probe (tracker #43): a straight-line drift that is not the rule's motion, against
checks M and W of timescale_check_v2.py. Models a reader drifting with the date it guesses, or a change
in the mix of clauses between essays: each look moves the stand a fixed step inward (axis distance -a)
and downward (height -b), in a straight line, at the tent world's record-0 start. Scratch, not part of
the scope. Usage: python3 review-probe-drift.py CACHE.json A B"""
import sys, math, statistics, multiprocessing as mp
HERE = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-real-motion-scope"
sys.path.insert(0, HERE)
import timescale_check_v2 as V
T, lik = V.T, V.lik

def drift_world(rec0, a, b):
    r0, th, h0 = lik.to_rh(rec0)
    return [lik.to_xyz(r0 - a * w, th, h0 - b * w) for w in range(6)]

def misfits(rows, sigma, n, worlds_kind):
    out = []
    for seed, _, j, res in rows:
        recs, grid, route = res["tent"]
        wins = [w for w in range(n) if V.keep_window(recs[w], sigma)]
        if not wins or math.dist(recs[n], recs[0]) ** 2 / (2 * sigma ** 2) <= V.CHI2_3_99:
            continue
        best = min(min(sum(grid[x][w][k] for w in wins) for k in range(V.NK)) for x in range(3))
        out.append(best / (len(wins) * 6 * sigma ** 2))
    out.sort()
    return out

def main():
    cache, a, b = sys.argv[1], float(sys.argv[2]), float(sys.argv[3])
    with mp.Pool(6, initializer=T._init, initargs=(cache,)) as pool:
        base = pool.map(T.truth, [(s, d) for s in T.SEEDS for d in T.D])
        eq, dr = {}, {}
        for s, d, recs in base:
            eq.setdefault(s, {})[d] = recs
            if d == "tent":
                w = drift_world(recs[0], a, b)
                dr[s] = {x: w for x in T.D}
        outs = {}
        for name, worlds in (("equal", eq), ("drift", dr)):
            jobs = [(s, sg, j, worlds[s]) for sg in T.SIGMAS for s in T.SEEDS for j in range(T.DRAWS)]
            outs[name] = pool.map(V.job, jobs, chunksize=4)
    print(f"drift probe: a {a} (axis distance per look), b {b} (height per look)")
    for sg in T.SIGMAS:
        for n in (1, 5):
            for name in ("drift",):
                rows = [o for o in outs[name] if o[1] == sg]
                for line in V.tally(rows, sg, n, True, 60, name):
                    print(line)
            me = misfits([o for o in outs["equal"] if o[1] == sg], sg, n, "equal")
            md = misfits([o for o in outs["drift"] if o[1] == sg], sg, n, "drift")
            q = lambda v, p: v[min(len(v) - 1, int(p * len(v)))] if v else float("nan")
            print(f"    best per-cell-rate misfit / (6 sigma^2 windows), cells passing M (tent-truth rows): "
                  f"true motion median {q(me,.5):.2f} 95th {q(me,.95):.2f} (N {len(me)}); "
                  f"drift median {q(md,.5):.2f} 95th {q(md,.95):.2f}; drift share above true 95th "
                  f"{sum(v > q(me,.95) for v in md)}/{len(md)}")

if __name__ == "__main__":
    main()
