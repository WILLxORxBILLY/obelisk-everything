# SPDX-License-Identifier: MIT
"""Neighbour map, stage 2 (tracker #56): completes points the first run left unrun. NOT pre-declared: written after the
run, at the head's request, to finish the sweep's threshold rows and the quadrature check. No new predictions; the
thresholds were predicted in predictions.md (N1, N7). Uses the committed nbmap.py unchanged (its job_full, setting,
grid keys and Runner), the same settings (max_step 0.01, T 0.25, gradient, tent/sweep quadrature z_sub 2 z_order 6
probes 12; sector defaults), 3 workers, a 20-minute cap. Outputs: out/stage2/ and stage2-output.txt.

    /usr/bin/python3 stage2.py run      # select from out/ (stage 1), run, then report
    /usr/bin/python3 stage2.py report   # stage 1 + stage 2 tables for the sweep and the quadrature check

Selection (exactly the first report's "unrun" definition: a screened grid point of the sweep, P0 at or over the
threshold, at an angle at or above the first run's FULL threshold angle, with no FULL run at the cheaper quadrature):
  Q   the three default-quadrature points stage S2e did not reach (same selection as S2e: the top-P0 point at 75 deg
      per drawing in {tent, sweep} and conversion, minus the one done), run first
  A   sweep, 120 deg, both conversions, P0 >= 0.003   (settles "below 0.003", and "below 0.01" under 0.25)
  B   sweep, 90 and 120 deg, conversion 0.10, P0 >= 0.01, not already in A   (settles "below 0.01" under 0.10)
"""
import gzip
import json
import os
import sys
import time

sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import nbmap  # noqa: E402  (committed script, unchanged; importing it runs nothing but its definitions)

OUT2 = os.path.join(HERE, "out", "stage2")
CAP_MIN = 20.0


def load1():
    scr = [r for r in nbmap.load("screen.jsonl.gz") if r["stage"] == "screen"]
    full = nbmap.load("full.jsonl.gz")
    return scr, full


def select(scr, full):
    low = {(r["key"], r["drawing"]) for r in full if r["stage"].startswith("S2") and r["quad"] == "low"}
    done_def = {(r["key"], r["drawing"]) for r in full if r["stage"] == "S2e"}
    scr_a = [r for r in scr if r["pt"]["ang"] in nbmap.ANG_A]
    q = []
    for d in ("tent", "sweep"):
        for conv in nbmap.CONVERSIONS:
            for pt in nbmap.top_by_p0(scr_a, d, conv, 75, 1):
                if (nbmap.key(pt), d) not in done_def:
                    q.append((pt, d, "default", "S2e-stage2"))
    a, b, seen = [], [], set()
    for r in sorted(scr, key=lambda r: (-r["p0"], r["key"])):
        if r["drawing"] != "sweep" or (r["key"], "sweep") in low:
            continue
        p = r["pt"]
        if p["ang"] == 120 and r["p0"] >= 0.003:
            a.append((p, "sweep", "low", "S3a")); seen.add(r["key"])
    for r in sorted(scr, key=lambda r: (-r["p0"], r["key"])):
        if r["drawing"] != "sweep" or (r["key"], "sweep") in low or r["key"] in seen:
            continue
        p = r["pt"]
        if p["conv"] == 0.10 and p["ang"] >= 90 and r["p0"] >= 0.01:
            b.append((p, "sweep", "low", "S3b"))
    return q, a, b


def run():
    head = nbmap.git("rev-parse", "HEAD")
    print("tracker #56 stage 2 (not pre-declared; completes unrun points only)")
    print("HEAD:", head)
    for f in ("nbmap.py", "stage2.py", "predictions.md"):
        p = os.path.join(HERE, f)
        print("%s blob %s; at HEAD: %s" % (f, nbmap.blob_id(p), nbmap.git("ls-tree", "HEAD", os.path.relpath(p, nbmap.ROOT)) or "(not at HEAD)"))
    print("package blobs:", json.dumps({f: nbmap.blob_id(os.path.join(nbmap.PKG, f)) for f in nbmap.PIN_FILES}))
    print("started:", time.strftime("%Y-%m-%d %H:%M:%S %Z"), "; cap", CAP_MIN, "min; workers", nbmap.MAX_WORKERS, flush=True)
    scr, full = load1()
    q, a, b = select(scr, full)
    print("selected: Q %d, A %d (A by conversion: %s), B %d" % (
        len(q), len(a), {c: sum(1 for t in a if t[0]["conv"] == c) for c in nbmap.CONVERSIONS}, len(b)), flush=True)
    os.makedirs(OUT2, exist_ok=True)
    runner = nbmap.Runner(CAP_MIN * 60.0, nbmap.MAX_WORKERS)
    with gzip.open(os.path.join(OUT2, "full.jsonl.gz"), "wt") as ff:
        try:
            runner.stage("Q default quadrature (3 points)", nbmap.job_full, q, ff)
            runner.stage("A sweep 120 deg, P0 >= 0.003", nbmap.job_full, a, ff)
            runner.stage("B sweep >= 90 deg conv 0.10, P0 >= 0.01", nbmap.job_full, b, ff)
        finally:
            runner.close()
            json.dump({"stages": runner.stage_log, "cut": runner.cut, "wall_s": round(time.time() - runner.t_start, 1),
                       "selected": {"Q": len(q), "A": len(a), "B": len(b)}, "HEAD": head,
                       "finished": time.strftime("%Y-%m-%d %H:%M:%S %Z")}, open(os.path.join(OUT2, "stages.json"), "w"), indent=1)
    print("STAGE 2 END: wall %.1f s; cut by cap: %s" % (time.time() - runner.t_start, runner.cut), flush=True)
    report()


