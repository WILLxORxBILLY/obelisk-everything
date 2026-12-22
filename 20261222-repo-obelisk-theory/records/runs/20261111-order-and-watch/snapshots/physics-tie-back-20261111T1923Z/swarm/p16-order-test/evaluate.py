"""Freeze bands from calibration worlds and apply the decision rule to validation worlds.
Usage: python evaluate.py   (reads out/calib_C3.jsonl and out/val_*.jsonl)"""
import json, glob, numpy as np
STATS = ["T1_mm", "T2_mid", "T3_gap", "T4_time"]
def load(p): return [json.loads(l) for l in open(p)]
cal = [r for r in load("out/calib_C3.jsonl") if r["status"] == "OK"]
bands = {}
for s in STATS + ["T5_lift", "T6_round"]:
    v = np.array([r[s] for r in cal]); bands[s] = (v.mean(), v.std(ddof=1))
lo5 = max(bands["T5_lift"][0] - 3 * bands["T5_lift"][1], 0.0)
lo6 = max(bands["T6_round"][0] - 3 * bands["T6_round"][1], 0.0)
print(f"calibration worlds used: {len(cal)}")
for s in STATS: m, sd = bands[s]; print(f"  band {s}: {m:.4f} +- 3*{sd:.4f} = [{m-3*sd:.4f}, {m+3*sd:.4f}]")
print(f"  band T5_lift: >= {lo5:.4f}  (calib mean {bands['T5_lift'][0]:.4f}, sd {bands['T5_lift'][1]:.4f})")
print(f"  band T6_round: >= {lo6:.4f}  (calib mean {bands['T6_round'][0]:.4f}, sd {bands['T6_round'][1]:.4f})")
def decide(r):
    if r["status"] != "OK": return "NO_RESULT", []
    fails = [s for s in STATS if abs(r[s] - bands[s][0]) > 3 * bands[s][1]]
    if not (r["T5_lift"] >= lo5): fails.append("T5_lift")
    if not (r["T6_round"] >= lo6): fails.append("T6_round")
    return ("SUPPORT" if not fails else "REFUTATION"), fails
def without_t6(r):
    d, f = decide(r)
    f = [x for x in f if x != 'T6_round']
    return 'NO_RESULT' if d == 'NO_RESULT' else ('SUPPORT' if not f else 'REFUTATION')
def mm_only(r):   # R12 as literally stated: 'dimension near 3' and a (1,2) signature
    if r["status"] != "OK" and "T1_mm" not in r: return "NO_RESULT"
    ok = abs(r["T1_mm"] - 3) < 0.3 and r.get("kstar_frac2", 0) >= 0.5
    return "SUPPORT" if ok else "REFUTATION"
print()
print(f"{'family':7s} {'n':>3s} {'SUPPORT':>8s} {'REFUTE':>7s} {'NORES':>6s} | rejections per statistic (T1 T2 T3 T4 T5 T6) | naive rule support | medians T1..T6")
for p in sorted(glob.glob("out/val_*.jsonl")):
    rs = load(p); fam = rs[0]["family"]
    dec = [decide(r) for r in rs]
    c = {k: sum(d[0] == k for d in dec) for k in ("SUPPORT", "REFUTATION", "NO_RESULT")}
    rej = {s: sum(s in d[1] for d in dec) for s in STATS + ["T5_lift", "T6_round"]}
    naive = sum(mm_only(r) == "SUPPORT" for r in rs)
    no6 = sum(without_t6(r) == 'SUPPORT' for r in rs)
    ok = [r for r in rs if r["status"] == "OK"]
    med = [np.median([r[s] for r in ok]) if ok else float('nan') for s in STATS + ["T5_lift", "T6_round"]]
    print(f"{fam:7s} {len(rs):3d} {c['SUPPORT']:8d} {c['REFUTATION']:7d} {c['NO_RESULT']:6d} | "
          + " ".join(f"{rej[s]:2d}" for s in STATS + ['T5_lift', 'T6_round'])
          + f" | naive {naive:2d} noT6 {no6:2d} | " + " ".join(f"{m:.3f}" for m in med))
