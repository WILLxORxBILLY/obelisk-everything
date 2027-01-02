"""starscream probe #76: committed settler76.cal_job on calibration stands vs calib76.json (blob 15d0e07d not retained)."""
import os, sys, json
WT = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468"
RUN = os.path.join(WT, "records/runs/20261027-settler-test")
sys.path.insert(0, RUN); sys.dont_write_bytecode = True
import settler76 as S
if __name__ == "__main__":
    import multiprocessing as mp
    ref = json.load(open(os.path.join(RUN, "calib76.json")))["stands"]
    ids = list(range(200000, 202000, 10))
    with mp.Pool(4, initializer=S.T._init, initargs=(S.DEFAULT_CACHE,)) as pool:
        got = dict(pool.imap(S.cal_job, [(S.CAL_PREFIX, i, S.SIGMA) for i in ids], chunksize=2))
    bad = 0
    for i in ids:
        for x in S.D:
            a, b = got[i][x], ref[str(i)][x]
            for k in ("pass", "db", "dc", "nw"):
                if a.get(k) != b.get(k):
                    bad += 1; print("DIFF", i, x, k, a.get(k), b.get(k))
    print(len(ids), "stands x 3 drawings compared;", bad, "differences")
