"""tracker #39: checks behind the v5 re-pin of the flow and identifiability protocols.

Run from anywhere:  /usr/bin/python3 records/runs/20261027-protocol-repin/verify_repin.py [CACHE_FILE]
Reads git objects and run records only; writes nothing. Prints:
  1. every pinned blob (both protocols, package and decision side) at c0f5c20, HEAD, the working tree and main;
  2. the blobs the two v4 runs recorded (their run.log CHECK lines);
  3. whole-scope identity: files changed under package/src and the decision-side files between each v4 run's
     base commit and c0f5c20;
  4. for each moved file, the difference of the old and new source with docstrings removed (AST level);
  5. where the old status string sits in the flow rerun's criteria.json and out/;
  6. the sector cache blob both v4-era identifiability runs logged, and, if CACHE_FILE is given (a cache built on
     the v5 files with `build_cache.py 0.005 0.005 1.9 5 CACHE_FILE`), whether its git hash-object equals it
     (review F2, errata-applied.md).
"""
import ast, difflib, json, os, re, subprocess, sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", ".."))
PKG = "package/src/obelisk/"
PKG_PINS = ["regions.py", "flow.py", "polar.py", "window.py", "normalize.py", "cells.py", "geometry.py",
            "worlds/flow_world.py", "worlds/reading.py"]
SIDE = ["records/runs/20261024-ident-protocol/lik.py", "records/runs/20261024-ident-protocol/build_cache.py",
        "records/runs/20261023-flow-tent-default/_load.py"]
V4 = {"regions.py": "6fff659ebe70", "flow.py": "694ee7f4f492", "polar.py": "18dc8c661cb8",
      "window.py": "7b034de22895", "normalize.py": "df955819509d", "cells.py": "d38ca69ad3b9",
      "geometry.py": "bfa15e79a747", "worlds/flow_world.py": "cb0d33e1a421", "worlds/reading.py": "47b0e0d817c6"}
V4_SIDE = {SIDE[0]: "c94086e7cf8a", SIDE[1]: "9f6ead3aa121", SIDE[2]: "c7c55fb3b956"}
V5 = dict(V4, **{"flow.py": "e95d53385ea6", "polar.py": "d218bc27c520", "worlds/flow_world.py": "f2e499c779e5"})
CACHE_FULL = "5ec09901ab5199ccddd8946c2c515a40c839dfb9"
CACHE_V4 = CACHE_FULL[:12]
RUN_BASES = {"flow rerun (records/runs/20261025-flow-test-rerun, protocol v4 at main ee902c3)": "ee902c3",
             "ident run (records/runs/20261025-ident-test-v4, protocol v4 at main 20830bb)": "20830bb"}


def git(*args, inp=None):
    return subprocess.run(["git", "-C", ROOT, *args], input=inp, capture_output=True, check=True).stdout


def blob_at(rev, path):
    if rev == "worktree":
        return git("hash-object", os.path.join(ROOT, path)).decode().strip()[:12]
    # hash-object of the committed file's bytes (equals rev-parse rev:path; both are printed as one check)
    h = git("hash-object", "--stdin", inp=git("show", f"{rev}:{path}")).decode().strip()[:12]
    assert h == git("rev-parse", f"{rev}:{path}").decode().strip()[:12]
    return h


def strip_docstrings(src):
    tree = ast.parse(src)
    for node in ast.walk(tree):
        body = getattr(node, "body", None)
        if isinstance(body, list) and body and isinstance(body[0], ast.Expr) \
                and isinstance(body[0].value, ast.Constant) and isinstance(body[0].value.value, str):
            node.body = body[1:] or [ast.Pass()]
    return ast.dump(tree, indent=1)


