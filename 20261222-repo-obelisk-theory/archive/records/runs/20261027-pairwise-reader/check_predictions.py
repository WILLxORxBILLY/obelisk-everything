# SPDX-License-Identifier: MIT
"""tracker #50. Written AFTER the run: scores predictions.md (committed at d5a31ad) against
pairwise_sim_report.json. The bands are copied from predictions.md; nothing is re-estimated."""
import json, math, os
R = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "pairwise_sim_report.json")))["summary"]
M, B = R["main"], R["bias"]
def g(n, s, arm, m, k, d=M): return d["N%d|s%g|%s|m%d" % (n, s, arm, m)][k]
def mark(ok): return "HELD  " if ok else "MISSED"
out = []
def p(line): out.append(line); print(line)

p("P1 bar: no cell with m<=32 has E_T <= 0.0111")
mins = min((g(n, s, a, m, "E_T"), n, s, a, m) for n in (60, 200) for s in (0.05, 0.1, 0.2) for a in ("random", "adaptive") for m in (2, 4, 8, 16, 32))
p("  %s smallest E_T %.4f at N=%d s=%g %s m=%d" % (mark(mins[0] > 0.0111), *mins))
p("  %s smallest E_T in 0.025-0.04 (measured %.4f)" % (mark(0.025 <= mins[0] <= 0.04), mins[0]))
for n in (60, 200):
    v = g(n, 0.05, "random", 32, "E_T"); p("  %s random N=%d s=0.05 m=32 E_T in 0.025-0.04 (%.4f)" % (mark(0.025 <= v <= 0.04), n, v))
hits = [(n, s, a, m) for n in (60, 200) for s in (0.05, 0.1, 0.2) for a in ("random", "adaptive") for m in (2, 4, 8, 16, 32) if g(n, s, a, m, "E_L") <= 0.0111]
p("  %s E_L <= 0.0111 in at most one cell (cells: %s)" % (mark(len(hits) <= 1), hits))
v = g(200, 0.05, "adaptive", 32, "E_L"); p("  %s adaptive N=200 s=0.05 m=32 E_L in 0.010-0.018 (%.4f); bar hit? %s" % (mark(0.010 <= v <= 0.018), v, v <= 0.0111))
v = g(60, 0.05, "adaptive", 32, "E_L"); p("  %s adaptive N=60 s=0.05 m=32 E_L floor in 0.020-0.03 (%.4f)" % (mark(0.020 <= v <= 0.03), v))
p("P1 relaxed bar (0.0333 scale)")
v = g(60, 0.05, "random", 32, "E_T"); p("  %s random s=0.05 m=32 E_T meets 0.0333 (%.4f)" % (mark(v <= 0.0333), v))
ok = all(g(n, s, a, m, "E_T") > 0.0333 for n in (60, 200) for s in (0.1, 0.2) for a in ("random", "adaptive") for m in (2, 4, 8, 16, 32))
p("  %s E_T never meets it at s>=0.1, m<=32" % mark(ok))
for n in (60, 200):
    v = g(n, 0.05, "adaptive", 16, "E_L"); p("  %s adaptive s=0.05 E_L meets it from m=16, N=%d (%.4f)" % (mark(v <= 0.0333), n, v))
v = g(200, 0.1, "adaptive", 32, "E_L"); p("  %s adaptive s=0.1 N=200 m=32 E_L meets it (%.4f)" % (mark(v <= 0.0333), v))

p("P2 random arm E_T, N=60, bands")
P2 = {0.05: [(0.14, 0.24), (0.09, 0.16), (0.05, 0.09), (0.035, 0.06), (0.025, 0.042)],
      0.1: [(0.15, 0.25), (0.10, 0.17), (0.065, 0.11), (0.047, 0.08), (0.034, 0.056)],
      0.2: [(0.16, 0.26), (0.12, 0.21), (0.09, 0.15), (0.065, 0.11), (0.047, 0.078)]}
