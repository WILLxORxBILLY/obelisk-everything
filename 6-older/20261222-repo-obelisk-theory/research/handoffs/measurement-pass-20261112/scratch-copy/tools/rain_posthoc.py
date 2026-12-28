#!/usr/bin/env python3
"""POST HOC, labelled as such: the rise measured inside the wet run alone. Not part of the plan. Agent-written, 2026-11-12.
Saved after the independent check could not reproduce the first, unsaved version. Reports true medians and two anchors."""
import sys, os, random, statistics
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import rain_test as R, rain_run as RR
exps, _ = RR.read(sys.argv[1])
R.set_rules("adapted")
for name, need_first in (("anchor = first SETTLED step of the wet run (the unsaved first version)", False),
                         ("anchor = the wet run's actual first step, which must itself be settled", True)):
    rows = []
    for e in exps:
        wets = [r for r in e["runs"] if r["kind"] == "wet" and r["mode"] == "rain"]
        if len(wets) != 1:
            continue
        w = R.clean(wets[0]); st = R.steps(w)
        pl = [(s, R.plateau(w, s)) for s in st]
        pl = [(s, p) for s, p in pl if p is not None and R.settled(w, s, strict=False)]
        if len(pl) < 3 or not (50 <= pl[0][0][0] <= 80):
            continue
        if need_first and pl[0][0] != st[0]:
            continue
        (s0, p0), (s1, p1) = pl[0], sorted(pl, key=lambda x: x[0][0])[-1]
        if s1[0] < 140 or not (0.05 <= p0 / s0[0] <= 0.95):
            continue
        k0 = s0[0] - p0; m = s0[0] * k0 / (s0[0] - k0); pred = s1[0] / (1 + s1[0] / m) - k0
        rows.append(dict(site=e["site"], rise=(s1[0] - p1) - k0, pred=pred, idx=((s1[0] - p1) - k0) / pred if pred >= 15 else None))
    idx = [r["idx"] for r in rows if r["idx"] is not None]
    b = R.boot([dict(site=r["site"], v=r["idx"]) for r in rows], "", lambda r: r["v"], random.Random(R.SEED))
    print(f"{name}\n   runs {len(rows)} at {len({r['site'] for r in rows})} sites; rise, true median {statistics.median(r['rise'] for r in rows):.1f} mm/h; "
          f"predicted {statistics.median(r['pred'] for r in rows):.1f}; index true median {statistics.median(idx):.2f} from {len(idx)} runs; "
          f"resampled range of the index [{b['lo']:.2f}, {b['hi']:.2f}]")
