# Reviewer reproduction (tracker #49): design B, sigma 0.03, N = 10 (stands 0..2999), from the committed functions
import sys, gzip, json, multiprocessing as mp
RF = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-rule-floor"
sys.path.insert(0, RF)
import rule_floor as rf
S, N = 0.03, 10

def job(rng_):
    i0, i1 = rng_
    g = rf.task_Bgen((i0, i1))
    stands = sorted(g["stands"], key=lambda s: s["i"])
    sc = rf.task_Bscore((S, stands))
    return stands, sc["rows"]

if __name__ == "__main__":
    chunks = [(i, i + 100) for i in range(0, 300 * N, 100)]
    with mp.get_context("fork").Pool(4, initializer=rf._init) as pool:
        out = pool.map(job, chunks)
    stands = {s["i"]: s for o in out for s in o[0]}
    rows = {r["i"]: r for o in out for r in o[1]}
    flat = json.load(gzip.open(f"{RF}/work/scores.json.gz", "rt"))
    eq_st = sum(stands[i]["recs"] == flat["Bstands"][str(i)]["recs"] and stands[i]["informative"] == flat["Bstands"][str(i)]["informative"] for i in stands)
    eq_sc = sum(rows[i]["plug"] == flat["B"][f"{i}|{S!r}"]["plug"] and rows[i]["lin"] == flat["B"][f"{i}|{S!r}"]["lin"] for i in rows)
    print(f"stands equal to saved {eq_st}/{len(stands)}; scores equal {eq_sc}/{len(rows)}; informative {sum(s['informative'] for s in stands.values())}")
    for rule in ("plug", "lin"):
        err = n = 0; per_t = [0, 0, 0]
        for t in range(3):
            for tr in range(300):
                vec = [sum(rows[i][rule][t][x] for i in range(tr * N, tr * N + N)) for x in range(3)]
                dec, _ = rf.decide(vec, False, rf.sha(f"rf49-stand|{tr*N}|{S!r}|{N}|{rule}|{t}"))
                n += 1; err += dec != t; per_t[t] += dec != t
        print(f"{rule} sigma {S} N={N}: {err}/{n} errors, per truth {per_t}")
