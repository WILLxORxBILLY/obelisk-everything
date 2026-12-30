"""Run the six finite circuits and check their receipts against separate truth tables."""

import ast
import hashlib
import json
import re
import subprocess
import sys
from collections import Counter
from itertools import combinations, product
from pathlib import Path

HERE = Path(__file__).resolve().parent


def equal(actual, expected, where):
    if actual != expected:
        raise ValueError(f"{where} expected {expected!r}, received {actual!r}")


def table(width, fields, row):
    rows = [row(*bits) for bits in product((0, 1), repeat=width)]
    keys = fields.split()
    for values in rows:
        equal(len(values), len(keys), fields)
    return dict(zip(keys, map(list, zip(*rows))))


def profiles(n, domains, coordinates):
    result = {k: dict(kind="case_domain", size=n) for k in domains.split()}
    for k, c in coordinates.items():
        result[k] = dict(kind="profile", coord=c, answers=[c >> 1, c & 1],
                         item_representatives={1: ["a"], 2: ["b"]}.get(c, []))
    return result


def phase():
    v = table(2, "unit p h enabled visible nextP nextH nextEnabled nextVisible "
                 "canRepeat backP backVisible",
              lambda p, h: (1, p, h, 1-p, h if p == 0 else 0, 1, h, 0, 0, 0, 0, h))
    v.update(forward=[v["p"], v["visible"]], kept=[v["p"], v["h"]])
    return v


def selector():
    return table(1, "unit privateBit display command idleAllowed actAllowed "
                    "allowed nextDisplay nextPrivate",
                 lambda h: (1, h, 0, h, 1-h, h, 1, 0, h))


def returned():
    v = table(1, "K initial first returned anchor reused", lambda k: (k, 0, k, 0, 1, k))
    v.update(profiles(2, "actor start write undo again", dict(idle=0, w0=2, w1=3, r0=2, r1=2)))
    return v


def cycle():
    def row(u, v, k):
        z = u ^ v
        return (u, v, k, 1, 0, v*k, 0, u*k, 0, v, z, z, u, u, v,
                z*k, u*k, v*k, z ^ k, z*k, (1-z)*k, k ^ u, k ^ z)

    vals = table(3, "U V K unit zero readV restored readU cleared U1 V1 U2 V2 U3 V3 "
                    "Y1 Y2 Y3 parity evenOne oddOne pulseOne pulseTwo", row)
    coords = {"z": 0, "c": 3}
    for index, point in enumerate("zabc"):
        for t in range(1, 4):
            index = (0, 2, 3, 1)[index]  # a -> b -> a+b -> a
            coords[point + str(t)] = index
    vals.update(profiles(8, "memory target first second third", coords))
    return vals


def dispatch():
    def row(u, v, k, pulse, match, b):
        before_service = 1-k if pulse and u else k
        end = b if match else before_service
        moved = int(before_service != end)
        return (u, v, k, pulse, match, b, 0, v*k, 0, before_service, u ^ v, v,
                moved, end, (u ^ v)*end, before_service, u, v, k, 0, k ^ moved)

    return table(6, "U V K pulse M B zero Y restored star Vnext Unext D Knext nextY "
                    "backStar backU backV backK secondD retryK", row)


def receipts():
    def row(m, b, end, d):
        start = end ^ d
        result = b if m else start
        return (m, b, end, d, 1, 1-m, (1-m)*d, m*(b ^ end), result ^ end,
                int(result == end), start, result ^ start, result)

    return table(4, "M B Knext D unit miss illegalMiss illegalMatch illegal legal "
                    "candidate replayD replayK", row)


# Only the simple expressions appearing inside the judgments are needed.
# The input for these expressions comes from the independent tables above.
def column(expr, vals):
    if isinstance(expr, ast.Name):
        return vals[expr.id]
    if isinstance(expr, ast.List):
        return [column(x, vals) for x in expr.elts]
    if isinstance(expr, ast.Call) and expr.func.id == "other":
        a, b = (column(x, vals) for x in expr.args)
        return [x ^ y for x, y in zip(a, b)]
    raise ValueError(ast.dump(expr))


def packed(cols):
    if isinstance(cols[0], int):
        return cols
    labels = {}
    return [labels.setdefault(key, len(labels)) for key in zip(*cols)]


def covers(w, q):
    fibres = {}
    for r, a in zip(w, q):
        fibres.setdefault(r, set()).add(a)
    width = max(map(len, fibres.values()))
    if width == 1:
        decoder = [[r, next(iter(a))] for r, a in fibres.items()]
        return dict(status="determined", decoder=decoder, attained_classes=len(fibres))
    i, j = next((i, j) for i, j in combinations(range(len(w)), 2)
                if w[i] == w[j] and q[i] != q[j])
    return dict(status="collision", collision=[i, j], answers=[q[i], q[j]],
                shared_record=w[i], supplement_labels=width)


