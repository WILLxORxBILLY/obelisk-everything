# SPDX-License-Identifier: MIT
"""Bit-for-bit comparison of a v5 run record with its v4 record (tracker #45).

    /usr/bin/python3 compare_v4.py flow    # records/runs/20261027-flow-test-v5  vs 20261025-flow-test-rerun
    /usr/bin/python3 compare_v4.py ident   # records/runs/20261027-ident-test-v5 vs 20261025-ident-test-v4

Every JSON leaf is compared exactly: floats by float.hex (so -0.0 != 0.0 and NaN == NaN only as the same
bits), ints and bools by value and type, strings by value. Nothing is rounded. Leaves on a short, named
list of run-metadata paths (wall/CPU times, start/end stamps, the ident run's random job-id salt) are
counted and their differences listed separately as EXPECTED; every other difference is reported as a
DIFFERENCE, split into NUMBER (any int/float/bool/None/type) and TEXT (string) differences, and
STRUCTURE (missing keys, list lengths). The ident run's job-level trial ids are SHA-256 of a random salt,
so each trial is re-keyed by the parent's map to (truth, draw) before comparing; the ids themselves are
then run metadata. The .md files are compared line by line and every differing line is printed.
Reads only; writes nothing. Exit 0 if there is no NUMBER or STRUCTURE difference, 1 otherwise.
"""
import gzip
import json
import os
import re
import sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", ".."))
RUNS = os.path.join(ROOT, "records", "runs")


def leafkind(v):
    if isinstance(v, bool):
        return "bool"
    if isinstance(v, int):
        return "int"
    if isinstance(v, float):
        return "float"
    if isinstance(v, str):
        return "str"
    if v is None:
        return "none"
    return type(v).__name__


def same(a, b):
    if leafkind(a) != leafkind(b):
        return False
    if isinstance(a, float):
        return a.hex() == b.hex()
    return a == b


class Cmp:
    def __init__(self, expected_patterns):
        self.pats = [re.compile(p) for p in expected_patterns]
        self.leaves = 0
        self.numbers = 0
        self.diffs = {"NUMBER": [], "TEXT": [], "STRUCTURE": [], "EXPECTED": []}
        self.expected_leaves = 0

    def is_expected(self, path):
        return any(p.search(path) for p in self.pats)

    def walk(self, a, b, path):
        if isinstance(a, dict) and isinstance(b, dict):
            for k in sorted(set(a) | set(b), key=str):
                p = f"{path}/{k}"
                if k not in a or k not in b:
                    (self.diffs["EXPECTED"] if self.is_expected(p) else self.diffs["STRUCTURE"]).append(
                        (p, "missing in v4" if k not in a else "missing in v5"))
                    continue
                self.walk(a[k], b[k], p)
            return
        if isinstance(a, list) and isinstance(b, list):
            if len(a) != len(b):
                self.diffs["STRUCTURE"].append((path, f"list length v4 {len(a)} v5 {len(b)}"))
            for i, (x, y) in enumerate(zip(a, b)):
                self.walk(x, y, f"{path}[{i}]")
            return
        if isinstance(a, (dict, list)) or isinstance(b, (dict, list)):
            self.diffs["STRUCTURE"].append((path, f"type v4 {type(a).__name__} v5 {type(b).__name__}"))
            return
        self.leaves += 1
        if self.is_expected(path):
            self.expected_leaves += 1
            if not same(a, b):
                self.diffs["EXPECTED"].append((path, f"v4 {a!r} v5 {b!r}"))
            return
        if leafkind(a) not in ("str",):
            self.numbers += 1
        if not same(a, b):
            kind = "TEXT" if (isinstance(a, str) and isinstance(b, str)) else "NUMBER"
            self.diffs[kind].append((path, f"v4 {a!r} v5 {b!r}"))


def load(path):
    if path.endswith(".gz"):
        with gzip.open(path, "rt") as fh:
            return json.load(fh)
    with open(path) as fh:
        return json.load(fh)


def md_diff(a_path, b_path):
    a, b = open(a_path).read().splitlines(), open(b_path).read().splitlines()
    out = []
    if len(a) != len(b):
        out.append(f"line count v4 {len(a)} v5 {len(b)}")
    for i, (x, y) in enumerate(zip(a, b), 1):
        if x != y:
            out.append(f"line {i}:\n  v4: {x}\n  v5: {y}")
    return out


def rekey_ident(doc):
    """Replace the salted trial ids by the parent's (truth, draw) for one out/ job file."""
    m = doc.get("map")
    if not m or "trials" not in m:
        return doc
    tmap = m["trials"]
    res = dict(doc["result"])
    trials = {}
    for t in res["trials"]:
        truth, draw = tmap[t["trial_id"]]
        key = f"{truth}|{draw}"
        assert key not in trials
        trials[key] = {k: v for k, v in t.items() if k != "trial_id"}
    res["trials"] = trials
    mm = {k: v for k, v in m.items() if k != "trials"}
    mm["trials"] = sorted(f"{a}|{b}" for a, b in tmap.values())
    return {"job": doc["job"], "result": res, "map": mm}


