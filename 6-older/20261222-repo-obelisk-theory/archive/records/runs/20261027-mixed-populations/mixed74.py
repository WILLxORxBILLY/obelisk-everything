# SPDX-License-Identifier: MIT
"""Mixed populations at population level (tracker #74): true movers mixed with writers settling on targets of
their own and with slowing straight drifters, decided under SCOPE-V2 v2.1's stand-by-stand checks.

Run record: records/runs/20261027-mixed-populations/ (brief.md, predictions.md). Owner quintus-prime.
Synthetic system only (W-030's declared law). Nothing here is adopted; the drawing rule stays unselected (#8).

Machinery reused UNCHANGED by import (blob ids printed): records/runs/20261027-real-motion-scope-v2/pilot64.py
(stand_start, gen_job, score_job, adversary_world, stand_stats, decide_batch, argmin3, binom_upper, cp_upper,
hd, line_sse_hd, chi2_99; and through it #43's timescale_check.py / timescale_check_v2.py and #29's lik.py) and
records/runs/20261027-own-target-pilot/own_target_pilot.py (chord_world, route_world, DSTAR_RANGE; and through it
timescale_check_v4.py). Two functions are COPIED with one change each and marked as copies:
  target_point  own_target_pilot.target, with the stand's explicit start (pilot64's D start) instead of the
                package's seeded default start;
  off_quad      the reviewer's off_target (records/runs/20261027-own-target-pilot/review-probe-offroute.py,
                mode "off_quad"), with this run's key.
The PS filter of pilot64.decide_batch is re-stated in ps_use() only to learn WHICH stands were decided (for the
per-kind split); every decision is pilot64.decide_batch's own, and ps_use() is asserted to agree with it on the
number of stands used and the symptom count, batch by batch.

Frozen design (predictions.md §1):
  pool       pilot64's D pool, keys "rm64" (the stands of #64's run): stand i has #64's start, pace and noise.
             Block A = stands 0..1999 (exactly #64's); block B = stands 2000..3999 (new stands, same key scheme).
  looks      four dated looks (three windows), interval 0.25 x the stand's pace, blur 0.01 Gaussian in
             (height, departure), azimuth exact (pilot64.blurred, noise key rm64|noise|D|i|0.01: the same noise
             for a stand whatever its kind and the truth).
  checks     pilot64.decide_batch(family "PS", ablation "all", check sigma 1.25 x 0.01): sign test, zone,
             W, then M, G1, G2 stand by stand; at least k_min(N) = 3 stands must pass; only they are pooled.
  arms       timed (per-stand fitted rate, governing) and route-only (W-033), pooled sums.
  N          20 and 40; batch t at size N holds stands t*N .. t*N+N-1 (nested, #64 design B).
  truths     tent, sector, sweep: the drawing the movers follow.
  kinds      (a) own-target settlers. d*_i = U(0.1, 0.5) (own55's range), key mx74|dstar|i; H_X = the point of
                 drawing X's route from stand i's start where departure first reaches d*_i (target_point).
                 chord_truth   straight settle toward H_X, X = the truth: look k = H + (P0 - H) 0.6^k (#55 own_chord)
                 route_truth   the rule's own motion under X = the truth at the stand's pace, held at H_X once
                               departure reaches d*_i (#55 own_route)
                 chord_random  straight settle (0.6 per look) toward a target placed at random inward and
                               downward in the (axis distance, height) plane, off every route (the #55 reviewer's
                               off_quad; key mx74|offquad|i); the same whatever the truth
                 route_random  the rule's own motion under a drawing Y_i drawn uniformly at random per stand
                               (key mx74|rdraw|i), held at H_Y; the same whatever the truth
             (b) decel        #43 v4's slowing straight drift (pilot64.adversary_world "decel_dd"): first step 0.06
                               along (1, 1) in (axis distance, height), x 0.6 per look
  fractions  0, 25, 50, 75, 100% of the batch's N slots are of the kind; the slots are the first m of a
             permutation keyed mx74|slots|N|t (truth- and kind-free; nested in m). A settler or drifter in slot i
             is built from stand i's own start and keeps stand i's pace and noise (paired with the mover it
             replaces). Fraction 0 is the pure-mover population, shared by all kinds.
  symptom    per decided stand: its own timed answer differs from its own route-only answer (pilot64's count).
             Never used to remove a stand.
  flag rule  (declared, predictions.md §2) R_s: a named batch is flagged iff P(Binomial(K, 0.08) >= s) <= 0.01,
             K = decided stands, s = those showing the symptom. R_p (secondary): the pooled timed and pooled
             route-only answers differ. Reported two ways: separation (per truth, predictions.md §2) and the
             coverage of wrong answers (the share of wrong named batches that carry a flag, pooled over truths).

Gate (before anything is interpreted): block A at fraction 0 must reproduce #64's rows
D|gauss|0.01|n3|x1.25|PS|all|N20 and |N40 exactly (named, timed and route confusion, decided stands, symptom
count and pooled disagreement per truth), read from #64's results.json (blob printed).

Order, budget and stops: block A, then block B. One job per stand computes, in this order, the stand's mover
records, its three targets and every kind's worlds, and scores them all (so no kind can survive a cut that
another does not). A wall cap of 35 minutes from process start stops dispatch. A cut in block A: the run is
INCOMPLETE and no rate is computed. A cut in block B: block B is dropped whole and every table uses block A only
(declared before the run; the choice depends on the wall clock only, never on any result). The gate is computed
on block A only. 4 workers at most.

Usage (from an EMPTY working directory; spawned workers put the cwd first on their import path):
  /usr/bin/python3 -u mixed74.py plan [CACHE] [WORKERS]   # noise-free planning, keys plan74 (pre-predictions)
  /usr/bin/python3 -u mixed74.py run  [CACHE] [WORKERS]   # the pilot; results74.json beside this file
CACHE defaults to records/runs/20261027-ident-test-v5/work/sector_cache.json (git hash-object 5ec09901ab51...).
Standard library only (/usr/bin/python3 3.9).
"""
from __future__ import annotations

