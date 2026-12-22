"""tracker #78 design check (planning keys px78, stands 420600-421399): #76's pipeline (settler76.run_job, #76's
thresholds) on fresh stands, to size the risk that gate 2 fails by sampling. Four looks only."""
import sys, multiprocessing as mp, time
sys.path.insert(0, "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-2-a53011/records/runs/20261027-settler-test")
import settler76 as S
def job(i):
    i, mv, adv, info, sett = S.run_job(("px78", i, S.SIGMA))
    st = S.build_st({i: (mv, adv, info, sett)})[i]
    return i, {w: (S.M.ps_pass(st[w]), st[w]["sl"]) for w in S.WORLDS}, info["held_at"]
if __name__ == "__main__":
    t0 = time.time()
    with S.mp.Pool(4, initializer=S.T._init, initargs=(S.DEFAULT_CACHE,)) as pool:
        res = list(pool.imap(job, range(420600, 421400), chunksize=2))
    print("stands", len(res), "wall", round(time.time() - t0))
    for w in S.WORLDS:
        p = sum(1 for _, r, _ in res if r[w][0]); s = sum(1 for _, r, _ in res if r[w][0] and r[w][1])
        line = f"  {w:20s} pass {p} settler-like {s} ({100*s/max(1,p):.1f}%)"
        if w.startswith("route_truth|"):
            x = w[12:]
            hp = sum(1 for _, r, h in res if r[w][0] and h[x] in (1, 2, 3)); hs = sum(1 for _, r, h in res if r[w][0] and r[w][1] and h[x] in (1, 2, 3))
            line += f"; held 1-3: {hs}/{hp} ({100*hs/max(1,hp):.1f}%)"
        print(line)
