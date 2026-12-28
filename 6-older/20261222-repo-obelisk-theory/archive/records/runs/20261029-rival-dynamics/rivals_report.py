# SPDX-License-Identifier: MIT
"""J7 of PROTOCOL v3.2 (tracker #99; protocol tracker #98): score the stored outputs, deterministically.

Reads DIR/state.json.gz and DIR/out/<job>.json.gz only (no simulation) and writes DIR/report.json and
DIR/report.md: every cell (observable, stratum, pair, sigma) with B, F, E, sqrt E, interval, verdict,
N_guide and, for M3-M5, mu, its interval, the many-look verdict, N_looks and the per-look power; the
four headlines (§8.2); S1-S9; the scorer nulls N1, N2; every check; the V1 table; coverage and
imputation; the ladder; times. Every dynamic is made up, ours (obelisk.worlds.rivals.STATUS); nothing
here selects a drawing or adopts a claim. Section marks (§) are PROTOCOL v3.2's.

    /usr/bin/python3 rivals_report.py [DIR]
"""
from __future__ import annotations

import gzip
import json
import math
import multiprocessing as mp
import os
import random
import sys
import time

sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
sys.path.insert(0, os.path.join(ROOT, "records", "runs", "20261023-flow-tent-default"))
import _load  # noqa: E402,F401

from obelisk.normalize import signed_unit_fraction  # noqa: E402
from obelisk.worlds import rival_scoring as SC  # noqa: E402
from obelisk.worlds import rivals as RV  # noqa: E402

TRACKER = "tracker #99"
R_DYNAMICS = ("hk0.3", "hk0.7", "null")
NULL_LABELS = ("X", "Y", "Z")
LABEL_PAIRS = (("X", "Y"), ("X", "Z"), ("Y", "Z"))
DROPPED_UNITS = {"R1": 5, "R2": 10, "R4": 4, "R3a": 1, "R3b": 1}
PLAIN = {"M1": "which cell moves first", "M2": "which cell moves farthest", "M3": "how high a pair of cells settles",
         "M4": "how close to the surface a pair of cells settles", "M5": "where a pair of cells settles around the axis",
         "M7": "when cells reach the ceiling", "R1": "whether the region shrank in a stretch",
         "R2": "which of two stretches shrank more", "R3a": "which of two separate worlds shrank more in the first stretch",
         "R3b": "which of two separate worlds shrank more over the whole run",
         "R4": "whether the reading of one stretch differs from the next"}
DRAWING_PLAIN = {"tent": "the tent", "sector": "the own-distance drawing (sector)", "sweep": "the slid cone (sweep)"}

DATA: dict = {}


# ---- loading ---------------------------------------------------------------------------------------

def load_state(rundir: str) -> dict:
    with gzip.open(os.path.join(rundir, "state.json.gz"), "rt") as fh:
        return json.load(fh)


def out(jid: str) -> dict:
    cache = DATA.setdefault("cache", {})
    if jid not in cache:
        with gzip.open(os.path.join(DATA["rundir"], "out", f"{jid}.json.gz"), "rt") as fh:
            cache[jid] = json.load(fh)
    return cache[jid]


def done(state: dict, jid: str) -> bool:
    return state["jobs"].get(jid, {}).get("status") == "DONE"


def m_jid(dyn: str, k: int, X: str) -> str:
    return f"{'J1' if dyn == 'ours' else 'J3'}-{dyn}-F1-n2-k{k:03d}-{X}"


def r_jid(dyn: str, fam: str, n: int, k: int) -> str:
    block = "J2" if n in (2, 3) else ("J4" if n == 5 else "J5")
    return f"{block}-{dyn}-{fam}-n{n}-k{k:03d}"


def m_starts(state: dict, dyn: str) -> tuple[list[int], list[int]]:
    """Complete and dropped M starts: a start is dropped when any of its three drawing jobs is not DONE
    or hit the step limit (F9); it then leaves every sigma, observable and both families (§10.3)."""
    ok, dropped = [], []
    for k in state["plan"]["M"][dyn]:
        good = all(done(state, m_jid(dyn, k, X)) for X in RV.DRAWINGS)
        if good:
            good = not any(out(m_jid(dyn, k, X))["checks"]["F9"]["incomplete"] for X in RV.DRAWINGS)
        (ok if good else dropped).append(k)
    return ok, dropped


def r_worlds(state: dict, dyn: str, n: int) -> list[tuple[str, str | None]]:
    """(world id, job id or None if dropped) in stratum order: F1 keys, then F2 keys (BUILD READING)."""
    rows = []
    for fam, ks in state["plan"]["R"][dyn].get(str(n), {}).items():
        for k in ks:
            jid = r_jid(dyn, fam, n, k)
            rows.append((f"{fam}-k{k}", jid if done(state, jid) else None))
    return rows


# ---- world views for the reading family --------------------------------------------------------------

def view_r(jid: str, shuffled: bool = False) -> dict:
    o = out(jid)
    return _view(o["records"], o["gaps0"], o["looks"], o["still"], o["unresolved"], o["shuffle"] if shuffled else None)


def view_m(dyn: str, k: int, X: str, shuffled: bool = False) -> dict:
    o = out(m_jid(dyn, k, X))
    return _view(o["records"], o["gaps0"], o["looks"], o["still"], o["unresolved"], o["shuffle"] if shuffled else None)