import hashlib
import json
import math
import multiprocessing as mp
import os
import random
import subprocess
import sys
import time

T_START = time.time()
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
V2 = os.path.join(ROOT, "records", "runs", "20261027-real-motion-scope-v2")
OWN = os.path.join(ROOT, "records", "runs", "20261027-own-target-pilot")
sys.path.insert(0, V2)
sys.path.insert(0, OWN)
import pilot64 as P  # noqa: E402
import own_target_pilot as O  # noqa: E402

T, lik, D = P.T, P.lik, P.D
DEFAULT_CACHE = P.DEFAULT_CACHE
CACHE_BLOB = P.CACHE_BLOB
PREDICTIONS = os.path.join(HERE, "predictions.md")
RESULTS64 = os.path.join(V2, "results.json")

PREFIX = "rm64"
SIGMA = 0.01
SC = 1.25 * SIGMA
NW = 3
NS = (20, 40)
FRACS = (0.0, 0.25, 0.5, 0.75, 1.0)
KINDS = ("chord_truth", "chord_random", "route_truth", "route_random", "decel")
BLOCKS = ((0, 2000), (2000, 4000))
WALL_CAP = 35 * 60.0
P0_FLAG = 0.08
ALPHA_FLAG = 0.01
Q_CHORD = 0.6
MIN_NAMED = 10
LABEL64 = "D|gauss|0.01|n3|x1.25|PS|all"


# ---- copied functions (one change each, marked) ---------------------------------------------------------------

def target_point(i, x, start, ds):
    """COPY of own_target_pilot.target; CHANGE: the explicit start (pilot64's D start of stand i) is passed to
    generate_flow_world. Returns (H_X, crossing rule time or None, records used)."""
    from obelisk.cells import Configuration
    from obelisk.flow import FlowCell, FlowSetting
    from obelisk.worlds.flow_world import generate_flow_world
    r, th, h = start
    nrec = 26
    while True:
        w = generate_flow_world(seed=i, n_cells=1, n_records=nrec, interval=T.DT, setting=FlowSetting(drawing=x),
                                start=Configuration([FlowCell("c1", r * math.cos(th), r * math.sin(th), h).to_cell()]))
        path = list(w.trajectory.values())[0]
        if path[0][4] <= ds:
            rec0 = (path[0][1], path[0][2], path[0][3])
            return rec0, None, nrec
        for a, b in zip(path, path[1:]):
            if b[4] <= ds:
                f = (a[4] - ds) / (a[4] - b[4])
                hx = tuple(a[k] + f * (b[k] - a[k]) for k in (1, 2, 3))
                return hx, a[0] + f * (b[0] - a[0]), nrec
        if nrec >= 1601:
            raise RuntimeError(f"stand {i} {x}: departure {ds} not reached in {nrec} records")
        nrec = 2 * nrec - 1


def off_quad(rec0, key):
    """COPY of the #55 reviewer's off_target, mode "off_quad" (review-probe-offroute.py); CHANGE: the key."""
    rng = random.Random(key)
    r0, th, h0 = lik.to_rh(rec0)
    for _ in range(200000):
        L = rng.uniform(0.1, 0.6)
        phi = rng.uniform(0, 2 * math.pi)
        dr, dh = L * math.cos(phi), L * math.sin(phi)
        if not (dr < 0 and dh < 0):
            continue
        dep0 = r0 - (1 - h0)
        Lmax = (dep0 - 0.03) / (abs(math.cos(phi)) + abs(math.sin(phi)))
        if Lmax < 0.02:
            continue
        L = min(L, Lmax)
        dr, dh = L * math.cos(phi), L * math.sin(phi)
        r, h = r0 + dr, h0 + dh
        dep = r - (1 - h)
        if r > 0.05 and 0.05 < h < 1.85 and dep > 0.03:
            return lik.to_xyz(r, th, h), phi
    return None, None   # no inward-and-downward target exists (start too close to the surface): stays put


