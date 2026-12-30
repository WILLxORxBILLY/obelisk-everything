"""Independently check native arithmetic, legal inputs and every packed path.

Receipt decoding and judgment checking adapted from blueprint-cyclic/native/check.py.
Run with Python 3.10 or later and the pinned obelisk-lang evaluator path.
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
# The input for these expressions comes from the independent tables below.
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
    ports = name == "Sync"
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


def columns(fields, rows):
    keys = fields.split()
    by_name = {name: [] for name in keys}
    for row in rows:
        for name, value in zip(keys, row, strict=True):
            by_name[name].append(int(value))
    return by_name


SLOTS = [(s, j) for s, width in enumerate((4, 2, 1, 1)) for j in range(width)]


def advance(a, s):
    return min(s + 1, 3) if a else 0


def forward_rows():
    for k, (s, j) in enumerate(SLOTS):
        for a in [0, 1]:
            t = advance(a, s)
            sources = [(x, i) for x, i in SLOTS if advance(a, x) == t]
            z, d = divmod(sources.index((s, j)), 2)
            new = SLOTS.index((t, z))
            assert new == 4*a + k//2 and d == k%2
            yield (1, s//2, s%2, j//2, j%2, a, k//4, k//2%2, k%2,
                   new//4, new//2%2, new%2, d, t//2, t%2,
                   (s^t)//2, (s^t)%2, t//2, t%2, z//2, z%2,
                   advance(1, s)//2, advance(1, s)%2)


def backward_rows():
    for a, n, d in product(range(2), range(8), range(2)):
        t, z = SLOTS[n]
        sources = [(s, i) for s, i in SLOTS if advance(a, s) == t]
        k = 2*z+d
        good = k < len(sources)
        s, i = sources[k] if good else (0, 0)
        old = SLOTS.index((s, i))
        yield (1, a, n//4, n//2%2, n%2, d, good, old//4, old//2%2, old%2,
               s//2, s%2, i//2, i%2, a*good, old//4, old//2%2, old%2)


def sync_rows():
    for p, q, u, e in product(range(2), repeat=4):
        good = (p, q) in {(0, 0), (1, 0), (1, 1)}
        both = p*q
        l, r = (p*u, q*u^e) if good else (0, e)
        yield (p, q, u, e, 1, not good, good, both, l, r, 0, e, u,
               l, e^r, l^r, both*l*(1-e), both*l*e)


def sync():
    vals = columns("P Q U E unit bad legal together L R L0 R0 future "
                   "movedL movedR parity equalHit oppositeHit", sync_rows())
    for name in "held leftPort rightPort leftAsk rightAsk first second backLeft backRight again".split():
        vals[name] = dict(kind="case_domain", size=16)
    for name, c in dict(z=0, c=3, w00=2, w01=3, w10=3, w11=2).items():
        vals[name] = dict(kind="profile", coord=c, answers=[c >> 1, c & 1],
                          item_representatives=["b"] if c == 2 else [])
    return vals


def rows(v):
    for wires in zip(*v.values(), strict=True):
        yield dict(zip(v, wires, strict=True))


def check_paths(shift, undo):
    # Compose actual evaluated wires, including rejection of wrong endpoints.
    edges = {(2*v["H"]+v["L"], 2*v["C1"]+v["C0"], v["A"]):
             (2*v["NH"]+v["NL"], 2*v["NC1"]+v["NC0"], v["D"]) for v in rows(shift)}
    back = {(*SLOTS[4*v["N2"]+2*v["N1"]+v["N0"]], v["D"]):
            (2*v["H"]+v["L"], 2*v["C1"]+v["C0"], v["A"]) for v in rows(undo) if v["legal"]}
    equal((len(edges), len(back), sum(undo["legal"])), (16, 16, 16), "occupancy")
    equal({v: k for k, v in edges.items()}, back, "reverse image")
    equal(set(back), {(*code, d) for code in SLOTS for d in [0, 1]}, "all endpoints")
    # A is recoverable from each legal destination, so the inverse also
    # reconstructs the entire input word using only the terminal rank and digits.
    count = 0
    for depth in range(9):
        for code, word in product(SLOTS, product(range(2), repeat=depth)):
            s, i = code
            receipts = []
            for a in word:
                s, i, d = edges[s, i, a]
                receipts.append(d)
            letters = []
            while receipts:
                s, i, a = back[s, i, receipts.pop()]
                letters.append(a)
            equal((s, i, tuple(reversed(letters))), (*code, word), "path")
            count += 1
    equal(count, 4088, "number of words and starts")
    reached = {(s, 0) for s in range(4)}
    for _ in range(3):
        reached = {edges[s, i, a][:2] for s, i in reached for a in range(2)}
    equal(reached, set(SLOTS), "reachable copies")
    print("All 8 copies reached. Inverted 4,088 paths through depth 8 from terminal code and digits.")
    print("Undo accepted 16/32 proposed inverses. The other 16 use the wrong supplied letter.")


def check_population(vals):
    sides = [[(x, y) for x, y, both, e in zip(vals["L"], vals["R"], vals["together"], vals["E"])
              if both and e == k] for k in (0, 1)]
    for i in [0, 1]:
        equal([sorted(p[i] for p in joint) for joint in sides], [[0, 1]]*2, "marginal")
    equal(set(sides[0]) & set(sides[1]), set(), "joint supports")
    # Two ledger conventions. At zero mass a retained occurrence can still
    # witness the other value. Count parity and Force use occurrence counts.
    for rare, keep_zero in [(1, True), (0, True), (0, False)]:
        weights = (3, rare)
        kept = [(r, weights[e]) for e, joint in enumerate(sides) for l, r in joint
                if l and (keep_zero or weights[e] > 0)]
        counts = [sum(r == t for r, _ in kept) for t in [0, 1]]
        masses = [sum(w for r, w in kept if r == t) for t in [0, 1]]
        parity = [n % 2 for n in counts]
        support = [int(n > 0) for n in counts]
        result = {(1, 1): "both", (0, 1): "one", (1, 0): "zero", (0, 0): "neither"}[tuple(support)]
        equal((counts, masses, result), ([int(keep_zero), 1], [rare, 3],
                                        "both" if keep_zero else "one"), "conditioned ledger")
        print(f"Sync rare={rare} retainZero={int(keep_zero)} count={counts} mass={masses} "
              f"parity={parity} support={support} Force={result}")


def main(exe):
    import feedback
    equal(feedback.program(), (HERE/"Feedback.obl").read_text(), "feedback source")
    specs = {
        "Feedback": (40, 7, columns(feedback.FIELDS, feedback.rows())),
        "Shift": (16, 11, columns("unit H L C1 C0 A B2 B1 B0 N2 N1 N0 D top bottom "
                                  "flipH flipL NH NL NC1 NC0 incH incL", forward_rows())),
        "Undo": (32, 9, columns("unit A N2 N1 N0 D legal B2 B1 B0 H L C1 C0 next2 next1 next0 digit",
                                backward_rows())),
        "Sync": (16, 17, sync()),
    }
    equal({p.stem for p in HERE.glob("*.obl")}, set(specs), "program set")
    data = {key: run(exe, key, *args) for key, args in specs.items()}
    check_paths(data["Shift"], data["Undo"])
    check_population(data["Sync"])


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("usage: python3 -B native/check.py /path/to/obelisk-lang")
    main(sys.argv[1])
