"""Tabulate sweep-1: which signatures hold across the whole constant space, and where each fails."""
import json, sys
from collections import defaultdict
R = [json.loads(l) for l in open(sys.argv[1] if len(sys.argv) > 1 else "../runs/sweep-1.jsonl")]
def grp(r):
    c = r["const"]
    return ("det" if c["beta"] is None else "noisy"), ("Smax<=6" if c["S_max"] <= 6 else "Smax>6")
def frac(xs):
    xs = [x for x in xs if x is not None]
    return f"{sum(xs)}/{len(xs)}" if xs else "-"
print("runs", len(R))
wave = [r for r in R if r["ep1"]["reach"] == 4]
print("ignition (movement reached all 4 quadrants):", len(wave), "of", len(R))
print("no movement beyond the trigger window:", sum(r["ep1"]["firings_M"] <= 1 for r in R))
print("episode 1 ended (ring dark):", sum(r["ended1"] for r in R), " of waves:", sum(r["ended1"] for r in wave))
G = defaultdict(list)
for r in wave: G[grp(r)].append(r)
keys = ["onset_loop_weak", "onset_loop_strict", "onset_reverse_strict", "counter_global_lag", "counter_never_leads",
        "speed_viol"]
for g in sorted(G):
    rs = G[g]
    print("\n==", g, len(rs))
    for k in keys:
        print(f"  {k:22s}", frac([r["ep1"][k] for r in rs]))
    print("  phase adv < 0 (loop order)", frac([r["ep1"]["phase_adv_deg"] < 0 for r in rs]))
    print("  forbidden>0", sum(r["ep1"]["forbidden"] > 0 for r in rs), " quad_cap_viol>0", sum(r["ep1"]["quad_cap_viol"] > 0 for r in rs))
fz = [r["frozen_over_gap"] for r in R if "frozen_over_gap" in r]
print("\nfrozen over quiet gap:", frac(fz))
two = [r for r in wave if "ep2" in r and r["ep1"]["firings_M"] > 0]
lt = [r["ep2"]["firings_M"] < r["ep1"]["firings_M"] for r in two]
print("second episode smaller than first (same trigger, any gap):", frac(lt))
by = defaultdict(list)
for r in two: by[r["gap"]].append(r["ep2"]["firings_M"] / r["ep1"]["firings_M"])
for g in sorted(by):
    v = sorted(by[g]); print("  gap", g, "n", len(v), "median ratio", round(v[len(v)//2], 3))
# where direction fails among det, Smax<=6
bad = [r for r in G[("det", "Smax<=6")] if r["ep1"]["phase_adv_deg"] >= 0]
print("\ndet Smax<=6 with phase >= 0:", len(bad))
for r in bad[:12]:
    c = r["const"]; print("  ", r["idx"], {k: round(c[k], 3) for k in ("chi","G","theta","pi0","S_max","kappa","R","amp")}, round(r["ep1"]["phase_adv_deg"]), r["ep1"]["firings_M"], r["ep1"]["windows"], r["ep1"]["first_M"])
