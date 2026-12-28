# SPDX-License-Identifier: MIT
"""Tracker #28: rerun the lone-cell jobs (C2, C5, C6/C7 grid, C8, C9) on the fixed package and compare
with the v3 run's outputs (records/runs/20261024-flow-test/out/). Outcomes of these jobs were already
known from v3; this only measures what the fix moved. Usage: lone_compare.py OUTDIR"""
import json, math, os, sys
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(HERE))
import run_protocol as P   # noqa: E402
out = sys.argv[1]
os.makedirs(out, exist_ok=True)
ids = [j["id"] for j in P.job_table() if j["id"].split("-")[0] in ("C2", "C5", "lone", "C8", "C9")]
V3 = os.path.join(os.path.dirname(HERE), "out")
summary = {}
for jid in ids:
    new = P.run_job(jid, out)
    json.dump(new, open(os.path.join(out, jid + ".json"), "w"))
    old = P.read_json(os.path.join(V3, jid + ".json"))["result"]
    a, b = json.dumps(old, sort_keys=True), json.dumps(json.loads(json.dumps(new)), sort_keys=True)
    rec = {"identical": a == b}
    if not rec["identical"] and "runs" in old:
        dh = [abs(x["land_h"] - y["land_h"]) for x, y in zip(old["runs"], new["runs"])]
        dt = [abs(x["time"] - y["time"]) / x["time"] for x, y in zip(old["runs"], new["runs"])]
        rec.update(max_dland_h=max(dh), max_rel_dtime=max(dt),
                   status_changed=sum(x["status"] != y["status"] for x, y in zip(old["runs"], new["runs"])))
    summary[jid] = rec
    print(jid, rec, flush=True)
json.dump(summary, open(os.path.join(HERE, "lone_compare-output.json"), "w"), indent=1)
