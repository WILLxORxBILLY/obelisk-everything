# Reviewer reproduction (tracker #49): plug-in k=1 at sigma 0.03, bitwise vs v5 out and vs scores.json.gz
import sys, os, gzip, json, math, random, multiprocessing as mp
RF = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-rule-floor"
V5 = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-ident-test-v5"
sys.path.insert(0, RF)
import rule_floor as rf
S = 0.03

def v5_job(g):
    import lik
    m = rf.model()
    recs = rf.gen_G(g)
    d5 = json.load(gzip.open(f"{V5}/out/look-G-{g}-{S!r}.json.gz", "rt"))
    stored = {t["trial_id"]: t["s"] for t in d5["result"]["trials"]}
    mp_ = d5["map"]["trials"]
    bykey = {(d, j): stored[tid] for tid, (d, j) in mp_.items()}
    nlooks = max(j for (_, j) in bykey) + 1
    eq = n = 0
    errs = 0
    for j in range(nlooks):
        key = f"ident27-look|G|{g}|{S!r}|{j}"
        R0 = None; R1s = []
        for d in rf.DRW:
            rng = random.Random(key)
            r0 = tuple(v + rng.gauss(0.0, S) for v in recs[d][0])
            r1 = tuple(v + rng.gauss(0.0, S) for v in recs[d][1])
            R0 = r0; R1s.append(r1)
        lik._MEMO.clear()
        P = [rf.pred_jac(m, R0, d)[0] for d in rf.DRW]
        for t, d in enumerate(rf.DRW):
            mine = [math.dist(R1s[t], P[x]) ** 2 for x in range(3)]
            n += 1
            eq += mine == bykey[(d, j)]
    # v5's own k=1 error from stored scores (strict argmin; ties counted)
    e5 = ties = 0
    for (d, j), s in bykey.items():
        b = min(s); tied = s.count(b) > 1
        ties += tied
        e5 += (s.index(b) != rf.DRW.index(d))
    return g, eq, n, e5, len(bykey), ties

def rf_job(g):
    r = rf.task_A((g, S, 0, rf.A_DRAWS, rf.gen_G(g)))
    return g, r["rows"]

if __name__ == "__main__":
    with mp.get_context("fork").Pool(4) as pool:
        res = pool.map(v5_job, rf.G_INF)
        tot_eq = sum(r[1] for r in res); tot_n = sum(r[2] for r in res)
        e5 = sum(r[3] for r in res); n5 = sum(r[4] for r in res); t5 = sum(r[5] for r in res)
        print("v5 bitwise plug score equality:", tot_eq, "/", tot_n, " per start:", [(r[0], r[1], r[2]) for r in res if r[1] != r[2]])
        print(f"v5 stored k=1 plug error over 19 informative starts @0.03: {e5}/{n5} = {100*e5/n5:.2f}% (ties {t5})")
        sc = json.load(gzip.open(f"{RF}/work/scores.json.gz", "rt"))
        res2 = pool.map(rf_job, rf.G_INF)
    eq = n = err = 0
    for g, rows in res2:
        stored = sorted(sc["A"][f"{g}|{S!r}"], key=lambda r: r["j"])
        for a, b in zip(sorted(rows, key=lambda r: r["j"]), stored):
            n += 1
            eq += (a["plug"] == b["plug"] and a["lin"] == b["lin"])
            for t in range(3):
                v = a["plug"][t]
                err += v.index(min(v)) != t
    print(f"rf49 rerun of task_A @0.03: rows equal to scores.json.gz {eq}/{n}; plug k=1 error {err}/{3*n} = {100*err/(3*n):.2f}%")
