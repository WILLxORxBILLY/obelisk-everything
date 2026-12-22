#!/usr/bin/env python
"""verify_cylinder.py: checks for the cylinder question of tracker #225 (second continuation),
with planted errors. The statements it checks are in CYLINDER-AND-FOLD.md.

Agent-written, 2026-11-14. Checked numbers show the arithmetic is right; they do not show that
any model here is the theory.

Run (numpy and scipy only; -B keeps Python from writing cache files next to the scripts):

    /Users/will/Developer/obelisk/package/.venv/bin/python -B verify_cylinder.py
    ... verify_cylinder.py --no-mutants     skip the planted errors
    ... verify_cylinder.py --only CY-04     one check (repeatable)

It prints one line per check, then one line per planted error, then a summary, and exits
non-zero if any check fails or any planted error is not caught. Kept separate from the two
earlier runners so that the counts quoted in the earlier reports stay as reviewed.
"""
from __future__ import annotations

import argparse
import sys
import time
import traceback

import vb_cylinder
from vb_common import Formulas, Recorder


def main(argv=None):
    ap = argparse.ArgumentParser()
    ap.add_argument("--no-mutants", action="store_true")
    ap.add_argument("--only", action="append", help="run only this check (repeatable)")
    args = ap.parse_args(argv)

    F = Formulas()
    vb_cylinder.install(F)
    rec = Recorder()
    t0 = time.time()
    print("=== Cylinder checks ===")
    vb_cylinder.run(F, rec, only=set(args.only) if args.only else None)
    n_checks, n_fail = len(rec.rows), len(rec.failed())

    survivors, planted = [], 0
    if not args.no_mutants and not args.only:
        print("\n=== Planted errors (each must make a named check fail) ===")
        if n_fail:
            print("skipped: a planted error counts only when every check passes without it")
        else:
            for name, what, mutate, targets in vb_cylinder.MUTANTS:
                planted += 1
                G = F.copy()
                mutate(G)
                r = Recorder(quiet=True)
                crashed = ""
                try:
                    vb_cylinder.run(G, r, only=targets)
                except Exception:                                    # a crash is not a catch
                    crashed = " (the rerun raised: " + traceback.format_exc().strip().splitlines()[-1] + ")"
                hit = sorted(r.ids_failed() & set(targets))
                if not hit:
                    survivors.append(name)
                print(f"{'CAUGHT' if hit else 'MISSED'}  {name}  {what}  -> fails {hit if hit else 'nothing'}{crashed}")

    print("\n=== Summary ===")
    print(f"checks: {n_checks - n_fail} of {n_checks} pass")
    if planted:
        print(f"planted errors: {planted - len(survivors)} of {planted} caught")
    print(f"time: {time.time() - t0:.1f} s")
    if n_fail:
        print("FAILED checks: " + ", ".join(r[0] for r in rec.failed()))
    if survivors:
        print("planted errors NOT caught: " + ", ".join(survivors))
    return 1 if (n_fail or survivors) else 0


if __name__ == "__main__":
    sys.exit(main())
