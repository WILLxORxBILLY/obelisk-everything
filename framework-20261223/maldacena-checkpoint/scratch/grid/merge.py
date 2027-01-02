#!/usr/bin/env python3
"""Merge the half-linear runs into checks/BothPayHalfCircuits.json: one record per comparing step 284 left open, the circuit if any
run found one, else the largest budget tried."""
import glob, json, os
here = os.path.dirname(os.path.abspath(__file__))
old = json.load(open("<repo>/framework-20261223/checks/BothPayCircuits.json"))
openi = [i for i, c in enumerate(old) if c["circuit"] is None]
runs = [("h_1.json", 3000000), ("h_2.json", 3000000), ("h_3.json", 3000000), ("h_big.json", 12000000)] + [(f, 6000000) for f in sorted(glob.glob(os.path.join(here, "h2_*.json")))]
fulls = {}
for f in sorted(glob.glob(os.path.join(here, "u4_*.json"))):
    for r in json.load(open(f)): fulls[r["index"]] = r
cuts = {}
for f in sorted(glob.glob(os.path.join(here, "c3_*.json"))):
    for r in json.load(open(f)): cuts[r["index"]] = r
best = {}
for f, b in runs:
    p = f if os.path.isabs(f) else os.path.join(here, f)
    if not os.path.exists(p): continue
    for r in json.load(open(p)):
        r = dict(r); r["budget"] = b; cur = best.get(r["index"])
        if cur is None or (r["circuit"] and not cur["circuit"]) or (not cur["circuit"] and not r["circuit"] and b > cur["budget"]): best[r["index"]] = r
out = []
for i in openi:
    r = best.get(i) or {"index": i, "seed": old[i]["seed"], "n": old[i]["n"], "result": "not run", "circuit": None, "out": None, "secs": 0, "budget": 0}
    rec = {"index": i, "seed": r["seed"], "n": r["n"], "how": "half-linear" if r["circuit"] else None, "result": r["result"], "conflict_budget": r["budget"],
           "secs": r["secs"], "circuit": r["circuit"], "out": r["out"]}
    c = cuts.get(i)
    if c is not None:
        rec["cut_search"] = {"result": c["result"], "pairs_tried": c["tried"], "conflict_budget_per_pair": 100000, "secs": c["secs"]}
        if not rec["circuit"] and c["circuit"]:
            rec.update({"how": "cut", "circuit": c["circuit"], "out": c["out"], "cut": c["cut"]})
    u = fulls.get(i)
    if u is not None:
        rec["full_search"] = {"result": u["result"], "conflict_budget": 6000000, "secs": u["secs"]}
        if not rec["circuit"] and u["circuit"]:
            rec.update({"how": "full", "circuit": u["circuit"], "out": u["out"]})
    out.append(rec)
json.dump(out, open("<repo>/framework-20261223/checks/BothPayHalfCircuits.json", "w"), indent=0)
print(sum(1 for r in out if r["circuit"]), "found of", len(out), "; half-linear", sum(1 for r in out if r["how"] == "half-linear"), "; cut", sum(1 for r in out if r["how"] == "cut"), "; full", sum(1 for r in out if r["how"] == "full"))
