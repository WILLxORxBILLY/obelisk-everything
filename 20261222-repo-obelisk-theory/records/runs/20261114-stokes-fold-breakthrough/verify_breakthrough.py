#!/usr/bin/env python
"""verify_breakthrough.py: checks for the four stages of tracker #225, with planted errors.

Agent-written, 2026-11-14. Checked numbers show the arithmetic is right; they do not show that
any model here is the theory.

Run (numpy and scipy only; -B keeps Python from writing cache files next to the scripts):

    /Users/will/Developer/obelisk/package/.venv/bin/python -B verify_breakthrough.py
    ... verify_breakthrough.py --stage 2        one stage only (5 = the pins: every number quoted in RESULTS.md)
    ... verify_breakthrough.py --no-mutants     skip the planted errors

It prints one line per check, then one line per planted error, then a summary, and exits
non-zero if any check fails or any planted error is not caught.

How a planted error works. Every formula the write-up claims is an entry of one `Formulas`
object. A check computes the same quantity by a route that does not use the claimed formula and
compares. A planted error overwrites one entry with a wrong formula (a flipped sign, a dropped
factor, a reversed inequality) and reruns the checks named for it; it counts as caught only if
one of those named checks fails.
"""
from __future__ import annotations

import argparse
import importlib
import sys
import time
import traceback

from vb_common import Formulas, Recorder

STAGES = [(1, "vb_stage1"), (2, "vb_stage2"), (3, "vb_stage3"), (4, "vb_stage4"), (5, "vb_pins")]


def main(argv=None):
    ap = argparse.ArgumentParser()
    ap.add_argument("--stage", type=int, action="append", help="run only this stage (repeatable)")
    ap.add_argument("--no-mutants", action="store_true")
    args = ap.parse_args(argv)

    mods = []
    for num, name in STAGES:
        if args.stage and num not in args.stage:
            continue
        mods.append((num, importlib.import_module(name)))

    F = Formulas()
    for _, m in mods:
        m.install(F)

    rec = Recorder()
    t0 = time.time()
    for num, m in mods:
        print(f"\n=== Stage {num} ===" if num < 5 else "\n=== Pins (numbers quoted in RESULTS.md) ===")
        t1 = time.time()
        m.run(F, rec)
        print(f"--- stage {num}: {time.time() - t1:.1f} s")
    n_checks = len(rec.rows)
    n_fail = len(rec.failed())

    survivors, planted = [], 0
    if not args.no_mutants:
        print("\n=== Planted errors (each must make a named check fail) ===")
        for num, m in mods:
            for name, what, mutate, targets in m.MUTANTS:
                planted += 1
                G = F.copy()
                mutate(G)
                r = Recorder(quiet=True)
                crashed = ""
                try:
                    m.run(G, r, only=targets) if getattr(m, "SUPPORTS_ONLY", False) else m.run(G, r)
                except Exception:                                    # a crash is not a catch
                    crashed = " (the rerun raised: " + traceback.format_exc().strip().splitlines()[-1] + ")"
                hit = sorted(r.ids_failed() & set(targets))
                caught = bool(hit)
                if not caught:
                    survivors.append(name)
                print(f"{'CAUGHT' if caught else 'MISSED'}  {name}  {what}  -> fails {hit if hit else 'nothing'}{crashed}")

    print("\n=== Summary ===")
    print(f"checks: {n_checks - n_fail} of {n_checks} pass")
    if not args.no_mutants:
        print(f"planted errors: {planted - len(survivors)} of {planted} caught")
    print(f"time: {time.time() - t0:.1f} s")
    if n_fail:
        print("FAILED checks: " + ", ".join(r[0] for r in rec.failed()))
    if survivors:
        print("planted errors NOT caught: " + ", ".join(survivors))
    return 1 if (n_fail or survivors) else 0


if __name__ == "__main__":
    sys.exit(main())
