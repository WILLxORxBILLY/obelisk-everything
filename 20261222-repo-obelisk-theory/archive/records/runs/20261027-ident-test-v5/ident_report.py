# SPDX-License-Identifier: MIT
"""Tables of PROTOCOL §6 (records/runs/20261024-ident-protocol/PROTOCOL.md v4) from a run folder's
out/*.json.gz and state.json.gz: written to report.json and report.md. Imported by run_ident.py;
also `run_ident.py report` (module name ident_report: lik.py puts records/runs/20261023-flow-tent-default, which has its own report.py, on sys.path)."""
from __future__ import annotations

import glob
import gzip
import hashlib
import json
import os
import random

import run_ident as RI

DRW, PAIRS = RI.DRW, RI.PAIRS
PAIRNAMES = ["-".join(p) for p in PAIRS]


def _load(rundir):
    state = json.load(gzip.open(os.path.join(rundir, "state.json.gz"), "rt"))
    jobs = {}
    for f in glob.glob(os.path.join(rundir, "out", "*.json.gz")):
        rec = json.load(gzip.open(f, "rt"))
        jobs[rec["job"]] = rec
    return state, jobs


def _pct(k, n):
    return f"{100.0 * k / n:.3f}%" if n else "n/a"


def _ci(k, n):
    lo, hi = RI.clopper_pearson(k, n, 0.95)
    return [lo, hi]


