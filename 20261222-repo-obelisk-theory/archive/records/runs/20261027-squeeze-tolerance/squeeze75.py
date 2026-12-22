# SPDX-License-Identifier: MIT
"""Squeeze tolerance of the pooled decision (tracker #75), in the declared synthetic system only.

Run record: records/runs/20261027-squeeze-tolerance/ (brief.md, predictions.md). Owner ratchet. Tracker #75.

Question. #73 found that a shared squeeze or stretch of one direction against the other decides the population
test. Its frozen run tried only factors 0.8, 0.9, 1.1, 1.25 anchored at the floor or the surface; the reviewer
added departure x0.95 / x1.05 anchored at the surface and departure x0.9 about the middle of the pool. How much of
a shared squeeze can the test stand, per axis, per centre and per group size up to 80 writers?

Machinery. records/runs/20261027-shared-bias/shared73.py is IMPORTED UNCHANGED (git blob 7856356a...; the
preamble prints and checks it). Exactly as the reviewer's probe (review-probe-rev73.py) did, one function of the
imported module is replaced at import time, so that spawned workers see the same: `g_map`, extended so that a
family-d distortion carrying a centre c0 maps x -> c0 + f (x - c0) in its coordinate (the reviewer's code, line for
line). Distortions without c0 go to shared73's own g_map (the anchored squeeze x -> f x, about departure 0 = the
surface or height 0 = the floor). Everything else is shared73's: gen_job (stands and noise-free records from the
package), score_job (looks, Gaussian blur 0.01, clipping, scores), stand_stats, decide (v2.1's stand-by-stand
family PS at the check sigma x1.25, condition (a) NOT applied, as #73 ran), counts (the frozen counting rule),
rule_selftest, tie_label, gate_check, blob_id. The tally below is decision-only (no detection arm) and records,
beside shared73.tally's fields, the per-group joint of the dated answer and the path-alone answer.

Frozen design (predictions.md section 0 repeats it):
  pool      #64's default pool D on #64's keys (prefix rm64, shared73.PREFIX): the same 2,000 stands, paces,
            noise-free records and blur draws as #64 and #73. Four looks (three windows) per stand.
  groups    N in {10, 20, 40, 80}; group t of size N is stands t*N .. t*N+N-1, so 200, 100, 50, 25 groups per
            truth. The groups are nested: group t of 80 is groups 2t and 2t+1 of 40. That is how 80 is drawn
            from #64's stands with #64's keys: no new stand, no resampling, no overlap between groups of one
            size. Consequence, stated in advance: with 25 groups the counting rule passes a truth only if it is
            named in >= 23 of 25 groups (Clopper-Pearson upper bound of 0 wrong in 22 is 15.4% > 15%) and is
            never wrong.
  factors   f in {0.97, 1.03, 0.95, 1.05, 0.93, 1.07} on departure (d) and on height (h);
            anchored  x -> f x               (d about 0 = the surface; h about 0 = the floor; #73's family d)
            centred   x -> c0 + f (x - c0)   (d: c0 = 0.54; h: c0 = 0.511; both from #73's plan-output.txt line
                                              "window starts, all truths: mean h 0.511, mean d 0.540", a
                                              noise-free undistorted pre-run quantity on keys plan73; 0.54 is the
                                              reviewer's centre)
            names: d_dx{f}, d_hx{f} (anchored, as #73 and the reviewer); dc_dx{f}, dc_hx{f} (centred).
  gates     G-a: base reproduces #64's results.json D|gauss|0.01|n3|x1.25|PS|all|N10/N20/N40 exactly
                 (shared73.gate_check);
            G-r: d_dx0.95, d_dx1.05 and dc_dx0.9 reproduce the reviewer's review-probe-rev73.json decision
                 fields (batches, named, wrong_t, wrong_r, conf_t, conf_r, reasons, used, disagree) at N10/20/40
                 exactly. dc_dx0.9 is scored only as this gate (and its N80 row is printed beside, labelled).
            A failed gate: everything is printed, nothing is interpreted.
  report    per condition, N and truth: named / groups; conf_t (named tent / sector / sweep); dated (timed)
            error among named; path-alone (route-only) error among named; the 3x3 joint (dated, path-alone);
            the share of named groups in which the two answers differ; the counting-rule verdict (all truths)
            and the tent's own part of it. Then the tolerance: per axis, centre and side (squeeze f < 1 or
            stretch f > 1) and N, the largest |1 - f| run such that base and every run factor on that side up to
            it count.

Order, budget, cuts. Stages in this order, each completely before the next: generate D; base; the three G-r
conditions; then the factors from the inside out: ring 3% (0.97, 1.03; d anchored, d centred, h anchored,
h centred), ring 5% (the same, d_dx0.95 and d_dx1.05 already scored), ring 7%. A dispatch wall cap of 37 minutes
from process start (the brief's budget is 40) stops dispatch: the stage in progress and every later stage are
INCOMPLETE and nothing is tallied on them, so a cut removes factors from the outside in. 4 workers.

Usage (from an EMPTY working directory, /usr/bin/python3 3.9, standard library only):
  /usr/bin/python3 -u squeeze75.py run      [CACHE] [WORKERS]   # the run; results75.json beside this file
  /usr/bin/python3 -u squeeze75.py precheck [CACHE] [WORKERS]   # gates only (base and the three reviewer cells,
                                                                  N10/20/40, cells already published by #64/#73);
                                                                  prints match / mismatch, no new number
CACHE defaults to records/runs/20261027-ident-test-v5/work/sector_cache.json (git hash-object 5ec09901ab51...).
"""
from __future__ import annotations

