"""Independent finite witnesses for the validation note; no new benchmark."""
from fractions import Fraction as F
from itertools import combinations
from math import comb
from pathlib import Path
import importlib.util
import json

ROOT = Path(__file__).resolve().parents[1]
spec = importlib.util.spec_from_file_location('validation', Path(__file__).with_name('exp06_shared_validation.py'))
v = importlib.util.module_from_spec(spec)
spec.loader.exec_module(v)


def main():
    checks = {}
    # Count misses directly, independently of the closed-form derivation.
    cases = 0
    for m in range(2, 9):
        for d in range(m+1):
            defects = set(range(d))
            for k in range(m+1):
                samples = list(combinations(range(m), k))
                observed = F(sum(not defects.intersection(s) for s in samples), len(samples))
                expected = F(comb(m-d, k), comb(m, k)) if k <= m-d else F(0)
                assert observed == expected
                cases += 1
    checks['hypergeometric_counting_cases'] = cases

    assert [[v.task(t, f) for t in range(3)] for f in (1, 2, 3)] == [[1, 0, 1], [0, 1, 1], [1, 1, 0]]
    checks['one_error_multiple_tasks_and_masking'] = 'PASS'
    base = v.fit(v.supplied_observations())
    assert all(base[s] == base[s ^ 8] for s in range(32))
    checks['discarded_x4_witness'] = 'Every baseline output fiber pairs opposite x4 values.'

    candidates = v.make_candidates()
    assert all(d[s] == 0 for d in candidates for s in v.KNOWN)
    singletons = [d for d in candidates if sum(bool(x) for x in d) == 1]
    assert len(singletons) == 54
    # Every untested state admits all three distinct invisible changes.
    assert all(sum(d[s] != 0 for d in singletons) == 3 for s in v.U)
    checks['unobserved_exception_witnesses'] = len(singletons)
    membership = {}
    for category, _, delta in v.worlds():
        membership.setdefault(category, set()).add(delta in candidates)
    assert membership['paired_misspecified'] == {False}
    assert membership['mixed_misspecified'] == {False}
    checks['candidate_family_membership'] = {k: sorted(a) for k, a in membership.items()}

    # A single-bit probe detects two of three flip directions, a joint probe
    # all three. First-alarm stopping leaves the hit event unchanged.
    equations = 0
    probs = v.distribution('uniform')
    for method in v.METHODS:
        schedule = v.make_schedule(method, probs, (0, 1, 2), candidates)
        cache = {}
        spend = 0
        for step in schedule['steps']:
            s, m = step['state'], step['mask']
            cache[s] = cache.get(s, 0) | m
            spend += step['cost']
            expected_hits = sum(3 if m == 3 else 2 for m in cache.values())
            hits = sum(any(d[s] & m for s, m in cache.items()) for d in singletons)
            assert hits == expected_hits
            missing_cost = sum((17 if s not in cache else 8*(2-v.pop(cache[s]))) for s in v.U)
            assert spend+missing_cost == 306
            equations += 1
    checks['partial_probe_and_repair_conservation_cases'] = equations

    constant = tuple(0 for _ in range(32))
    raw = tuple(s & 1 for s in range(32))
    parity = tuple((s & 1) ^ ((s >> 1) & 1) for s in range(32))
    assert v.runtime_plan(constant, 'uniform', (0,))[0] == 0
    assert v.runtime_plan(raw, 'uniform', (0,))[0] == 1
    assert v.runtime_plan(parity, 'uniform', (0,))[0] == 2
    assert v.runtime_plan(base, 'uniform', (0,))[0] == 1.75
    checks['runtime_planner_known_optima'] = 4
    result = {'status': 'PASS; finite witnesses accompany written proofs', 'checks': checks}
    if '--write-json' in __import__('sys').argv:
        path = ROOT/'2031/shared-validation-economics/mathematical-checks.json'
        path.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result))


if __name__ == '__main__':
    main()
