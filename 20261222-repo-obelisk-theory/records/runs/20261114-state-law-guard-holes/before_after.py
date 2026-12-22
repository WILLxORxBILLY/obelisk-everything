#!/usr/bin/env python3
"""tracker #220: run every planted formula of the guard's tests against the guard on main (check_state_law_main.py, a
byte copy of main at 5b0c7141) and against the fixed guard, in scratch copies, and print the table RESULTS.md cites.

    python3 records/runs/20261114-state-law-guard-holes/before_after.py > records/runs/20261114-state-law-guard-holes/before_after.txt

Agent-written by ratchet (tracker #220), 2026-11-14. Never writes into the repository tree.
"""
import importlib.util
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / ".github/scripts"))
import check_state_law as new  # noqa: E402
import test_check_state_law as t  # noqa: E402

spec = importlib.util.spec_from_file_location("check_state_law_main", HERE / "check_state_law_main.py")
old = importlib.util.module_from_spec(spec)
sys.modules["check_state_law_main"] = old
spec.loader.exec_module(old)


class Holder(unittest.TestCase):
    def runTest(self):
        pass


def scratch():
    holder = Holder()
    return t.Scratch(holder), holder


def errors(guard, sc):
    return guard.check(sc.root)[0]


def fresh_errors(guard, file, edit, baseline):
    sc, holder = scratch()
    t._apply(sc, file, edit)
    out = [e for e in errors(guard, sc) if e not in baseline]
    holder.doCleanups()
    return out


def main():
    sc, holder = scratch()
    base_old, base_new = errors(old, sc), errors(new, sc)
    holder.doCleanups()
    print("BAD plants: a wrong formula in the form of each hole (CAUGHT = the guard reports a new error)")
    print(f"{'plant':32} {'hole':4} {'main':8} {'fixed':8} what / first message of the fixed guard")
    missed_before = caught_after = 0
    for name, hole, file, edit, what in t.BAD:
        o = fresh_errors(old, file, edit, base_old)
        n = fresh_errors(new, file, edit, base_new)
        missed_before += not o
        caught_after += bool(n)
        print(f"{name:32} {hole:4} {'caught' if o else 'MISSED':8} {'caught' if n else 'MISSED':8} {what}")
        if n:
            print("    " + n[0][:260].replace("\n", " "))
    print(f"\nmain missed {missed_before} of {len(t.BAD)}; the fixed guard caught {caught_after} of {len(t.BAD)}")
    print("\nGOOD forms: the approved formula in the same form (FALSE ALARM = a new error; READ = a formula was compared)")
    print(f"{'form':32} {'main':12} {'fixed':12}")
    alarms_old = alarms_new = 0
    for name, file, edit in t.GOOD:
        sc, holder = scratch()
        t._apply(sc, file, edit)
        o_err = [e for e in errors(old, sc) if e not in base_old]
        n_err = [e for e in errors(new, sc) if e not in base_new]
        o_rows, n_rows = len(old.check(sc.root)[1]), len(new.check(sc.root)[1])
        holder.doCleanups()
        sc2, h2 = scratch()
        o0, n0 = len(old.check(sc2.root)[1]), len(new.check(sc2.root)[1])
        h2.doCleanups()
        alarms_old += bool(o_err)
        alarms_new += bool(n_err)
        print(f"{name:32} {('FALSE ALARM' if o_err else 'pass') + f' (+{o_rows - o0})':12} "
              f"{('FALSE ALARM' if n_err else 'pass') + f' (+{n_rows - n0})':12}")
    print(f"\nfalse alarms: main {alarms_old}, fixed {alarms_new} of {len(t.GOOD)}")
    print("\nThe real tree")
    for label, guard in (("main", old), ("fixed", new)):
        errs, rows = guard.check(new.ROOT)
        per = {}
        for path, _, _ in rows:
            per[path] = per.get(path, 0) + 1
        print(f"  {label}: {len(rows)} formulas compared, {sum(not ok for *_, ok in rows)} differing")
        for path in new.CARRIERS:
            print(f"     {path}: {per.get(path, 0)}")
        for e in errs:
            print("     ERROR " + e[:300])


if __name__ == "__main__":
    main()