# ---- one stand -----------------------------------------------------------------------------------------------

def dstar(i):
    return random.Random(f"mx74|dstar|{i}").uniform(*O.DSTAR_RANGE)


def rdraw(i):
    return random.Random(f"mx74|rdraw|{i}").choice(D)


def stand_job(args):
    """Mover records (pilot64.gen_job), targets, every kind's worlds, all scored at blur sigma (pilot64.score_job).
    Returns everything the tallies need for stand i."""
    prefix, i, sigma = args
    pool, _, g = P.gen_job((prefix, "D", i))
    recs = g["recs"]
    mv = P.score_job(("main", prefix, "D", i, sigma, "gauss", recs, NW))[5]
    r, th, h, pace, _ = P.stand_start(prefix, "D", i)
    ds = dstar(i)
    worlds, info = {}, {"dstar": ds, "dep0": g["dep0"], "h0": g["h0"], "pace": pace, "held_at": {}, "nrec": {}}
    for x in D:
        hx, tc, nrec = target_point(i, x, (r, th, h), ds)
        info["nrec"][x] = nrec
        worlds["chord_truth|" + x] = O.chord_world(recs[x][0], hx, Q_CHORD)[: NW + 1]
        rw = O.route_world(recs[x][: NW + 1], hx, ds)
        held = [k for k in range(NW + 1) if rw[k] != recs[x][k]]
        info["held_at"][x] = held[0] if held else None
        if held:
            worlds["route_truth|" + x] = rw
    tq, phi = off_quad(recs["tent"][0], f"mx74|offquad|{i}")
    info["offquad_phi"] = phi
    worlds["chord_random"] = O.chord_world(recs["tent"][0], tq if tq else recs["tent"][0], Q_CHORD)[: NW + 1]
    worlds["decel"] = P.adversary_world("decel_dd", recs["tent"][0])
    adv = P.score_job(("adv", prefix, "D", i, sigma, "gauss", worlds, NW))[5]
    for x in D:   # a route settler that is not held within the four looks IS the mover: same records, same noise
        if "route_truth|" + x not in adv:
            adv["route_truth|" + x] = mv[x]
    info["rdraw"] = rdraw(i)
    return i, mv, adv, info


# ---- per-stand quantities and the batch tally --------------------------------------------------------------------

def stats_for(i, mv, adv, info, sc=SC):
    s = {"mover": {x: P.stand_stats(mv[x], NW, sc, "gauss") for x in D}}
    s["chord_truth"] = {x: P.stand_stats(adv["chord_truth|" + x], NW, sc, "gauss") for x in D}
    s["route_truth"] = {x: P.stand_stats(adv["route_truth|" + x], NW, sc, "gauss") for x in D}
    cr = P.stand_stats(adv["chord_random"], NW, sc, "gauss")
    de = P.stand_stats(adv["decel"], NW, sc, "gauss")
    s["chord_random"] = {x: cr for x in D}
    s["decel"] = {x: de for x in D}
    s["route_random"] = {x: s["route_truth"][info["rdraw"]] for x in D}
    return s


def ps_pass(s, n=NW):
    """pilot64.decide_batch's per-stand PS test (zone, W, M, G1, G2), re-stated to learn which stands pass."""
    if s["h0"] < P.Z_H or s["nw"] == 0:
        return False
    if s["m"] <= P.chi2_99(2):
        return False
    if s["sse"] <= P.chi2_99(2 * (n + 1) - 4):
        return False
    return s["best"] / (6.0 * s["nw"]) / (SC * SC) < s["sse"] / (2 * (n + 1) - 4)


def stand_answers(s, key, j):
    return P.argmin3(s["fits"], f"{key}|st{j}|t"), P.argmin3(s["routes"], f"{key}|st{j}|r")


def flag_rs(K, s):
    return K > 0 and P.binom_upper(K, s, P0_FLAG) <= ALPHA_FLAG


def slots(N, t, m):
    perm = list(range(N))
    random.Random(f"mx74|slots|{N}|{t}").shuffle(perm)
    return set(perm[:m])