def write(rundir):
    state, jobs = _load(rundir)
    status = state["status"]
    truths = state.get("truths", {})

    def informative(stratum, i, n):
        ws = truths[f"{stratum}-{i}"]["worlds"]
        return not any(ws[d]["window_uninformative"][w] for d in DRW for w in range(n))

    def landed_gen(stratum, i, d):
        return truths[f"{stratum}-{i}"]["worlds"][d]["landed_gen"]

    sigmas_all = (0.0,) + RI.SIGMAS
    # which (stratum, sigma) cells are complete: every expected score job DONE
    expected = {}
    for st, n in (("D", len(RI.D_SEEDS)), ("G", len(RI.G_STARTS))):
        for s in sigmas_all:
            expected[(st, s)] = [f"score-{st}-{i}-{s!r}" for i in range(n)]
    incomplete = {k: [j for j in v if status.get(j, {}).get("status") != "DONE"] for k, v in expected.items()}
    failed = {k: [j for j in v if status.get(j, {}).get("status") == "FAIL"] for k, v in expected.items()}

    def cell_state(st, s):
        """'FAIL (job error)', 'INCOMPLETE' or None (complete) for every cell of (stratum, sigma) (§9.4)."""
        if failed.get((st, s)):
            return "FAIL (job error)"
        if incomplete.get((st, s)):
            return "INCOMPLETE"
        return None

    cells = {}
    per_start = {}
    agree = {}
    dec_not_landed, outside, bexh = 0, 0, 0
    for jid, rec in jobs.items():
        if not jid.startswith("score-"):
            continue
        m, res = rec["map"], rec["result"]
        st, i, s = m["stratum"], m["i"], m["sigma"]
        outside += res.get("outside_cache", 0)
        bexh += res.get("bound_exhausted", 0)
        if cell_state(st, s):
            pass   # partial counts are kept below but never reported as rates (§9.4)
        for t in res["trials"]:
            truth, j = m["trials"][t["trial_id"]]
            dec_not_landed += t["landing_not_landed"]
            for arm, byn in t["dec"].items():
                for n_s, d in byn.items():
                    n = int(n_s)
                    if arm == "landing" and not landed_gen(st, i, truth):
                        continue   # §3.2: excluded from the landing arm (counted per true drawing below)
                    for subset in ("all", "informative"):
                        if subset == "informative" and not informative(st, i, n):
                            continue
                        c = cells.setdefault((st, s, arm, n, subset), {"trials": 0, "errors": 0, "ties": 0,
                                                                         "confusion": {a: {b: 0 for b in DRW} for a in DRW},
                                                                         "pairs": {p: [0, 0, 0] for p in PAIRNAMES}})
                        c["trials"] += 1
                        c["errors"] += d["3"] != truth
                        c["ties"] += bool(d["t3"])
                        c["confusion"][truth][d["3"]] += 1
                        for p, pn in zip(PAIRS, PAIRNAMES):
                            if truth in p:
                                c["pairs"][pn][0] += 1
                                c["pairs"][pn][1] += d[pn] != truth
                                c["pairs"][pn][2] += bool(d["t" + pn])
            if st == "D" and s > 0:
                e = per_start.setdefault((s, i), [0, 0])
                e[0] += 1
                e[1] += t["dec"]["clock"]["1"]["3"] != truth
            if s > 0 and not cell_state(st, s):   # agreement only over complete cells
                for n_s in ("1", "5"):
                    a = agree.setdefault((st, s, n_s), [0, 0])
                    a[0] += 1
                    a[1] += t["dec"]["route"][n_s]["3"] == t["dec"]["route_dep"][n_s]["3"]
    # landing exclusions per true drawing (generating side, counted once per world)
    excl = {d: sum(1 for k, v in truths.items() if not v["worlds"][d]["landed_gen"]) for d in DRW}

    def cell_row(key):
        c = cells.get(key)
        st, s = key[0], key[1]
        inc = incomplete.get((st, s), [])
        cs = cell_state(st, s)
        if c is None:
            return {"verdict": cs or "empty"}
        out = {"trials": c["trials"], "errors": c["errors"], "rate": c["errors"] / c["trials"] if c["trials"] else None,
               "ci95": _ci(c["errors"], c["trials"]), "ties": c["ties"], "confusion": c["confusion"],
               "pairs": {p: {"trials": v[0], "errors": v[1], "rate": v[1] / v[0] if v[0] else None, "ci95": _ci(v[1], v[0]),
                             "ties": v[2]} for p, v in c["pairs"].items()},
               "incomplete_jobs": inc}
        if cs:   # §9.4: partial counts kept, no rate or interval reported
            out = {"verdict": cs, "incomplete_jobs": inc,
                   "partial_counts": {"trials": c["trials"], "errors": c["errors"], "ties": c["ties"]}}
        return out

    table = {}
    for (st, s, arm, n, subset) in sorted(cells, key=lambda k: (k[0], k[1], RI.ARMS.index(k[2]), k[3], k[4])):
        table[f"{st}|{s!r}|{arm}|{n}|{subset}"] = cell_row((st, s, arm, n, subset))
    # E2: n_world
    e2 = {}
    for st in ("D", "G"):
        for s in RI.SIGMAS:
            for arm in RI.WINDOW_ARMS:
                for subset in ("all", "informative"):
                    pt = ub = None
                    if cell_state(st, s):
                        e2[f"{st}|{s!r}|{arm}|{subset}"] = {"point": cell_state(st, s), "upper95": cell_state(st, s)}
                        continue
                    for n in range(1, 6):
                        c = cells.get((st, s, arm, n, subset))
                        if not c or not c["trials"]:
                            continue
                        if pt is None and c["errors"] / c["trials"] <= 0.05:
                            pt = n
                        if ub is None and _ci(c["errors"], c["trials"])[1] <= 0.05:
                            ub = n
                    e2[f"{st}|{s!r}|{arm}|{subset}"] = {"point": pt or "> 5", "upper95": ub or "> 5"}
    # k_look
    klook = {}
    for s in RI.SIGMAS:
        pooled = {k: [0, 0, 0] for k in RI.KS}
        starts = {}
        missing = [f"look-G-{g}-{s!r}" for g in range(len(RI.G_STARTS)) if status.get(f"look-G-{g}-{s!r}", {}).get("status") != "DONE"]
        if missing:
            klook[repr(s)] = {"verdict": "INCOMPLETE", "jobs_not_done": missing}
            continue
        for g in range(len(RI.G_STARTS)):
            jid = f"look-G-{g}-{s!r}"
            outside += jobs[jid]["result"].get("outside_cache", 0)
            bexh += jobs[jid]["result"].get("bound_exhausted", 0)
            m, res = jobs[jid]["map"], jobs[jid]["result"]
            by = {d: {} for d in DRW}
            for t in res["trials"]:
                truth, j = m["trials"][t["trial_id"]]
                by[truth][j] = t["s"]
            inf = informative("G", g, 1)
            st_k = {}
            for k in RI.KS:
                kk = [0, 0, 0]
                for truth in DRW:
                    for grp in range(RI.LOOKS // k):
                        js = range(grp * k, (grp + 1) * k)
                        tot = [sum(by[truth][j][x] for j in js) for x in range(3)]
                        best = min(tot)
                        tied = [x for x in range(3) if tot[x] == best]
                        key = hashlib.sha256(RI.look_key(g, s, grp * k).encode()).hexdigest()
                        dec = DRW[tied[0] if len(tied) == 1 else random.Random(f"{key}|clock|{k}|").choice(tied)]
                        kk[0] += 1
                        kk[1] += dec != truth
                        kk[2] += len(tied) > 1
                st_k[k] = kk
                if inf:
                    for x in range(3):
                        pooled[k][x] += kk[x]
            pt = next((k for k in RI.KS if st_k[k][1] / st_k[k][0] <= 0.05), "> 100")
            ub = next((k for k in RI.KS if _ci(st_k[k][1], st_k[k][0])[1] <= 0.05), "> 100")
            starts[g] = {"informative": inf, "point": pt, "upper95": ub,
                         "rates": {k: st_k[k][1] / st_k[k][0] for k in RI.KS}, "ties": {k: st_k[k][2] for k in RI.KS}}
        klook[repr(s)] = {"pooled_informative": {k: {"decisions": v[0], "errors": v[1], "ties": v[2], "rate": v[1] / v[0] if v[0] else None,
                                                     "ci95": _ci(v[1], v[0])} for k, v in pooled.items()},
                          "per_start": starts}
    # null control
    null = {}
    for s in RI.SIGMAS:
        rec = jobs.get(f"null-{s!r}")
        if not rec or status.get(f"null-{s!r}", {}).get("status") != "DONE":
            null[repr(s)] = {"verdict": "INCOMPLETE"}
            continue
        outside += rec["result"].get("outside_cache", 0)
        bexh += rec["result"].get("bound_exhausted", 0)
        dist = {a: {d: 0 for d in DRW} for a in RI.WINDOW_ARMS}
        ties = {a: 0 for a in RI.WINDOW_ARMS}
        for t in rec["result"]["trials"]:
            for a in RI.WINDOW_ARMS:
                dist[a][t["dec"][a]["3"]] += 1
                ties[a] += bool(t["dec"][a]["t3"])
        null[repr(s)] = {"decisions": dist, "ties": ties}
    # §3.2: both informative counts per stratum and window (the driver's definition, and predict.py's looser one)
    inf_counts = {}
    for st, n in (("D", len(RI.D_SEEDS)), ("G", len(RI.G_STARTS))):
        for w in range(RI.N_REC - 1):
            strict = sum(1 for i in range(n) if f"{st}-{i}" in truths
                         and not any(truths[f"{st}-{i}"]["worlds"][d]["window_uninformative"][w] for d in DRW))
            loose = sum(1 for i in range(n) if f"{st}-{i}" in truths
                        and not any(truths[f"{st}-{i}"]["worlds"][d].get("window_uninformative_loose", [True] * 5)[w] for d in DRW))
            inf_counts[f"{st}|window {w}"] = {"driver": strict, "predict.py (looser)": loose, "of": n}
    # per-start D, n = 1, clock
    ps = {}
    for s in RI.SIGMAS:
        for i in range(len(RI.D_SEEDS)):
            if status.get(f"score-D-{i}-{s!r}", {}).get("status") != "DONE":
                ps.setdefault(repr(s), {})[RI.D_SEEDS[i]] = {"verdict": status.get(f"score-D-{i}-{s!r}", {}).get("status", "INCOMPLETE")}
            elif (s, i) in per_start:
                n, k = per_start[(s, i)]
                ps.setdefault(repr(s), {})[RI.D_SEEDS[i]] = {"trials": n, "errors": k}
    # timings
    walls = {}
    for jid, v in status.items():
        walls.setdefault(jid.split("-")[0], []).append(v.get("wall") or 0.0)
    rep = {"outcome": state["outcome"], "checks": state["checks"], "gate_rows": state.get("gate_rows"),
           "cpu": {"parent": state["cpu_parent"], "children_reaped": state["cpu_children_reaped"],
                   "total_core_hours": (state["cpu_parent"] + state["cpu_children_reaped"]) / 3600.0,
                   "workers": state.get("worker_cpu")},
           "jobs": {"total": len(status), "by_status": {k: sum(1 for v in status.values() if v["status"] == k) for k in ("DONE", "FAIL", "INCOMPLETE")}},
           "job_wall_max": {k: max(v) for k, v in walls.items()},
           "cells": table, "e2_n_world": e2, "k_look": klook, "null_control": null, "per_start_D_clock_n1": ps,
           "informative_counts": inf_counts,
           "landing_exclusions_generating": excl, "decision_side_not_landed": dec_not_landed,
           "outside_cache": outside, "decision_bound_exhausted": bexh,
           "route_route_dep_agreement": {f"{k[0]}|{k[1]!r}|n={k[2]}": v[1] / v[0] for k, v in agree.items()},
           "route_route_dep_agreement_incomplete": sorted(f"{st}|{s!r}" for (st, s) in expected if s > 0 and cell_state(st, s))}
    json.dump(rep, open(os.path.join(rundir, "report.json"), "w"), indent=1)
    _md(rundir, rep, cells)
    return rep


def _md(rundir, rep, cells):
    L = [f"# Report (generated by ident_report.py from out/ and state.json.gz)", "",
         f"Outcome: **{rep['outcome']['outcome']}** {rep['outcome']['reason']}; wall {rep['outcome']['wall']:.0f} s; "
         f"CPU {rep['cpu']['total_core_hours']:.2f} core-h; jobs {rep['jobs']}", ""]
    ch = rep["checks"]
    L += [f"Checks: V1(a) {ch.get('V1a')}; V1 {ch.get('V1')}", f"F1 {json.dumps({k: v for k, v in ch.get('F1', {}).items() if k != 'violations'})}",
          f"S1 {json.dumps(ch.get('S1'))}", f"F2 failures: {ch.get('F2', 'none')}", ""]
    L += ["## Headline (§6): D stratum, three-way error, clock and clock-free (route) arms", "",
          "| blur | clock n=1 | clock n=5 | route n=1 | route n=5 |", "|---:|---:|---:|---:|---:|"]
    for s in RI.SIGMAS:
        row = [repr(s)]
        for arm, n in (("clock", 1), ("clock", 5), ("route", 1), ("route", 5)):
            v = rep["cells"].get(f"D|{s!r}|{arm}|{n}|all", {})
            row.append(v["verdict"] if "verdict" in v else (f"{_pct(v['errors'], v['trials'])} ({v['errors']}/{v['trials']})" if v else "—"))
        L.append("| " + " | ".join(row) + " |")
    for st in ("D", "G"):
        for subset in ("all", "informative"):
            L += ["", f"## Three-way error, stratum {st}, {subset} trials (rate, 95% CI, ties)", "",
                  "| blur | arm | n=1 | n=2 | n=3 | n=4 | n=5 |", "|---:|---|---|---|---|---|---|"]
            for s in (0.0,) + RI.SIGMAS:
                for arm in RI.ARMS:
                    row = [repr(s), arm]
                    for n in range(1, 6):
                        c = cells.get((st, s, arm, n, subset))
                        v = rep["cells"].get(f"{st}|{s!r}|{arm}|{n}|{subset}", {})
                        if not c:
                            row.append("")
                            continue
                        if "verdict" in v:
                            row.append(v["verdict"])
                            continue
                        lo, hi = _ci(c["errors"], c["trials"])
                        row.append(f"{_pct(c['errors'], c['trials'])} [{100 * lo:.2f}, {100 * hi:.2f}] {c['errors']}/{c['trials']}"
                                   + (f" t{c['ties']}" if c["ties"] else ""))
                    L.append("| " + " | ".join(row) + " |")
    L += ["", "## Confusion matrices (true rows × decided columns, tent/sector/sweep) and two-way errors, n = 1, all trials", ""]
    for st in ("D", "G"):
        for s in RI.SIGMAS:
            for arm in RI.WINDOW_ARMS + ("landing",):
                c = cells.get((st, s, arm, 1, "all"))
                v = rep["cells"].get(f"{st}|{s!r}|{arm}|1|all", {})
                if not c or "verdict" in v:
                    if c:
                        L.append(f"- {st} blur {s!r} {arm}: {v['verdict']}")
                    continue
                cm = "; ".join(f"{a}: " + "/".join(str(c["confusion"][a][b]) for b in DRW) for a in DRW)
                tw = "; ".join(f"{p} {_pct(v[1], v[0])}" for p, v in c["pairs"].items())
                L.append(f"- {st} blur {s!r} {arm}: {cm} | two-way {tw}")
    L += ["", "## E2: smallest n (one world) with error ≤ 5% (point; 95% upper bound)", ""]
    for k, v in rep["e2_n_world"].items():
        L.append(f"- {k}: {v['point']}; {v['upper95']}")
    L += ["", "## E2: k_look (G, clock, window 0), pooled over informative starts", ""]
    for s, v in rep["k_look"].items():
        if "verdict" in v:
            L.append(f"- blur {s}: {v['verdict']} (jobs not done: {v['jobs_not_done'][:5]})")
            continue
        L.append(f"- blur {s}: " + "; ".join(f"k={k}: {_pct(x['errors'], x['decisions'])}" + (f" t{x['ties']}" if x["ties"] else "")
                                             for k, x in v["pooled_informative"].items()))
        L.append("    per start (point / upper95): " + ", ".join(f"g{g}{'' if x['informative'] else '*'} {x['point']}/{x['upper95']}"
                                                         for g, x in v["per_start"].items()) + "   (* not informative)")
    L += ["", "## Landed-cell null control (decisions tent/sector/sweep, ties)", ""]
    for s, v in rep["null_control"].items():
        if "verdict" in v:
            L.append(f"- blur {s}: {v['verdict']}")
            continue
        L.append(f"- blur {s}: " + "; ".join(f"{a} {'/'.join(str(v['decisions'][a][d]) for d in DRW)} t{v['ties'][a]}" for a in RI.WINDOW_ARMS))
    L += ["", f"Landing exclusions (generating side, per true drawing): {rep['landing_exclusions_generating']}; "
          f"decision-side not landed by the horizon: {rep['decision_side_not_landed']}; outside the sector cover: {rep['outside_cache']}; "
          f"decision-side bound_exhausted: {rep['decision_bound_exhausted']}", "",
          "Informative windows (§3.2; driver's definition / predict.py's looser one / of): "
          + ", ".join(f"{k} {v['driver']}/{v['predict.py (looser)']}/{v['of']}" for k, v in rep["informative_counts"].items()), "",
          "Route/route_dep agreement: " + ", ".join(f"{k} {100 * v:.2f}%" for k, v in rep["route_route_dep_agreement"].items())
          + (f"; INCOMPLETE: {rep['route_route_dep_agreement_incomplete']}" if rep["route_route_dep_agreement_incomplete"] else ""), "",
          f"Longest job wall per kind (s): {rep['job_wall_max']}"]
    open(os.path.join(rundir, "report.md"), "w").write("\n".join(L) + "\n")