import hashlib
import json
import multiprocessing as mp
import os
import subprocess
import sys
import time

T_START = time.time()
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
RUN73 = os.path.join(ROOT, "records", "runs", "20261027-shared-bias")
sys.path.insert(0, RUN73)
import shared73 as S  # noqa: E402

S73_BLOB = "7856356a7b8cef132394fd3eb536ecdd60d8565a"
PREDICTIONS = os.path.join(HERE, "predictions.md")
C0_D = 0.54     # #73 plan-output.txt: mean departure of window starts, all truths (reviewer's centre)
C0_H = 0.511    # #73 plan-output.txt: mean height of window starts, all truths
NS = (10, 20, 40, 80)
WALL_CAP = 37.0 * 60.0
RINGS = ((0.97, 1.03), (0.95, 1.05), (0.93, 1.07))

_orig_g = S.g_map


def g_map(c, h, d):
    """The reviewer's patch (review-probe-rev73.py), verbatim in effect: a family-d distortion with a centre c0."""
    if c["fam"] == "d" and "c0" in c:
        if c["coord"] == "d":
            return h, c["c0"] + c["f"] * (d - c["c0"])
        return c["c0"] + c["f"] * (h - c["c0"]), d
    return _orig_g(c, h, d)


S.g_map = g_map   # module-level, so spawned workers (which re-import this file) carry it too


def cond(coord, f, centred):
    if centred:
        return S.dist(f"dc_{coord}x{f}", fam="d", coord=coord, f=f, c0=C0_D if coord == "d" else C0_H)
    return S.dist(f"d_{coord}x{f}", fam="d", coord=coord, f=f)


def build_conditions():
    """(condition, role, ring) in run order. role: base | gate | factor."""
    out = [(S.dist("base", fam="base"), "base", 0),
           (cond("d", 0.95, False), "gate", 2), (cond("d", 1.05, False), "gate", 2),
           (cond("d", 0.9, True), "gate", None)]
    have = {c["name"] for c, _, _ in out}
    for ring, fs in enumerate(RINGS, start=1):
        for coord in ("d", "h"):
            for centred in (False, True):
                for f in fs:
                    c = cond(coord, f, centred)
                    if c["name"] not in have:
                        out.append((c, "factor", ring))
                        have.add(c["name"])
    return out


CONDS = build_conditions()
GATE_FIELDS = ("batches", "named", "wrong_t", "wrong_r", "conf_t", "conf_r", "reasons", "used", "disagree")


# ---- tallies (decision only) ------------------------------------------------------------------------------

