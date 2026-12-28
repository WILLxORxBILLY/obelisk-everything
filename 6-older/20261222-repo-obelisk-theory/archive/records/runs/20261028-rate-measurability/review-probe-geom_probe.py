# tracker #89 review (starscream): is the drawing dependence geometry (speeds of the drawings) or a fit artefact?
# Noise-free looks, E6 calendar, first window (r_w = 1), keys rp89 stands. Two estimates of ln(k_Y / k_X):
#  (a) the fit: first minimum over KF of |R1 - P_Y(R0, k DT)|^2 (as rate89's KF, one window)
#  (b) arc-length matching, no fit: the time Y's own path needs to cover the straight-line distance X's step covered.
import sys, math, bisect, json
ROOT = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-2-a53011"
sys.path.insert(0, ROOT + "/records/runs/20261028-counted-calendars")
import counted87 as C87
U = C87.U; S, P, T, lik, D = U.S, U.P, U.T, U.lik, U.D
T._init(P.DEFAULT_CACHE)
KF, TIMES_F, DT = S.KF, S.TIMES_F, T.DT
N = int(sys.argv[1]) if len(sys.argv) > 1 else 30
rows = []
for i in range(1000000, 1000000 + N):
    g = U.genU("rp89", i, (1.0,))
    pace = g["pace"]
    for xi, x in enumerate(D):
        R0, R1 = g["recs"][x][0], g["recs"][x][1]
        dX = math.dist(R0, R1)
        tX = DT * pace
        fit, arc = {}, {}
        for y in D:
            pl, path, th = U.places_pathU(R0, y, 1.0)
            pos = S.positions(path, th, list(TIMES_F))
            mis = [math.dist(R1, p) ** 2 for p in pos]
            m = mis.index(min(mis))
            fit[y] = math.log(KF[m])
            # arc: first time along Y's path where distance from R0 reaches dX
            tY = None
            prev = None
            for row in path:
                t, r, h = row
                p = lik.to_xyz(r, th, h)
                d = math.dist(R0, p)
                if d >= dX:
                    if prev is None:
                        tY = t
                    else:
                        t0, d0 = prev
                        tY = t0 + (dX - d0) / (d - d0) * (t - t0) if d != d0 else t
                    break
                prev = (t, d)
            arc[y] = math.log(tY / DT) if tY else None
        for y in D:
            if y == x:
                continue
            a = (arc[y] - arc[x]) if (arc[y] is not None and arc[x] is not None) else None
            rows.append({"i": i, "x": x, "y": y, "fit": fit[y] - fit[x], "arc": a, "rightfit": fit[x] - math.log(pace),
                         "dX": dX})
    lik._MEMO.clear()
json.dump(rows, open(sys.argv[2], "w"))
import statistics as st
for x in D:
    for y in D:
        if y == x: continue
        rr = [r for r in rows if r["x"] == x and r["y"] == y and r["arc"] is not None]
        df = [r["fit"] - r["arc"] for r in rr]
        print(f"truth {x:6s} assumed {y:6s} n {len(rr)}: median fit {st.median([r['fit'] for r in rr]):+.3f}  median arc {st.median([r['arc'] for r in rr]):+.3f}  median(fit-arc) {st.median(df):+.3f}  max|fit-arc| {max(abs(v) for v in df):.3f}")
print("right-drawing fit median ln(k/pace):", st.median([r["rightfit"] for r in rows]))
