# tracker #78 review probe (starscream; NOT pre-committed): regenerate a sample of calibration stands (keys cx78)
# with the committed six78.cal_job and compare pass / nw / db / dc exactly with calib78.json.
import json, os, sys, multiprocessing as mp
WT = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-2-a53011"
RUN = os.path.join(WT, "records/runs/20261027-six-looks")
sys.path.insert(0, RUN)
import six78
if __name__ == "__main__":
    c = json.load(open(os.path.join(RUN, "calib78.json")))["stands"]
    idx = list(range(410000, 414000, 100)) + [410001, 413999]
    bad = 0
    with mp.Pool(2, initializer=six78.T._init, initargs=(six78.DEFAULT_CACHE,)) as pool:
        for i, res, ident in pool.imap(six78.cal_job, [("cx78", i) for i in idx]):
            for n in (3, 5):
                for x in six78.D:
                    a, b = res[n][x], c[str(i)][str(n)][x]
                    if a != b:
                        bad += 1
                        print("DIFF", i, n, x, a, b)
    print(f"calibration stands regenerated {len(idx)}; mismatching (stand, n, drawing) entries: {bad}")
