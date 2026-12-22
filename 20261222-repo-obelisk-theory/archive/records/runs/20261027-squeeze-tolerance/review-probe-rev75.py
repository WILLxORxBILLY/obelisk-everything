"""Reviewer replay for tracker #75 (starscream). Imports squeeze75.py (and through it shared73.py) unchanged.
Reproduces three grid cells and runs two adversarial squeeze-plus-shift cells (departure -> f*d + 0.02)."""
import sys, os, json, time
import multiprocessing as mp
sys.dont_write_bytecode = True
RUN = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-squeeze-tolerance"
sys.path.insert(0, RUN)
import squeeze75 as Q  # applies the reviewer-#73 g_map patch
S = Q.S
_g75 = S.g_map
def g_map(c, h, d):
    if c.get("sh") is not None:
        h1, d1 = _g75(c, h, d)
        return h1, d1 + c["sh"]
    return _g75(c, h, d)
S.g_map = g_map

REPRO = [Q.cond("d", 0.97, True), Q.cond("h", 1.05, False), Q.cond("d", 0.93, True)]
ADV = [S.dist("rev_dx0.93_sh0.02", fam="d", coord="d", f=0.93, sh=0.02),
       S.dist("rev_dx0.97_sh0.02", fam="d", coord="d", f=0.97, sh=0.02)]

if __name__ == "__main__":
    t0 = time.time()
    print("cwd", os.getcwd(), "squeeze75 blob", S.blob_id(Q.__file__), "shared73 blob", S.blob_id(S.__file__), flush=True)
    ref = json.load(open(os.path.join(RUN, "results75.json")))["tally"]
    gen, scores = {}, {}
    with mp.Pool(3, initializer=S.T._init, initargs=(S.DEFAULT_CACHE,)) as pool:
        for res in pool.imap(S.gen_job, [(S.PREFIX, "D", i) for i in range(S.S)], chunksize=16):
            gen[res[1]] = res[2]
        print("gen", round(time.time() - t0), flush=True)
        for c in REPRO + ADV:
            scores[c["name"]] = {}
            for i, nm, out, clip in pool.imap(S.score_job, [(S.PREFIX, i, c, gen[i]["recs"]) for i in range(S.S)], chunksize=8):
                scores[c["name"]][i] = out
            print("scored", c["name"], round(time.time() - t0), flush=True)
    out = {}
    for c in REPRO + ADV:
        res = Q.tally(c, scores[c["name"]], Q.NS)
        tal = {f"N{N}|{tr}": v for (N, tr), v in res.items()}
        out[c["name"]] = tal
        if c["name"] in ref:
            same = json.loads(json.dumps(tal, sort_keys=True)) == ref[c["name"]]
            print("REPRO", c["name"], "identical to results75.json (all fields, all N, all truths):", same, flush=True)
        for N in Q.NS:
            parts = []
            for tr in S.D:
                r = tal[f"N{N}|{tr}"]
                parts.append(f"{tr} {r['named']}/{r['batches']} conf{r['conf_t']} wt{r['wrong_t']} wr{r['wrong_r']} dis{r['dis_groups']}")
            cnt = S.counts({tr: tal[f"N{N}|{tr}"] for tr in S.D})
            tc = Q.truth_counts(tal[f"N{N}|tent"])
            print(f"{c['name']:18s} N{N:<3d} {'COUNTS' if cnt else 'no'} tent:{'Y' if tc else 'n'} | " + " | ".join(parts), flush=True)
    json.dump(out, open("rev75_probe.json", "w"), indent=1, sort_keys=True)
    print("wall", round(time.time() - t0), flush=True)