def tally(st, stands, N, kind, frac, truth):
    nb = len(stands) // N
    m = round(frac * N)
    res = {"batches": nb, "named": 0, "conf_t": [0, 0, 0], "conf_r": [0, 0, 0], "wrong_t": 0, "wrong_r": 0,
           "reasons": {}, "used_mover": 0, "used_kind": 0, "sym_mover": 0, "sym_kind": 0, "pooled_dis": 0,
           "flag_rs": 0, "flag_rp": 0, "flag_rs_wrong": 0, "flag_rp_wrong": 0}
    ti = D.index(truth)
    for t in range(nb):
        idx = stands[t * N:(t + 1) * N]
        sl = slots(N, t, m)
        lab = [("kind" if j in sl else "mover") for j in range(N)]
        sts = [st[i][kind if lab[j] == "kind" else "mover"][truth] for j, i in enumerate(idx)]
        key = f"{PREFIX}|tie|{LABEL64}|{N}|{t}"
        oc, it, ir, inf = P.decide_batch(sts, NW, SC, "gauss", "PS", "all", N, key)
        res["reasons"][oc] = res["reasons"].get(oc, 0) + 1
        if oc != "named":
            continue
        use = [(s, lab[j]) for j, s in enumerate(sts) if ps_pass(s)]
        dis = {"mover": 0, "kind": 0}
        cnt = {"mover": 0, "kind": 0}
        for j, (s, lb) in enumerate(use):
            a_t, a_r = stand_answers(s, key, j)
            dis[lb] += a_t != a_r
            cnt[lb] += 1
        assert len(use) == inf["used"] and dis["mover"] + dis["kind"] == inf["disagree"], (kind, frac, truth, N, t)
        res["named"] += 1
        res["conf_t"][it] += 1
        res["conf_r"][ir] += 1
        wt, wr = it != ti, ir != ti
        res["wrong_t"] += wt
        res["wrong_r"] += wr
        res["used_mover"] += cnt["mover"]
        res["used_kind"] += cnt["kind"]
        res["sym_mover"] += dis["mover"]
        res["sym_kind"] += dis["kind"]
        res["pooled_dis"] += it != ir
        fs = flag_rs(len(use), inf["disagree"])
        fp = it != ir
        res["flag_rs"] += fs
        res["flag_rp"] += fp
        res["flag_rs_wrong"] += fs and wt
        res["flag_rp_wrong"] += fp and wt
    return res


def stand_table(st, stands, kind):
    """Per truth: share of the kind's stands passing PS on their own, and among them the 3x3 of own timed and
    own route answers (named drawing), and the symptom share."""
    out = {}
    for x in D:
        passed, tt, rr, sym = 0, [0, 0, 0], [0, 0, 0], 0
        for i in stands:
            s = st[i][kind][x]
            if not ps_pass(s):
                continue
            passed += 1
            a_t, a_r = stand_answers(s, f"mx74|stand|{kind}|{x}|{i}", 0)
            tt[a_t] += 1
            rr[a_r] += 1
            sym += a_t != a_r
        out[x] = {"stands": len(stands), "pass": passed, "timed": tt, "route": rr, "symptom": sym}
    return out


# ---- separation verdict and its adversarial self-test -----------------------------------------------------------

def separates(pure, mixed):
    """pure, mixed: per truth (named, flagged). Separates iff under EACH truth: pure flagged <= 5% of named, and
    mixed flagged >= 80% of named with at least MIN_NAMED named. Returns 'yes', 'no' or 'too few named'."""
    for x in D:
        nm, fl = pure[x]
        if nm == 0 or fl > 0.05 * nm:
            return "no"
    few = False
    for x in D:
        nm, fl = mixed[x]
        if nm < MIN_NAMED:
            few = True
            continue
        if fl < 0.8 * nm:
            return "no"
    return "too few named" if few else "yes"


def sep_selftest():
    good = {x: (100, 1) for x in D}
    cases = {"flags every batch, pure movers too": ({x: (100, 100) for x in D}, {x: (100, 100) for x in D}, "no"),
             "flags nothing": (good, {x: (100, 0) for x in D}, "no"),
             "flags the mixed batches under the tent only": (good, {"tent": (100, 100), "sector": (100, 0),
                                                                    "sweep": (100, 0)}, "no"),
             "flags 79% under one truth": (good, {"tent": (100, 79), "sector": (100, 100), "sweep": (100, 100)}, "no"),
             "pure movers flagged 6% under one truth": ({"tent": (100, 6), "sector": (100, 0), "sweep": (100, 0)},
                                                        {x: (100, 100) for x in D}, "no"),
             "mixed named only 5 times under one truth": (good, {"tent": (5, 5), "sector": (100, 100),
                                                                 "sweep": (100, 100)}, "too few named"),
             "90% flagged under each truth, pure 1%": (good, {x: (100, 90) for x in D}, "yes")}
    out, ok = [], True
    for name, (pu, mi, want) in cases.items():
        got = separates(pu, mi)
        ok = ok and got == want
        out.append(f"  separation self-test: {name}: {got} (required {want}){'' if got == want else '  FAILED'}")
    return out, ok


# ---- provenance ---------------------------------------------------------------------------------------------------

def git(*args):
    return subprocess.run(["git", "-C", ROOT, *args], capture_output=True, text=True).stdout.strip()