def report(name, c):
    print(f"== {name}: {c.leaves} leaves compared ({c.numbers} non-text), {c.expected_leaves} on run-metadata paths")
    for kind in ("NUMBER", "STRUCTURE", "TEXT", "EXPECTED"):
        items = c.diffs[kind]
        print(f"   {kind}: {len(items)}")
        lim = 30 if kind == "EXPECTED" else 200
        for p, d in items[:lim]:
            print(f"      {p}: {d}")
        if len(items) > lim:
            print(f"      ... {len(items) - lim} more")
        if kind in ("TEXT", "EXPECTED") and items:   # every item, grouped: field name and the (v4, v5) values
            groups = {}
            for p, d in items:
                field = re.sub(r"\[\d+\]", "[]", p.rsplit("/", 1)[-1])
                fname = p.split("/")[1] if p.startswith("out/") else name
                val = d if kind == "TEXT" else ""
                g = groups.setdefault((field, val), set())
                g.add(fname)
                groups[(field, val)] = g
            counts = {}
            for p, d in items:
                field = re.sub(r"\[\d+\]", "[]", p.rsplit("/", 1)[-1])
                counts[(field, d if kind == "TEXT" else "")] = counts.get((field, d if kind == "TEXT" else ""), 0) + 1
            print(f"   {kind} grouped (all {len(items)}):")
            for (field, val), fs in sorted(groups.items()):
                print(f"      field {field!r}: {counts[(field, val)]} leaves in {len(fs)} file(s)" + (f"; {val}" if val else ""))


def main(mode):
    bad = 0
    if mode == "flow":
        v4, v5 = os.path.join(RUNS, "20261025-flow-test-rerun"), os.path.join(RUNS, "20261027-flow-test-v5")
        job_meta = [r"\.json/(started|wall_self|cpu_self)$"]
        c = Cmp([])
        c.walk(load(os.path.join(v4, "criteria.json")), load(os.path.join(v5, "criteria.json")), "")
        report("criteria.json", c)
        bad |= bool(c.diffs["NUMBER"] or c.diffs["STRUCTURE"])
        c = Cmp([r"^/state/[^/]+/(start|end|wall|cpu)$", r"^/cpu_done$"])
        c.walk(load(os.path.join(v4, "jobs.json")), load(os.path.join(v5, "jobs.json")), "")
        report("jobs.json", c)
        bad |= bool(c.diffs["NUMBER"] or c.diffs["STRUCTURE"])
        f4, f5 = sorted(os.listdir(os.path.join(v4, "out"))), sorted(os.listdir(os.path.join(v5, "out")))
        print(f"== out/: v4 {len(f4)} files, v5 {len(f5)} files, same names: {f4 == f5}")
        bad |= f4 != f5
        c = Cmp(job_meta)
        for f in f4:
            if f in f5:
                c.walk(load(os.path.join(v4, "out", f)), load(os.path.join(v5, "out", f)), f"out/{f}")
        report("out/*.json (all jobs)", c)
        bad |= bool(c.diffs["NUMBER"] or c.diffs["STRUCTURE"])
        d = md_diff(os.path.join(v4, "criteria.md"), os.path.join(v5, "criteria.md"))
        print(f"== criteria.md: {len(d)} differing lines")
        for x in d:
            print("   " + x)
    else:
        v4, v5 = os.path.join(RUNS, "20261025-ident-test-v4"), os.path.join(RUNS, "20261027-ident-test-v5")
        c = Cmp([r"^/outcome/wall$", r"^/cpu/", r"^/job_wall_max/"])
        c.walk(load(os.path.join(v4, "report.json")), load(os.path.join(v5, "report.json")), "")
        report("report.json", c)
        bad |= bool(c.diffs["NUMBER"] or c.diffs["STRUCTURE"])
        c = Cmp([r"^/outcome/wall$", r"^/status/[^/]+/(wall|cpu)$", r"^/cpu_parent$", r"^/cpu_children_reaped$",
                 r"^/worker_cpu", r"^/salt$"])
        c.walk(load(os.path.join(v4, "state.json.gz")), load(os.path.join(v5, "state.json.gz")), "")
        report("state.json.gz", c)
        bad |= bool(c.diffs["NUMBER"] or c.diffs["STRUCTURE"])
        f4, f5 = sorted(os.listdir(os.path.join(v4, "out"))), sorted(os.listdir(os.path.join(v5, "out")))
        print(f"== out/: v4 {len(f4)} files, v5 {len(f5)} files, same names: {f4 == f5}")
        bad |= f4 != f5
        c = Cmp([])
        for f in f4:
            if f in f5:
                c.walk(rekey_ident(load(os.path.join(v4, "out", f))), rekey_ident(load(os.path.join(v5, "out", f))), f"out/{f}")
        report("out/*.json.gz (all jobs, trials re-keyed by (truth, draw))", c)
        bad |= bool(c.diffs["NUMBER"] or c.diffs["STRUCTURE"])
        d = md_diff(os.path.join(v4, "report.md"), os.path.join(v5, "report.md"))
        print(f"== report.md: {len(d)} differing lines")
        for x in d:
            print("   " + x)
    print("RESULT:", "NUMBER or STRUCTURE DIFFERENCES FOUND" if bad else "no number or structure difference")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1]))
