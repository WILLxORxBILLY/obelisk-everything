# tracker #89 review (starscream), adversarial: the truth's clock has the WRONG FORM (one equal step per essay,
# whatever the days), the reader fits a pace assuming rule time proportional to days (T57L's r_w). Does the writer
# pass the motion checks, and does his "pace" come back within 25% of the true one (both cover 3 intervals)?
import sys, math, json
RUN = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-2-a53011/records/runs/20261028-rate-measurability"
sys.path.insert(0, RUN)
import rate89 as R
U, P, T, D, KF = R.U, R.P, R.T, R.D, R.KF
T._init(R.DEFAULT_CACHE)
N = int(sys.argv[1]); fit_arm = sys.argv[2]; true_rs = tuple(float(v) for v in sys.argv[3].split(","))
rs_fit = R.RS[fit_arm]; taus = R.TAUS[fit_arm]; n = len(rs_fit)
assert len(true_rs) == n
sg = 0.01; sc = R.SCS[sg]; sr = P.sigma_look(sg, "gauss")
tab = {x: {"n": 0, "pass": 0, "in25": 0, "named_right": 0, "control_pass": 0, "control_in25": 0} for x in D}
for i in range(1000000, 1000000 + N):
    for label, rs_true in (("bad", true_rs), ("control", rs_fit)):
        g = U.genU("rp89", i, rs_true)
        pace = g["pace"]
        for xi, x in enumerate(D):
            recs = P.blurred(g["recs"][x][: n + 1], "rp89", "D", i, sg, "gauss")
            rec, gs, gf, gk = R.score_one(recs, rs_fit, sr, pace)
            st = U.stand_statsU(rec, n, sc, "gauss", taus)
            ok = R.passes(st, n, sc)
            if label == "bad":
                tab[x]["n"] += 1
            if not ok or not st["nw"]:
                continue
            wins = st["wins"]
            skf = [sum(gf[xi][w][m] for w in wins) for m in range(R.NF)]
            m, _ = R.first_min(skf)
            e = math.log(KF[m] / pace)
            if label == "bad":
                tab[x]["pass"] += 1
                tab[x]["in25"] += abs(e) <= R.LN25 + 1e-12
                fits = [st["fits"][y] for y in range(3)]
                tab[x]["named_right"] += fits.index(min(fits)) == xi
            else:
                tab[x]["control_pass"] += 1
                tab[x]["control_in25"] += abs(e) <= R.LN25 + 1e-12
    R.lik._MEMO.clear()
print(f"fit arm {fit_arm} r_w {rs_fit}; true r_w {true_rs}; {N} stands, sigma 0.01")
for x in D:
    t = tab[x]
    print(f"  truth {x:6s}: bad-form writers passing {t['pass']}/{t['n']}, of them pace within 25% {t['in25']}, own fit names the right drawing {t['named_right']} | control (right form) passing {t['control_pass']}, within 25% {t['control_in25']}")