def preamble(cache, mode):
    ph = hashlib.sha256(open(PREDICTIONS, "rb").read()).hexdigest() if os.path.exists(PREDICTIONS) else "MISSING"
    pc = git("log", "-1", "--format=%H %cI", "--", os.path.relpath(PREDICTIONS, ROOT))
    lines = [f"mixed74 (tracker #74) mode {mode}; HEAD {git('rev-parse', 'HEAD')}; predictions.md sha256 {ph}; "
             f"predictions last committed: {pc or 'NOT COMMITTED'}; cwd {os.getcwd()}",
             f"interpreter {sys.executable} {'.'.join(map(str, sys.version_info[:3]))}; this file blob "
             f"{P.blob_id(os.path.abspath(__file__))}"]
    for p in (os.path.join(V2, "pilot64.py"), os.path.join(OWN, "own_target_pilot.py"), RESULTS64,
              os.path.join(P.SCOPE1, "timescale_check.py"), os.path.join(P.SCOPE1, "timescale_check_v2.py"),
              os.path.join(P.SCOPE1, "timescale_check_v4.py"),
              os.path.join(ROOT, "records", "runs", "20261024-ident-protocol", "lik.py")):
        lines.append(f"  input {os.path.relpath(p, ROOT)} blob {P.blob_id(p)}")
    for name in ("flow.py", "regions.py", "polar.py", "cells.py", "geometry.py", "worlds/flow_world.py"):
        p = os.path.join(ROOT, "package", "src", "obelisk", name)
        lines.append(f"  package/src/obelisk/{name} blob {P.blob_id(p)}")
    import obelisk.flow
    lines.append(f"  obelisk.flow resolves to {os.path.realpath(obelisk.flow.__file__)}")
    got = git("hash-object", cache) if os.path.exists(cache) else "MISSING"
    lines.append(f"  sector cache {cache} git hash-object {got}{'' if got == CACHE_BLOB else '  != ' + CACHE_BLOB}")
    dirty = git("status", "--porcelain", "--", os.path.relpath(HERE, ROOT), os.path.relpath(V2, ROOT),
                os.path.relpath(OWN, ROOT), os.path.relpath(P.SCOPE1, ROOT), "package/src")
    lines.append("  uncommitted in the inputs and the run folder: " + (dirty.replace("\n", "; ") if dirty else "none"))
    return lines, got == CACHE_BLOB


# ---- run ------------------------------------------------------------------------------------------------------------