def tally(c, data, ns):
    """shared73.tally's decision arm, unchanged in arithmetic and tie keys, for each N in ns; adds the joint of
    the dated and path-alone answers per group."""
    st = {i: {tr: S.stand_stats(data[i][tr], c) for tr in S.D} for i in range(S.S)}
    res = {}
    lab = S.tie_label(c)
    for N in ns:
        nb = S.S // N
        for ti, tr in enumerate(S.D):
            r = {"batches": nb, "named": 0, "wrong_t": 0, "wrong_r": 0, "conf_t": [0, 0, 0], "conf_r": [0, 0, 0],
                 "reasons": {}, "used": 0, "disagree": 0, "joint": [[0, 0, 0] for _ in range(3)], "dis_groups": 0,
                 "wrong_t_groups": []}
            for t in range(nb):
                ids = range(t * N, (t + 1) * N)
                oc, it, ir, info = S.decide([st[i][tr] for i in ids], N, f"{S.PREFIX}|tie|{lab}|{N}|{t}")
                r["reasons"][oc] = r["reasons"].get(oc, 0) + 1
                if oc == "named":
                    r["named"] += 1
                    r["conf_t"][it] += 1
                    r["conf_r"][ir] += 1
                    r["used"] += info["used"]
                    r["disagree"] += info["disagree"]
                    r["wrong_t"] += it != ti
                    r["wrong_r"] += ir != ti
                    r["joint"][it][ir] += 1
                    r["dis_groups"] += it != ir
                    if it != ti:
                        r["wrong_t_groups"].append(t)
            res[(N, tr)] = r
    return res


def truth_counts(r):
    """The tent's (or any truth's) own part of shared73.counts: named >= 80% of groups, wrong <= 5% of named
    and its Clopper-Pearson 95% upper bound <= 15%."""
    if r["named"] < 0.8 * r["batches"]:
        return False
    return not (r["wrong_t"] > 0.05 * r["named"] or S.cp_upper(r["wrong_t"], r["named"]) > 0.15)


def gate_r(res, name):
    ref = json.load(open(os.path.join(RUN73, "review-probe-rev73.json")))[name]
    ok, lines = True, []
    for N in (10, 20, 40):
        for tr in S.D:
            want, got = ref[f"N{N}|{tr}"], res[(N, tr)]
            same = all(want[k] == got[k] for k in GATE_FIELDS)
            ok = ok and same
            if not same:
                lines.append(f"  gate G-r {name} N{N} {tr}: MISMATCH want "
                             f"{json.dumps({k: want[k] for k in GATE_FIELDS})} got "
                             f"{json.dumps({k: got[k] for k in GATE_FIELDS})}")
    return ok, lines


# ---- provenance -------------------------------------------------------------------------------------------

def git(*args):
    return subprocess.run(["git", "-C", ROOT, *args], capture_output=True, text=True).stdout.strip()


def preamble(cache, mode):
    ph = hashlib.sha256(open(PREDICTIONS, "rb").read()).hexdigest() if os.path.exists(PREDICTIONS) else "MISSING"
    pc = git("log", "-1", "--format=%H %cI", "--", os.path.relpath(PREDICTIONS, ROOT))
    me = os.path.abspath(__file__)
    mc = git("log", "-1", "--format=%H %cI", "--", os.path.relpath(me, ROOT))
    lines = [f"squeeze75 (tracker #75) mode {mode}; HEAD {git('rev-parse', 'HEAD')}; predictions.md sha256 {ph}; "
             f"predictions last committed: {pc or 'NOT COMMITTED'}; cwd {os.getcwd()}",
             f"interpreter {sys.executable} {'.'.join(map(str, sys.version_info[:3]))}; this file blob "
             f"{S.blob_id(me)} sha256 {hashlib.sha256(open(me, 'rb').read()).hexdigest()}; last committed: "
             f"{mc or 'NOT COMMITTED'}"]
    b73 = S.blob_id(os.path.join(RUN73, "shared73.py"))
    lines.append(f"  import records/runs/20261027-shared-bias/shared73.py blob {b73}"
                 f"{'' if b73 == S73_BLOB else '  != ' + S73_BLOB}; shared73.PREFIX {S.PREFIX}; shared73.S {S.S}")
    lines.append(f"  gate reference records/runs/20261027-shared-bias/review-probe-rev73.json blob "
                 f"{S.blob_id(os.path.join(RUN73, 'review-probe-rev73.json'))}; "
                 f"records/runs/20261027-real-motion-scope-v2/results.json blob "
                 f"{S.blob_id(os.path.join(S.SCOPE2, 'results.json'))}")
    for p in (os.path.join(S.SCOPE2, "pilot64.py"), os.path.join(S.SCOPE1, "timescale_check.py"),
              os.path.join(S.SCOPE1, "timescale_check_v2.py"),
              os.path.join(ROOT, "records", "runs", "20261024-ident-protocol", "lik.py")):
        lines.append(f"  {os.path.relpath(p, ROOT)} blob {S.blob_id(p)}")
    for name in ("flow.py", "regions.py", "polar.py", "cells.py", "geometry.py", "worlds/flow_world.py"):
        p = os.path.join(ROOT, "package", "src", "obelisk", name)
        lines.append(f"  package/src/obelisk/{name} blob {S.blob_id(p)}")
    import obelisk.flow
    lines.append(f"  obelisk.flow resolves to {os.path.realpath(obelisk.flow.__file__)}")
    got = git("hash-object", cache) if os.path.exists(cache) else "MISSING"
    lines.append(f"  sector cache {cache} git hash-object {got}{'' if got == S.CACHE_BLOB else '  != ' + S.CACHE_BLOB}")
    dirty = git("status", "--porcelain", "--", os.path.relpath(HERE, ROOT))
    lines.append("  uncommitted in the run folder: " + (dirty.replace("\n", "; ") if dirty else "none"))
    lines.append(f"  centres: departure {C0_D}, height {C0_H}; groups N {NS}; dispatch cap {WALL_CAP / 60:.0f} min")
    ok = got == S.CACHE_BLOB and b73 == S73_BLOB and S.PREFIX == "rm64" and S.S == 2000
    return lines, ok


