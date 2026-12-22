#!/usr/bin/env python3
"""Reads the downloaded table into rain_test.py's input and runs the plan once. Agent-written, 2026-11-12.
Reader rules are those of RAIN-TEST-PLAN.md (version 3) and its Addendum A, fixed before any outcome.
Usage: python3 -I rain_run.py <folder with the two csv files>"""
import sys, os, csv, io, random
from collections import Counter, defaultdict
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import rain_test as R


def num(x):
    try:
        return float(x)
    except (TypeError, ValueError):
        return None


def read(folder):
    raw = open(os.path.join(folder, "rainfall_simulation_R11272017.csv"), "rb").read().decode("utf-8-sig", errors="replace")
    rows = list(csv.reader(io.StringIO(raw)))
    hdr = [h.strip() for h in rows[0]]
    want = ["Site ID", "Condition", "Plot number", "Year", "Month", "Day", "Run", "Time", "Precipitation", "Run-on", "Runoff"]
    assert hdr[:11] == want, hdr[:11]
    notes = Counter()
    exps = defaultdict(lambda: defaultdict(list))
    for r in rows[1:]:
        if not any(c.strip() for c in r):
            continue
        label = r[6].strip().upper()
        if label not in ("DRY", "WET", "WET2"):
            notes["rows with no run label, left out"] += 1
            continue
        exps[tuple(c.strip() for c in (r[0], r[2], r[3], r[4], r[5]))][label].append(r)
    out = []
    for key, runs in sorted(exps.items()):
        ex = dict(site=key[0], plot="|".join(key), burned=any(r[1].strip().upper() == "B" for rr in runs.values() for r in rr), runs=[])
        for label, rr in runs.items():
            runon = any((num(r[9]) or 0) > 0 or r[9].strip().lower().startswith("rate") for r in rr)
            ex["runs"].append(dict(kind={"DRY": "dry", "WET": "wet", "WET2": "wet2"}[label], mode="runon" if runon else "rain",
                                   t=[num(r[7]) for r in rr], rain=[num(r[8]) for r in rr], q=[num(r[10]) for r in rr]))
            notes[f"{label} runs, {'fed from the top' if runon else 'rained on'}"] += 1
        out.append(ex)
    return out, notes


def main(folder):
    exps, notes = read(folder)
    print("experiments read:", len(exps), "| sites:", len({e["site"] for e in exps}), "|", dict(notes))
    for rules in ("adapted", "frozen"):
        R.set_rules(rules)
        rows = [R.measure(e) for e in exps]
        res, V = R.verdicts(rows, random.Random(R.SEED))
        print(f"\n================ rules: {'Addendum A (fitted to the table)' if rules == 'adapted' else 'the plan as first written'}")
        for k, v in R.describe(rows).items():
            print(f"   {k}: {v}")
        print("   -- verdicts")
        for q, v in V.items():
            print(f"   {q}: {v}")
        print("   -- numbers (median over experiments, 90% range from resampling sites)")
        for k, s in res.items():
            if isinstance(s, dict) and "median" in s:
                print(f"   {k}: {s['median']:.3f}  [{s['lo']:.3f}, {s['hi']:.3f}]  from {s['n']} experiments at {s['sites']} sites")
            elif s:
                print(f"   {k}: {s}")
        if rules == "adapted":
            for name, key in (("share sent back at the dry run's plateau", "share_dry"), ("top rate, mm/h", "top_rate"), ("predicted rise, mm/h", "predicted_rise"), ("observed rise, mm/h", "rise")):
                v = sorted(r[key] for r in rows if key in r)
                if v:
                    print(f"   described: {name}: median {v[len(v)//2]:.2f}, quarter {v[len(v)//4]:.2f}, three quarters {v[3*len(v)//4]:.2f} (n={len(v)})")
            for b in (False, True):
                sub = [r for r in rows if r["burned"] == b]
                def med(key):
                    v = sorted(r[key] for r in sub if key in r)
                    return f"{v[len(v)//2]:.2f} (n={len(v)})" if v else "n/a"
                print(f"   described, {'burned' if b else 'unburned'} plots: experiments {len(sub)}; share at plateau {med('share_dry')}; speed ratio {med('speed_ratio')}; "
                      f"wet minus dry plateau {med('plateau_gap')}; rise index {med('rise_index')}; early overshoot {med('overshoot')}; "
                      f"wet run never half-way {sum(1 for r in sub if r.get('wet_never_half'))}")


if __name__ == "__main__":
    main(sys.argv[1])
