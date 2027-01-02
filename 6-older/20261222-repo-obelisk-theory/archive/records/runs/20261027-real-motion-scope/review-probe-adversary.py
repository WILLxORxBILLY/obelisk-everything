"""Starscream adversarial probes on timescale_check (tracker #43 review). Scratch only."""
import sys, os, random, math, multiprocessing as mp
RUN = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-real-motion-scope"
sys.path.insert(0, RUN)
import timescale_check as T
from obelisk.flow import FlowSetting
from obelisk.worlds.flow_world import generate_flow_world

def truth_rate(args):
    seed, d, c = args
    w = generate_flow_world(seed=seed, n_cells=1, n_records=6, interval=T.DT * c, setting=FlowSetting(drawing=d))
    return seed, d, [(p.x, p.y, p.height) for p in (cf.cells()[0].place() for cf in w.configurations)]

def tally(out, n, mode):
    K = len(T.KS)
    dec = {"clock": [0,0,0], "free_cell": [0,0,0], "free_global": [0,0,0]}
    err = {"clock": 0, "free_cell": 0, "free_global": 0}
    ties = {"clock": 0, "free_cell": 0, "free_global": 0}
    kstar = {}
    for ti, dt_ in enumerate(T.D):
        for j in range(T.DRAWS):
            batch = [o[3][dt_] for o in out if o[2] == j]
            kstar[(dt_, j)] = [min(range(K), key=lambda ki: sum(sum(s[xi][w][ki] for w in range(n)) for s in batch)) for xi in range(3)]
    resid = []
    tot = 0
    for o in out:
        for ti, dt_ in enumerate(T.D):
            s = o[3][dt_]; tot += 1
            v = {"clock": [sum(s[x][w][T.K1] for w in range(n)) for x in range(3)],
                 "free_cell": [min(sum(s[x][w][k] for w in range(n)) for k in range(K)) for x in range(3)],
                 "free_global": [sum(s[x][w][kstar[(dt_, o[2])][x]] for w in range(n)) for x in range(3)]}
            for a, vals in v.items():
                b = min(vals); i = T.argmin3(vals)
                dec[a][i] += 1; err[a] += i != ti
                ties[a] += sum(1 for q in vals if q == b) > 1
            resid.append(min(v["free_cell"]) / (n * 6 * o[1] ** 2))
    resid.sort()
    print(f"  [{mode}] sigma {out[0][1]} n {n}: trials {tot}; decisions tent/sector/sweep " +
          "; ".join(f"{a} {dec[a]} err {100*err[a]/tot:.1f}% ties {ties[a]}" for a in dec))
    print(f"     free_cell best misfit / expected(6 sigma^2 n): median {resid[len(resid)//2]:.2f}, 95th {resid[int(.95*len(resid))]:.2f}")
    ks = sorted({tuple(round(T.KS[i],3) for i in v) for v in kstar.values()})
    print(f"     global k* per hypothesis seen: {ks[:6]}")

def main():
    cache = sys.argv[1]; mode = sys.argv[2]
    with mp.Pool(6, initializer=T._init, initargs=(cache,)) as pool:
        if mode == "stationary":
            tr = pool.map(T.truth, [(s, "tent") for s in T.SEEDS])
            worlds = {s: {d: [recs[0]] * 6 for d in T.D} for s, _, recs in tr}
        elif mode == "hetero":
            rng = random.Random("starscream-hetero")
            cs = {s: 2.0 ** rng.uniform(-1, 1) for s in T.SEEDS}
            tr = pool.map(truth_rate, [(s, d, cs[s]) for s in T.SEEDS for d in T.D])
            worlds = {}
            for s, d, recs in tr: worlds.setdefault(s, {})[d] = recs
        elif mode == "base":
            tr = pool.map(T.truth, [(s, d) for s in T.SEEDS for d in T.D])
            worlds = {}
            for s, d, recs in tr: worlds.setdefault(s, {})[d] = recs
        jobs = [(s, sg, j, worlds[s]) for sg in T.SIGMAS for s in T.SEEDS for j in range(T.DRAWS)]
        out = pool.map(T.job, jobs, chunksize=4)
    for sg in T.SIGMAS:
        rows = [o for o in out if o[1] == sg]
        for n in (1, 5):
            tally(rows, n, mode)

if __name__ == "__main__":
    main()
