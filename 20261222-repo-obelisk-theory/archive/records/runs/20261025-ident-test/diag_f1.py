# SPDX-License-Identifier: MIT
"""Tracker #29: diagnosis of the F1 stop. For every F1 violation (all route / route_dep, sigma = 0) the
window where the true path turns sharply near the floor: arc length minus chord against the route arm's frozen
margin (|R1 - R0| + 3 sigma + 0.01, PROTOCOL §5.3), and lik.route_distance under the true drawing.
Noise-free records only (state.json.gz); no noisy record, no key, no decision.
Usage: /usr/bin/python3 diag_f1.py"""
import gzip, json, math, os, sys
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import run_ident as RI  # noqa: E402
import lik  # noqa: E402
from obelisk.flow import FlowCell, FlowSetting, run  # noqa: E402
st = json.load(gzip.open(os.path.join(HERE, "state.json.gz"), "rt"))
model = lik.Model(lik.SectorCache.load(os.path.join(HERE, "work", "sector_cache.json")))
cases = sorted({(v["job"], v["truth"]) for v in st["checks"]["F1"]["violations"]})
print("violating (job, truth):", cases)
for job, d in cases:
    g = int(job.split("-")[2])
    recs = st["truths"][f"G-{g}"]["worlds"][d]["records"]
    for w in range(5):
        # the records come from a run restarted at every record (generate_flow_world), so each window's
        # path is its own run from record w for one interval (review F2)
        out = run([FlowCell("x", *recs[w])], FlowSetting(drawing=d), max_time=0.25)
        seg = [tuple(p[1:4]) for p in out.trajectory["x"]]
        arc = sum(math.dist(a, b) for a, b in zip(seg, seg[1:]))
        chord = math.dist(recs[w], recs[w + 1])
        rd = lik.route_distance(model, tuple(recs[w]), tuple(recs[w + 1]), d, 0.0)
        flag = "  <- route stops short" if rd > 2e-3 else ""
        print(f"G start {g} (h {RI.G_STARTS[g][1]}, departure {RI.G_STARTS[g][0] - 1 + RI.G_STARTS[g][1]:.2f}) {d:6s} window {w}: "
              f"arc - chord {arc - chord:.4f} (margin 0.01), route distance {rd:.2e} (F1 bound 2e-3), "
              f"min height {min(p[2] for p in seg):.3f}{flag}")