def main_run(cache, workers):
    if workers > 4:
        raise SystemExit("budget: at most 4 workers (tracker #74)")
    pre, cache_ok = preamble(cache, "run")
    for line in pre:
        print(line, flush=True)
    if not cache_ok:
        print("STOP: sector cache hash differs")
        return 2
    sl, s_ok = sep_selftest()
    for line in sl:
        print(line, flush=True)
    if not s_ok:
        print("STOP: the separation verdict failed its adversarial self-test")
        return 3
    data = {}
    blocks_done = []
    cut = None
    with mp.Pool(workers, initializer=T._init, initargs=(cache,)) as pool:
        for bi, (a, b) in enumerate(BLOCKS):
            t0 = time.time()
            got = {}
            for res in pool.imap(stand_job, [(PREFIX, i, SIGMA) for i in range(a, b)], chunksize=4):
                got[res[0]] = res[1:]
                if WALL_CAP - (time.time() - T_START) <= 0:
                    cut = f"block {'AB'[bi]} after {len(got)}/{b - a} stands"
                    break
            if cut:
                print(f"[cap] wall cap reached in {cut}; this block is dropped whole", flush=True)
                break
            data.update(got)
            blocks_done.append((a, b))
            print(f"[stage] block {'AB'[bi]}: stands {a}..{b - 1}, {time.time() - t0:.1f} s wall "
                  f"(process +{time.time() - T_START:.0f} s)", flush=True)
            if WALL_CAP - (time.time() - T_START) <= 0:
                cut = "after block A" if bi == 0 else None
                if cut:
                    print("[cap] wall cap reached after block A; block B not started", flush=True)
                break
    results = {"tracker": "#74", "preamble": pre, "blocks_done": blocks_done, "cut": cut}
    if not blocks_done:
        results["status"] = "INCOMPLETE: block A was cut; no rate is computed"
        print(results["status"])
        json.dump(results, open(os.path.join(HERE, "results74.json"), "w"), indent=1)
        return 4
    stands = sorted(data)
    st = {i: stats_for(i, *data[i]) for i in stands}
    print(f"stats done (+{time.time() - T_START:.0f} s); stands used {len(stands)}", flush=True)

    # ---- gate: block A at fraction 0 reproduces #64 ----
    r64 = json.load(open(RESULTS64))
    gate_lines, gate_ok = [], True
    blockA = list(range(*BLOCKS[0]))
    for N in NS:
        ref = r64["main"][f"{LABEL64}|N{N}"]["tally"]
        for x in D:
            got = tally(st, blockA, N, "decel", 0.0, x)
            mine = (got["named"], got["conf_t"], got["conf_r"], got["used_mover"], got["sym_mover"], got["pooled_dis"])
            theirs = (ref[x]["named"], ref[x]["conf_t"], ref[x]["conf_r"], ref[x]["used"], ref[x]["disagree"],
                      ref[x]["pooled_disagree"])
            same = mine == theirs
            gate_ok = gate_ok and same
            gate_lines.append(f"  gate N{N} {x}: mine {mine} #64 {theirs} {'same' if same else 'DIFFERENT'}")
    for line in gate_lines:
        print(line, flush=True)
    print("GATE " + ("PASS" if gate_ok else "FAILED: nothing below is interpreted"), flush=True)
    results["gate"] = {"pass": gate_ok, "lines": gate_lines}

    # ---- stand-level descriptives ----
    desc = {"held_at": {x: [0] * (NW + 2) for x in D}, "still_chord": 0, "offquad_none": 0}
    for i in stands:
        info = data[i][2]
        if info["dstar"] >= info["dep0"]:
            desc["still_chord"] += 1
        if info["offquad_phi"] is None:
            desc["offquad_none"] += 1
        for x in D:
            k = info["held_at"][x]
            desc["held_at"][x][NW + 1 if k is None else k] += 1
    results["desc"] = desc
    results["stand"] = {k: stand_table(st, stands, k) for k in ("mover",) + KINDS}

    # ---- the population tallies ----
    main = {}
    for N in NS:
        for kind in KINDS:
            for f in FRACS:
                for x in D:
                    main[f"N{N}|{kind}|{f}|{x}"] = tally(st, stands, N, kind, f, x)
    results["main"] = main

    # ---- separation and the deciding fraction ----
    sep, decide = {}, {}
    for N in NS:
        pure_s = {x: (main[f"N{N}|decel|0.0|{x}"]["named"], main[f"N{N}|decel|0.0|{x}"]["flag_rs"]) for x in D}
        pure_p = {x: (main[f"N{N}|decel|0.0|{x}"]["named"], main[f"N{N}|decel|0.0|{x}"]["flag_rp"]) for x in D}
        for kind in KINDS:
            for f in FRACS[1:]:
                mix_s = {x: (main[f"N{N}|{kind}|{f}|{x}"]["named"], main[f"N{N}|{kind}|{f}|{x}"]["flag_rs"]) for x in D}
                mix_p = {x: (main[f"N{N}|{kind}|{f}|{x}"]["named"], main[f"N{N}|{kind}|{f}|{x}"]["flag_rp"]) for x in D}
                sep[f"N{N}|{kind}|{f}"] = {"R_s": separates(pure_s, mix_s), "R_p": separates(pure_p, mix_p)}
            for x in D:
                first5 = first50 = None
                for f in FRACS:
                    r = main[f"N{N}|{kind}|{f}|{x}"]
                    if r["named"] < MIN_NAMED:
                        continue
                    e = r["wrong_t"] / r["named"]
                    if first5 is None and e > 0.05:
                        first5 = f
                    if first50 is None and e > 0.5:
                        first50 = f
                decide[f"N{N}|{kind}|{x}"] = {"bends": first5, "decides": first50}
    cover = {}
    for N in NS:
        for kind in KINDS:
            for f in FRACS:
                rs = [main[f"N{N}|{kind}|{f}|{x}"] for x in D]
                w = sum(r["wrong_t"] for r in rs)
                cover[f"N{N}|{kind}|{f}"] = {"wrong": w, "named": sum(r["named"] for r in rs),
                                             "R_s": sum(r["flag_rs_wrong"] for r in rs),
                                             "R_p": sum(r["flag_rp_wrong"] for r in rs),
                                             "flag_rs": sum(r["flag_rs"] for r in rs),
                                             "flag_rp": sum(r["flag_rp"] for r in rs)}
    results["separation"] = sep
    results["decide"] = decide
    results["cover"] = cover
    results["wall_s"] = time.time() - T_START
    with open(os.path.join(HERE, "results74.json"), "w") as fh:
        json.dump(results, fh, indent=1, sort_keys=True)
    print_summary(results)
    return 0


def pct(a, b):
    return f"{100.0 * a / b:.0f}" if b else "-"


