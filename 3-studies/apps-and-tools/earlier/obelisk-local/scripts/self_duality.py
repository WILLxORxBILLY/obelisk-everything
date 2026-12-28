"""Replay the registered two-sided protocol using the installed package."""

import hashlib
import itertools
import json
import random
import subprocess
from pathlib import Path
from obelisk_local import __version__, run

ROOT = Path(__file__).resolve().parents[1]


def cli(name, data):
    p = subprocess.run(
        [ROOT / "obelisk", "run", name],
        input=json.dumps(data),
        text=True,
        cwd="/",
        capture_output=True,
        timeout=75,
    )
    if p.returncode:
        raise RuntimeError(p.stderr)
    return json.loads(p.stdout)


def evaluate(d, tests, i):
    v = d["root"]
    while v >= 2:
        q, y, n = d["branches"][v - 2]
        v = y if tests[q][i] else n
    return v


def satisfies(x, f):
    return all(any(x[abs(j) - 1] == (j > 0) for j in c) for c in f)


def measure(n, cases):
    # Send sub-batches through the same bounded launcher used by Claude.
    blocks = [
        cli("duality_study", dict(variables=n, formulas=cases[i : i + 32])) for i in range(0, len(cases), 32)
    ]
    tests = [sum((b["tests"][i] for b in blocks), []) for i in range(8)]
    target = sum((b["target"] for b in blocks), [])

    def fit(a, b):
        return cli("orthogonal_panel", dict(tests=[c[a:b] for c in tests], target=target[a:b]))

    p = fit(0, len(cases))
    sizes = []
    for i, f in enumerate(cases):
        probe = run("probe_sat", dict(variables=n, clauses=f))
        count = sum(satisfies(x, f) for x in itertools.product((0, 1), repeat=n))
        assert count == probe["count"] and bool(count) == bool(target[i])
        assert (probe["probe_search"]["minimum"] == n) == bool(count)
        if count:
            assert satisfies(probe["assignment"], f)
        sizes.append((probe["expanded"], probe["peak"]))
    for k, item in enumerate(p["prefixes"]):
        assert item["opposite_pairs"] == sum(
            all(col[i] == col[j] for col in tests[:k])
            for i, t in enumerate(target)
            if t
            for j, u in enumerate(target)
            if not u
        )
    controls = [
        run("orthogonal_panel", dict(tests=tests, target=[0] * len(cases)))["minimum_support"]["minimum"],
        run("orthogonal_panel", dict(tests=[target], target=target))["minimum_support"]["minimum"],
    ]
    assert controls == [0, 1]
    result = {
        "variables": n,
        "cases": len(cases),
        "sat": sum(target),
        "formula_digest": hashlib.sha256(json.dumps(cases).encode()).hexdigest(),
        "masks_per_case": 4**n,
        "mean_expanded": sum(s[0] for s in sizes) / len(cases),
        "max_expanded": max(s[0] for s in sizes),
        "max_peak": max(s[1] for s in sizes),
        "tests": blocks[0]["test_names"],
        "all": p,
        "controls": controls,
    }
    if n == 6:
        train = fit(0, 128)
        result.update(train=train)
        if "decoder" in train:
            result["held_out_errors"] = [
                i for i in range(128, 256) if evaluate(train["decoder"], tests, i) != target[i]
            ]
            result["held_out_positives"] = sum(target[128:])
    pair = next(r for r in reversed(p["prefixes"]) if r["escape_pair"])
    examples = []
    for i in pair["escape_pair"]:
        item = dict(index=i, formula=cases[i], target=target[i], profile=[c[i] for c in tests])
        if n == 6:
            try:
                x = cli("joint_repair", {"clauses": cases[i]})
                assert int(not x["minimum_interior"]) == target[i]
                item["original"] = x
            except RuntimeError as e:
                item["original_failure"] = str(e)[:180]
                x = cli("joint_repair", {"clauses": cases[i], "decompose": True})
                assert int(not x["minimum_interior"]) == target[i]
                item["conditioned"] = x
        examples.append(item)
    result.update(deepest=pair["tests"], witness=examples)
    return result


def challenge():
    # Exploratory, selected after inspecting the first fit.
    edge_sets = [
        list(itertools.combinations(range(4), 2)),
        [(i, (i + 1) % 5) for i in range(5)]
        + [(i + 5, 5 + (i + 2) % 5) for i in range(5)]
        + [(i, i + 5) for i in range(5)],
    ]
    trials = []
    for k, edges in enumerate(edge_sets):
        forms = []
        for odd in (2, 1):
            f = []
            for i in range(4 if not k else 10):
                labels = [j for j, e in enumerate(edges, 1) if i in e]
                assert len(labels) == 3
                for bits in itertools.product((0, 1), repeat=3):
                    if sum(bits) % 2 != (i < odd):
                        f.append([-x if b else x for x, b in zip(labels, bits)])
            forms.append(f)
        for lift in range(k + 1):
            n = len(edges) + lift
            cases = [[[*c, t] for c in f for t in (n, -n)] for f in forms] if lift else forms
            result = cli("duality_study", dict(variables=n, formulas=cases, parity=True))
            check = [cli("probe_sat", dict(variables=n, clauses=f, parity=True)) for f in cases]
            for f, w in zip(cases, check):
                assert w["count"] == sum(satisfies(x, f) for x in itertools.product((0, 1), repeat=n))
            assert result["target"] == [1, 0]
            assert result["tests"][-1] == [0, 1]
            trials.append(dict(n=n, cases=cases, result=result, checks=check))
    return trials


def padding(forms):
    trials = []
    for count in (4, 1):
        cases = [[[*c, u, v] for c in f[:count] for u in (2, -2) for v in (3, -3)] + f[count:] for f in forms]
        result = cli("duality_study", dict(variables=15, formulas=cases, parity=True, affine=True))
        checks = [cli("affine_cnf", dict(variables=15, clauses=f)) for f in cases]
        for f, y, w in zip(cases, result["target"], checks):
            exact = sum(satisfies(x, f) for x in itertools.product((0, 1), repeat=15))
            assert bool(exact) == bool(y) and w.get("count", exact) == exact
        trials.append(dict(replaced=count, cases=cases, result=result, checks=checks))
    return trials


def main():
    assert __debug__
    clauses = [[1], [-1], [2], [-2], *map(list, itertools.product([1, -1], [2, -2]))]
    small = [[c for i, c in enumerate(clauses) if mask >> i & 1] for mask in range(256)]
    r = random.Random(14122026)
    large = [
        [[i * r.choice([-1, 1]) for i in r.sample(range(1, 7), 3)] for _ in range(26)] for _ in range(256)
    ]
    stage = cli("orthogonality_stage", dict(stage=12, variables=1, limit=73))
    raw = [cli("joint_repair", dict(clauses=f)) for f in stage["formulas"]]
    assert [r["minimum_interior"] for r in raw] == [0, 1]
    data = {
        "stage": stage,
        "original_on_stage_witness": raw,
        "version": __version__,
        "plan": hashlib.sha256((ROOT / "docs/duality-plan.md").read_bytes()).hexdigest(),
        "quantifiers": cli(
            "asymptotic_orthogonality",
            dict(both=[0, 1], stage_only=[1, 1], test_only=[1, 1], different=[1, 0], target_cycle=[1]),
        ),
        "runs": [measure(2, small), measure(6, large)],
        "exploratory": challenge(),
    }
    data["padding"] = padding(data["exploratory"][1]["cases"])
    print(json.dumps(data, indent=2))


if __name__ == "__main__":
    main()
