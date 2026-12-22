# SPDX-License-Identifier: MIT
"""tracker #50, #58. Scores predictions-v2.md (committed at c7a6e99) against pairwise_sim_v2_report.json.
Written while the v2 run was in progress, before any v2 figure was seen; bands copied from predictions-v2.md."""
import json, os
D = os.path.dirname(os.path.abspath(__file__))
S2 = json.load(open(os.path.join(D, "pairwise_sim_v2_report.json")))["summary"]
V1 = json.load(open(os.path.join(D, "pairwise_sim_report.json")))["summary"]["main"]
def row(grid, N, s, arm, m, comp="good", gamma=0.0):
    r = [a for a in S2 if a["grid"] == grid and a["N"] == N and abs(a["s"] - s) < 1e-12 and a["arm"] == arm
         and a["m"] == m and a["comp"] == comp and abs(a["gamma"] - gamma) < 1e-12]
    assert len(r) == 1, (grid, N, s, arm, m, comp, gamma)
    return r[0]
def v1(N, s, arm, m, k): return V1["N%d|s%g|%s|m%d" % (N, s, arm, m)][k]
def mk(ok): return "HELD  " if ok else "MISSED"
def p(x): print(x)
S = (0.05, 0.1, 0.2)

p("Q1 strongly connected share at m = 8 (G1)")
for N in (31, 61):
    for s in S:
        r = row("G1", N, s, "random", 8); share = r["strong"] / r["reps"]
        ok = share == 0 if s <= 0.1 else share <= 0.2
        p("  %s N=%d s=%g: %d/%d" % (mk(ok), N, s, r["strong"], r["reps"]))
p("Q2 E_T* (v2, N=61) / v1 E_T (N=60), random, in 0.7-1.4")
for s in S:
    for m in (4, 8, 16):
        q = row("G1", 61, s, "random", m)["E_T"] / v1(60, s, "random", m, "E_T")
        p("  %s s=%g m=%d ratio %.2f" % (mk(0.7 <= q <= 1.4), s, m, q))
p("Q3 apparent unit b/s (PIN-R), G1 N=61")
v = row("G1", 61, 0.05, "random", 8)["b_over_s"]; p("  %s s=0.05 m=8 in 1.1-1.6 (%.2f)" % (mk(1.1 <= v <= 1.6), v))
v = row("G1", 61, 0.2, "random", 16)["b_over_s"]; p("  %s s=0.2 m=16 in 0.9-1.15 (%.2f)" % (mk(0.9 <= v <= 1.15), v))
for s in S:
    b = [row("G1", 61, s, "random", m)["b_over_s"] for m in (4, 8, 16)]
    ok = abs(b[0] - 1) >= abs(b[1] - 1) >= abs(b[2] - 1)
    p("  %s s=%g b/s falls toward 1 with m: %s" % (mk(ok), s, ", ".join("%.2f" % x for x in b)))
p("Q4 E_R, G1 N=61, m=8")
for s, (lo, hi) in zip(S, ((0.08, 0.13), (0.09, 0.14), (0.11, 0.16))):
    v = row("G1", 61, s, "random", 8)["E_R"]; p("  %s s=%g %.4f in %.2f-%.2f" % (mk(lo <= v <= hi), s, v, lo, hi))
p("Q5 E_RS/E_R at m=8 in 0.75-1.05")
for N in (31, 61):
    for s in S:
        r = row("G1", N, s, "random", 8); q = r["E_RS"] / r["E_R"]
        p("  %s N=%d s=%g %.2f" % (mk(0.75 <= q <= 1.05), N, s, q))
p("Q6 inflation E_RS/E_S* at m=8 (s=0.05: 1.1-1.6; s=0.2: 0.95-1.2)")
for N in (31, 61):
    for s, (lo, hi) in ((0.05, (1.1, 1.6)), (0.2, (0.95, 1.2))):
        r = row("G1", N, s, "random", 8); q = r["E_RS"] / r["E_Sstar"]
        p("  %s N=%d s=%g %.2f" % (mk(lo <= q <= hi), N, s, q))
    r = row("G1", N, 0.1, "random", 8); p("  (s=0.1, not predicted) N=%d %.2f" % (N, r["E_RS"] / r["E_Sstar"]))
p("Q7 E_2/E_R at m=8 in 1.3-2.5")
for N in (31, 61):
    for s in S:
        r = row("G1", N, s, "random", 8); q = r["E_P2"] / r["E_R"]
        p("  %s N=%d s=%g %.2f" % (mk(1.3 <= q <= 2.5), N, s, q))
p("Q8 NO PIN rates")
bad = [(a["grid"], a["N"], a["s"], a["arm"], a["m"], a["noPinR"], a["noPin2"]) for a in S2 if a["m"] >= 8 and (a["noPinR"] or a["noPin2"]) and a["comp"] != "first"]
p("  %s no NO PIN at m>=8 (good and length comparators): %s" % (mk(not bad), bad or "none"))
for N in (31, 61):
    r = row("G1", N, 0.05, "random", 4); p("  %s N=%d s=0.05 m=4 PIN-R NO PIN %d/%d (<=5%%)" % (mk(r["noPinR"] <= 0.05 * r["reps"]), N, r["noPinR"], r["reps"]))