# ---- driver -----------------------------------------------------------------------------------------------

def score_all(pool, conds, budget_cap):
    gen, scores, clips, complete = {}, {}, {}, {}
    cut = None
    t0 = time.time()
    for res in pool.imap(S.gen_job, [(S.PREFIX, "D", i) for i in range(S.S)], chunksize=16):
        gen[res[1]] = res[2]
    complete["gen"] = True
    print(f"[stage] generate D: {S.S} jobs, {time.time() - t0:.1f} s wall (process +{time.time() - T_START:.0f} s)",
          flush=True)
    for c, role, ring in conds:
        name = c["name"]
        if cut:
            complete[name] = False
            continue
        t0 = time.time()
        scores[name], clips[name] = {}, [0, 0]
        done = 0
        for i, nm, out, clip in pool.imap(S.score_job, [(S.PREFIX, i, c, gen[i]["recs"]) for i in range(S.S)],
                                          chunksize=8):
            scores[name][i] = out
            clips[name][0] += clip[0]
            clips[name][1] += clip[1]
            done += 1
            if time.time() - T_START >= budget_cap:
                cut = name
                print(f"[cap] dispatch cap reached in stage {name} after {done}/{S.S} stands; this stage and all "
                      f"later stages are INCOMPLETE", flush=True)
                break
        complete[name] = cut is None
        if cut is None:
            print(f"[stage] score {name} ({role}, ring {ring}): {S.S} jobs, {time.time() - t0:.1f} s wall "
                  f"(process +{time.time() - T_START:.0f} s)", flush=True)
    return gen, scores, clips, complete, cut


def main(mode, cache, workers):
    pre, ok = preamble(cache, mode)
    for line in pre:
        print(line, flush=True)
    if not ok:
        print("STOP: a provenance check failed (cache, shared73 blob, prefix or pool size)")
        return 2
    st_lines, st_ok = S.rule_selftest()
    for line in st_lines:
        print(line, flush=True)
    if not st_ok:
        print("STOP: the counting rule failed its adversarial self-test")
        return 3
    conds = [x for x in CONDS if x[1] in ("base", "gate")] if mode == "precheck" else CONDS
    print("conditions, in run order: " + ", ".join(c["name"] for c, _, _ in conds), flush=True)
    with mp.Pool(workers, initializer=S.T._init, initargs=(cache,)) as pool:
        gen, scores, clips, complete, cut = score_all(pool, conds, WALL_CAP)
    print(f"scoring finished at +{time.time() - T_START:.1f} s; cut: {cut or 'none'}", flush=True)

    ns = (10, 20, 40) if mode == "precheck" else NS
    gates, tallies = {}, {}
    for c, role, ring in conds:
        if not complete.get(c["name"]):
            continue
        res = tally(c, scores[c["name"]], ns)
        if role == "base":
            g_ok, lines = S.gate_check(res, c)
            gates["G-a base"] = g_ok
        elif role == "gate":
            g_ok, lines = gate_r(res, c["name"])
            gates[f"G-r {c['name']}"] = g_ok
        else:
            lines = []
        for line in lines:
            print(line, flush=True)
        tallies[c["name"]] = {f"N{N}|{tr}": v for (N, tr), v in res.items()}
    interpretable = len(gates) == 4 and all(gates.values())
    print("GATES " + json.dumps(gates) + f"  interpretable: {interpretable}", flush=True)
    if mode == "precheck":
        print(f"precheck wall {time.time() - T_START:.1f} s (no tally printed)")
        return 0 if interpretable else 4
    results = {"tracker": "#75", "preamble": pre, "S": S.S, "NS": NS, "cut": cut, "complete": complete,
               "clips": clips, "conds": [dict(c, role=role, ring=ring) for c, role, ring in CONDS],
               "gates": gates, "interpretable": interpretable, "tally": tallies}
    results["wall_s"] = time.time() - T_START
    with open(os.path.join(HERE, "results75.json"), "w") as fh:
        json.dump(results, fh, indent=1, sort_keys=True)
    print_summary(results)
    return 0