def force(w, key, q):
    idx = [i for i, x in enumerate(w) if x == key]
    if not idx:
        return dict(status="infeasible")
    if len({q[i] for i in idx}) == 1:
        return dict(status="forced", value=bool(q[idx[0]]), least_witness=idx[0])
    return dict(status="free", least_false=min(i for i in idx if not q[i]),
                least_true=min(i for i in idx if q[i]))


def judgment(i, line, vals):
    mode, expr = line.split(" ", 1)
    call = ast.parse(expr, mode="eval").body
    head = call.func.id
    args = call.args
    w = packed(column(args[0], vals))
    if head == "covers":
        evidence = covers(w, packed(column(args[1], vals)))
        truth = evidence["status"] == "determined"
        goal = f"covers(domain={len(w)})"
    else:
        equal(head, "force", line)
        key = args[1].value
        evidence = force(w, key, column(args[2], vals))
        truth = evidence.get("value", evidence["status"]) == args[3].value
        goal = f"force(fibre={key}, domain={len(w)})"
    equal(mode, "prove" if truth else "refute", line)
    return dict(index=i, mode=mode, head=head, goal=goal, satisfied=True,
                verdict="proved" if truth else "refuted", evidence=evidence)


def run(exe, name, n, goal_count, vals):
    source = HERE / (name + ".obl")
    result = subprocess.run([exe, "run", source], check=True, stdout=subprocess.PIPE)
    receipt = json.loads(result.stdout)
    payload = receipt["payload"]
    encoded = json.dumps(payload, sort_keys=True, separators=(",", ":")).encode()
    equal(receipt["sha256"], hashlib.sha256(encoded).hexdigest(), name + " receipt")
    digest = hashlib.sha256(source.read_bytes()).hexdigest()
    equal(payload["input"], dict(model=name, source_sha256=digest), name + " source")
    equal((payload["engine"], payload["version"]), ("obelisk-lang", 1), name)
    report = payload["result"]
    equal((report["model"], report["all_satisfied"]), (name, True), name)
    equal(set(report["values"]), set(vals), name + " columns")
    for key, expected in vals.items():
        equal(report["values"][key], expected, f"{name}.{key}")
    ports = name in ("Cycle", "Reuse")
    space = dict(generated_profiles=4, ports=2, rank=2) if ports else dict(cases=n, ports=0)
    equal(report["space"], space, name + " space")
    equal(report["derived_hyperedges"], {}, name)
    symbols = set(vals) | ({"a", "b"} if ports else set())
    leaves = Counter()
    goals = []
    for line in source.read_text().splitlines():
        line = line.split("#", 1)[0].strip()
        if line.startswith(("prove ", "refute ")):
            goals.append(judgment(len(goals), line, vals))
        elif "=" in line:
            line = line.split("=", 1)[1]
        else:
            continue
        leaves.update(t for t in re.findall(r"\w+", line) if t in symbols)
    equal(report["occurrences"], dict(by_symbol=leaves, total_leaf_occurrences=sum(leaves.values())), name)
    equal(len(goals), goal_count, name + " goal count")
    equal(len(report["judgments"]), goal_count, name + " result count")
    for i, goal in enumerate(goals):
        equal(report["judgments"][i], goal, f"{name} judgment {i}")
    collisions = sum(g["mode"] == "refute" for g in goals)
    print(f"{name:10} {n:2} rows  {len(goals):2} judgments  {collisions} refutations")
    return report["values"]


def main(exe):
    fixtures = [("Reuse", 2, 7, returned), ("Selector", 2, 6, selector),
                ("Phase", 4, 10, phase), ("Cycle", 8, 18, cycle),
                ("Dispatch", 64, 15, dispatch), ("Receipts", 16, 7, receipts)]
    equal({p.stem for p in HERE.glob("*.obl")}, {x[0] for x in fixtures}, "program set")
    data = {name: run(exe, name, n, goals, spec()) for name, n, goals, spec in fixtures}
    c = data["Cycle"]
    for bit in ("U", "V", "V1"):
        sides = [Counter((x, k) for x, k, p in zip(c[bit], c["K"], c["parity"])
                         if p == side) for side in (0, 1)]
        equal(sides[0] == sides[1], bit != "V1", bit + " parity snapshots")
    fields = ("M", "B", "Knext", "D")
    d, r = data["Dispatch"], data["Receipts"]
    reached = set(zip(*(d[key] for key in fields)))
    legal = {row for row, ok in zip(zip(*(r[key] for key in fields)), r["legal"]) if ok}
    equal(reached, legal, "forward image vs legal reverse inputs")
    equal(len(legal), 8, "legal reverse inputs")
    print("Parity snapshots checked. Forward image equals the 8 legal receipts out of 16.")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("usage: python3 -B native/check.py /path/to/obelisk-lang")
    main(sys.argv[1])