held = 0
for s, bands in P2.items():
    for m, (lo, hi) in zip((2, 4, 8, 16, 32), bands):
        v = g(60, s, "random", m, "E_T"); ok = lo <= v <= hi; held += ok
        p("  %s s=%g m=%d %.4f in %.3f-%.3f" % (mark(ok), s, m, v, lo, hi))
p("  P2 bands held: %d of 15" % held)
w = [(s, m, g(200, s, "random", m, "E_T") / g(60, s, "random", m, "E_T")) for s in (0.05, 0.1, 0.2) for m in (2, 4, 8, 16, 32)]
p("  %s N=200 within 10%% of N=60 everywhere (ratio range %.2f-%.2f)" % (mark(all(0.9 <= r <= 1.1 for _, _, r in w)), min(r for *_, r in w), max(r for *_, r in w)))
def slope(s, n=60):
    a, b = g(n, s, "random", 8, "E_T"), g(n, s, "random", 32, "E_T"); return math.log(b / a) / math.log(4)
for s in (0.1, 0.2):
    p("  %s log-log slope m=8..32, s=%g in -0.6..-0.4 (%.2f)" % (mark(-0.6 <= slope(s) <= -0.4, ), s, slope(s)))
sl = math.log(g(60, 0.05, "random", 8, "E_T") / g(60, 0.05, "random", 2, "E_T")) / math.log(4)
p("  %s s=0.05 slope m=2..8 in -1.0..-0.7 (%.2f)" % (mark(-1.0 <= sl <= -0.7), sl))

p("P3 random arm ratios (all cells, both N)")
ra = [(n, s, m, g(n, s, "random", m, "E_A") / g(n, s, "random", m, "E_T"), g(n, s, "random", m, "E_L") / g(n, s, "random", m, "E_T")) for n in (60, 200) for s in (0.05, 0.1, 0.2) for m in (2, 4, 8, 16, 32)]
p("  %s E_A/E_T in 0.9-1.0 (range %.2f-%.2f; held in %d of 30)" % (mark(all(0.9 <= x[3] <= 1.0 for x in ra)), min(x[3] for x in ra), max(x[3] for x in ra), sum(0.9 <= x[3] <= 1.0 for x in ra)))
p("  %s E_L/E_T in 0.85-1.05 (range %.2f-%.2f; held in %d of 30)" % (mark(all(0.85 <= x[4] <= 1.05 for x in ra)), min(x[4] for x in ra), max(x[4] for x in ra), sum(0.85 <= x[4] <= 1.05 for x in ra)))
def edge_ratio(n, s, m):
    t, i = g(n, s, "random", m, "E_T"), g(n, s, "random", m, "E_I"); e2 = (t * t - 0.8 * i * i) / 0.2
    return math.sqrt(e2) / i if e2 > 0 else float("nan")
er = [edge_ratio(n, s, m) for n in (60, 200) for s in (0.05, 0.1, 0.2) for m in (8, 16, 32)]
p("  (approx.) edge/interior error ratio, m>=8: range %.2f-%.2f; in 1.2-1.5 for %d of 18 (approximation: edges taken as 20%% of passages)" % (min(er), max(er), sum(1.2 <= x <= 1.5 for x in er)))

