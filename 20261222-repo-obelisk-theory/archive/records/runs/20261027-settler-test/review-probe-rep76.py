"""starscream review probe, tracker #76: rerun settler76.run_job on all 4000 run stands (keys rm64) with the
committed script imported unchanged; save compact per-stand rows (st from build_st) and infos for re-tallying."""
import os, sys, time, pickle, json
WT = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468"
sys.path.insert(0, os.path.join(WT, "records/runs/20261027-settler-test"))
sys.dont_write_bytecode = True
import settler76 as S
OUT = sys.argv[1]
if __name__ == "__main__":
    import multiprocessing as mp
    t0 = time.time()
    data = {}
    with mp.Pool(4, initializer=S.T._init, initargs=(S.DEFAULT_CACHE,)) as pool:
        for res in pool.imap(S.run_job, [(S.PREFIX, i, S.SIGMA) for i in range(4000)], chunksize=2):
            data[res[0]] = res[1:]
    print("wall", time.time() - t0, flush=True)
    st = S.build_st(data)   # asserts gate 3
    infos = {i: data[i][2] for i in data}
    # raw per-stand settle stats too
    sett = {i: data[i][3] for i in data}
    pickle.dump({"st": st, "infos": infos, "sett": sett}, open(os.path.join(OUT, "rep76.pkl"), "wb"))
    tab = S.stand_table(st, data, sorted(data))
    ref = json.load(open(os.path.join(WT, "records/runs/20261027-settler-test/results76.json")))["stand"]
    for w in tab:
        a, b = tab[w], ref[w]
        same = all(a[k] == b[k] for k in ("pass", "pass_nw3", "sl", "sl_nw3", "slb", "slc", "stands")) and a["db"] == b["db"] and a["dc"] == b["dc"] and a.get("held") == (b.get("held") and {k: list(v) for k, v in b["held"].items()})
        print(w, "pass", a["pass"], "sl", a["sl"], "slb", a["slb"], "slc", a["slc"], "SAME" if same else f"DIFF ref {b}", flush=True)
    print("done", time.time() - t0)