def main():
    bad = []
    print("1. pinned blobs (first 12 hex digits)")
    print(f"   {'file':<52} {'v4 pin':<13} {'v5 pin':<13} {'c0f5c20':<13} {'HEAD':<13} {'worktree':<13} main")
    rows = [(PKG + f, V4[f], V5[f]) for f in PKG_PINS] + [(p, V4_SIDE[p], V4_SIDE[p]) for p in SIDE]
    for path, v4, v5 in rows:
        got = {r: blob_at(r, path) for r in ("c0f5c20", "HEAD", "worktree", "main")}
        print(f"   {path:<52} {v4:<13} {v5:<13} {got['c0f5c20']:<13} {got['HEAD']:<13} {got['worktree']:<13} {got['main']}")
        if got["c0f5c20"] != v5 or got["HEAD"] != v5 or got["worktree"] != v5:
            bad.append(f"{path}: not at the v5 pin {v5}")
    print("\n2. blobs recorded by the v4 runs (run.log CHECK lines)")
    for run in ("20261025-flow-test-rerun", "20261025-ident-test-v4"):
        log = open(os.path.join(ROOT, "records/runs", run, "run.log")).read().splitlines()
        line = next(l for l in log if "CHECK pin" in l or "pins {" in l and "RUN start" in l)
        rec = dict(re.findall(r'"([\w/]+\.py)": "([0-9a-f]{12})"', line if "regions.py" in line else
                              next(l for l in log if "regions.py" in l)))
        same = all(rec.get(f) == V4[f] for f in PKG_PINS)
        print(f"   {run}: package blobs recorded = v4 pins: {same}")
        if not same:
            bad.append(f"{run}: recorded blobs differ from the v4 pins: {rec}")
    print("\n3. whole-scope identity: files changed between each v4 run's base and c0f5c20")
    for name, base in RUN_BASES.items():
        changed = git("diff", "--name-only", base, "c0f5c20", "--", "package/src", *SIDE).decode().split()
        print(f"   {name}: {changed}")
    print("\n4. old vs new source with docstrings removed (comments are not in the AST)")
    for f, chain in (("flow.py", ["694ee7f4f492", "e95d53385ea6"]),
                     ("worlds/flow_world.py", ["cb0d33e1a421", "f2e499c779e5"]),
                     ("polar.py", ["18dc8c661cb8", "2cfb7bebe382", "d218bc27c520"])):
        for a, b in zip(chain, chain[1:]):
            da, db = (strip_docstrings(git("cat-file", "-p", x).decode()) for x in (a, b))
            if da == db:
                print(f"   {f} {a} -> {b}: identical")
            else:
                diff = [l for l in difflib.unified_diff(da.splitlines(), db.splitlines(), lineterm="", n=0)
                        if l[:1] in "+-" and l[:3] not in ("+++", "---")]
                print(f"   {f} {a} -> {b}: {len(diff)} differing AST lines:")
                for l in diff:
                    print("      " + (l if len(l) <= 150 else l[:147] + "..."))
    print("\n5. the old law_status string in the flow rerun record")
    d = json.load(open(os.path.join(ROOT, "records/runs/20261025-flow-test-rerun/criteria.json")))
    paths = set()

    def walk(o, p):
        if isinstance(o, dict):
            for k, v in o.items():
                walk(v, p + "/" + k)
        elif isinstance(o, list):
            for v in o:
                walk(v, p + "[]")
        elif isinstance(o, str) and "not ruled by Will" in o:
            paths.add(p)
    walk(d, "")
    n = json.dumps(d).count("not ruled by Will")
    gate_rows_text = json.dumps(d["criteria"])
    print(f"   criteria.json: {n} occurrences, at {sorted(paths)}; in the 'criteria' rows the gate reads: "
          f"{gate_rows_text.count('not ruled by Will')}")
    out = os.path.join(ROOT, "records/runs/20261025-flow-test-rerun/out")
    hits = sorted(f for f in os.listdir(out) if "not ruled by Will" in open(os.path.join(out, f)).read())
    print(f"   out/: {len(hits)} of {len(os.listdir(out))} files: "
          f"{sorted(set(re.sub(r'-[^-]*$', '', h) for h in hits))} (x3 drawings each)")
    print("\n6. the sector cache (ident §17.2, §17.3)")
    logged = {}
    for run in ("20261025-ident-test", "20261025-ident-test-v4"):
        log = open(os.path.join(ROOT, "records/runs", run, "run.log")).read()
        logged[run] = re.search(r"cache blob ([0-9a-f]{12})", log).group(1)
    print(f"   logged cache blobs: {logged}")
    if len(set(logged.values())) != 1 or CACHE_V4 not in logged.values():
        bad.append(f"logged cache blobs are not all {CACHE_V4}: {logged}")
    if len(sys.argv) > 1:
        h = git("hash-object", os.path.abspath(sys.argv[1])).decode().strip()
        print(f"   given cache {sys.argv[1]}: {h}; equals {CACHE_FULL}: {h == CACHE_FULL}")
        if h != CACHE_FULL:
            bad.append(f"cache built on these files hashes to {h}, not {CACHE_FULL}")
    else:
        print("   no cache file given; the rebuild's hash is recorded in errata-applied.md")
    print("\nRESULT:", "OK" if not bad else "PROBLEMS: " + "; ".join(bad))
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