fr = row("G3", 61, 0.1, "random", 8, "first"); p("  (always-first, not predicted) NO PIN R %d, 2 %d of %d" % (fr["noPinR"], fr["noPin2"], fr["reps"]))
p("Q9 G2 N=60 random m=32 E_A / v1 E_A in 0.75-1.05")
for s in S:
    q = row("G2", 60, s, "random", 32)["E_A"] / v1(60, s, "random", 32, "E_A")
    p("  %s s=%g ratio %.2f (v2 %.4f, v1 %.4f)" % (mk(0.75 <= q <= 1.05), s, q, row("G2", 60, s, "random", 32)["E_A"], v1(60, s, "random", 32, "E_A")))
p("Q10 G2 N=200 adaptive")
v = row("G2", 200, 0.05, "adaptive", 128)["E_A"]; p("  %s E_A m=128 s=0.05 in 0.010-0.016 (%.4f); <= 0.0111? %s (odds 1/3)" % (mk(0.010 <= v <= 0.016), v, v <= 0.0111))
v = row("G2", 200, 0.1, "adaptive", 128)["E_A"]; p("  %s E_A m=128 s=0.1 in 0.014-0.022 (%.4f)" % (mk(0.014 <= v <= 0.022), v))
v = row("G2", 200, 0.05, "adaptive", 128)["E_L"]; p("  %s E_L m=128 s=0.05 in 0.009-0.014 (%.4f)" % (mk(0.009 <= v <= 0.014), v))
hits = [(a["N"], a["s"], a["arm"], a["m"], round(a["E_A"], 4)) for a in S2 if a["grid"] == "G2" and a["m"] <= 32 and a["E_A"] <= 0.0111]
p("  %s no G2 cell m<=32 with E_A <= 0.0111 (%s)" % (mk(not hits), hits or "none"))
p("Q11 pinned G2")
v = row("G2", 200, 0.05, "adaptive", 32)["E_R"]; p("  %s E_R m=32 N=200 adaptive s=0.05 in 0.015-0.03 (%.4f)" % (mk(0.015 <= v <= 0.03), v))
hits = [(a["N"], a["s"], a["arm"], a["m"], round(a["E_R"], 4)) for a in S2 if a["grid"] == "G2" and a["m"] <= 32 and a["E_R"] <= 0.0111]
p("  %s no pinned cell m<=32 reaches 0.0111 (%s)" % (mk(not hits), hits or "none"))
hits = [(a["N"], a["s"], a["arm"], a["m"], round(a["E_R"], 4)) for a in S2 if a["grid"] == "G2" and a["m"] == 128 and a["E_R"] <= 0.0111]
p("  %s none at m=128 either (odds 2/3) (%s)" % (mk(not hits), hits or "none"))
p("Q12 length stop (G3)")
for g, (lo, hi) in ((0.1, (0.9, 1.0)), (0.03, (0.15, 0.60)), (0.0, (0.0, 0.03))):
    r = row("G3", 61, 0.1, "random", 8, "length", g); f = r["len_stop"] / r["reps"]
    p("  %s gamma=%g fires %d/%d = %.2f in %.2f-%.2f" % (mk(lo <= f <= hi), g, r["len_stop"], r["reps"], f, lo, hi))
p("Q13 order stop")
p("  %s always-first fires %d/%d" % (mk(fr["order_stop"] == fr["reps"]), fr["order_stop"], fr["reps"]))
good = [a for a in S2 if a["grid"] in ("G1", "G3") and a["comp"] != "first"]
revs = [a["rev_mean"] for a in good]
p("  %s good-comparator mean reversal rates in 0.1-0.3 (range %.3f-%.3f)" % (mk(all(0.1 <= x <= 0.3 for x in revs)), min(revs), max(revs)))
p("  %s order stop fires 0 times (%d)" % (mk(sum(a["order_stop"] for a in good) == 0), sum(a["order_stop"] for a in good)))
p("  %s |beta| < 1 in all (max %.3f)" % (mk(max(a["beta_absmax"] for a in good) < 1), max(a["beta_absmax"] for a in good)))
gall = [a for a in S2 if a["comp"] != "first"]
p("  (G2, not predicted) order stops %d; max reversal %.3f" % (sum(a["order_stop"] for a in gall if a["grid"] == "G2"), max(a["rev_max"] for a in gall)))
p("Q14 fit health")
nc = [(a["grid"], a["N"], a["s"], a["arm"], a["comp"], a["m"], a["reps"] - a["conv"]) for a in S2 if a["conv"] != a["reps"]]
p("  %s EB converged in every fit (not converged: %s)" % (mk(not nc), nc or "none"))
p("  %s repeats 0 (%d); CG caps %d" % (mk(sum(a["repeats"] for a in S2) == 0), sum(a["repeats"] for a in S2), sum(a["capped"] for a in S2)))
odd = [a["sitouts_per_round"] for a in S2 if a["N"] % 2 and a["arm"] == "random"]
p("  %s odd pools random arm exactly one sit-out per round (range %.3f-%.3f)" % (mk(all(abs(x - 1) < 1e-12 for x in odd)), min(odd), max(odd)))
