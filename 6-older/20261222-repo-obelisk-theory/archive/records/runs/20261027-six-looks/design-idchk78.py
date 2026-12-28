"""tracker #78 design check (planning keys px78): six78.stand_job read at three windows against settler76.run_job."""
import sys, os, multiprocessing as mp
sys.path.insert(0, "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-2-a53011/records/runs/20261027-six-looks")
import six78 as X
S, M, P, D = X.S, X.M, X.P, X.D
MAP = {**{f"mover|{x}": f"mover|{x}" for x in D}, **{f"chord_truth|{x}": f"chord|{x}" for x in D},
       **{f"route_truth|{x}": f"route|{x}" for x in D}, "chord_random": "chord_random", "decel": "decel"}
def job(i):
    _, mine, info, _ = X.stand_job(("px78", i))
    _, mv, adv, info76, sett = S.run_job(("px78", i, X.SIGMA))
    bad = []
    for w76, w in MAP.items():
        if w76.startswith("mover|"): rec = mv[w76[6:]]
        else: rec = adv[w76]
        s = dict(P.stand_stats(rec, 3, X.SC, "gauss"))
        a = mine[3][w]
        ss = sett[w76]
        keys = [k for k in s]
        if any(s[k] != a[k] for k in keys) or ss.get("db") != a["db"] or ss.get("dc") != a["dc"] or M.ps_pass(s) != a["pass"]:
            bad.append(w)
    held_same = all((info76["held_at"][x] if info76["held_at"][x] is not None else None) == (info["held_at"][x] if info["held_at"][x] is not None and info["held_at"][x] <= 3 else None) for x in D)
    return i, bad, held_same
if __name__ == "__main__":
    with mp.Pool(4, initializer=X.T._init, initargs=(X.DEFAULT_CACHE,)) as pool:
        res = pool.map(job, range(420000, 420040))
    print("stands", len(res), "with any world differing:", [(i, b) for i, b, _ in res if b], "held_at agree on", sum(h for _, _, h in res))