def pct(k, n):
    return f"{100.0 * k / n:.1f}" if n else "-"


def print_summary(res):
    tal = res["tally"]
    print()
    print("clips (height clipped, axis distance clipped): " +
          json.dumps({k: v for k, v in res["clips"].items() if any(v)}))
    print()
    print("Decision arm, PS, x1.25, condition (a) off. Per truth tent | sector | sweep: named/groups "
          "[conf_t tent/sector/sweep] dated err % | path-alone err % | the two answers differ % (of named).")
    print("Counts = the frozen counting rule, all truths; tent = the tent's own part of it.")
    for name in tal:
        for N in NS:
            if f"N{N}|tent" not in tal[name]:
                continue
            parts = []
            for tr in S.D:
                r = tal[name][f"N{N}|{tr}"]
                parts.append(f"{r['named']}/{r['batches']} [{'/'.join(map(str, r['conf_t']))}] "
                             f"t{pct(r['wrong_t'], r['named'])} r{pct(r['wrong_r'], r['named'])} "
                             f"x{pct(r['dis_groups'], r['named'])}")
            cnt = S.counts({tr: tal[name][f"N{N}|{tr}"] for tr in S.D})
            tc = truth_counts(tal[name][f"N{N}|tent"])
            print(f"{name:10s} N{N:<3d} {'COUNTS' if cnt else 'no    '} tent:{'Y' if tc else 'n'} | " + " | ".join(parts))
    print()
    print("Tolerance: largest |1 - f| run such that base and every run factor on that side up to it count "
          "(all truths; in brackets the tent's own part). 'none' = the 3% factor already fails; '>=' = the "
          "largest run factor counts.")
    base_ok = {N: S.counts({tr: tal["base"][f"N{N}|{tr}"] for tr in S.D}) for N in NS} if "base" in tal else {}
    for coord in ("d", "h"):
        for centred in (False, True):
            for side in ("squeeze", "stretch"):
                row = []
                for N in NS:
                    best = best_t = 0.0
                    stop = stop_t = not base_ok.get(N, False)
                    missing = False
                    for fs in RINGS:
                        f = fs[0] if side == "squeeze" else fs[1]
                        name = cond(coord, f, centred)["name"]
                        if name not in tal:
                            missing = True
                            break
                        cnt = S.counts({tr: tal[name][f"N{N}|{tr}"] for tr in S.D})
                        tc = truth_counts(tal[name][f"N{N}|tent"])
                        if not stop and cnt:
                            best = abs(1 - f)
                        else:
                            stop = True
                        if not stop_t and tc:
                            best_t = abs(1 - f)
                        else:
                            stop_t = True
                    def fmt(b, s):
                        return ("none" if b == 0 else f"{100 * b:.0f}%") + ("" if s else " (>=)") + \
                            (" (cut beyond)" if missing and not s else "")
                    row.append(f"N{N} {fmt(best, stop)} [{fmt(best_t, stop_t)}]")
                print(f"  {'departure' if coord == 'd' else 'height':9s} {'centred ' if centred else 'anchored'} "
                      f"{side:7s}: " + "; ".join(row))
    print(f"\nwall {res['wall_s']:.1f} s (process)")


if __name__ == "__main__":
    mode = sys.argv[1]
    if mode not in ("run", "precheck"):
        sys.exit("usage: squeeze75.py run|precheck [CACHE] [WORKERS]")
    cache = sys.argv[2] if len(sys.argv) > 2 else S.DEFAULT_CACHE
    workers = int(sys.argv[3]) if len(sys.argv) > 3 else 4
    sys.exit(main(mode, cache, workers))
