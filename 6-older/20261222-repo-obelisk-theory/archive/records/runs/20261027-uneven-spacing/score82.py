# SPDX-License-Identifier: MIT
"""Score tracker #82's results against its predictions, mechanically. Written while the run was in progress,
before results82.json existed; it re-derives every range with predtables82.py's own rules (imported) from
plan82.json and #78's results78.json, and compares. P2's false-rate ranges are copied from predictions.md §3.

Usage: /usr/bin/python3 -I score82.py > score-output.txt
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import predtables82 as PT  # noqa: E402

D = PT.D
FRACS = PT.FRACS
KINDS = PT.KINDS
P2 = {"E6": ((0, 3.5), (2.4, 6.4), (1.8, 5.8)), "H6": ((0, 3.4), (3.4, 7.4), (1.2, 5.2)),
      "M6": ((0, 2.9), (0, 9.3), (0, 2.9))}


def inr(v, r):
    return v is not None and r is not None and r[0] <= v <= r[1]


def main():
    plan = json.load(open(os.path.join(HERE, "plan82.json")))
    res = json.load(open(os.path.join(HERE, "results82.json")))
    r78 = json.load(open(PT.R78))
    n_run = len(res["blocks_done"]) and sum(b - a for a, b in res["blocks_done"])
    tally = {"held": 0, "missed": 0, "cf_missed": 0}
    misses = []

    def score(label, ok, cf=False):
        if ok:
            tally["held"] += 1
        else:
            tally["cf_missed" if cf else "missed"] += 1
            misses.append(f"{label}{' (cf)' if cf else ''}")

    print(f"tracker #82 score; run stands {n_run}; status {res['status']}")
    # P2 false rates
    for arm, rr in P2.items():
        for x, r in zip(D, rr):
            t = res["stand"][arm][f"mover|{x}"]
            v = 100.0 * t["sl"] / t["pass"] if t["pass"] else None
            cf = arm == "M6" and x == "sector"
            score(f"P2 {arm} false {x} {v and round(v, 2)} in {r}", inr(v, r), False)
            print(f"P2 {arm} {x}: {v if v is None else round(v, 2)} ({t['sl']}/{t['pass']}) range {r} "
                  f"{'held' if inr(v, r) else 'MISSED'}")
            if arm in ("E6", "H6"):
                score(f"P2 firm {arm} {x} <= 7.5", v is not None and v <= 7.5)
            if cf:
                score(f"P2 M6 sector <= 7.5", v is not None and v <= 7.5, True)
    for arm in ("A6", "A4", "R4"):
        for x in D:
            r = r78["stand"][arm][f"mover|{x}"]
            c = 100.0 * r["sl"] / r["pass"]
            rg = PT.rng_pp(c, r["pass"], PT.RUN_STANDS * r["pass"] / r["stands"])
            t = res["stand"][arm][f"mover|{x}"]
            v = 100.0 * t["sl"] / t["pass"] if t["pass"] else None
            score(f"P2 {arm} false {x}", inr(v, rg))
            print(f"P2 {arm} {x}: {v and round(v, 2)} range {rg} {'held' if inr(v, rg) else 'MISSED'}")
    # P3/P4 pass and catch, spacing arms
    for arm in ("E6", "H6", "M6"):
        for w, r in plan["stand"][arm].items():
            n = r["stands"]
            t = res["stand"][arm][w]
            p = 100.0 * r["pass"] / n
            pr = PT.rng_pp(p, n, PT.RUN_STANDS)
            vp = 100.0 * t["pass"] / t["stands"]
            score(f"P3 {arm} pass {w} {vp:.1f} in {pr}", inr(vp, pr))
            line = f"P3/P4 {arm} {w:14s} pass {vp:.1f} {pr} {'held' if inr(vp, pr) else 'MISSED'}"
            if not w.startswith("mover|") and r["pass"]:
                c = 100.0 * r["sl"] / r["pass"]
                cr = PT.rng_pp(c, r["pass"], PT.RUN_STANDS * r["pass"] / n)
                vc = 100.0 * t["sl"] / t["pass"] if t["pass"] else None
                score(f"P4 {arm} catch {w} {vc and round(vc, 1)} in {cr}", inr(vc, cr))
                line += f" | catch {vc if vc is None else round(vc, 1)} ({t['sl']}/{t['pass']}) {cr} " \
                        f"{'held' if inr(vc, cr) else 'MISSED'}"
            if w.startswith("route|"):
                for g in ("held13", "held45", "held_none"):
                    k, s = r[g]
                    if k:
                        gr = PT.rng_pp(100.0 * s / k, k, PT.RUN_STANDS * k / n)
                        kk, ss = t[g]
                        vg = 100.0 * ss / kk if kk else None
                        score(f"P4 {arm} {w} {g} {vg and round(vg, 1)} in {gr}", inr(vg, gr))
                        line += f" | {g} {vg if vg is None else round(vg, 1)} ({ss}/{kk}) {gr}"
            print(line)
    for arm in ("A6", "A4", "R4"):
        for w, r in r78["stand"][arm].items():
            if not r["pass"]:
                continue
            c = 100.0 * r["sl"] / r["pass"]
            cr = PT.rng_pp(c, r["pass"], PT.RUN_STANDS * r["pass"] / r["stands"])
            pr = PT.rng_pp(100.0 * r["pass"] / r["stands"], r["stands"], PT.RUN_STANDS)
            t = res["stand"][arm][w]
            vp = 100.0 * t["pass"] / t["stands"]
            vc = 100.0 * t["sl"] / t["pass"] if t["pass"] else None
            score(f"P3 {arm} pass {w}", inr(vp, pr))
            if not w.startswith("mover|"):
                score(f"P4 {arm} catch {w} {vc and round(vc, 1)} in {cr}", inr(vc, cr))
            print(f"P3/P4 {arm} {w:14s} pass {vp:.1f} {pr} catch {vc if vc is None else round(vc, 1)} {cr}")
    # P5/P11 groups: entries and kind verdicts (coin flips by predtables82's rule on the planning values)
    pop = plan["pop"]
    for arm, Ns in (("E6", (20, 40)), ("H6", (20, 40)), ("M6", (20, 40)), ("A6", (20, 40)),
                    ("A4|small", (5, 10)), ("R4|small", (5, 10)), ("A6|small", (5, 10))):
        a = arm.split("|")[0]
        for N in Ns:
            pure_cf = any(pop[f"{a}|N{N}|pure|0.0|{x}"]["flag_set"] > 0.03 * max(1, pop[f"{a}|N{N}|pure|0.0|{x}"]["named"])
                          for x in D)
            for kind in KINDS:
                cfs = []
                got_e = []
                for f in FRACS:
                    cells = [pop[f"{a}|N{N}|{kind}|{f}|{x}"] for x in D]
                    share = min((100.0 * c["flag_set"] / c["named"]) if c["named"] else 0.0 for c in cells)
                    named_run = [round(c["named"] * PT.RUN_BATCHES[N] / PT.PLAN_BATCHES) for c in cells]
                    cf = abs(share - 80.0) < 10.0 or min(named_run) < 15 or pure_cf
                    pred = plan["verdicts"][arm]["separation"][f"N{N}|{kind}|{f}"]
                    got = res["verdicts"][arm]["separation"][f"N{N}|{kind}|{f}"]
                    cells_r = [res["main"][f"{a}|N{N}|{kind}|{f}|{x}"] for x in D]
                    sh_r = min((100.0 * c["flag_set"] / c["named"]) if c["named"] else 0.0 for c in cells_r)
                    score(f"P5 {arm} N{N} {kind} {f}: predicted {pred}, got {got} [{sh_r:.0f}]", (pred == "yes") == (got == "yes"), cf)
                    cfs.append((f, pred, cf))
                    got_e.append(f"{got}[{sh_r:.0f}]")
                kv = plan["verdicts"][arm]["kind_separated"][f"{kind}|N{N}"]
                kcf = any(cf for f, sep, cf in cfs if f in ("0.5", "0.75", "1.0") and (sep == "yes" or not kv))
                if not kv:
                    kcf = all(cf for f, sep, cf in cfs if f in ("0.5", "0.75", "1.0") and sep != "yes")
                kg = res["verdicts"][arm]["kind_separated"][f"{kind}|N{N}"]
                score(f"P5 verdict {arm} N{N} {kind}: predicted {kv}, got {kg}", kv == kg, kcf)
                print(f"P5 {arm:9s} N{N} {kind:18s} " + " / ".join(got_e) + f" -> {kg} (predicted {kv}{' cf' if kcf else ''})")
    for arm in ("E6", "H6", "M6", "A6"):
        v = res["verdicts"][arm]
        print(f"verdict counts {arm}: nine {v['count9_at']} twelve {v['count12_at']} overall9 {v['overall9']} "
              f"overall12 {v['overall12']}")
    for arm in ("A4|small", "R4|small", "A6|small"):
        v = res["verdicts"][arm]
        print(f"verdict counts {arm}: nine {v['count9_at']} twelve {v['count12_at']} nine_at {v['nine_at']}")
    # P6 spacing claim
    sc = res["verdicts"]["spacing_claim"]
    score(f"P6 H costs nothing (got {sc['H']['verdict']})", sc["H"]["verdict"] == "costs nothing", True)
    score(f"P6 M costs (got {sc['M']['verdict']})", sc["M"]["verdict"] == "costs")
    print("P6 spacing claim: " + json.dumps(sc))
    # P7/P9/P10 counting and named shares
    cnt_p, cnt_r = plan["counting"], res["counting"]
    want = {"E6|N20": (True, False), "E6|N40": (True, False), "H6|N20": (True, False), "H6|N40": (True, False),
            "A6|N20": (True, False), "A6|N40": (True, False), "M6|N20": (False, False), "M6|N40": (False, True),
            "A6|N5": (True, False), "A6|N10": (True, False), "A4|N5": (False, False), "R4|N5": (False, False),
            "A4|N10": (False, True), "R4|N10": (False, True)}
    for k, (w, cf) in want.items():
        g = cnt_r[k]["counts"]
        score(f"P7/P10 counts {k}: predicted {w}, got {g}", g == w, cf)
        N = int(k.split("|N")[1])
        parts = []
        for x in D:
            dp, dr = cnt_p[k]["per_truth"][x], cnt_r[k]["per_truth"][x]
            ns = 100.0 * dp["named"] / dp["batches"]
            rg = PT.rng_pp(ns, dp["batches"], PT.RUN_BATCHES[N])
            nr = 100.0 * dr["named"] / dr["batches"]
            score(f"P7/P9 named {k} {x} {nr:.1f} in {rg}", inr(nr, rg))
            if dp["decided_per_named"] is not None and dr["decided_per_named"] is not None:
                h = max(1.0, 0.15 * dp["decided_per_named"])
                lo, hi = dp["decided_per_named"] - h, dp["decided_per_named"] + h
                score(f"P7/P9 decided {k} {x} {dr['decided_per_named']:.2f} in ({lo:.2f}, {hi:.2f})",
                      lo <= dr["decided_per_named"] <= hi)
            parts.append(f"{x}: named {dr['named']}/{dr['batches']} ({nr:.1f}, range {rg}) wrong {dr['wrong_t']} "
                         f"dec {dr['decided_per_named'] if dr['decided_per_named'] is None else round(dr['decided_per_named'], 2)} "
                         f"(plan {dp['decided_per_named'] if dp['decided_per_named'] is None else round(dp['decided_per_named'], 2)})")
        print(f"P7/P9/P10 {k:8s} counts={cnt_r[k]['counts']} (predicted {w}{' cf' if cf else ''}) " + " | ".join(parts))
    # P8 / P11 unflagged wrong
    unf_p, unf_r = plan["unflagged"], res["unflagged"]
    for arm in ("E6", "H6", "M6", "A6", "A4", "R4"):
        Ns = (20, 40) if arm in ("E6", "H6", "M6") else ((5, 10) if arm in ("A4", "R4") else (5, 10, 20, 40))
        for N in Ns:
            for kind, f in [(f"gentle_to_{y}", g) for y in ("sector", "sweep") for g in ("0.75", "1.0")] + \
                           [("chord_to_sector", "0.5"), ("route_to_sector", "0.5")]:
                key = f"{arm}|N{N}|{kind}|{f}"
                o = unf_p.get(key)
                if o is None:
                    continue
                s = 100.0 * o["unflagged_wrong"] / o["batches"]
                rg = PT.rng_pp(s, o["batches"], 3 * PT.RUN_BATCHES[N], floor=5.0)
                q = unf_r[key]
                v = 100.0 * q["unflagged_wrong"] / q["batches"]
                score(f"P8/P11 unflagged {key} {v:.1f} in {rg}", inr(v, rg))
                print(f"P8/P11 unflagged {key:34s} {q['unflagged_wrong']}/{q['batches']} = {v:.1f}% range {rg} "
                      f"(plan {s:.1f}) {'held' if inr(v, rg) else 'MISSED'}")
    print(f"\nSCORE: held {tally['held']}, missed {tally['missed']} (not coin flips), coin-flip misses {tally['cf_missed']}")
    for m in misses:
        print("  miss: " + m)


if __name__ == "__main__":
    main()
