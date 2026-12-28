# Reviewer replay for tracker #74 (starscream). Imports the committed mixed74.py; writes only into this scratch dir.
import os, sys, json, pickle, time, multiprocessing as mp
W = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468"
RUN = os.path.join(W, "records/runs/20261027-mixed-populations")
sys.path.insert(0, RUN)
import mixed74 as M  # noqa
OUT = os.path.dirname(os.path.abspath(__file__))

def main():
    cache = os.path.join(W, "records/runs/20261027-ident-test-v5/work/sector_cache.json")
    lo, hi, workers = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
    t0 = time.time()
    data = {}
    with mp.Pool(workers, initializer=M.T._init, initargs=(cache,)) as pool:
        for k, res in enumerate(pool.imap(M.stand_job, [(M.PREFIX, i, M.SIGMA) for i in range(lo, hi)], chunksize=4)):
            data[res[0]] = res[1:]
            if k % 200 == 0:
                print(f"{k} stands, {time.time()-t0:.0f}s", flush=True)
    pickle.dump(data, open(os.path.join(OUT, f"data_{lo}_{hi}.pkl"), "wb"))
    print(f"done {len(data)} stands in {time.time()-t0:.0f}s", flush=True)

if __name__ == "__main__":
    main()
