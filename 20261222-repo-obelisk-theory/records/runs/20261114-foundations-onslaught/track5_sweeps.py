"""
track5_sweeps.py -- the heavier P3 sweeps for T5: the disagreement D(t) against the variance and
lag-one autocorrelation of Y, across sweep rates and noise levels spanning two decades, n = 24 and
48, two Shadow profiles, and two points for contrast.  Printed output is pasted into
05_PREDICTIVE_SUFFICIENCY_DT.md.

Checked numbers show the arithmetic is right; they do not show that any model here is Will's
theory.  Everything here is candidate mathematics; nothing is adopted.
Picture: amounts sent by places; sharp landing (two points, or a Shadow profile: the agents'
reading of a what-if of Will's, not a ruling); each place relaxes toward its answer; the cone
lands and replies.  Every result is about ONE forecaster family (Tikhonov least squares on
[x, x^2], penalty chosen on the last 20% of training rows), these three descriptions, leads 2
and 5, one window rule and one start state per setting.

Final copy of OUT/work/t5/t5_sweeps.py, revised after independent review:
  * imports from its own folder;
  * an optional seed (argv[1], default 11 = the original run) and an optional "subset" (argv[2]
    = "subset": sections A-C at n = 24 only, as the reviewer's new-seed run);
  * per-kind-of-transition statistics with their own denominators (review F2, F4), the number of
    settings whose largest D sits on the end of the search window (censoring, F2), and pooled
    statistics with and without the lead-5 repeats;
  * section F: does D's largest value at the fast sweep track the fold or the start of the sweep
    (the reviewer's start-up-transient question)?
  * a JSON of every setting's summary is written to the folder given as argv[3] (optional).
"""
import json, os, sys, time
import numpy as np
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import track5_lib as L      # noqa: E402
import track5_exp as X      # noqa: E402

T0 = time.time()
SEED = int(sys.argv[1]) if len(sys.argv) > 1 else 11
SUBSET = (len(sys.argv) > 2 and sys.argv[2] == "subset")
OUTDIR = sys.argv[3] if len(sys.argv) > 3 else None
RATES = (5e-4, 5e-3, 5e-2)
NOISES = (0.003, 0.03, 0.3)
OFFS = (-8, -4, -2, -1, 0, 1, 3)
rows_all = []


def run(kind, n, tr, d, rate, noise, Lead=2.0, tau_spread=0.0, tag="", section="", margin=0.25):
    S = SETUPS[(kind, n)]
    fl = FOLDS[(kind, n, d)]
    spec = X.make_spec(S, tr, fl, d, rate=rate, margin=margin)
    tau = None
    if tau_spread > 0:
        tau = np.exp(tau_spread * np.random.default_rng(5).standard_normal(S.P))
    t0 = time.time()
    res = X.p3_setting(S, spec, rate, noise, 16, 8, SEED, Lead=Lead, tau=tau)
    sm = X.summarize_rows(res["rows"], Lead)
    el = time.time() - t0
    line = "%-12s n=%2d %-4s drv=%.2f rate=%.0e noise=%.0e L=%g%s | fold %.4f" % (
        kind, n, tr, d, rate, noise, Lead, tag, spec["g_fold"])
    if sm["n_ok"] == 0:
        print(line + " | no jump inside the sweep (%.1fs)" % el, flush=True)
        return None
    line += " jump@%.4f (+%.1f t) ok %d/%d" % (sm["gc"], sm["delay_tb_tc"], sm["n_ok"], sm["n"])
    print(line, flush=True)
    for nm in ("D", "var", "ac1"):
        z = sm[nm]
        prof = " ".join("%s" % ("%.2g" % z["profile"].get(o, np.nan)) for o in OFFS)
        print("      %-3s argmax %+7.2f t [%+.2f,%+.2f] (gain %+.3f from fold)  before/at/after %.2f/%.2f/%.2f  Kendall %+.2f  profile(-8,-4,-2,-1,0,+1,+3 leads) %s" % (
            nm, z["lag_med"], z["lag_q1"], z["lag_q3"], z["dgain_med"], z["frac_before"], z["frac_at"], z["frac_after"],
            z["kendall_med"], prof), flush=True)
    print("      hidden part near the jump: fitted Z+hidden / Z squared error %.3f (log %.3f +- %.3f); near-jump skill Z %.4f, hidden alone %.4f   (%.1fs)" % (
        sm["near_ratio_ZB_Z"], sm["near_logratio_mean"], sm["near_logratio_se"], sm["near_skill_Z"], sm["near_skill_B"], el), flush=True)
    row = {"kind": kind, "n": n, "tr": tr, "d": d, "rate": rate, "noise": noise, "Lead": Lead,
           "spread": tau_spread, "sm": sm, "fold": spec["g_fold"], "section": section, "margin": margin,
           "g_start": spec["g_start"]}
    rows_all.append(row)
    return row


NS = (24,) if SUBSET else (24, 48)
SETUPS = {}; FOLDS = {}
for kind in ("shadow_len", "shadow_angle", "two"):
    for n in NS:
        S = L.Setup(n, kind); SETUPS[(kind, n)] = S
        for d in (0.0, 0.01):
            br, segs = X.branch_map(S, d, max_steps=40000)
            FOLDS[(kind, n, d)] = X.fold_list(S, d, br, segs)
print("seed %d%s; fold maps ready (%.1fs)" % (SEED, " (subset: sections A-C, n=24)" if SUBSET else "", time.time() - T0), flush=True)