def print_summary(res):
    print("\nStand descriptives: route settlers first held at look k (k = 0..3, 4 = not held within the looks), "
          "per drawing: " + json.dumps(res["desc"]["held_at"]) +
          f"; chord settlers already at their target (do not move): {res['desc']['still_chord']}; "
          f"chord_random with no inward-downward target: {res['desc']['offquad_none']}")
    print("\nPer stand, on its own (PS pass; among passing stands, own timed answer t/s/w, own route answer t/s/w, "
          "symptom):")
    for k, tab in res["stand"].items():
        print(f"  {k:13s} " + " | ".join(
            f"{x}: pass {v['pass']}/{v['stands']}, timed {'/'.join(map(str, v['timed']))}, route "
            f"{'/'.join(map(str, v['route']))}, symptom {v['symptom']} ({pct(v['symptom'], v['pass'])}%)"
            for x, v in tab.items()))
    print("\nPopulations (per truth: named/batches; timed named t/s/w; timed error %; route error %; decided "
          "movers+kind per named batch; symptom movers/kind; flags R_s, R_p among named; flags among wrong):")
    for k, r in res["main"].items():
        nm = r["named"]
        print(f"  {k:30s} {nm}/{r['batches']}  t {'/'.join(map(str, r['conf_t']))}  et {pct(r['wrong_t'], nm)}  "
              f"er {pct(r['wrong_r'], nm)}  dec {r['used_mover'] / nm if nm else 0:.1f}+{r['used_kind'] / nm if nm else 0:.1f}"
              f"  sym {r['sym_mover']}/{r['used_mover']} {r['sym_kind']}/{r['used_kind']}  Rs {r['flag_rs']} Rp "
              f"{r['flag_rp']}  wrong-flagged Rs {r['flag_rs_wrong']}/{r['wrong_t']} Rp {r['flag_rp_wrong']}/{r['wrong_t']}"
              f"  reasons {json.dumps(r['reasons'], sort_keys=True)}")
    print("\nSeparation (R_s / R_p) by N, kind, fraction:")
    for k, v in res["separation"].items():
        print(f"  {k:28s} R_s {v['R_s']:14s} R_p {v['R_p']}")
    print("\nCoverage of wrong answers (pooled over truths): wrong named batches, of them flagged by R_s and by R_p; "
          "all named batches flagged by R_s and by R_p:")
    for k, v in res["cover"].items():
        print(f"  {k:28s} wrong {v['wrong']}/{v['named']}  R_s {v['R_s']} ({pct(v['R_s'], v['wrong'])}%)  "
              f"R_p {v['R_p']} ({pct(v['R_p'], v['wrong'])}%)  | flagged among named R_s {v['flag_rs']} R_p {v['flag_rp']}")
    print("\nFraction at which the timed error first exceeds 5% (bends) and 50% (decides), per truth:")
    for k, v in res["decide"].items():
        print(f"  {k:28s} bends {v['bends']}  decides {v['decides']}")
    print(f"\nwall {res['wall_s']:.1f} s (process)")


# ---- planning (noise-free; keys plan74; no blurred record is scored by any flow call) --------------------------