def _view(records, gaps0, looks, still, unresolved, perm) -> dict:
    if perm is None:
        return {"gaps0": gaps0, "looks": looks, "still": still, "unresolved": unresolved, "records": records}
    rec = [records[i] for i in perm]
    g0 = {d: [g[i] for i in perm] for d, g in gaps0.items()}
    lk = {sg: [{d: [g[i] for i in perm] for d, g in look.items()} for look in ls] for sg, ls in looks.items()}
    st = SC.still_windows(rec)
    return {"gaps0": g0, "looks": lk, "still": st, "unresolved": SC.unresolved_windows(g0, st), "records": rec}


def looks_at(view: dict, sg: float) -> list:
    return [view["gaps0"]] if sg == 0.0 else view["looks"][repr(sg)]


# ---- reading cells ----------------------------------------------------------------------------------

def reading_cells_for(stratum: str, worlds: list[tuple[str, dict | None]], obs_list=SC.READING_OBS, primary=True,
                      prefix: str = RV.PREFIX, all_windows: bool = False, labels=RV.DRAWINGS, pairs=SC.PAIRS,
                      label_looks=None) -> list[dict]:
    """Cells of the reading observables for one stratum. ``worlds``: (world id, view or None if
    dropped) in stratum order. ``all_windows``: S9's R1, R2, R4 on every window (no exclusion)."""
    cells = []
    n_total = len(worlds)
    n_ok = sum(1 for _w, v in worlds if v is not None)
    coverage_ok = n_total == 0 or n_ok / n_total >= SC.COVERAGE
    dropped_ids = [w for w, v in worlds if v is None]
    moving = sum(sum(1 for s in v["still"] if not s) for _w, v in worlds if v is not None)
    unres = sum(sum(1 for u in v["unresolved"] if u) for _w, v in worlds if v is not None)
    unres_incomplete = (moving > 0 and unres / moving > SC.UNRESOLVED_SHARE) and not all_windows
    for sg in RV.SIGMAS:
        def lk(wid, v):
            if label_looks is not None:
                return label_looks(wid, v, sg)
            return looks_at(v, sg)
        for obs in obs_list:
            if obs in ("R3a", "R3b"):
                rows = [(w, lk(w, v) if v is not None else None) for w, v in worlds]
                units = SC.r3_units(rows, obs, labels)
                dropped = [f"pair{j}:{rows[2 * j][0]}+{rows[2 * j + 1][0]}" for j in range(len(rows) // 2)
                           if rows[2 * j][1] is None or rows[2 * j + 1][1] is None]
            else:
                units = []
                for w, v in worlds:
                    if v is None:
                        continue
                    still = [False] * len(v["still"]) if all_windows else v["still"]
                    unr = None if (all_windows or sg > 0.0) else v["unresolved"]
                    units += SC.reading_units(lk(w, v), still, unr, obs, w, labels)
                dropped = dropped_ids
            for pair in pairs:
                cell = SC.score_cell(obs, stratum, pair, sg, units, chance=SC.CHANCE[obs], dropped=dropped,
                                     dropped_units=DROPPED_UNITS[obs], coverage_ok=coverage_ok,
                                     unresolved_incomplete=unres_incomplete and sg == 0.0, prefix=prefix,
                                     planned_clusters=n_total // 2 if obs in ("R3a", "R3b") else n_total)
                cell.update(family="reading", primary=primary)
                if sg > 0.0 and obs in ("R1", "R2", "R4"):
                    cell["B_same"] = SC.same_draw(units, pair)
                cells.append(cell)
    return cells


def reading_strata(state: dict) -> list[tuple[str, list]]:
    """The reading strata of §4.2, §6.2: D3a, D3b, D4 at each n; ours-records/X, reversed-records/X."""
    out_ = []
    for dyn in R_DYNAMICS:
        for n in sorted(int(x) for x in state["plan"]["R"][dyn]):
            out_.append((f"{dyn}/n{n}", ("R", dyn, n)))
    for dyn in ("ours", "reversed"):
        if state["plan"]["M"][dyn]:
            for X in RV.DRAWINGS:
                out_.append((f"{dyn}-records/{X}/n2", ("M", dyn, X)))
    return out_


def stratum_worlds(state: dict, spec, shuffled=False) -> list:
    if spec[0] == "R":
        return [(w, view_r(j, shuffled) if j else None) for w, j in r_worlds(state, spec[1], spec[2])]
    ok, _dropped = m_starts(state, spec[1])
    return [(f"k{k}", view_m(spec[1], k, spec[2], shuffled) if k in ok else None) for k in state["plan"]["M"][spec[1]]]


def task_reading(args) -> list[dict]:
    stratum, spec, kind = args
    state, prefix = DATA["state"], DATA["prefix"]
    if kind == "primary":
        return reading_cells_for(stratum, stratum_worlds(state, spec), prefix=prefix)
    if kind == "shuffled":
        return reading_cells_for(f"shuffled/{stratum}", stratum_worlds(state, spec, True), ("R1", "R2", "R4"),
                                 primary=False, prefix=prefix)
    if kind == "all_windows":
        return reading_cells_for(f"all-windows/{stratum}", stratum_worlds(state, spec), ("R1", "R2", "R4"),
                                 primary=False, prefix=prefix, all_windows=True)
    raise ValueError(kind)


# ---- motion cells -------------------------------------------------------------------------------------

def motion_cache(dyn: str, ks: list[int]) -> dict:
    """motion_values per (k, X, sigma): a list over looks (shared draws) and over mlook draws."""
    mv = {}
    for k in ks:
        for X in RV.DRAWINGS:
            o = out(m_jid(dyn, k, X))
            mv[(k, X, 0.0)] = {"shared": [SC.motion_values(o["records"], 0.0)]}
            mv[(k, X, 0.0)]["mlook"] = mv[(k, X, 0.0)]["shared"]
            for sg in RV.SIGMAS[1:]:
                mv[(k, X, sg)] = {"shared": [SC.motion_values(b, sg) for b in o["blurred"][repr(sg)]],
                                  "mlook": [SC.motion_values(b, sg) for b in o["mlook"][repr(sg)]]}
    return mv


def motion_units(mv: dict, ks: list[int], sg: float, obs: str, which: str = "shared", labels=RV.DRAWINGS,
                 label_of=lambda X: X) -> list[tuple]:
    units = []
    for k in ks:
        vals = {label_of(X): [m[obs] for m in mv[(k, X, sg)][which]] for X in labels}
        if obs == "M7":
            for i in range(2):
                units.append((k, (k, i), {lab: [v[i] for v in vs] for lab, vs in vals.items()}))
        else:
            units.append((k, (k,), vals))
    return units


def task_motion(args) -> list[dict]:
    dyn, = args
    state, prefix = DATA["state"], DATA["prefix"]
    ok, dropped = m_starts(state, dyn)
    frozen = state["plan"]["M"][dyn]
    coverage_ok = not frozen or len(ok) / len(frozen) >= SC.COVERAGE
    # v3.1 §18.1: verdict-bearing status under a dynamic uses that dynamic's V1 list
    bearing = set(state["checks"].get("V1", {}).get("by_dynamic", {}).get({"ours": "D1", "reversed": "D2"}[dyn], {})
                  .get("bearing", []))
    mv = motion_cache(dyn, ok)
    rbar = (sum(mv[(k, X, 0.0)]["shared"][0]["M5"][1] for k in ok for X in RV.DRAWINGS) / (3 * len(ok))) if ok else None
    stratum = f"{dyn}/n2"
    cells = []
    for sg in RV.SIGMAS:
        for obs in SC.MOTION_OBS_BY_DYNAMIC[dyn]:
            units = motion_units(mv, ok, sg, obs)
            for pair in SC.PAIRS:
                cell = SC.score_cell(obs, stratum, pair, sg, units, indicator=SC.indicator_for(obs, sg),
                                     chance=SC.CHANCE[obs], dropped=dropped, dropped_units=2 if obs == "M7" else 1,
                                     coverage_ok=coverage_ok, prefix=prefix, planned_clusters=len(frozen))
                cell.update(family="motion", primary=True, verdict_bearing=obs in bearing)
                if obs in SC.OFFSET_OBS:
                    cell.update(SC.score_offset(obs, stratum, pair, sg, motion_units(mv, ok, sg, obs, "mlook"),
                                                rbar=rbar, prefix=prefix))
                cells.append(cell)
        # S8: per-cell end height, end departure and pair distance (chatter-limited, §2.10)
        quantities = ("height", "departure", "distance") if dyn == "ours" else ("departure", "distance")
        for q in quantities:
            units, mlook = [], []
            for k in ok:
                for which, dest in (("shared", units), ("mlook", mlook)):
                    vals = {X: [m["S8"][q] for m in mv[(k, X, sg)][which]] for X in RV.DRAWINGS}
                    if q == "distance":
                        dest.append((k, (k,), vals))
                    else:
                        for i in range(2):
                            dest.append((k, (k, i), {X: [v[i] for v in vs] for X, vs in vals.items()}))
            for pair in SC.PAIRS:
                cell = SC.score_cell(f"S8-{q}", stratum, pair, sg, units, indicator=SC.s8_indicator(q, sg), prefix=prefix)
                mu, per, n_looks = SC.offset([(c, u, {X: [v for v in vs] for X, vs in d.items()}) for c, u, d in mlook], pair, "M3")
                iv = SC.bootstrap_interval([p[1] for p in per], [p[0] for p in per],
                                           SC.boot_key(f"S8-{q}", stratum, f"{pair[0]}-{pair[1]}", sg, prefix))
                cell.update(family="motion", primary=False, mu=mu, mu_interval=iv, N_looks=n_looks,
                            label="chatter-limited (§2.10)")
                cells.append(cell)
    # S9: the noise-free end-height order h_sweep < h_tent < h_sector per cell (ours)
    s9 = None
    if dyn == "ours":
        hits = tot = 0
        for k in ok:
            for i in range(2):
                h = {X: mv[(k, X, 0.0)]["shared"][0]["S8"]["height"][i] for X in RV.DRAWINGS}
                tot += 1
                hits += int(h["sweep"] < h["tent"] < h["sector"])
        s9 = {"cells": tot, "sweep<tent<sector": hits, "share": hits / tot if tot else None}
    # S1 self-read sign (and shuffled, S2): units (k, w) where none of the three worlds' window is still
    s1 = []
    for shuffled in (False, True):
        views = {(k, X): view_m(dyn, k, X, shuffled) for k in ok for X in RV.DRAWINGS}
        for sg in RV.SIGMAS:
            units, planted = [], {X: [0, 0] for X in RV.DRAWINGS}
            for k in ok:
                for w in range(RV.N_WINDOWS):
                    vs = [views[(k, X)] for X in RV.DRAWINGS]
                    if any(v["still"][w] for v in vs) or (sg == 0.0 and any(v["unresolved"][w] for v in vs)):
                        continue
                    vals = {}
                    for X in RV.DRAWINGS:
                        vals[X] = [SC.sign(g[X][w] - g[X][w + 1]) for g in looks_at(views[(k, X)], sg)]
                        want = 1 if dyn == "ours" else -1
                        planted[X][0] += sum(1 for s in vals[X] if s == want)
                        planted[X][1] += len(vals[X])
                    units.append((k, (k, w), vals))
            for pair in SC.PAIRS:
                st = f"{'shuffled/' if shuffled else ''}self-read/{dyn}/n2"
                cell = SC.score_cell("S1", st, pair, sg, units, chance=0.5, prefix=prefix)
                cell.update(family="reading", primary=False,
                            planted_share={X: (a / b if b else None) for X, (a, b) in planted.items()})
                if sg > 0.0:
                    cell["B_same"] = SC.same_draw(units, pair)
                s1.append(cell)
    return [{"cells": cells, "s9_order": s9, "s1": s1, "dyn": dyn, "complete": ok, "dropped": dropped}]


# ---- nulls (J6) ----------------------------------------------------------------------------------------

def null_cells(rundir: str, state: dict, plan: dict, prefix: str) -> dict:
    """N1 and N2 (§9.3) on the drift worlds of n = 2, 3 (reading) and n = 2 (motion)."""
    DATA.setdefault("rundir", rundir)
    DATA["state"] = state
    st = dict(state, plan=plan)
    res = {"N1": {"cells": [], "fail": []}, "N2": {"cells": [], "fail": [], "shares": {}}}
    for null in ("N1", "N2"):
        for n in (2, 3):
            if str(n) not in plan["R"]["null"]:
                continue
            worlds = r_worlds(st, "null", n)

            def label_looks(wid, v, sg, null=null):
                o = out(v["jid"])
                if sg == 0.0:
                    g = o["gaps0"]["sector"]
                    return [{lab: g for lab in NULL_LABELS}]
                if null == "N1":
                    return [{lab: look["sector"] for lab in NULL_LABELS} for look in o["looks"][repr(sg)]]
                return [{lab: o["null_reading_n2"][lab][repr(sg)][j] for lab in NULL_LABELS}
                        for j in range(RV.READING_DRAWS)]
            views = []
            for w, j in worlds:
                if j is None:
                    views.append((w, None))
                    continue
                v = view_r(j)
                v["jid"] = j
                views.append((w, v))
            cells = reading_cells_for(f"{null}:null/n{n}", views, primary=False, prefix=prefix, labels=NULL_LABELS,
                                      pairs=LABEL_PAIRS, label_looks=label_looks)
            for c in cells:
                c["null"] = null
            res[null]["cells"] += cells
        if "2" in plan["R"]["null"]:
            ks = [(w, j) for w, j in r_worlds(st, "null", 2) if j is not None]
            for sg in RV.SIGMAS:
                for obs in SC.MOTION_OBS:
                    units = []
                    for w, j in ks:
                        o = out(j)
                        vals = {}
                        for lab in NULL_LABELS:
                            if sg == 0.0:
                                looks = [o["records"]]
                            elif null == "N1":
                                looks = o["null_motion_shared"][repr(sg)]
                            else:
                                looks = o["null_motion_n2"][lab][repr(sg)]
                            vals[lab] = [SC.motion_values(b, sg)[obs] for b in looks]
                        if obs == "M7":
                            for i in range(2):
                                units.append((w, (w, i), {lab: [v[i] for v in vs] for lab, vs in vals.items()}))
                        else:
                            units.append((w, (w,), vals))
                    for pair in LABEL_PAIRS:
                        c = SC.score_cell(obs, f"{null}:null/n2", pair, sg, units, indicator=SC.indicator_for(obs, sg),
                                          chance=SC.CHANCE[obs], prefix=prefix)
                        c.update(family="motion", primary=False, null=null)
                        res[null]["cells"].append(c)
    for c in res["N1"]["cells"]:
        if c["n_units"] and c["E"] != 0.0:
            res["N1"]["fail"].append(f"{c['obs']} {c['stratum']} {c['pair']} {c['sigma']!r}: E = {c['E']}")
    for fam in ("motion", "reading"):
        cs = [c for c in res["N2"]["cells"] if c["family"] == fam and c["sigma"] > 0.0 and c["interval"] is not None]
        below = sum(1 for c in cs if c["interval"][1] < 0.0)
        above = sum(1 for c in cs if c["interval"][0] > 0.0)
        differ = [f"{c['obs']} {c['stratum']} {c['pair']} {c['sigma']!r}" for c in cs if c["verdict"] == SC.DIFFER]
        sh = {"cells": len(cs), "upper_below_0": below, "lower_above_0": above,
              "share_below": below / len(cs) if cs else None, "share_above": above / len(cs) if cs else None,
              "differ": differ}
        res["N2"]["shares"][fam] = sh
        if cs and (below / len(cs) > SC.SCORER_FAULT_SHARE or above / len(cs) > SC.SCORER_FAULT_SHARE or differ):
            res["N2"]["fail"].append(f"{fam}: {sh}")
    return res


# ---- secondary reports ------------------------------------------------------------------------------------

def s4_s5_s7(state: dict, prefix: str) -> dict:
    s4, s5, s7, s9c = {}, {}, {}, {}
    for stratum, spec in reading_strata(state):
        worlds = [(w, v) for w, v in stratum_worlds(state, spec) if v is not None]
        s9c[stratum] = {"worlds": len(worlds), "windows": 5 * len(worlds),
                        "still": sum(sum(v["still"]) for _w, v in worlds),
                        "unresolved": sum(sum(v["unresolved"]) for _w, v in worlds)}
        # S4: L3 values on used windows
        s4[stratum] = {}
        for sg in RV.SIGMAS:
            for X in RV.DRAWINGS:
                vals = []
                for _w, v in worlds:
                    scale = v["gaps0"][X][0]
                    for look in looks_at(v, sg):
                        for w in range(RV.N_WINDOWS):
                            if v["still"][w] or (sg == 0.0 and v["unresolved"][w]):
                                continue
                            vals.append(signed_unit_fraction(look[X][w] - look[X][w + 1], scale))
                vals.sort()
                s4[stratum][f"{X}|{sg!r}"] = _summary(vals)
        # S5 (drift): mean delta gap per window with its interval, and the share of shrinking windows
        if stratum.startswith("null/"):
            s5[stratum] = {}
            for sg in RV.SIGMAS:
                for X in RV.DRAWINGS:
                    vals, cl = [], []
                    for w_id, v in worlds:
                        for look in looks_at(v, sg):
                            for w in range(RV.N_WINDOWS):
                                vals.append(look[X][w] - look[X][w + 1])
                                cl.append(w_id)
                    iv = SC.bootstrap_interval(vals, cl, f"{prefix}-boot|S5|{stratum}|{X}|{sg!r}")
                    s5[stratum][f"{X}|{sg!r}"] = {"mean_delta_gap": sum(vals) / len(vals) if vals else None,
                                                  "interval": iv,
                                                  "share_shrinking": sum(1 for x in vals if x > 0.0) / len(vals) if vals else None,
                                                  "windows": len(vals)}
        # S7: three-way pattern of R1 at sigma 0
        pats = {"tent=sweep!=sector": 0, "tent=sector!=sweep": 0, "sector=sweep!=tent": 0, "all three differ": 0}
        where = []
        for w_id, v in worlds:
            for w in range(RV.N_WINDOWS):
                if v["still"][w] or v["unresolved"][w]:
                    continue
                s = {X: SC.sign(v["gaps0"][X][w] - v["gaps0"][X][w + 1]) for X in RV.DRAWINGS}
                if s["tent"] == s["sector"] == s["sweep"]:
                    continue
                where.append([w_id, w, s])
                if s["tent"] == s["sweep"]:
                    pats["tent=sweep!=sector"] += 1
                elif s["tent"] == s["sector"]:
                    pats["tent=sector!=sweep"] += 1
                elif s["sector"] == s["sweep"]:
                    pats["sector=sweep!=tent"] += 1
                else:
                    pats["all three differ"] += 1
        tot = len(where)
        s7[stratum] = {"disagreeing_windows": tot, "patterns": pats,
                       "shares": {k: (c / tot if tot else None) for k, c in pats.items()},
                       "window_index_counts": {str(w): sum(1 for r in where if r[1] == w) for w in range(RV.N_WINDOWS)},
                       "where": where}
    return {"S4": s4, "S5": s5, "S7": s7, "S9_counts": s9c}


def _summary(vals: list[float]) -> dict:
    if not vals:
        return {"n": 0}
    n = len(vals)
    return {"n": n, "mean": sum(vals) / n, "min": vals[0], "q25": vals[n // 4], "median": vals[n // 2],
            "q75": vals[(3 * n) // 4], "max": vals[-1]}


def selection_departures(state: dict, prefix: str) -> dict:
    """§15.2(b): departures of the selected interacting starts beside the passed-over ones (keys only)."""
    res = {}
    for dyn in RV.EPSILONS:
        for n, row in state["plan"]["R"][dyn].items():
            for fam, ks in row.items():
                sel, un = [], []
                for k in range(ks[-1] + 1 if ks else 0):
                    deps = [c.departure for c in RV.rival_start(fam, int(n), k, prefix=prefix)]
                    (sel if k in ks else un).extend(deps)
                res[f"{dyn} {fam} n{n}"] = {"selected": _summary(sorted(sel)), "passed_over": _summary(sorted(un))}
    return res


def check_summary(state: dict) -> dict:
    """F1-F9 over every stored job output; the others from state (J0, J6, the queue)."""
    agg = {f: {"jobs": 0, "fail": []} for f in ("F1", "F2", "F3", "F4", "F6", "F7")}
    f3_counted = {"ours": 0, "reversed": 0}
    f3_counted_run = 0
    exhausted = {}
    f9 = []
    f1_chatter = 0
    for jid, j in sorted(state["jobs"].items()):
        if j["status"] != "DONE" or j["kind"] not in ("m", "r", "v1") or j["block"] == "P":
            continue
        o = out(jid)
        for f, c in o.get("checks", {}).items():
            if f in agg:
                agg[f]["jobs"] += 1
                if c["fail"]:
                    agg[f]["fail"].append([jid, c["fail"]])
        c3 = o.get("checks", {}).get("F3")
        if c3 and o.get("dynamic") in f3_counted:
            f3_counted[o["dynamic"]] += len(c3.get("counted", []))
            if j["block"] == "J1":
                f3_counted_run += len(c3.get("counted", []))
            exhausted[jid] = c3.get("bound_exhausted", 0)
        c1 = o.get("checks", {}).get("F1")
        if c1:
            f1_chatter += len(c1.get("chatter_windows_used", []))
        c9 = o.get("checks", {}).get("F9")
        if c9 and c9["incomplete"]:
            f9.append(jid)
    agg["F3"]["counted_rises"] = f3_counted
    agg["F3"]["counted_rises_J1_only"] = f3_counted_run
    agg["F3"]["bound_exhausted"] = {"total": sum(exhausted.values()),
                                    "jobs_with_any": sorted(k for k, v in exhausted.items() if v)}
    agg["F1"]["chatter_windows"] = f1_chatter
    agg["F9"] = {"steps_limit_jobs": f9, "fail": []}
    agg["F7"]["note"] = ("holds by construction: the three readings of a world are taken from one record list "
                         "(driver review m3); reported, not a measured check")
    for name in ("F5", "F8", "V0", "V1", "V2", "K3", "K4", "C1_keys", "C1_ours", "C1_reversed", "nulls",
                 "scope_J0", "scope_end"):
        if name in state["checks"]:
            agg[name] = state["checks"][name]
    return agg


# ---- headline sentences (§11), filled with plain names ------------------------------------------------------

RULE_PLAIN = {"hk0.3": "bounded confidence (threshold 0.3)", "hk0.7": "bounded confidence (threshold 0.7)",
              "null": "the null drift", "ours": "our made-up rule", "reversed": "the reversed rule"}
NEVER_MEANT = ("Never meant by any outcome: that a drawing is selected or right; that our rule, bounded confidence "
               "or the drift describe anything real; anything about the fin (not built); that the region must hold "
               "every cell (all three built drawings do by construction); anything about real systems. Differences "
               "between rules are properties of made-up rules and a mapping we chose.")


def _rule_of(stratum: str) -> str:
    """The made-up rule of a stratum in plain words (no stratum labels in a sentence for Will, §11)."""
    head = stratum.split("/")[0]
    if head.endswith("-records"):
        dyn, drv = head[:-len("-records")], stratum.split("/")[1]
        return f"{RULE_PLAIN[dyn]} (worlds driven by {DRAWING_PLAIN[drv]})"
    return RULE_PLAIN.get(head, head)


def plain_sentence(fam: str, sg: float, h: dict, cells: list[dict]) -> str:
    """§11's frozen sentence for a headline, filled with plain names and numbers (a draft: RESULTS after
    the run writes the final sentences, §12). Driver review m5: the frozen wording is completed."""
    prec = "a tenth" if sg == 0.1 else "a hundredth"
    head = h["headline"]
    mine = [c for c in cells if c["family"] == fam and c["sigma"] == sg and c.get("primary")
            and c.get("verdict_bearing", True)]
    if head == SC.HEADLINE_DIFFER:
        diff = sorted((c for c in mine if c["verdict"] == SC.DIFFER), key=lambda c: (c["obs"] != "R1", -c["E"]))
        c = diff[0]
        a, b = c["pair"].split("-")
        if fam == "motion":
            out = (f"If cells really moved by our made-up rule, the drawings would make them settle in visibly "
                   f"different places when positions are known to {prec} of the cone's height. For example, "
                   f"{PLAIN[c['obs']]} differs between {DRAWING_PLAIN[a]} and {DRAWING_PLAIN[b]}. A test of this "
                   f"kind would need about {c['N_guide']} cases to see it, as a rough guide.")
            if sg == 0.1:
                out += (" An instrument at a language reader's precision could in principle tell the drawings apart "
                        "by watching motion, still only under our rule.")
            return out + " It would not mean our rule describes anything real, or that a drawing is right."
        return ("Even when the cells move in exactly the same way, the drawings sometimes give opposite answers to "
                "'did the region shrink?' from the same records. The clearest case is a cell near the surface rising "
                "toward the top point while staying the same distance from the surface: the sector says the region "
                "shrank, the tent and the sweep say it grew. So the choice changes the reported answer, in "
                f"{100 * c['B']:.0f}% of stretches under {_rule_of(c['stratum'])} ({PLAIN[c['obs']]}, "
                f"{DRAWING_PLAIN[a]} against {DRAWING_PLAIN[b]}, at {prec}). No test of this kind can say which "
                "answer is right. It would not select a drawing, and the rate holds only for the made-up rules and "
                "the mapping used.")
    if head == SC.HEADLINE_NOT_SETTLED:
        open_ = [c for c in mine if c["verdict"] in (SC.SMALL, SC.INCONCLUSIVE, SC.INCOMPLETE) and c["interval"]]
        bound = max((c["interval"][1] for c in open_), default=None)
        ng = max((c["N_guide"] for c in open_ if c["N_guide"]), default=None)
        return (f"At {prec} the run could not show that the drawings differ, nor that they agree: any difference is "
                f"at most {'-' if bound is None else round(bound, 3)}, and a later run of this kind would need roughly "
                f"{'-' if ng is None else ng} cases. It does not mean the choice is a convention.")
    if head == SC.HEADLINE_ONE_LOOK:
        offs = sorted((c for c in mine if c.get("many_look") == SC.OFFSET and c["obs"] in SC.OFFSET_OBS),
                      key=lambda c: -abs(c.get("mu") or 0.0))
        c = offs[0]
        return (f"One look at a time, at {prec}, the drawings put cells in places too close to tell apart; but "
                f"averaged over many looks, {PLAIN[c['obs']]} is systematically different, by about "
                f"{abs(c['mu']):.3g}. A test that pooled about {c.get('N_looks')} looks at cases like these, at this "
                "precision, could still tell them apart (a rough size).")
    if head == SC.HEADLINE_NOTHING_SEEN:
        return (f"At {prec}, the blur hides the motion itself: two looks at the same world disagree almost as often as "
                "two random guesses. The choice is a convention at that precision because nothing that fine can be "
                "seen, not because the drawings agree.")
    if head == SC.HEADLINE_CONVENTION:
        return (f"Under every made-up rule tried, looking as precisely as {prec}, the drawings agree on everything we "
                "measured, one look at a time and over many looks. For these rules and this precision, the tent will "
                "do as a convention. Whether a convention is acceptable is your call; this does not say the drawings "
                "are the same, only that this precision cannot tell them apart under these rules.")
    if head == SC.HEADLINE_NONE:
        return (f"At {prec} nothing in this family could be judged: no measured quantity was both validated and from "
                "enough worlds. (No frozen sentence exists for this case; no headline.)")
    return head


def stopped_sentence(reason: str) -> str:
    return (f"The run stopped on a check of its own machinery ({reason}) before giving any answer. Nothing about the "
            "drawings follows.")


def incomplete_sentence(parts: list[str]) -> str:
    return (f"Part of the run was cut by its time limit: {', '.join(parts)}. The answers for the rest stand; those "
            "parts give none.")


# ---- the report ----------------------------------------------------------------------------------------------

def _pool_map(fn, tasks, workers):
    if workers <= 1 or len(tasks) <= 1:
        return [fn(t) for t in tasks]
    ctx = mp.get_context("fork")
    with ctx.Pool(min(workers, len(tasks))) as pool:
        return pool.map(fn, tasks, chunksize=1)


def report(rundir: str, workers: int = 1, deadline: float | None = None) -> dict:
    t0 = time.time()
    DATA.clear()
    state = load_state(rundir)
    DATA.update(rundir=rundir, state=state, prefix=state["prefix"])
    plan = state.get("plan")
    rep = {"tracker": TRACKER, "status": RV.STATUS, "dry": state.get("dry"), "prefix": state["prefix"],
           "outcome_at_scoring": state.get("outcome"), "ladder": state.get("ladder"), "counts": state.get("counts")}
    if plan is None or "V1" not in state["checks"]:
        rep.update(stopped=True, stopped_reason=state.get("outcome") or "no plan or no J0", checks=state.get("checks"))
        _write(rundir, rep)
        return rep
    tasks_r = [(st, spec, kind) for st, spec in reading_strata(state) for kind in ("primary", "shuffled", "all_windows")]
    tasks_m = [(dyn,) for dyn in ("ours", "reversed") if plan["M"][dyn]]
    results_r = _pool_map(task_reading, tasks_r, workers)
    results_m = _pool_map(task_motion, tasks_m, workers)
    cells = [c for res in results_r for c in res]
    motion = [r for res in results_m for r in res]
    for m in motion:
        cells += m["cells"] + m["s1"]
    primary = [c for c in cells if c.get("primary")]
    agg = SC.aggregate(primary)
    checks = check_summary(state)
    stops = []
    if state.get("outcome", "") and str(state.get("outcome")).startswith("STOPPED"):
        stops.append(state["outcome"])
    if agg["stopped"]:
        stops.append(f"rule 0 scorer fault {agg['rule0']['faults']}")
    for name in ("F5", "F8", "V0", "V2", "K3", "K4", "C1_ours", "C1_reversed", "scope_J0", "scope_end"):
        c = checks.get(name)
        if c and c.get("fail"):
            stops.append(f"{name} FAIL")
    nulls = checks.get("nulls")
    if nulls and (nulls["N1"]["fail"] or nulls["N2"]["fail"]):
        stops.append("scorer null FAIL")
    for f in ("F1", "F2", "F3", "F4", "F6", "F7"):
        if checks[f]["fail"]:
            stops.append(f"{f} FAIL")
    sigma_star = {}
    for c in primary:
        key = f"{c['obs']}|{c['stratum']}|{c['pair']}"
        sigma_star.setdefault(key, None)
        if c["verdict"] == SC.DIFFER and (sigma_star[key] is None or c["sigma"] > sigma_star[key]):
            sigma_star[key] = c["sigma"]
    sec = s4_s5_s7(state, state["prefix"])
    rep.update({
        "stopped": bool(stops), "stopped_reason": "; ".join(stops) if stops else None,
        "headlines": ({k: ({"headline": f"STOPPED ({'; '.join(stops)})"} if stops else v)
                       for k, v in agg["headlines"].items()}),
        "observables": None if stops else agg["observables"], "rule0": agg["rule0"],
        "cells": [_strip(c, stops) for c in cells], "sigma_star": None if stops else sigma_star,
        "S9_order": {m["dyn"]: m["s9_order"] for m in motion}, "S4": sec["S4"], "S5": sec["S5"], "S7": sec["S7"],
        "S9_counts": sec["S9_counts"], "selection_departures": selection_departures(state, state["prefix"]),
        "checks": checks, "V1_table": state["checks"]["V1"]["table"],
        "coverage": {m["dyn"]: {"complete": m["complete"], "dropped": m["dropped"]} for m in motion},
        "times": _times(state, time.time() - t0, deadline),
    })
    if not stops:
        rep["plain_sentences"] = {k: plain_sentence(k.split("|")[0], float(k.split("|")[1]), v, primary)
                                  for k, v in agg["headlines"].items()}
        cut = sorted({c["stratum"] for c in primary if c["verdict"] == SC.INCOMPLETE})
        if cut:
            rep["plain_sentences"]["incomplete"] = incomplete_sentence(sorted({_rule_of(st) for st in cut}))
    else:
        rep["plain_sentences"] = {"stopped": stopped_sentence("; ".join(stops))}
    rep["plain_sentences"]["never_meant"] = NEVER_MEANT
    _write(rundir, rep)
    return rep


def _strip(c: dict, stops) -> dict:
    c = dict(c)
    if stops:
        for k in ("verdict", "verdict_before_rule1", "many_look", "imputed"):
            c.pop(k, None)
        c["verdict"] = "withheld (STOPPED)"
    return c


def _times(state: dict, j7_s: float, deadline) -> dict:
    by_block: dict = {}
    for j in state["jobs"].values():
        b = by_block.setdefault(j["block"], {"jobs": 0, "done": 0, "cpu_s": 0.0, "incomplete": 0})
        b["jobs"] += 1
        b["done"] += int(j["status"] == "DONE")
        b["incomplete"] += int(j["status"] == "INCOMPLETE")
        b["cpu_s"] += j["cpu"] or 0.0
    return {"state_times": state.get("times"), "by_block": by_block, "report_wall_s": j7_s,
            "past_J7_cap": bool(deadline and time.time() > deadline)}


def _fmt(x, nd=3):
    if x is None:
        return "-"
    if isinstance(x, float):
        return f"{x:.{nd}f}" if abs(x) >= 10 ** -nd or x == 0.0 else f"{x:.2e}"
    if isinstance(x, (list, tuple)):
        return "[" + ", ".join(_fmt(v, nd) for v in x) + "]"
    return str(x)


def _write(rundir: str, rep: dict) -> None:
    with open(os.path.join(rundir, "report.json"), "w") as fh:
        json.dump(rep, fh, indent=1, sort_keys=True, default=str)
    lines = [f"# Rival-dynamics report ({TRACKER}; PROTOCOL v3.2, tracker #98)", "",
             f"Made up, ours: {RV.STATUS}", "",
             f"dry run: {rep.get('dry')} | key prefix: {rep.get('prefix')} | outcome at scoring: {rep.get('outcome_at_scoring')}",
             f"stopped: {rep.get('stopped')} {rep.get('stopped_reason') or ''}", ""]
    if rep.get("headlines"):
        lines += ["## Headlines (§8.2)", ""]
        for k, v in sorted(rep["headlines"].items()):
            lines.append(f"- **{k}**: {v['headline']}" + (f" (cells: {'; '.join(v.get('cells', [])[:8])})" if v.get("cells") else ""))
            if v.get("capped_beside"):
                lines.append(f"  - capped beside the headline: {len(v['capped_beside'])} cells, e.g. {v['capped_beside'][:3]}")
            if rep.get("plain_sentences", {}).get(k):
                lines.append(f"  - in plain words: {rep['plain_sentences'][k]}")
        lines.append("")
    if rep.get("observables"):
        lines += ["## Observables by sigma (§8.2)", ""]
        for fam, by in sorted(rep["observables"].items()):
            for sg, d in sorted(by.items(), key=lambda t: float(t[0])):
                lines.append(f"- {fam} sigma={sg}: " + ", ".join(f"{o} {s}" for o, s in sorted(d.items())))
        lines.append("")
    if rep.get("cells"):
        lines += ["## Cells (primary)", "", "| obs | stratum | pair | sigma | B | F | E | interval | verdict | N_guide | mu | mu interval | many-look | N_looks |",
                  "|---|---|---|---|---|---|---|---|---|---|---|---|---|---|"]
        for c in rep["cells"]:
            if not c.get("primary"):
                continue
            lines.append(f"| {c['obs']} | {c['stratum']} | {c['pair']} | {c['sigma']} | {_fmt(c['B'])} | {_fmt(c['F'])} | "
                         f"{_fmt(c['E'])} | {_fmt(c['interval'])} | {c['verdict']}{' (capped)' if c.get('capped') else ''}"
                         f"{' (not validated by V1)' if c.get('verdict_bearing') is False else ''} | {_fmt(c.get('N_guide'))} | "
                         f"{_fmt(c.get('mu'))} | {_fmt(c.get('mu_interval'))} | {c.get('many_look') or '-'} | {_fmt(c.get('N_looks'))} |")
        lines.append("")
    ch = rep.get("checks") or {}
    lines += ["## Checks", ""]
    for name, c in sorted(ch.items()):
        if isinstance(c, dict):
            fail = c.get("fail")
            lines.append(f"- {name}: {'FAIL ' + _fmt(fail)[:300] if fail else 'pass'}"
                         + (f" ({c['note']})" if c.get("note") else ""))
    lines += ["", "## V1 table (§9.2)", "", "| pair | drawing | obs | run step | reference | difference | result |", "|---|---|---|---|---|---|---|"]
    for r in rep.get("V1_table") or []:
        lines.append("| " + " | ".join(_fmt(x, 6) for x in r) + " |")
    lines += ["", "## Ladder, coverage, times", "", f"- ladder: {_fmt(rep.get('ladder'))[:600]}",
              f"- coverage: {_fmt(rep.get('coverage'))[:600]}", f"- times: {json.dumps(rep.get('times'), default=str)[:1200]}", ""]
    with open(os.path.join(rundir, "report.md"), "w") as fh:
        fh.write("\n".join(lines))


if __name__ == "__main__":
    report(sys.argv[1] if len(sys.argv) > 1 else HERE, workers=6)
