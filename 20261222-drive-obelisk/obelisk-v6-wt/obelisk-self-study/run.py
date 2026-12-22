"""Run from the sibling Obelisk Local 1.3 isolated runtime. No network or installation."""

import csv
import hashlib
import itertools
import json
import random
import statistics
import subprocess
import time
from pathlib import Path

from obelisk_local import __version__
from obelisk_local.recovery import recover
from obelisk_local.registry import dispatch

HERE = Path(__file__).resolve().parent
KIT = HERE.parent / "obelisk-local"
LOG = []


def cli(tool, **params):
    req = {"tool": tool, "input": params}
    r = subprocess.run(
        [KIT / "obelisk", "run"],
        cwd="/",
        input=json.dumps(req).encode(),
        check=True,
        capture_output=True,
        timeout=45,
    )
    result = json.loads(r.stdout)
    LOG.append({"request": req, "response": result})
    return result


def rows(edges, width):
    # Each pair agrees on its record and disagrees on the target.
    # Probe i resolves the pair exactly when i belongs to that edge.
    return {
        "records": [i for i in range(len(edges)) for _ in range(2)],
        "targets": [0, 1] * len(edges),
        "probes": [
            [v for edge in edges for v in (0, edge >> i & 1)] for i in range(width)
        ],
    }


def cnf(n, clauses):
    # Even probe = negative literal, odd = positive.
    edges = [3 << (2 * i) for i in range(n)]
    for clause in clauses:
        e = 0
        for x in clause:
            assert 1 <= abs(x) <= n
            e |= 1 << (2 * (abs(x) - 1) + int(x > 0))
        edges.append(e)
    return rows(edges, 2 * n)


def minimal_edges(data):
    buckets = {}
    edges = set()

    def key(x):
        return json.dumps(x, sort_keys=True, separators=(",", ":"))

    columns = [[key(x) for x in col] for col in data["probes"]]
    targets = [key(t) for t in data["targets"]]
    for i, rec in enumerate(data["records"]):
        bucket = buckets.setdefault(key(rec), [])
        for j in bucket:
            if targets[i] != targets[j]:
                edges.add(sum(1 << k for k, c in enumerate(columns) if c[i] != c[j]))
        bucket.append(i)
    keep = []
    for e in sorted(edges, key=lambda x: (x.bit_count(), x)):
        if not any(e & small == small for small in keep):
            keep.append(e)
    return keep


def solve(data, order=None):
    """Prototype for minimum, number of minimizers, and first mask only."""
    edges = minimal_edges(data)
    width = len(data["probes"])
    if order is None:
        order = list(range(width))
    assert sorted(order) == list(range(width))
    if 0 in edges:
        return None, 0, None, 0, 0
    effects = [sum(1 << i for i, e in enumerate(edges) if e >> k & 1) for k in order]
    future = [0] * (width + 1)
    for i in reversed(range(width)):
        future[i] = future[i + 1] | effects[i]
    live = {(1 << len(edges)) - 1: (0, 1, 0)}
    peak = 1
    visited = 0
    for i, k in enumerate(order):
        new = {}
        visited += len(live)
        for state, (cost, count, mask) in live.items():
            for rem, c, m in [
                (state, cost, mask),
                (state & ~effects[i], cost + 1, mask | (1 << k)),
            ]:
                if rem & ~future[i + 1]:
                    continue
                previous = new.get(rem)
                if previous is None or c < previous[0]:
                    new[rem] = (c, count, m)
                elif c == previous[0]:
                    new[rem] = (c, count + previous[1], min(m, previous[2]))
        live = new
        peak = max(peak, len(live))
    return *live[0], peak, visited


def check(data, result):
    x = result["probe_search"]
    ref = (
        x["minimum"],
        x.get("optimal_count", 0),
        sum(1 << p for p in x["one_optimum"]) if x["sufficient"] else None,
    )
    ans = solve(data)
    assert ref == ans[:3], (ref, ans)
    grouped = solve(data, by_component(data))
    assert grouped[:3] == ref and grouped[3] <= ans[3] and grouped[4] <= ans[4]
    return ans