def main_plan(cache, workers, n_plan=150, draws=200, trials=400):
    pre, _ = preamble(cache, "plan")
    for line in pre:
        print(line, flush=True)
    with mp.Pool(workers, initializer=T._init, initargs=(cache,)) as pool:
        got = {r[0]: r[1:] for r in pool.imap(stand_job, [("plan74", i, 0.0) for i in range(n_plan)], chunksize=4)}
    print(f"noise-free planning: {n_plan} stands (keys plan74), wall {time.time() - T_START:.1f} s "
          f"({(time.time() - T_START) / n_plan:.2f} s per stand with {workers} workers)", flush=True)
    rng = random.Random("plan74|mc")
    full = (1 << NW) - 1
    base = {"tent": 0.0754, "sector": 0.0156, "sweep": 0.0548}   # #64's measured per-truth symptom rate
    rows = {}
    for i, (mv, adv, info) in got.items():
        recsets = {"mover": {x: mv[x] for x in D},
                   "chord_truth": {x: adv["chord_truth|" + x] for x in D},
                   "route_truth": {x: adv["route_truth|" + x] for x in D},
                   "chord_random": {x: adv["chord_random"] for x in D},
                   "decel": {x: adv["decel"] for x in D}}
        recsets["route_random"] = {x: recsets["route_truth"][info["rdraw"]] for x in D}
        row = {}
        for kind, rs in recsets.items():
            row[kind] = {}
            for x in D:
                rec = rs[x]
                fits = [rec["fit"][y][full] for y in range(3)]
                routes = [sum(rec["route"][y]) for y in range(3)]
                pts = [P.hd(p) for p in rec["looks"]]
                lam = P.line_sse_hd(pts) / (SIGMA * SIGMA)
                pass_n = 0
                for _ in range(draws):
                    noisy = [(a + rng.gauss(0, SIGMA), b + rng.gauss(0, SIGMA)) for a, b in pts]
                    kw = any(noisy[w][0] > 3 * SC and noisy[w][1] > 3 * SC for w in range(NW))
                    m = ((noisy[NW][0] - noisy[0][0]) ** 2 + (noisy[NW][1] - noisy[0][1]) ** 2) / (2 * SC * SC)
                    s2 = P.line_sse_hd(noisy) / (SC * SC)
                    pass_n += kw and m > P.chi2_99(2) and s2 > P.chi2_99(2 * (NW + 1) - 4)
                row[kind][x] = {"fits": fits, "routes": routes, "lam": lam, "p": pass_n / draws,
                                "t": min(range(3), key=lambda y: fits[y]), "r": min(range(3), key=lambda y: routes[y])}
        rows[i] = row
    ids = sorted(rows)
    held = {x: [0] * (NW + 2) for x in D}
    for i, (mv, adv, info) in got.items():
        for x in D:
            k = info["held_at"][x]
            held[x][NW + 1 if k is None else k] += 1
    still = sum(1 for _, _, info in got.values() if info["dstar"] >= info["dep0"])
    print(f"route settlers first held at look k = 0..3 (4 = not held within the four looks): {json.dumps(held)}; "
          f"chord settlers already at their target: {still}/{len(got)}")
    print("\nPlanning, per stand noise-free (mean pass prob of W, M, G1 at 0.01 x1.25 [G2 not modelled]; median G1 "
          "noncentrality; among all stands, noise-free own timed answer t/s/w, route answer t/s/w, symptom share):")
    for kind in ("mover",) + KINDS:
        parts = []
        for x in D:
            v = [rows[i][kind][x] for i in ids]
            pm = sum(z["p"] for z in v) / len(v)
            lam = sorted(z["lam"] for z in v)[len(v) // 2]
            tt = [sum(1 for z in v if z["t"] == y) for y in range(3)]
            rr = [sum(1 for z in v if z["r"] == y) for y in range(3)]
            wsym = sum(z["p"] * (z["t"] != z["r"]) for z in v) / max(1e-9, sum(z["p"] for z in v))
            parts.append(f"{x}: pass {100 * pm:.0f}%, lam {lam:.0f}, t {'/'.join(map(str, tt))}, "
                         f"r {'/'.join(map(str, rr))}, sym(pass-weighted) {100 * wsym:.0f}%")
        print(f"  {kind:13s} " + " | ".join(parts))
    print("\nPlanning, pooled model (noise-free pooled argmin over stands that pass by their MC probability; mover "
          "symptom drawn at #64's per-truth rate, settler symptom = its noise-free disagreement; R_s flag):")
    plan = {}
    for N in NS:
        for kind in KINDS:
            for f in FRACS:
                m = round(f * N)
                parts = []
                for ti, x in enumerate(D):
                    named = wrong = wrong_r = flag = flag_p = cov_s = cov_p = 0
                    conf = [0, 0, 0]
                    for _ in range(trials):
                        b = [rows[ids[rng.randrange(len(ids))]] for _ in range(N)]
                        use = []
                        for j, rw in enumerate(b):
                            z = rw[kind][x] if j < m else rw["mover"][x]
                            if rng.random() < z["p"]:
                                use.append((z, j < m))
                        if len(use) < 3:
                            continue
                        named += 1
                        tsum = [sum(z["fits"][y] for z, _ in use) for y in range(3)]
                        rsum = [sum(z["routes"][y] for z, _ in use) for y in range(3)]
                        it = min(range(3), key=lambda y: tsum[y])
                        ir = min(range(3), key=lambda y: rsum[y])
                        conf[it] += 1
                        wrong += it != ti
                        wrong_r += ir != ti
                        s = sum((z["t"] != z["r"]) if k else (rng.random() < base[x]) for z, k in use)
                        fs = flag_rs(len(use), s)
                        flag += fs
                        flag_p += it != ir
                        cov_s += fs and it != ti
                        cov_p += it != ir and it != ti
                    parts.append(f"{x}: named {pct(named, trials)}% t {'/'.join(map(str, conf))} et {pct(wrong, named)} "
                                 f"er {pct(wrong_r, named)} Rs {pct(flag, named)} Rp {pct(flag_p, named)} "
                                 f"wrong-flagged Rs/Rp {cov_s}/{cov_p} of {wrong}")
                    plan[f"N{N}|{kind}|{f}|{x}"] = {"named": named, "conf": conf, "wrong": wrong, "wrong_r": wrong_r,
                                                    "flag": flag, "flag_p": flag_p, "cov_s": cov_s, "cov_p": cov_p,
                                                    "trials": trials}
                print(f"  N{N} {kind:13s} {f:4.2f}  " + " | ".join(parts), flush=True)
    plan["tracker"] = "#74"
    with open(os.path.join(HERE, "plan74.json"), "w") as fh:
        json.dump(plan, fh, indent=1, sort_keys=True)
    print(f"plan wall {time.time() - T_START:.1f} s")
    return 0


if __name__ == "__main__":
    mode = sys.argv[1]
    cache = sys.argv[2] if len(sys.argv) > 2 else DEFAULT_CACHE
    workers = int(sys.argv[3]) if len(sys.argv) > 3 else 4
    if workers > 4:
        raise SystemExit("budget: at most 4 workers (tracker #74)")
    sys.exit(main_plan(cache, workers) if mode == "plan" else main_run(cache, workers))
