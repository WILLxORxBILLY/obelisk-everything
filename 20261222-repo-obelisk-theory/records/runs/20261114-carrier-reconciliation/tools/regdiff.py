"""tracker #223: compare two register files by row id: status, statement, approval key, plain, carrier lines."""
import json
import sys


def load(p):
    return {r["id"]: r for r in map(json.loads, open(p, encoding="utf-8"))}


a, b = load(sys.argv[1]), load(sys.argv[2])
for rid in sorted(set(a) | set(b)):
    x, y = a.get(rid), b.get(rid)
    if x is None or y is None:
        print(rid, "ADDED" if x is None else "GONE")
        continue
    diffs = []
    for k in ("status", "statement", "plain"):
        if x.get(k) != y.get(k):
            diffs.append(k)
    if (x.get("approval") or {}).get("key") != (y.get("approval") or {}).get("key"):
        diffs.append("approval")
    lx = [c.get("lines") for c in x.get("carriers", [])]
    ly = [c.get("lines") for c in y.get("carriers", [])]
    if lx != ly:
        diffs.append("lines")
    rest = set(x) ^ set(y) | {k for k in x if k in y and x[k] != y[k]}
    rest -= {"status", "statement", "plain", "approval", "carriers"}
    if rest:
        diffs.append("other:" + ",".join(sorted(rest)))
    if diffs:
        print(rid, diffs)