p("P4 adaptive arm")
r4 = [(n, s, m, g(n, s, "adaptive", m, "E_T") / g(n, s, "random", m, "E_T")) for n in (60, 200) for s in (0.05, 0.1, 0.2) for m in (2, 4)]
p("  %s m<=4 adaptive within 20%% of random (ratios %.2f-%.2f)" % (mark(all(0.8 <= x[3] <= 1.2 for x in r4)), min(x[3] for x in r4), max(x[3] for x in r4)))
P4 = {0.05: [(0.018, 0.032), (0.010, 0.018), (0.022, 0.065), (0.018, 0.045)], 0.1: [(0.025, 0.045), (0.018, 0.032), (0.03, 0.07), (0.03, 0.07)], 0.2: [(0.038, 0.065), (0.034, 0.06), (0.045, 0.095), (0.045, 0.10)]}
held = 0
for s, b in P4.items():
    vals = [g(60, s, "adaptive", 32, "E_L"), g(200, s, "adaptive", 32, "E_L"), g(60, s, "adaptive", 32, "E_T"), g(200, s, "adaptive", 32, "E_T")]
    for name, v, (lo, hi) in zip(("E_L N60", "E_L N200", "E_T N60", "E_T N200"), vals, b):
        ok = lo <= v <= hi; held += ok; p("  %s s=%g m=32 %s %.4f in %.3f-%.3f" % (mark(ok), s, name, v, lo, hi))
p("  P4 m=32 bands held: %d of 12" % held)
ok = all(g(n, s, "adaptive", 32, "E_L") < g(n, s, "random", 32, "E_L") for n in (60, 200) for s in (0.05, 0.1, 0.2))
p("  %s E_L adaptive < E_L random at m=32 everywhere" % mark(ok))
r = [g(n, s, "adaptive", 32, "E_T") / g(n, s, "random", 32, "E_T") for n in (60, 200) for s in (0.05, 0.1, 0.2)]
p("  %s E_T adaptive within +-30%% of random at m=32 (ratios %s)" % (mark(all(0.7 <= x <= 1.3 for x in r)), ", ".join("%.2f" % x for x in r)))

p("P5 drift")
v = g(200, 0.05, "adaptive", 32, "E_T") / g(200, 0.05, "adaptive", 32, "E_L"); p("  %s adaptive N=200 s=0.05 m=32 E_T/E_L >= 1.5 (%.2f)" % (mark(v >= 1.5), v))
v = g(200, 0.05, "adaptive", 32, "E_A") / g(200, 0.05, "adaptive", 32, "E_T"); p("  %s same cell E_A/E_T in 0.5-0.9 (%.2f)" % (mark(0.5 <= v <= 0.9), v))
rr = [g(n, s, "random", m, "E_T") / g(n, s, "random", m, "E_L") for n in (60, 200) for s in (0.05, 0.1, 0.2) for m in (2, 4, 8, 16, 32)]
p("  %s random E_T/E_L <= 1.2 everywhere (max %.2f; held in %d of 30)" % (mark(max(rr) <= 1.2), max(rr), sum(x <= 1.2 for x in rr)))

p("P6 E_S within +-15% of E_T everywhere (no bias)")
cells = [(n, s, a, m) for n in (60, 200) for s in (0.05, 0.1, 0.2) for a in ("random", "adaptive") for m in (2, 4, 8, 16, 32)]
rs = [g(*c, "E_S") / g(*c, "E_T") for c in cells]
p("  %s held in %d of %d cells; E_S/E_T range %.2f-%.2f" % (mark(all(0.85 <= x <= 1.15 for x in rs)), sum(0.85 <= x <= 1.15 for x in rs), len(rs), min(rs), max(rs)))
ra = [g(*c, "E_S") / g(*c, "E_A") for c in cells]
p("  (post-hoc, not predicted) E_S/E_A range %.2f-%.2f; within +-15%% in %d of %d" % (min(ra), max(ra), sum(0.85 <= x <= 1.15 for x in ra), len(ra)))

p("P7 bias adversary (N=60)")
for s in (0.05, 0.1):
    for a in ("random", "adaptive"):
        for m in (8, 32):
            t, s_, e2 = g(60, s, a, m, "E_T", B), g(60, s, a, m, "E_S", B), g(60, s, a, m, "E_2", B)
            t0 = g(60, s, a, m, "E_T"); pred = math.sqrt(t0 * t0 + 1e-4)
            p("  s=%g %s m=%d: E_T %.4f (pred %.4f) | E_S %.4f vs E_T0 %.4f: %s | E_2/E_T %.2f: %s | E_2-E_S %.4f" % (
                s, a, m, t, pred, s_, t0, mark(0.85 <= s_ / t0 <= 1.15), e2 / t, mark(0.85 <= e2 / t <= 1.15), e2 - s_))