print("=== A. lit to dark, no drive (Shadow) ===", flush=True)
for kind in ("shadow_len", "shadow_angle"):
    for rate in RATES:
        for noise in NOISES:
            run(kind, 24, "down", 0.0, rate, noise, section="A")
    if not SUBSET:
        for rate, noise in ((5e-4, 0.03), (5e-3, 0.03), (5e-2, 0.03), (5e-3, 0.003), (5e-3, 0.3)):
            run(kind, 48, "down", 0.0, rate, noise, section="A")
print("=== B. low to lit, drive 0.01 (Shadow) ===", flush=True)
for kind in ("shadow_len", "shadow_angle"):
    for rate in RATES:
        for noise in NOISES:
            run(kind, 24, "up", 0.01, rate, noise, section="B")
    if not SUBSET:
        for rate, noise in ((5e-4, 0.03), (5e-3, 0.03), (5e-2, 0.03), (5e-3, 0.003), (5e-3, 0.3)):
            run(kind, 48, "up", 0.01, rate, noise, section="B")
print("=== C. two points, no drive: the spread lit state ends (first fold) ===", flush=True)
for rate in RATES:
    for noise in NOISES:
        run("two", 24, "down", 0.0, rate, noise, section="C")
if not SUBSET:
    for rate, noise in ((5e-4, 0.03), (5e-3, 0.03), (5e-2, 0.03), (5e-3, 0.003), (5e-3, 0.3)):
        run("two", 48, "down", 0.0, rate, noise, section="C")
if not SUBSET:
    print("=== D. lead 5 instead of 2 (length-even, n=24, noise 0.03) ===", flush=True)
    for tr, d in (("down", 0.0), ("up", 0.01)):
        for rate in RATES:
            run("shadow_len", 24, tr, d, rate, 0.03, Lead=5.0, section="D")
    print("=== E. unequal place rates (log-normal spread 0.7; length-even, n=24, noise 0.03) ===", flush=True)
    for tr, d in (("down", 0.0), ("up", 0.01)):
        for rate in (5e-3,):
            run("shadow_len", 24, tr, d, rate, 0.03, tau_spread=0.7, tag=" unequal", section="E")
    print("=== F. fast lit-to-dark sweep (rate 5e-2, length-even, n=24, noise 0.03) started further above the fold ===", flush=True)
    for mg in (0.25, 0.75, 1.5):
        r = run("shadow_len", 24, "down", 0.0, 5e-2, 0.03, section="F", margin=mg, tag=" margin %.2f" % mg)
        if r is not None:
            z = r["sm"]["D"]
            print("      start %.2f above the fold: D's largest value %+.3f in gain from the fold, %.1f time units after the start" % (
                mg, z["dgain_med"], (r["g_start"] - (r["fold"] + z["dgain_med"])) / 5e-2), flush=True)

# ------------------------------------------------------------- per-transition and pooled
print("=== statistics per kind of transition (each count with its own denominator) ===", flush=True)
GROUPS = [("A: Shadow lit to dark, no drive", lambda r: r["section"] == "A"),
          ("B: Shadow low to lit, drive 0.01", lambda r: r["section"] == "B"),
          ("C: two points, spread lit state ends", lambda r: r["section"] == "C")]
if not SUBSET:
    GROUPS += [("D: lead 5 (length-even, n=24)", lambda r: r["section"] == "D"),
               ("E: unequal place rates", lambda r: r["section"] == "E")]
for lab, f in GROUPS:
    R = [r for r in rows_all if f(r)]
    X.print_group_stats(lab, X.group_stats(R))
print("=== pooled ===", flush=True)
Rall = [r for r in rows_all if r["spread"] == 0 and r["section"] in ("A", "B", "C", "D")]
X.print_group_stats("pooled, equal rates, sections A-D (the original run's pool)", X.group_stats(Rall))
R2 = [r for r in rows_all if r["spread"] == 0 and r["section"] in ("A", "B", "C")]
X.print_group_stats("pooled, equal rates, lead 2 only (sections A-C, no repeats)", X.group_stats(R2))
lr = np.array([r["sm"]["near_logratio_mean"] for r in Rall])
lr = lr[np.isfinite(lr)]
print("fitted Z+hidden vs Z near the jump (equal rates, sections A-D): log error ratio median %.3f, range [%.3f, %.3f], below zero in %d of %d settings" % (
    np.median(lr), lr.min(), lr.max(), int(np.sum(lr < 0)), len(lr)), flush=True)
sb = np.array([r["sm"]["near_skill_B"] for r in Rall])
sb = sb[np.isfinite(sb)]
print("hidden-loop description alone, near-jump skill: median %.4f, range [%.4f, %.4f]" % (np.median(sb), sb.min(), sb.max()), flush=True)
if OUTDIR:
    def clean(o):
        if isinstance(o, dict):
            return {str(k): clean(v) for k, v in o.items()}
        if isinstance(o, (list, tuple)):
            return [clean(v) for v in o]
        if isinstance(o, (np.floating, float)):
            return None if not np.isfinite(o) else float(o)
        if isinstance(o, np.bool_):
            return bool(o)
        if isinstance(o, (np.integer,)):
            return int(o)
        return o
    fn = os.path.join(OUTDIR, "sweeps_seed%d%s.json" % (SEED, "_subset" if SUBSET else ""))
    with open(fn, "w") as fh:
        json.dump(clean(rows_all), fh)
    print("wrote %s" % fn)
print("runtime %.1f s" % (time.time() - T0))
