# tracker #82 review probe (starscream), adversarial:
# (1) noise-free consistency of the uneven path: the package's integrator (genU) and lik.flow (the reader's rule
#     path, as places_atU uses it) must agree when the reader is given the writer's TRUE pace and the window's r_w.
#     Nothing in gates 1/3/4/C1 checks this at uneven gaps.
# (2) a deliberately wrong reader: looks generated on Madison's calendar, read with Hamilton's dates. Do gate 3's
#     assertions (inside mergedU) or anything else stop it?
import math, os, sys
REPO = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-2-a53011"
sys.path.insert(0, os.path.join(REPO, "records/runs/20261027-uneven-spacing"))
import uneven82 as U
U.T._init(U.DEFAULT_CACHE)
lik, T, D = U.lik, U.T, U.D
worst = {p: 0.0 for p in U.PATTERNS}
for i in range(500000, 500030):
    for p in U.PATTERNS:
        g = U.genU("su82", i, U.RS[p])
        pace = g["pace"]
        for x in D:
            rec = g["recs"][x]
            for w, rw in enumerate(U.RS[p]):
                r, th, h = lik.to_rh(rec[w])
                r, h, landed = lik.onto_domain(r, h)
                if landed:
                    continue
                path, _, status = lik.flow(T._M, r, h, x, "gradient", max_time=U.DT * pace * rw)
                _, er, eh = path[-1]
                worst[p] = max(worst[p], math.dist(lik.to_xyz(er, th, eh), rec[w + 1]))
    lik._MEMO.clear()
print("(1) worst distance between genU's next look and lik.flow at the true pace over the window, 30 stands x 3 "
      "drawings x 5 windows:", {p: f"{v:.2e}" for p, v in worst.items()}, "(blur sigma", U.SIGMA, ")")
# (2) wrong dates
ok = 0
rows = []
for i in range(500000, 500020):
    g = U.genU("su82", i, U.RS["M"])
    sc = U.score_worldsU("su82", i, {x: g["recs"][x] for x in D}, U.RS["H"])
    for x in D:
        s = U.mergedU(sc[x], U.RS["H"], U.TAUS["H"])   # raises AssertionError if gate 3 fails
        ok += 1
        rows.append((s["pass"], round(s["db"], 2) if s["db"] is not None else None, round(s["dc"], 2) if s["dc"] is not None else None))
    lik._MEMO.clear()
print(f"(2) Madison-generated looks read with Hamilton's dates: {ok} stand-drawings through mergedU, gate 3 raised nothing; "
      f"pass {sum(1 for r in rows if r[0])}/{len(rows)}; honest movers above M6/H6 thresholds: "
      f"{sum(1 for r in rows if r[0] and r[1] is not None and (r[1] > U.TAU_SP['H'][0] or r[2] > U.TAU_SP['H'][1]))}")
