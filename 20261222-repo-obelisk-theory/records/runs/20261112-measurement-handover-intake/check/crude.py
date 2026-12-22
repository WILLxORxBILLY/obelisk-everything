# Agent-written (session e13cf057), 2026-11-12. A crude reader of my own, sharing no code with the worker session's,
# to see whether the headline number is in the same place without its rules. No settled test, no site resampling.
import csv, io, sys, statistics as st
from collections import defaultdict
raw = open(sys.argv[1], "rb").read().decode("utf-8-sig", errors="replace")
rows = list(csv.reader(io.StringIO(raw)))
def f(x):
    try: return float(x)
    except Exception: return None
ex = defaultdict(lambda: defaultdict(list))
for r in rows[1:]:
    if len(r) < 11 or not any(c.strip() for c in r): continue
    lab = r[6].strip().upper()
    if lab not in ("DRY", "WET"): continue
    key = tuple(c.strip() for c in (r[0], r[2], r[3], r[4], r[5]))
    t, p, q = f(r[7]), f(r[8]), f(r[10])
    runon = (f(r[9]) or 0) > 0 or r[9].strip().lower().startswith("rate")
    ex[key][lab].append((t, p, q, runon))
def tail_mean(pts, minutes):
    pts = [x for x in pts if x[0] is not None and x[2] is not None]
    if not pts: return None
    tend = max(x[0] for x in pts); v = [x[2] for x in pts if x[0] >= tend - minutes]
    return sum(v) / len(v) if len(v) >= 2 else None
idx_dry, idx_wet, rises, pred, gaps = [], [], [], [], []
for key, runs in ex.items():
    if not runs["DRY"] or not runs["WET"]: continue
    if any(x[3] for x in runs["WET"]) or any(x[3] for x in runs["DRY"]): continue
    dry = [x for x in runs["DRY"] if x[1] and 50 <= x[1] <= 80]
    if len(dry) < 4: continue
    I0 = st.mean(x[1] for x in dry); pd = tail_mean(dry, 10)
    if pd is None: continue
    kept0 = I0 - pd
    if not (0.05 <= pd / I0 <= 0.95): continue
    wet = [x for x in runs["WET"] if x[1] and x[1] > 0 and x[0] is not None]
    top_rate = max((x[1] for x in wet), default=0)
    if top_rate < 140: continue
    top = [x for x in wet if abs(x[1] - top_rate) <= 0.10 * top_rate]
    pt = tail_mean(top, 5)
    first = [x for x in wet if abs(x[1] - I0) <= 0.10 * I0]
    pf = tail_mean(first, 5)
    if pt is None: continue
    It = st.mean(x[1] for x in top); m = I0 * kept0 / (I0 - kept0)
    predicted = It / (1 + It / m) - kept0
    rise = (It - pt) - kept0
    rises.append(rise); pred.append(predicted)
    if predicted >= 15:
        idx_dry.append(rise / predicted)
        if pf is not None:
            keptw = I0 - pf
            if 0 < keptw < I0:
                mw = I0 * keptw / (I0 - keptw); pw = It / (1 + It / mw) - keptw
                gaps.append(pf / I0 - pd / I0)
                if pw >= 15: idx_wet.append(((It - pt) - keptw) / pw)
print("experiments with a rained-on dry and wet run reaching 140 mm/h:", len(rises))
print("median predicted rise, mm/h: %.1f | median observed rise: %.1f" % (st.median(pred), st.median(rises)))
print("index, anchored on the dry run's plateau: median %.2f, quartiles %.2f to %.2f, n=%d" % (st.median(idx_dry), st.quantiles(idx_dry, n=4)[0], st.quantiles(idx_dry, n=4)[2], len(idx_dry)))
print("share of those with index below 0.35: %.2f" % (sum(x < 0.35 for x in idx_dry) / len(idx_dry)))
print("wet first step's share sent back minus the dry plateau's: median %.2f, n=%d" % (st.median(gaps), len(gaps)))
print("index, anchored on the wet run's own first step: median %.2f, quartiles %.2f to %.2f, n=%d" % (st.median(idx_wet), st.quantiles(idx_wet, n=4)[0], st.quantiles(idx_wet, n=4)[2], len(idx_wet)))
print("share of those with index below 0.35: %.2f" % (sum(x < 0.35 for x in idx_wet) / len(idx_wet)))