def self_run(name, data, pair=None):
    p = len(data["probes"])
    result = cli("recovery", **data)
    check(data, result)
    edges = minimal_edges(data)
    masks = range(1 << p)
    # Evaluate the actual package verifier separately on every partial selection.
    observations = []
    keys = []
    for mask in masks:
        record = [
            [r, *(col[i] for k, col in enumerate(data["probes"]) if mask >> k & 1)]
            for i, r in enumerate(data["records"])
        ]
        v = dispatch("recovery", {"records": record, "targets": data["targets"]})[
            "verdict"
        ]
        observations.append(int(v == "recovers"))
        keys.append([int(not (mask & e)) for e in edges])
        assert observations[-1] == int(not any(keys[-1]))
    opts = {"pair": pair} if pair else {}
    mem = cli(
        "memory",
        observations=observations,
        actions=[[m | (1 << k) for m in masks] for k in range(p)],
        **opts,
    )
    if p <= 5:
        comp = cli(
            "composition",
            observations=observations,
            table=[[x | y for y in masks] for x in masks],
            **opts,
        )
        assert comp["classes"] == mem["classes"]
    target = mem["classes"]
    exact = cli("recovery", records=keys, targets=target)
    assert (
        exact["verdict"] == "recovers"
        and exact["distinct_records"] == mem["minimum_states"]
    )
    counts = [[m.bit_count(), sum(keys[m])] for m in masks]
    coarse = cli(
        "recovery",
        records=counts,
        targets=target,
        probes=[list(col) for col in zip(*keys)],
    )
    out = {
        "name": name,
        "subsets": len(target),
        "minimal_edges": edges,
        "probe_search": result["probe_search"],
        "states": mem["minimum_states"],
        "refinement": mem["class_counts_by_depth"],
        "coarse_collision": coarse["collision"],
        "extra_bits": coarse["minimum_auxiliary_bits"],
        "repair": coarse["probe_search"],
        "witness": mem.get("witness"),
    }
    if pair:
        a, b = pair
        assert counts[a] == counts[b] and target[a] != target[b]
        out["same_counts"] = counts[a]
        assert not mem["witness"]["equivalent"]
        if p == 4:
            proof = cli(
                "lean_trials",
                cases=[
                    {"tool": "recovery", "input": {"records": rec, "targets": target}}
                    for rec in (counts, keys)
                ],
            )
            assert proof["verified"]
            out["kernel_verdicts"] = [r["verdict"] for r in proof["trials"]]
    return out


def sat(n, clauses):
    data = cnf(n, clauses)
    x = dispatch("recovery", data)
    opt = check(data, x)
    count = sum(
        all(any(bool(m >> (abs(l) - 1) & 1) == (l > 0) for l in c) for c in clauses)
        for m in range(1 << n)
    )
    assert count == (opt[1] if opt[0] == n else 0)
    return int(count > 0)


def paired(m, interleaved):
    clauses = []
    for i in range(m):
        a, b = (2 * i + 1, 2 * i + 2) if interleaved else (i + 1, i + m + 1)
        clauses.extend([[-a, b], [a, -b]])
    return cnf(2 * m, clauses)


def by_component(data):
    """Keep local order. All bits that can resolve one minimal conflict stay together."""
    edges = minimal_edges(data)
    order = []
    left = (1 << len(data["probes"])) - 1
    while left:
        block = left & -left
        while True:
            old = block
            for e in edges:
                if e & block:
                    block |= e
            if old == block:
                break
        order.extend(k for k in range(block.bit_length()) if block >> k & 1)
        left &= ~block
    return order


def test_components():
    # All labelled simple graphs on 5 probes, using edges as conflict sets.
    pairs = [(1 << a) | (1 << b) for a, b in itertools.combinations(range(5), 2)]
    wins = [0, 0]
    for mask in range(1 << len(pairs)):
        d = rows([e for i, e in enumerate(pairs) if mask >> i & 1], 5)
        before = check(d, dispatch("recovery", d))
        after = solve(d, by_component(d))
        for i in range(2):
            wins[i] += int(after[i + 3] < before[i + 3])
    return {
        "cases": 1 << len(pairs),
        "peak_reduced": wins[0],
        "expansions_reduced": wins[1],
    }


def greedy(data):
    edges = minimal_edges(data)
    todo = set(range(len(data["probes"])))
    prefix = 0
    order = []
    while todo:

        def score(k, prefix=prefix):
            part = prefix | (1 << k)
            return sum(bool(e & part) and bool(e & ~part) for e in edges), k

        take = min(todo, key=score)
        todo.remove(take)
        order.append(take)
        prefix |= 1 << take
    return order


def holdout():
    rng = random.Random(12132026)
    stats = []
    for _ in range(128):
        clauses = [
            [v * rng.choice([-1, 1]) for v in rng.sample(range(1, 7), 3)]
            for _ in range(26)
        ]
        yes = sat(6, clauses)
        d = cnf(6, clauses)
        left = solve(d)
        right = solve(d, greedy(d))
        assert left[:3] == right[:3]
        grouped = solve(d, by_component(d))
        stats.append(
            [left[3], right[3], left[4], right[4], yes, grouped[3], grouped[4]]
        )

    def compare(i):
        a = [r[i] for r in stats]
        b = [r[i + 1] for r in stats]
        return {
            "lower": sum(y < x for x, y in zip(a, b)),
            "tie": sum(x == y for x, y in zip(a, b)),
            "higher": sum(y > x for x, y in zip(a, b)),
            "input_mean": statistics.mean(a),
            "ordered_mean": statistics.mean(b),
        }

    return {
        "peak": compare(0),
        "expanded": compare(2),
        "sat": sum(r[4] for r in stats),
        "component_peak_wins": sum(r[5] < r[0] for r in stats),
        "component_expansion_wins": sum(r[6] < r[2] for r in stats),
        "rows": stats,
    }