v = g(60, 0.05, "adaptive", 32, "E_T", B) / g(60, 0.05, "adaptive", 32, "E_S", B)
p("  %s adaptive s=0.05 m=32 E_T/E_S in 1.05-1.25 (%.2f; no-bias main grid gives %.2f)" % (mark(1.05 <= v <= 1.25), v, g(60, 0.05, "adaptive", 32, "E_T") / g(60, 0.05, "adaptive", 32, "E_S")))

p("P7b extension N=200")
P7b = {0.05: [(0.018, 0.03), (0.013, 0.022), (0.009, 0.016), (0.009, 0.016)], 0.1: [(0.025, 0.04), (0.018, 0.03), (0.014, 0.025), (0.013, 0.023)], 0.2: [(0.035, 0.056), (0.025, 0.04), (0.025, 0.043), (0.02, 0.035)]}
held = 0
for s, b in P7b.items():
    vals = [g(200, s, "random", 64, "E_T"), g(200, s, "random", 128, "E_T"), g(200, s, "adaptive", 64, "E_L"), g(200, s, "adaptive", 128, "E_L")]
    for name, v, (lo, hi) in zip(("random E_T 64", "random E_T 128", "adaptive E_L 64", "adaptive E_L 128"), vals, b):
        ok = lo <= v <= hi; held += ok; p("  %s s=%g %s %.4f in %.3f-%.3f" % (mark(ok), s, name, v, lo, hi))
p("  P7b bands held: %d of 12" % held)
p("  %s random misses 0.0111 at m=128 for every s (best %.4f)" % (mark(all(g(200, s, "random", 128, "E_T") > 0.0111 for s in (0.05, 0.1, 0.2))), min(g(200, s, "random", 128, "E_T") for s in (0.05, 0.1, 0.2))))
v = g(200, 0.05, "adaptive", 128, "E_L") / g(200, 0.05, "adaptive", 32, "E_L"); p("  %s adaptive s=0.05 E_L(128)/E_L(32) >= 0.8 (%.2f)" % (mark(v >= 0.8), v))
p("  %s adaptive E_T at m=128 > 0.02 at every s (%s)" % (mark(all(g(200, s, "adaptive", 128, "E_T") > 0.02 for s in (0.05, 0.1, 0.2))), ", ".join("%.4f" % g(200, s, "adaptive", 128, "E_T") for s in (0.05, 0.1, 0.2))))
p("  %s no extension cell reaches 0.0111 in E_T" % mark(all(g(200, s, a, m, "E_T") > 0.0111 for s in (0.05, 0.1, 0.2) for a in ("random", "adaptive") for m in (64, 128))))
p("  %s adaptive E_L at s=0.05 does not reach 0.0111 (predicted miss, odds 1 in 3 for a hit; best %.4f)" % (mark(min(g(200, 0.05, "adaptive", m, "E_L") for m in (64, 128)) > 0.0111), min(g(200, 0.05, "adaptive", m, "E_L") for m in (64, 128))))

p("P9 fit health")
allc = [v for d in (M, B) for v in d.values()]
p("  %s no non-convergence, no CG cap (%d, %d)" % (mark(sum(r["nonconverged"] for r in allc) == 0 and sum(r["cg_capped"] for r in allc) == 0), sum(r["nonconverged"] for r in allc), sum(r["cg_capped"] for r in allc)))
p("  %s adaptive repeat pairs zero at N=200 and a handful at N=60 m=32 (N=200 m=32 mean %.1f; N=60 m=32 mean %.1f)" % (mark(False), g(200, 0.05, "adaptive", 32, "repeat_pairs_mean"), g(60, 0.05, "adaptive", 32, "repeat_pairs_mean")))
