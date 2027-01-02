# tracker #82 review probe (starscream): Madison's calendar with G1 (and so G2's SSE) fitted in LOOK NUMBER
# instead of dated time. Everything else is uneven82.py unchanged (blob 4be775f5). Delta_b, Delta_c do not involve
# G1, so they are taken from the same computation; pass is computed both ways on the same looks.
# Modes: run  -> su82 sample stands, every world;  cal -> cu82 stands, honest movers only.
import json, math, os, sys, time
import multiprocessing as mp
REPO = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-2-a53011"
RUN = os.path.join(REPO, "records/runs/20261027-uneven-spacing")
sys.path.insert(0, RUN)
import uneven82 as U

LOOKNO = U.TAUS["E"]          # (0, 1, 2, 3, 4, 5): look number


def passes(scored, p):
    rs = U.RS[p]
    sd = U.stand_statsU(scored, 5, U.SC, "gauss", U.TAUS[p])
    sl = U.stand_statsU(scored, 5, U.SC, "gauss", LOOKNO)
    return U.M.ps_pass(sd, 5), U.M.ps_pass(sl, 5), sd["sse"], sl["sse"]


def job_run(i):
    p = "M"
    ds, tgt = U.shared_targets("su82", i)
    g, worlds, info = U.worldsU("su82", i, p, ds, tgt)
    to_score = {w: v for w, v in worlds.items() if not (w.startswith("route|") and info["held_at"][w[6:]] is None)}
    sc = U.score_worldsU("su82", i, to_score, U.RS[p])
    out = {}
    for w in to_score:
        out[w] = passes(sc[w], p)
    for y in U.D:
        if info["held_at"][y] is None:
            out["route|" + y] = out["mover|" + y]
    U.lik._MEMO.clear()
    return i, out


def job_cal(i):
    p = "M"
    g = U.genU("cu82", i, U.RS[p])
    sc = U.score_worldsU("cu82", i, {x: g["recs"][x] for x in U.D}, U.RS[p])
    out = {x: passes(sc[x], p) for x in U.D}
    U.lik._MEMO.clear()
    return i, out


if __name__ == "__main__":
    mode, a, b, step = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
    t0 = time.time()
    fn = job_run if mode == "run" else job_cal
    with mp.Pool(4, initializer=U.T._init, initargs=(U.DEFAULT_CACHE,)) as pool:
        got = dict(pool.imap(fn, range(a, b, step), chunksize=2))
    json.dump({str(i): v for i, v in got.items()}, open(f"mlook-{mode}.json", "w"))
    print(f"{mode}: {len(got)} stands, {time.time() - t0:.0f} s")
