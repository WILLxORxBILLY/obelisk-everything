"""Cross-check native interval circuits against arithmetic and invert actual paths.

Receipt checks adapted from blueprint-realization/native/check.py. All four
programs and their semantic oracles here are independent of that file at runtime.
"""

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
    ports = name == "Couple"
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


def capacities(t):
    return (1+(t+1)//2, 1+t//2, 1)


def slots(t):
    return [(s, i) for s, width in enumerate(capacities(t)) for i in range(width)]


def incoming(t, target):
    if target == 2:
        return []
    return [(s, i) for s, i in slots(t) if target == 0 or s != 2]


def columns(fields, rows):
    keys = fields.split()
    by_name = {name: [] for name in keys}
    for row in rows:
        for name, value in zip(keys, row, strict=True):
            by_name[name].append(int(value))
    return by_name


def forward():
    for t in range(3):
        for s, i in slots(t):
            for a in range(2):
                sources = incoming(t, a)
                legal = (s, i) in sources
                dst = a if legal else s
                k = sources.index((s, i)) if legal else 0
                j, d = divmod(k, 2)
                yield (1, t == 0, t == 1, s == 1, s == 2, i, a,
                       t == 2, not legal, legal, (s == 1) != (dst == 1),
                       (s == 2) != (dst == 2), dst == 1, dst == 2, j//2, j%2, d)


def reverse():
    for t in range(3):
        for a in range(2):
            for target, j in slots(t+1):
                sources = incoming(t, target)
                for d in range(2):
                    k = 2*j + d
                    endpoint = a == target
                    legal = endpoint and k < len(sources)
                    spare = 2*j+1 == len(sources)
                    # The two internal wires extend to proposed padding codes
                    # before the valid tag gates them. Check those bits too.
                    y = k in ({1, 3}, {2}, {2, 3})[t]
                    z = k in ({2, 3}, {3}, {4, 5})[t]
                    s, i = sources[k] if legal else (0, 0)
                    replay = sources.index((s, i)) if legal else 0
                    yield (1, t == 0, t == 1, a, target == 1, target == 2, j//2, j%2, d,
                           t == 2, endpoint, spare, endpoint and not legal, legal,
                           y, z, s == 1, s == 2, i, s == 2 and a,
                           replay//4, replay//2%2, replay%2)


def separate():
    trans = [{0: 0, 1: 0}, {0: 1, 1: 1}, {2: 0}]
    for s, letter in product(range(3), repeat=2):
        edges = trans[letter]
        legal = s in edges
        t = edges.get(s, s)
        d = list(edges).index(s) if legal else 0
        yield (1, s == 1, s == 2, letter == 1, letter == 2, legal,
               (s == 1) != (t == 1), (s == 2) != (t == 2), t == 1, t == 2, d)


def coupled():
    vals = columns("X Y Ynext Yback unit parity yesZero yesOne",
                   ((x, y, x ^ y, y, 1, y, x*(1-y), x*y)
                    for x, y in product(range(2), repeat=2)))
    for name in "actor site moved returned".split():
        vals[name] = dict(kind="case_domain", size=4)
    for name, c in dict(z=0, c=3, w00=2, w01=3, w10=3, w11=2).items():
        vals[name] = dict(kind="profile", coord=c, answers=[c >> 1, c & 1],
                          item_representatives=["b"] if c == 2 else [])
    return vals


def check_paths(pack, unpack):
    # Both programs were checked against separate direct tables. Here we
    # compose their actual evaluated wires, including every proposed inverse.
    def states(v, y, z):
        return v[y] + 2*v[z]

    def rows(values):
        for wires in zip(*values.values(), strict=True):
            yield dict(zip(values, wires, strict=True))

    def step(v):
        return 2-2*v["first"]-v["mid"]

    def target(v):
        return (step(v), v["A"], states(v, "NY", "NZ"), 2*v["hi"]+v["lo"], v["D"])

    edges = {}
    for v in rows(pack):
        if v["enabled"]:
            start = (step(v), states(v, "Y", "Z"), v["C"], v["A"])
            edges[start] = target(v)
    undo = {target(v): (step(v), states(v, "Y", "Z"), v["C"], v["A"])
            for v in rows(unpack) if v["legal"]}
    equal(len(edges), 21, "enabled rows")
    equal(len(undo), 21, "valid inverse rows")
    equal(sum(unpack["padded"]), 3, "padding")
    equal(60-sum(unpack["endpoint"]), 36, "wrong endpoints")
    equal({v: k for k, v in edges.items()}, undo, "native interval inverse")

    # Admit every original display at the start of each stage. Compare the
    # image, enriched by new initial states, with the entire next layer.
    reached = {(s, 0) for s in range(3)}
    cases = 0
    for t in range(3):
        equal(sorted(reached), slots(t), f"source capacity at {t}")
        reached = {(u, j) for (p, s, i, a), (_, _, u, j, d) in edges.items()
                   if p == t and (s, i) in reached}
        reached.update((s, 0) for s in range(3))
        equal(sorted(reached), slots(t+1), f"target capacity at {t+1}")
        for origin, word in product(range(3), product(range(2), repeat=3-t)):
            s, i = origin, 0
            receipts = []
            for p, a in enumerate(word, start=t):
                if (p, s, i, a) not in edges:
                    equal((p, s, a), (t, 2, 1), "disabled path")
                    break
                _, _, s, i, d = edges[p, s, i, a]
                receipts.append(d)
            else:
                for p in range(2, t-1, -1):
                    _, s, i, _ = undo[p, word[p-t], s, i, receipts.pop()]
                equal((s, i), (origin, 0), "restored original code")
                cases += 1
    equal(cases, 35, "legal paths")
    print("Undo accepted exactly 21/60 inputs, rejecting 3 padding digits and 36 wrong endpoints.")
    print("Reversed 35 legal reset words from fresh starts at stages 0, 1 and 2.")


def main(exe):
    specs = {
        "Pack": (24, 11, columns("unit first mid Y Z C A late disabled enabled "
                                 "flipY flipZ NY NZ hi lo D", forward())),
        "Unpack": (60, 9, columns("unit first mid A NY NZ hi lo D late endpoint spare "
                                  "padded legal isY isZ Y Z C disabled newHi newLo newD", reverse())),
        "Separate": (9, 8, columns("unit Y Z A E enabled flipY flipZ NY NZ D", separate())),
        "Couple": (4, 12, coupled()),
    }
    equal({p.stem for p in HERE.glob("*.obl")}, set(specs), "program set")
    data = {key: run(exe, key, *args) for key, args in specs.items()}
    check_paths(data["Pack"], data["Unpack"])
    c = data["Couple"]
    sides = [[(x, y) for x, y, old in zip(c["X"], c["Ynext"], c["Y"]) if old == k]
             for k in [0, 1]]
    for i in [0, 1]:
        equal([sorted(p[i] for p in joint) for joint in sides], [[0, 1]]*2, "marginal")
    equal(set(sides[0]) & set(sides[1]), set(), "joint supports")
    print("Coupled turn gives identical separate margins and disjoint joint supports.")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("usage: python3 -B native/check.py /path/to/obelisk-lang")
    main(sys.argv[1])