def report():
    scr, full1 = load1()
    full2 = nbmap.load(os.path.join("stage2", "full.jsonl.gz"))
    st = json.load(open(os.path.join(OUT2, "stages.json")))
    print("\n==== STAGE 2 REPORT (tracker #56; declared synthetic law only, W-030) ====")
    for s in st["stages"]:
        print("  %-42s %-45s %4d of %4d  wall %6.1f s" % (s["stage"], s["status"], s["done"], s["tasks"], s["wall_s"]))
    low = [r for r in full1 + full2 if r["stage"].startswith("S") and r["quad"] == "low" and not r["stage"].startswith("S0")]
    low = [r for r in low if r["stage"] not in ("C1", "C2", "C3")]
    fmap = {(r["key"], r["drawing"]): r for r in low}
    smap = {(r["key"], r["drawing"]): r for r in scr}

    print("\n-- Quadrature check: default against z_sub 2, z_order 6, probes 12 (stage 1 S2e and stage 2) --")
    for r in [r for r in full1 + full2 if r["quad"] == "default"]:
        lo = fmap.get((r["key"], r["drawing"]))
        print("  %-6s %-30s default %.5f  low %s  difference %s  (%s)" % (
            r["drawing"], r["key"], r["full"], "%.5f" % lo["full"] if lo else "-",
            "%.1e" % abs(r["full"] - lo["full"]) if lo else "-", r["stage"]))

    print("\n-- Sweep, stage 2 runs: FULL against P0 --")
    s2 = [r for r in full2 if r["stage"] in ("S3a", "S3b")]
    for tag in ("S3a", "S3b"):
        rs = [r for r in s2 if r["stage"] == tag]
        if not rs:
            continue
        rat = sorted(r["full"] / smap[(r["key"], "sweep")]["p0"] for r in rs)
        print("  %s n %d: FULL max %.4f; FULL/P0 min %.2f median %.2f max %.2f; FULL >= 0.003: %d; FULL >= 0.01: %d; FULL > P0: %d" % (
            tag, len(rs), max(r["full"] for r in rs), rat[0], rat[len(rat) // 2], rat[-1],
            sum(r["full"] >= 0.003 for r in rs), sum(r["full"] >= 0.01 for r in rs),
            sum(r["full"] > smap[(r["key"], "sweep")]["p0"] for r in rs)))
    print("  top 5 stage-2 FULL:", "; ".join("%s %.4f (P0 %.4f)" % (r["key"], r["full"], smap[(r["key"], "sweep")]["p0"])
                                         for r in sorted(s2, key=lambda r: -r["full"])[:5]))

    print("\n-- Sweep threshold angles, stage 1 + stage 2 FULL runs (same definitions as the first report) --")
    for conv in nbmap.CONVERSIONS + (None,):
        for th in nbmap.THRESH:
            sel = lambda r: conv is None or r["pt"]["conv"] == conv  # noqa: E731
            fv = {}
            for r in low:
                if r["drawing"] == "sweep" and sel(r):
                    fv[r["pt"]["ang"]] = max(fv.get(r["pt"]["ang"], 0.0), r["full"])
            a_f = None
            for ang in sorted(nbmap.ANGLES, reverse=True):
                if fv.get(ang, 0.0) >= th:
                    break
                a_f = ang
            unrun = sum(1 for r in scr if r["drawing"] == "sweep" and sel(r) and a_f is not None and r["pt"]["ang"] >= a_f
                        and r["p0"] >= th and (r["key"], "sweep") not in fmap)
            print("  sweep conv %-4s < %.3f : FULL %s deg (unrun above it with P0 >= %.3f: %d); largest FULL at 90: %.4f, at 120: %.4f" % (
                "both" if conv is None else "%.2f" % conv, th, a_f, th, unrun, fv.get(90, 0.0), fv.get(120, 0.0)))
    nr = len([r for r in low if r["drawing"] == "sweep"])
    rat = sorted(r["full"] / smap[(r["key"], "sweep")]["p0"] for r in low if r["drawing"] == "sweep" and smap[(r["key"], "sweep")]["p0"] > 0)
    print("\n  all sweep FULL runs of grid points, stage 1 + 2: n %d; FULL/P0 min %.2f median %.2f max %.2f; FULL > P0: %d" % (
        nr, rat[0], rat[len(rat) // 2], rat[-1], sum(1 for x in rat if x > 1)))


if __name__ == "__main__":
    {"run": run, "report": report}.get(sys.argv[1] if len(sys.argv) > 1 else "report", report)()
