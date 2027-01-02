# Starscream review of tracker #64: reproduce selected settings from the committed pilot64.py (imported, unchanged)
# and run a small mixed-population adversary (true movers + straight drifters) under PB and PS.
import json, math, multiprocessing as mp, os, random, sys, time, pickle
W = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468"
R = W + "/records/runs/20261027-real-motion-scope-v2"
CACHE = W + "/records/runs/20261027-ident-test-v5/work/sector_cache.json"
OUTD = sys.argv[1]
sys.path.insert(0, R)
import pilot64 as P

def main():
    t0 = time.time()
    pre, ok = P.preamble(CACHE, "starscream-repro")
    print("\n".join(pre)); assert ok
    S = P.S; D = P.D
    gen, scores, adv = {}, {}, {}
    with mp.Pool(4, initializer=P.T._init, initargs=(CACHE,)) as pool:
        for res in pool.imap(P.gen_job, [(P.PREFIX, "D", i) for i in range(S)], chunksize=16):
            gen[res[1]] = res[2]
        print("gen", time.time() - t0, flush=True)
        for sg in (0.01, 0.03):
            jobs = [("main", P.PREFIX, "D", i, sg, "gauss", gen[i]["recs"], 3) for i in range(S)]
            for res in pool.imap(P.score_job, jobs, chunksize=8):
                scores.setdefault(sg, {})[res[2]] = res[5]
            print("score", sg, time.time() - t0, flush=True)
        sg = 0.01
        jobs = [("adv", P.PREFIX, "D", i, sg, "gauss",
                 {k: P.adversary_world(k, gen[i]["recs"]["tent"][0]) for k in P.ADVERSARIES}, 3) for i in range(S)]
        for res in pool.imap(P.score_job, jobs, chunksize=8):
            adv[res[2]] = res[5]
        print("adv", time.time() - t0, flush=True)
    pickle.dump({"gen": gen, "scores": scores, "adv": adv}, open(os.path.join(OUTD, "repro64.pkl"), "wb"))
    ref = json.load(open(os.path.join(R, "results.json")))
    # 1. exact reproduction of tallies
    n = 3
    for sg in (0.01, 0.03):
        for fac in (1.25, 1.0):
            sc = fac * sg
            st = {i: {tr: P.stand_stats(scores[sg][i][tr], n, sc, "gauss") for tr in D} for i in range(S)}
            for fam in ("PB", "PS"):
                for N in P.NS:
                    lab = f"D|gauss|{sg}|n{n}|x{fac}|{fam}|all"
                    tal = P.tally_condition(st, n, sc, "gauss", fam, "all", N, D, lab)
                    same = tal == ref["main"][f"{lab}|N{N}"]["tally"]
                    print("REPRO", lab, N, "counts", P.counts(tal), "identical" if same else "DIFFERENT",
                          [(tr, tal[tr]["named"], tal[tr]["wrong_t"]) for tr in D], flush=True)
    sg = 0.01
    for fac in (1.25,):
        sc = fac * sg
        for kind in ("decel_dd", "drift_down", "stationary"):
            st = {i: {kind: P.stand_stats(adv[i][kind], 3, sc, "gauss")} for i in range(S)}
            for fam in ("PB", "PS"):
                for N in P.NS:
                    lab = f"ADV {kind}|gauss|{sg}|n3|x{fac}|{fam}|all"
                    tal = P.tally_condition(st, 3, sc, "gauss", fam, "all", N, (kind,), lab)[kind]
                    same = tal == ref["adv"][f"{lab}|N{N}"]
                    print("REPRO", lab, N, tal["named"], tal["conf_t"], "identical" if same else "DIFFERENT", flush=True)

if __name__ == "__main__":
    main()
