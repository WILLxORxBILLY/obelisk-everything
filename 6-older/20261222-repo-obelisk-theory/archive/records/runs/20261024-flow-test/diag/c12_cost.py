# SPDX-License-Identifier: MIT
"""Cost of the tent volume along the recorded path of C12 start 1 under the SWEEP (out/C12-1-sweep.json).

Geometry only: no motion is computed. The tent job of the same start timed out; its own path was
never recorded, so this path is a proxy (RESULTS.md, C12 INCOMPLETE). Usage (from the repo root):

    /usr/bin/python3 records/runs/20261024-flow-test/diag/c12_cost.py [step ...] [--gradient] [--pieces]

Default steps: 0 18 27 36 40 45 57. --gradient also times one tent flow.gradient (two cells, 6 volumes
each); --pieces counts regions._piece calls in one all-cells tent volume. Results in RESULTS.md.
"""
import collections, json, os, sys, time
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(HERE))
import run_protocol as P   # noqa: E402  (loads the package without its __init__, checks nothing)

m = P.load_package()
F, R = m.F, m.R
args = [a for a in sys.argv[1:] if not a.startswith("--")]
steps = [int(a) for a in args] or [0, 18, 27, 36, 40, 45, 57]
r = P.read_json(os.path.join(os.path.dirname(HERE), "out", "C12-1-sweep.json"))["result"]
tr = {k: [tuple(x) for x in v] for k, v in r["trajectory"].items()}
confs = P.configs_at_times(tr, r["landed"])
s = F.FlowSetting(drawing="tent", max_step=0.01)
for k in steps:
    t, conf = confs[k]
    pl = [m.Place(row[1], row[2], row[3]) for _, row, _ in conf]
    c0 = time.process_time(); F.drawn_gap(pl, s); vol = time.process_time() - c0
    line = f"step {k} t {t:.3f} heights {[round(p.height, 5) for p in pl]} one tent volume {vol:.2f} s cpu"
    if "--gradient" in sys.argv:
        cells = [F.FlowCell(lab, row[1], row[2], row[3], 1.0, lnd) for lab, row, lnd in conf]
        c0 = time.process_time(); F.gradient(cells, s); line += f"; gradient {time.process_time() - c0:.1f} s"
    if "--pieces" in sys.argv:
        n = [0]; orig = R._piece
        def count(*a):
            n[0] += 1
            return orig(*a)
        R._piece = count
        try:
            R.section_gap_estimate(pl, "tent", with_error=False)
        finally:
            R._piece = orig
        line += f"; pieces {n[0]}"
    print(line, flush=True)