def all_cuts():
    edges = []
    for k, (a, b) in enumerate(itertools.combinations(range(4), 2), 4):
        edges.extend([(1 << a) | (1 << k), (1 << b) | (1 << k)])
    instance = rows(edges, 10)
    check(instance, cli("recovery", **instance))

    def subsets(v):
        x = v
        while True:
            yield x
            if x == 0:
                return
            x = (x - 1) & v

    # Independent comparison of actual suffix truth tables, with dead prefixes removed.
    ok = [all(m & e for e in edges) for m in range(1024)]
    counts = {}
    for left in range(1024):
        if (left & 15).bit_count() != 2:
            continue
        right = list(subsets(1023 ^ left))
        live = {tuple(ok[x | y] for y in right) for x in subsets(left)}
        live.discard((False,) * len(right))
        counts[len(live)] = counts.get(len(live), 0) + 1
    assert min(counts) >= 4 and sum(counts.values()) == 384
    return counts


def profile():
    out = []
    for m in (1, 2, 3, 4, 6, 8, 10, 12):
        for mode in (True, False):
            d = paired(m, mode)
            opt = solve(d)
            ordered = solve(d, greedy(d))
            grouped = solve(d, by_component(d))
            assert (
                grouped[:3] == opt[:3] and grouped[3] <= opt[3] and grouped[4] <= opt[4]
            )
            assert opt[:2] == (2 * m, 1 << m) and ordered[:3] == opt[:3]
            if m <= 3:
                check(d, dispatch("recovery", d))
            out.append(
                {
                    "pairs": m,
                    "probes": 4 * m,
                    "order": "adjacent" if mode else "separated",
                    "minimum": opt[0],
                    "optima": opt[1],
                    "peak": opt[3],
                    "expanded": opt[4],
                    "component_peak": grouped[3],
                    "component_expanded": grouped[4],
                    "greedy_peak": ordered[3],
                    "greedy_expanded": ordered[4],
                }
            )
    return out


def benchmark():
    # Matched objective. Include the installed solver's additional witness outputs in its cost.
    out = {}
    for title, d in [
        ("adjacent", paired(3, True)),
        ("separated", paired(3, False)),
        ("singletons", rows([1 << i for i in range(12)], 12)),
        ("tiny", paired(1, True)),
    ]:
        ans = check(d, recover(d))
        times = [[], []]
        for i in range(21):
            for k in [i % 2, 1 - i % 2]:
                t = time.perf_counter_ns()
                (recover, solve)[k](d)
                times[k].append(time.perf_counter_ns() - t)
        out[title] = {
            "installed_us": statistics.median(times[0]) / 1000,
            "prototype_us": statistics.median(times[1]) / 1000,
            "peak": ans[3],
            "expanded": ans[4],
        }
    return out


def main():
    assert __version__ == "1.3.0" and __debug__
    ledger = KIT / "docs/studies.tsv"
    with ledger.open() as file:
        jobs = list(csv.DictReader(file, delimiter="\t"))
    summary = {
        "version": __version__,
        "catalog": {},
        "ledger_sha256": hashlib.sha256(ledger.read_bytes()).hexdigest(),
    }
    for key in ["job", "process"]:
        x = cli(
            "recovery",
            records=[j["related_method"] for j in jobs],
            targets=[j[key] for j in jobs],
        )
        summary["catalog"][key] = {
            k: v for k, v in x.items() if not isinstance(v, list)
        }
        summary["catalog"][key]["first_collision"] = [
            jobs[i]["job"] for i in x["collision"]
        ]
    summary["machines"] = [
        self_run("equivalence", paired(1, True), [1, 2]),
        self_run("two equivalences", paired(2, True)),
        self_run("independent alternatives", cnf(4, [])),
        self_run("individually forced", rows([1 << i for i in range(8)], 8)),
    ]
    universe = [[-1], [1], [-2], [2], [-1, -2], [-1, 2], [1, -2], [1, 2]]
    tiny = sum(
        sat(2, [cl for i, cl in enumerate(universe) if m >> i & 1]) for m in range(256)
    )
    rng = random.Random(20261213)
    six = sum(
        sat(
            6,
            [
                [v * rng.choice([-1, 1]) for v in rng.sample(range(1, 7), 3)]
                for _ in range(26)
            ],
        )
        for _ in range(64)
    )
    summary["sat"] = {
        "two_vars": {"total": 256, "sat": tiny},
        "six_vars": {"total": 64, "sat": six},
    }
    # Arbitrary finite relations, repeated columns, indistinguishable targets and the empty case.
    for _ in range(250):
        n = rng.randrange(20)
        data = {
            "records": [rng.randrange(4) for _ in range(n)],
            "targets": [rng.randrange(3) for _ in range(n)],
            "probes": [
                [rng.randrange(2) for _ in range(n)] for _ in range(rng.randrange(9))
            ],
        }
        check(data, dispatch("recovery", data))
    summary["random_relations"] = 250
    summary["scaling"] = profile()
    summary["new_formulas"] = holdout()
    summary["balanced_cut_counts"] = all_cuts()
    summary["five_probe_graphs"] = test_components()
    summary["timings"] = benchmark()
    for file, obj in [("evidence.json", LOG), ("results.json", summary)]:
        (HERE / file).write_text(json.dumps(obj, indent=2) + "\n")
    print(json.dumps(summary["sat"]), summary["timings"])


if __name__ == "__main__":
    main()
