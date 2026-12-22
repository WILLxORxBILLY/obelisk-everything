# tracker #78 review probe (starscream; NOT pre-committed). On run-key stands that gate 4 did NOT check (i % 20 != 0):
# (1) six78.identity_check (gen6 vs pilot64.gen_job; fresh 3-window scoring on five worlds; settler76.run_job on all
# eleven of #76's worlds); (2) a stronger check: a fresh three-window scoring of EVERY world's first four looks
# (including gentle, chord_random, route held at 4-5) equals the five-window scoring read at three windows.
import os, sys, multiprocessing as mp
WT = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-2-a53011"
RUN = os.path.join(WT, "records/runs/20261027-six-looks")
sys.path.insert(0, RUN)
import six78
P = six78.P


def job(i):
    g, worlds, info = six78.build_worlds("sx78", i)
    _, out, info2, _ = six78.stand_job(("sx78", i))
    sc6 = P.score_job(("six", "sx78", "D", i, six78.SIGMA, "gauss",
                       {w: v for w, v in worlds.items() if not (w.startswith("route|") and info["held_at"][w[6:]] is None)}, 5))[5]
    ident = six78.identity_check("sx78", i, g, worlds, sc6, out, info)
    sc3 = P.score_job(("chk", "sx78", "D", i, six78.SIGMA, "gauss", {w: v[:4] for w, v in worlds.items()}, 3))[5]
    bad = [w for w in six78.WORLDS if six78.merged(sc3[w], 3) != out[3][w]]
    six78.lik._MEMO.clear()
    return i, ident, bad, dict(info["held_at"])


if __name__ == "__main__":
    idx = [400001 + 137 * k for k in range(24)]
    idx = [i for i in idx if i % 20]
    tot = {"gen": 0, "score": 0}
    held45 = 0
    allbad = []
    with mp.Pool(2, initializer=six78.T._init, initargs=(six78.DEFAULT_CACHE,)) as pool:
        for i, ident, bad, held in pool.imap(job, idx):
            tot["gen"] += ident["gen"]
            tot["score"] += ident["score"]
            held45 += sum(1 for v in held.values() if v is not None and v >= 4)
            if bad:
                allbad.append((i, bad))
            print(i, ident, "all-world 3-window mismatches:", bad, "held_at", held, flush=True)
    print(f"stands {len(idx)} (none checked by gate 4): identity_check gen {tot['gen']}/{len(idx)} score {tot['score']}/{len(idx)}; "
          f"every-world fresh 3-window scoring mismatches: {len(allbad)} stands; route worlds held at 4-5 covered: {held45}")
