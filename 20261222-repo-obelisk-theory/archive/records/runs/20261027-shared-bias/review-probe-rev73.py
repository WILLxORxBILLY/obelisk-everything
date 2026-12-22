"""Reviewer replay for tracker #73 (starscream). Imports the committed shared73.py unchanged; adds two
reviewer-only distortions by patching g_map at import (so spawned workers see it): departure x0.95 / x1.05
anchored at the surface (as the run's family d), and departure x0.9 about a centre c0 (not the surface)."""
import sys, os, json, time, math
import multiprocessing as mp
RUN = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-shared-bias"
sys.path.insert(0, RUN)
import shared73 as S  # noqa

_orig_g = S.g_map
def g_map(c, h, d):
    if c["fam"] == "d" and "c0" in c:
        if c["coord"] == "d":
            return h, c["c0"] + c["f"] * (d - c["c0"])
        return c["c0"] + c["f"] * (h - c["c0"]), d
    return _orig_g(c, h, d)
S.g_map = g_map
S.PAIR.update({0.95: 1.05, 1.05: 0.95})
C0 = 0.54  # plan-output.txt: mean departure of window starts, all truths (pre-run, keys plan73)

if __name__ == "__main__":
    t0 = time.time()
    print("cwd", os.getcwd(), "shared73 blob", S.blob_id(S.__file__), flush=True)
    by = {c["name"]: c for c in S.CONDS}
    conds = [by["base"], by["b+0.05"], by["d_dx0.9"], by["d_dx1.1"],
             S.dist("d_dx0.95", fam="d", coord="d", f=0.95),
             S.dist("d_dx1.05", fam="d", coord="d", f=1.05),
             S.dist("dc_dx0.9", fam="d", coord="d", f=0.9, c0=C0)]
    cache = S.DEFAULT_CACHE
    gen, scores = {}, {c["name"]: {} for c in conds}
    with mp.Pool(4, initializer=S.T._init, initargs=(cache,)) as pool:
        for res in pool.imap(S.gen_job, [(S.PREFIX, "D", i) for i in range(S.S)], chunksize=16):
            gen[res[1]] = res[2]
        print("gen", round(time.time() - t0), flush=True)
        for c in conds:
            for i, name, out, clip in pool.imap(S.score_job, [(S.PREFIX, i, c, gen[i]["recs"]) for i in range(S.S)], chunksize=8):
                scores[name][i] = out
            print("scored", c["name"], round(time.time() - t0), flush=True)
    ref = json.load(open(os.path.join(RUN, "results73.json")))["tally"]
    out = {}
    for c in conds:
        res = S.tally(c, scores[c["name"]], gen)
        tal = {f"N{N}|{tr}": v for (N, tr), v in res.items()}
        out[c["name"]] = tal
        if c["name"] in ref:
            same = json.loads(json.dumps(tal, sort_keys=True)) == ref[c["name"]]
            print("REPRO", c["name"], "identical to results73.json:", same, flush=True)
            if c["name"] == "base":
                ok, lines = S.gate_check(res, c)
                print("G-a", ok, lines)
        for N in S.NS:
            parts = []
            for ti, tr in enumerate(S.D):
                r = tal[f"N{N}|{tr}"]
                parts.append(f"{tr} {r['named']}/{r['batches']} conf{r['conf_t']} wt{r['wrong_t']} wr{r['wrong_r']} {r['reasons']}")
            cnt = S.counts({tr: tal[f"N{N}|{tr}"] for tr in S.D})
            det = {o: sum(tal[f"N{N}|{tr}"]["det"][o]["any"] for tr in S.D) for o in tal[f"N{N}|tent"]["det"]}
            det1 = {o: [sum(tal[f"N{N}|{tr}"]["det"][o][k] for tr in S.D) for k in ("T1h", "T1d", "T2h", "T2d", "T3h", "T3d")] for o in tal[f"N{N}|tent"]["det"]}
            print(f"{c['name']:9s} N{N:<3d} {'COUNTS' if cnt else 'no'} | " + " | ".join(parts), flush=True)
            print(f"           detect any/{3 * (S.S // N)}: {det}  tests T1h T1d T2h T2d T3h T3d: {det1}", flush=True)
    # E-1 exception probe: b+0.05 decided with the window choice (W) taken from the base looks
    cb, cx = by["base"], by["b+0.05"]
    for N in S.NS:
        for ti, tr in enumerate(S.D):
            wr = [0, 0, 0]; nm = [0, 0, 0]
            for t in range(S.S // N):
                ids = range(t * N, (t + 1) * N)
                key = f"{S.PREFIX}|tie|st73|b+0.05|{N}|{t}"
                variants = []
                for i in ids:
                    s = S.stand_stats(scores["b+0.05"][i][tr], cx)
                    sw = S.stand_stats(scores["base"][i][tr], cb)
                    s2 = dict(s)
                    wins = sw["wins"]; mask = sum(1 << w for w in wins)
                    rec = scores["b+0.05"][i][tr]
                    s2["wins"] = wins; s2["nw"] = len(wins)
                    s2["fits"] = [rec["fit"][x].get(mask) if mask else None for x in range(3)]
                    s2["routes"] = [sum(rec["route"][x][w] for w in wins) for x in range(3)]
                    s2["best"] = min(s2["fits"]) if mask else None
                    # third variant: b+0.05 W, but fits from base (prediction place unshifted)
                    variants.append((s, s2))
                for v in range(2):
                    oc, it, ir, info = S.decide([p[v] for p in variants], N, key)
                    if oc == "named":
                        nm[v] += 1; wr[v] += it != ti
            print(f"E1probe N{N} {tr}: b+0.05 as run wrong {wr[0]}/{nm[0]}; b+0.05 with base's W windows wrong {wr[1]}/{nm[1]}", flush=True)
    json.dump(out, open(os.path.join(os.getcwd(), "rev73.json"), "w"), sort_keys=True)
    print("wall", round(time.time() - t0), flush=True)
