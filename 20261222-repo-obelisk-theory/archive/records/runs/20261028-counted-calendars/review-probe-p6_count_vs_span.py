# tracker #87 review probe (not pre-registered, individual writers only): does "more essays" help at a FIXED span?
# Under #87's span convention n windows span n even intervals, so look count and observed duration move together.
# Here: X6 = six looks spread evenly over THREE intervals (rs 0.6 x 5), against E4 (four looks, three intervals) and
# E6 (six looks, five intervals). Thresholds for X6 recalibrated on fresh honest movers (keys rv87c) by #87's rule
# (worst drawing's quant_threshold); E4 and E6 use #87's frozen thresholds. Catch among passing writers on keys rv87s.
import sys, json, os, math, time, multiprocessing as mp
sys.dont_write_bytecode = True
ROOTM, CACHE, NCAL, NRUN, W = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5])
sys.path.insert(0, os.path.join(ROOTM, 'records', 'runs', '20261028-counted-calendars'))
import counted87 as C
U, S, S6, D = C.U, C.S, C.S6, C.D
RSX = {'X6': (0.6,) * 5, 'E4': (1.0,) * 3, 'E6': (1.0,) * 5}
TX = {c: U.taus_of(r) for c, r in RSX.items()}

def cal_job(i):
    out = {}
    g = U.genU('rv87c', i, RSX['X6'])
    sc = U.score_worldsU('rv87c', i, {x: g['recs'][x] for x in D}, RSX['X6'])
    for x in D:
        s = U.mergedU(sc[x], RSX['X6'], TX['X6'])
        out[x] = (s['pass'], s['db'], s['dc'])
    C.lik._MEMO.clear()
    return i, out

def run_job(i):
    ds, tgt = U.shared_targets('rv87s', i)
    res = {}
    for c in ('E4', 'X6', 'E6'):
        out, info, _, _ = C.arm87('rv87s', i, RSX[c], TX[c], ds, tgt)
        res[c] = {w: (s['pass'], s['nw'], s['db'], s['dc']) for w, s in out.items()}
    C.lik._MEMO.clear()
    return i, res

if __name__ == '__main__':
    t0 = time.time()
    with mp.Pool(W, initializer=C.T._init, initargs=(CACHE,)) as pool:
        cal = dict(pool.imap_unordered(cal_job, range(800000, 800000 + NCAL), chunksize=4))
        tb = max(S.quant_threshold([cal[i][x][1] for i in cal if cal[i][x][0]], S.CAL_SHARE) for x in D)
        tc = max(S.quant_threshold([cal[i][x][2] for i in cal if cal[i][x][0]], S.CAL_SHARE) for x in D)
        print(f"tracker #87 review p6: X6 recalibrated on {NCAL} fresh honest movers: TAU_B {tb:.4f} TAU_C {tc:.4f} "
              f"({time.time() - t0:.0f} s)", flush=True)
        run = dict(pool.imap_unordered(run_job, range(810000, 810000 + NRUN), chunksize=2))
    TAU = {'X6': (tb, tc), 'E4': C.TAU_CAL['E4'], 'E6': C.TAU_CAL['E6']}
    print(f"run on {NRUN} fresh stands (rv87s), {time.time() - t0:.0f} s, {W} workers; pass % -> catch % among passing")
    worlds = sorted(next(iter(run.values()))['E4'])
    for w in worlds:
        row = []
        for c in ('E4', 'X6', 'E6'):
            v = [run[i][c][w] for i in run if w in run[i][c]]
            ps = [t for t in v if t[0]]
            tb_, tc_ = TAU[c]
            sl = sum(1 for p, nw, b, d in ps if nw > 0 and (b > tb_ or d > tc_))
            row.append(f"{c} {100 * len(ps) / len(v):.0f} -> {100 * sl / len(ps) if ps else float('nan'):.0f}")
        print(f"  {w:16s} " + " | ".join(row))
