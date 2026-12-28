# tracker #82 review probe: is C1's 100% catch of straight settlers (90 of 90 along every path) a sampling fluke?
# six78.stand_job (unchanged) on 120 OTHER #78 run stands (sx78 400012 + 25 j), A6 thresholds.
import os, sys, time
import multiprocessing as mp
REPO = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-2-a53011"
sys.path.insert(0, os.path.join(REPO, "records/runs/20261027-uneven-spacing"))
import uneven82 as U
S6 = U.S6

def job(i):
    _, out, info, _ = S6.stand_job(("sx78", i))
    U.lik._MEMO.clear()
    return {w: (out[5][w]["pass"], S6.sl_of(out[5][w], S6.TAU6_B, S6.TAU6_C)) for w in U.WORLDS}

if __name__ == "__main__":
    t0 = time.time()
    with mp.Pool(4, initializer=U.T._init, initargs=(U.DEFAULT_CACHE,)) as pool:
        rows = list(pool.imap(job, [400012 + 25 * j for j in range(120)], chunksize=1))
    for w in U.WORLDS:
        p = sum(1 for r in rows if r[w][0]); s = sum(1 for r in rows if r[w][0] and r[w][1])
        print(f"  {w:14s} pass {p}/120  settler-like (A6) {s} ({100*s/p if p else 0:.1f}%)")
    print(f"{time.time()-t0:.0f} s")
