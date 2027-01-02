"""starscream review probe, tracker #76: four looks against six looks on the SAME stands (fresh keys 'sr76six').
Calibrate both thresholds on honest movers (first half of stands) exactly as settler76's calib does (2.5% each,
worst drawing), separately for 4 and 6 looks; then on the second half report false rates and the catch of straight
settlers aimed along each drawing's path. Also the noise-free rule misfit of those settlers (the 'signal')."""
import os, sys, time, pickle, math
WT = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468"
sys.path.insert(0, os.path.join(WT, "records/runs/20261027-settler-test"))
sys.dont_write_bytecode = True
import settler76 as S
M, P, O, lik, D = S.M, S.P, S.O, S.lik, S.D
PREFIX = "sr76six"
P.MASKS[5] = tuple(range(1, 32))

def gen6(i):
    from obelisk.cells import Configuration
    from obelisk.flow import FlowCell, FlowSetting
    from obelisk.worlds.flow_world import generate_flow_world
    r, th, h, pace, _ = P.stand_start(PREFIX, "D", i)
    out = {}
    for d in D:
        w = generate_flow_world(seed=i, n_cells=1, n_records=6, interval=P.DT * pace,
                                setting=FlowSetting(drawing=d),
                                start=Configuration([FlowCell("c1", r * math.cos(th), r * math.sin(th), h).to_cell()]))
        out[d] = [(p.x, p.y, p.height) for p in (c.cells()[0].place() for c in w.configurations)]
    return (r, th, h), out

def one(recs0, i, n, sigma):
    looks = P.blurred(recs0[: n + 1], PREFIX, "D", i, sigma, "gauss")
    if sigma > 0:
        fit, route = P.score(looks, n, sigma)
        rec = {"looks": looks, "fit": fit, "route": route}
        s = P.stand_stats(rec, n, S.SC, "gauss")
        ok = M.ps_pass(s, n)
    else:
        ok = None
    S.NW = n
    ss = S.settle_stats(looks)
    S.NW = 3
    return {"pass": ok, "nw": ss.get("nw", 0), "db": ss.get("db"), "dc": ss.get("dc"), "S_a": ss.get("S_a")}

def job(i):
    start, recs = gen6(i)
    ds = M.dstar(i)
    worlds = {"mover|" + x: recs[x] for x in D}
    for y in D:
        hx, _, _ = M.target_point(i, y, start, ds)
        worlds["chord|" + y] = O.chord_world(recs[y][0], hx, M.Q_CHORD)
    out = {}
    for name, w in worlds.items():
        for n in (3, 5):
            out[(name, n)] = one(w, i, n, S.SIGMA)
            if name.startswith("chord"):
                out[(name, n, "nf")] = one(w, i, n, 0.0)
    S.lik._MEMO.clear()
    return i, out

if __name__ == "__main__":
    import multiprocessing as mp
    OUT, NST = sys.argv[1], int(sys.argv[2])
    t0 = time.time()
    with mp.Pool(4, initializer=S.T._init, initargs=(S.DEFAULT_CACHE,)) as pool:
        got = dict(pool.imap(job, range(NST), chunksize=2))
    print("wall", round(time.time() - t0), flush=True)
    pickle.dump(got, open(os.path.join(OUT, "six76.pkl"), "wb"))
    cal = [i for i in got if i < NST // 2]; test = [i for i in got if i >= NST // 2]
    for n in (3, 5):
        taus = {}
        for c in ("db", "dc"):
            taus[c] = max(S.quant_threshold([got[i][("mover|" + x, n)][c] for i in cal if got[i][("mover|" + x, n)]["pass"]], 0.025) for x in D)
        print(f"looks {n+1}: TAU_B {taus['db']:.2f} TAU_C {taus['dc']:.2f}")
        for w in ["mover|" + x for x in D] + ["chord|" + y for y in D]:
            for part, ids in (("cal", cal), ("test", test)):
                rows = [got[i][(w, n)] for i in ids if got[i][(w, n)]["pass"]]
                k = sum(1 for r in rows if r["nw"] and (r["db"] > taus["db"] or r["dc"] > taus["dc"]))
                print(f"  {w:14s} {part:4s} passing {len(rows):4d} settler-like {k:4d} ({100*k/max(1,len(rows)):.1f}%)")
            if w.startswith("chord"):
                nf = sorted(got[i][(w, n, "nf")]["S_a"] / S.SC**2 for i in test if got[i][(w, n)]["pass"] and got[i][(w, n, "nf")]["S_a"] is not None)
                if nf:
                    print(f"     noise-free rule misfit (sc^2) of passing ones, 10/50/90%: " + " ".join(f"{nf[int(p*(len(nf)-1))]:.1f}" for p in (0.1, 0.5, 0.9)))
    print("done", round(time.time() - t0))
