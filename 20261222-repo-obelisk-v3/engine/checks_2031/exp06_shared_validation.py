"""Finite validation economics. Protocol frozen before implementation.

Selectors see candidate predictions, prior data, task definitions and prices.
Evaluator-owned worlds are used only after schedules are frozen. Stdlib only.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations
from math import sqrt
from pathlib import Path
import hashlib
import json
import random

ROOT = Path(__file__).resolve().parents[1]
SPEC = ROOT / 'lab/specs/exp06_shared_validation.json'
OUT = ROOT / 'lab/results/exp06_shared_validation.json'
KNOWN_X = (0, 1, 2, 4, 8, 3, 15)
KNOWN = tuple(16*z+x for z in range(2) for x in KNOWN_X)
U = tuple(s for s in range(32) if s not in KNOWN)
TASK_MASK = (1, 2, 3)
METHODS = ('random_joint', 'coverage_joint', 'disagreement', 'task_aware',
           'direct_task_coverage', 'scoped_task_coverage', 'exhaustive_joint')


def pop(x):
    return bin(x).count('1')


def task(t, y):
    return pop(TASK_MASK[t] & y) % 2


def supplied_observations():
    # Only the previously fitted affine program supplies these 14 responses.
    return {s: (((s & 1) ^ (((s >> 4) & 1) & ((s >> 2) & 1))) |
                ((((s >> 1) & 1) ^ (((s >> 4) & 1) & ((s >> 2) & 1))) << 1))
            for s in KNOWN}


def fit(observations):
    result = []
    for s in range(32):
        z, x = divmod(s, 16)
        zero = observations[16*z]
        y = zero
        for i in range(4):
            if x & (1 << i):
                y ^= observations[16*z+(1 << i)] ^ zero
        result.append(y)
    assert all(result[s] == y for s, y in observations.items())
    return tuple(result)


def distribution(name):
    weights = []
    for s in range(32):
        weights.append(1 if name == 'uniform' else
                       (3 if s & 16 else 1)*(3 if s & 8 else 1))
    total = sum(weights)
    return tuple(w/total for w in weights)


def candidate_supports():
    supports = {(s,) for s in U}
    supports.update(tuple(s for s in U if (s >> 4) == z) for z in range(2))
    supports.update(tuple(s for s in U if (s >> i) & 1 == b)
                    for i in range(4) for b in range(2))
    supports.add(U)
    return sorted(supports)


def make_candidates():
    # All locations and literal roles treated symmetrically; no truth callback.
    candidates = [tuple(0 for _ in range(32))]
    for support in candidate_supports():
        for flip in (1, 2, 3):
            candidates.append(tuple(flip if s in support else 0 for s in range(32)))
    return tuple(candidates)


def candidate_risks(candidates, probs, tasks):
    return tuple(sum(probs[s]*sum(task(t, d[s]) for t in tasks)/len(tasks)
                     for s in range(32)) for d in candidates)


def distance(s, observed):
    return min(pop(s ^ old) for old in observed)


def make_schedule(method, probs, declared, candidates, seed=0):
    """Build the all-success branch. Stop/repair behavior is evaluator-only.

    Counters cover actual Python-level scoring loops, not CPU instructions.
    Candidate costs are charged only to methods that construct/use them.
    """
    rng = random.Random(seed)
    cache = {s: 3 for s in KNOWN}
    survivors = list(range(len(candidates)))
    uses_candidates = method in ('disagreement', 'task_aware')
    risk = candidate_risks(candidates, probs, declared) if method == 'task_aware' else None
    work = {'candidate_table_cells': len(candidates)*32 if uses_candidates else 0,
            'candidate_task_evaluations': len(candidates)*32*len(declared) if risk else 0,
            'action_scores': 0, 'candidate_checks': 0, 'coverage_distances': 0,
            'cache_checks': 0}
    setup = dict(work)
    steps = []
    while True:
        available = [s for s in U if cache.get(s, 0) != 3]
        if not available:
            break
        if method == 'random_joint':
            work['action_scores'] += len(available)
            s = rng.choices(available, weights=[probs[v] for v in available])[0]
            mask = 3 ^ cache.get(s, 0)
        elif method in ('coverage_joint', 'exhaustive_joint'):
            if method == 'coverage_joint':
                observed = list(cache)
                work['coverage_distances'] += len(available)*len(observed)
                s = max(available, key=lambda v: (distance(v, observed), -v))
            else:
                s = available[0]
            mask = 3 ^ cache.get(s, 0)
        elif method in ('direct_task_coverage', 'scoped_task_coverage'):
            counts = {t: sum(cache.get(v, 0) & TASK_MASK[t] == TASK_MASK[t] for v in U)
                      for t in declared}
            work['cache_checks'] += len(U)*len(declared)
            remaining = [t for t in declared if counts[t] < len(U)]
            if not remaining:
                break
            t = min(remaining, key=lambda t: (counts[t], t))
            choices = [v for v in U if cache.get(v, 0) & TASK_MASK[t] != TASK_MASK[t]]
            observed = [v for v in cache if cache[v] & TASK_MASK[t] == TASK_MASK[t]]
            work['coverage_distances'] += len(choices)*len(observed)
            s = max(choices, key=lambda v: (distance(v, observed), -v))
            mask = TASK_MASK[t] & (3 ^ cache.get(s, 0))
        else:
            best = None
            normalizer = len(candidates)-1 + len(survivors)-1
            for v in available:
                missing = 3 ^ cache.get(v, 0)
                for m in (1, 2, 3):
                    if m & missing != m:
                        continue
                    cost = 8*pop(m)+(0 if v in cache else 1)
                    work['action_scores'] += 1
                    work['candidate_checks'] += len(survivors)
                    if method == 'disagreement':
                        counts = [0]*4
                        for j in survivors:
                            counts[candidates[j][v] & m] += len(candidates)-1 if j == 0 else 1
                        score = (1-sum((n/normalizer)**2 for n in counts))/cost
                    else:
                        score = sum(risk[j] for j in survivors if candidates[j][v] & m)/(normalizer*cost)
                    choice = (score, -v, -m)
                    if best is None or choice > best[0]:
                        best = (choice, v, m)
            _, s, mask = best
        cost = 8*pop(mask)+(0 if s in cache else 1)
        cache[s] = cache.get(s, 0) | mask
        if uses_candidates:
            work['candidate_checks'] += len(survivors)
            survivors = [j for j in survivors if candidates[j][s] & mask == 0]
        steps.append({'state': s, 'mask': mask, 'cost': cost, 'work': dict(work),
                      'surviving_models': len(survivors) if uses_candidates else None})
    return {'setup': setup, 'steps': steps}


def worlds():
    # This function is called only after all validation schedules are frozen.
    result = []
    def add(category, label, support, flip):
        result.append((category, label, tuple(flip if s in support else 0 for s in range(32))))
    add('clean', 'clean', (), 0)
    for s in U:
        for f in (1, 2, 3):
            add('singleton', f'{s}:{f}', (s,), f)
    for z in range(2):
        for f in (1, 2, 3):
            add('context', f'{z}:{f}', tuple(s for s in U if s >> 4 == z), f)
    for i in range(4):
        for b in range(2):
            for f in (1, 2, 3):
                add('dependency', f'{i}:{b}:{f}', tuple(s for s in U if (s >> i) & 1 == b), f)
    for f in (1, 2, 3):
        add('broad', str(f), U, f)
    for a, b in combinations(U, 2):
        for f in (1, 2, 3):
            add('paired_misspecified', f'{a},{b}:{f}', (a, b), f)
    result.append(('mixed_misspecified', 'context-dependent-direction',
                   tuple((1 if s < 16 else 2) if s in U else 0 for s in range(32))))
    return result


@lru_cache(None)
def runtime_plan(table, dist_name, tasks):
    """Exact cost-optimal deterministic tree over five raw features.

    All-output audits cost >=8; all five features cost4.25, so audit queries
    are strictly dominated even at any partial history. No oracle advantage.
    """
    probs = distribution(dist_name)
    work = {'planner_states': 0, 'planner_partitions': 0}
    zero_masks = tuple(sum(1 << s for s in range(32) if not (s >> q) & 1) for q in range(5))
    full = (1 << 32)-1
    @lru_cache(None)
    def mass(states):
        return sum(probs[s] for s in range(32) if states >> s & 1)
    values = []
    for t in tasks:
        positive = sum(1 << s for s in range(32) if task(t, table[s]))
        @lru_cache(None)
        def solve(states):
            work['planner_states'] += 1
            if states & positive == 0 or states & positive == states:
                return 0.0
            best = float('inf')
            for q, zeros in enumerate(zero_masks):
                left = states & zeros
                right = states ^ left
                if not left or not right:
                    continue
                work['planner_partitions'] += 1
                p = mass(left)/mass(states)
                cost = (0.25 if q == 4 else 1)+p*solve(left)+(1-p)*solve(right)
                best = min(best, cost)
            return best
        values.append(solve(full))
    return sum(values)/len(values), work


def has_task_error(cache, delta, tasks):
    return any(cache.get(s, 0) & TASK_MASK[t] == TASK_MASK[t] and task(t, delta[s])
               for s in cache for t in tasks)


def evaluate(schedule, method, budget, delta, declared, later, risk, base_runtime, repaired_runtime):
    cache = {s: 3 for s in KNOWN}
    cost = 0
    structural_found = False
    alarm = False
    task_alarm = False
    work = dict(schedule['setup'])
    used = 0
    output_comparisons = 0
    task_checks = 0
    for step in schedule['steps']:
        # The next action must be selected to discover it exceeds the cap.
        work = step['work']
        if cost+step['cost'] > budget:
            break
        s, m = step['state'], step['mask']
        cost += step['cost']
        used += 1
        output_comparisons += pop(m)
        task_checks += len(declared)
        cache[s] = cache.get(s, 0) | m
        structural_found |= bool(delta[s] & m)
        task_alarm |= any(cache[s] & TASK_MASK[t] == TASK_MASK[t] and task(t, delta[s])
                          for t in declared)
        alarm = task_alarm if method == 'scoped_task_coverage' else structural_found
        if alarm:
            break
    late = not alarm and declared != later and has_task_error(cache, delta, later)
    repair = bool(alarm or late)
    repair_cost = 306-cost if repair else 0
    repaired = repaired_runtime if repair else base_runtime
    result = {'counterexample_found': float(structural_found),
              'task_alarm_during_validation': float(task_alarm),
              'late_task_alarm': float(late), 'repair_probability': float(repair),
              'downstream_error': 0.0 if repair else risk,
              'false_reassurance': float(not repair and risk > 0),
              'unrepaired': float(not repair),
              'initial_error': risk, 'validation_cost': cost, 'repair_cost': repair_cost,
              'validation_actions': used, 'runtime_cost': repaired[0] if repair else base_runtime[0],
              'validation_output_comparisons': output_comparisons,
              'validation_task_checks': task_checks,
              'late_task_checks_upper_bound': len(cache)*len(later) if declared != later and not alarm else 0,
              'repair_table_entries': sum(2-pop(cache.get(s, 0)) for s in U) if repair else 0,
              'repair_task_evaluations': 32*len(later) if repair else 0,
              'initial_planner_states': base_runtime[1]['planner_states'],
              'initial_planner_partitions': base_runtime[1]['planner_partitions'],
              'repair_planner_states': repaired_runtime[1]['planner_states'] if repair else 0,
              'repair_planner_partitions': repaired_runtime[1]['planner_partitions'] if repair else 0}
    result.update(work)
    return result


def main():
    protocol = json.loads(SPEC.read_text())
    prereg = json.loads((ROOT/'2031/shared-validation-economics/preregistration.json').read_text())
    assert hashlib.sha256(SPEC.read_bytes()).hexdigest() == prereg['protocol_sha256']
    base = fit(supplied_observations())
    candidates = make_candidates()
    scenarios = {'trio': ((0, 1, 2), (0, 1, 2)),
                 'transfer': ((0,), (0, 1, 2)), 'parity': ((2,), (2,))}
    schedules = {}
    for dist in ('uniform', 'skew'):
        for scenario, (declared, later) in scenarios.items():
            for method in METHODS:
                seeds = range(128) if method == 'random_joint' else (0,)
                schedules[dist, scenario, method] = [make_schedule(method, distribution(dist), declared, candidates, seed) for seed in seeds]
    schedule_digest = hashlib.sha256(json.dumps({str(k): v for k, v in schedules.items()}, sort_keys=True).encode()).hexdigest()
    print('Schedules frozen; evaluating worlds.', flush=True)
    suite = worlds()
    counts = {c: sum(w[0] == c for w in suite) for c in sorted({w[0] for w in suite})}
    records = []
    for dist in ('uniform', 'skew'):
        probs = distribution(dist)
        world_info = {}
        for scenario, (declared, later) in scenarios.items():
            base_runtime = runtime_plan(base, dist, later)
            for wi, (_, _, delta) in enumerate(suite):
                risk = sum(probs[s]*sum(task(t, delta[s]) for t in later)/len(later) for s in range(32))
                actual = tuple(a ^ d for a, d in zip(base, delta))
                world_info[scenario, wi] = (risk, runtime_plan(actual, dist, later))
            for method in METHODS:
                # Aggregate by seed before computing MC standard error: worlds
                # sharing a schedule are dependent, not independent replicates.
                buckets = defaultdict(list)
                for schedule in schedules[dist, scenario, method]:
                    sums = defaultdict(lambda: defaultdict(float))
                    for wi, (category, _, delta) in enumerate(suite):
                        risk, repaired_runtime = world_info[scenario, wi]
                        for budget in protocol['budgets']:
                            metrics = evaluate(schedule, method, budget, delta, declared, later,
                                               risk, base_runtime, repaired_runtime)
                            for key, value in metrics.items():
                                sums[category, budget][key] += value/counts[category]
                    for key, values in sums.items():
                        buckets[key].append(dict(values))
                for (category, budget), samples in buckets.items():
                    n = len(samples)
                    means = {k: sum(s[k] for s in samples)/n for k in samples[0]}
                    se = {k: sqrt(sum((s[k]-means[k])**2 for s in samples)/(n*(n-1))) if n > 1 else 0
                          for k in means}
                    totals = {}
                    for deployments in protocol['deployments']:
                        totals[str(deployments)] = {'acquisition_cost': 238+means['validation_cost']+means['repair_cost']+deployments*means['runtime_cost'],
                                                   'expected_wrong_decisions': deployments*means['downstream_error']}
                    records.append({'distribution': dist, 'scenario': scenario, 'method': method,
                                    'category': category, 'budget': budget, 'world_count': counts[category],
                                    'seeds': n, 'mean': means, 'mc_standard_error': se, 'totals': totals,
                                    'risk_conditional_on_no_repair': means['downstream_error']/means['unrepaired'] if means['unrepaired'] else None})
            print('Completed', dist, scenario, flush=True)
    # Access-matched certificates: joint sweeps, and each declared task's table.
    for r in records:
        if r['budget'] == 306 and (r['method'] not in ('direct_task_coverage', 'scoped_task_coverage') or r['scenario'] != 'transfer'):
            assert r['mean']['downstream_error'] < 1e-12
        if r['category'] == 'clean':
            assert r['mean']['repair_probability'] == 0 and r['mean']['downstream_error'] == 0
    output = {'experiment': protocol['experiment'], 'protocol_sha256': prereg['protocol_sha256'],
              'script_sha256': hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
              'schedule_sha256_before_world_evaluation': schedule_digest,
              'domain_size': 32, 'known_states': KNOWN, 'unknown_states': U,
              'candidate_count': len(candidates), 'world_counts': counts,
              'common_fit_cost': 238, 'full_additional_table_cost': 306,
              'common_fit_work': {'coefficient_xors': 8, 'fit_table_xors': 64, 'known_validation_comparisons': 4},
              'instrumentation': 'One supplied deterministic prepare/read interface; human fixture, implementation and unit-calibration labor unmeasured. No claim of saving those costs.',
              'direct_execution_baseline': {'trio_and_transfer_per_deployment': 32/3, 'parity_per_deployment': 16, 'fit_cost': 0, 'error': 0},
              'discarded_distinction': {'witness_states': [0, 8], 'same_baseline_outputs': base[0] == base[8],
                                       'different_x4': True, 'best_output_only_error_uniform': 0.5,
                                       'raw_x4_acquisition_cost': 1, 'raw_x4_error': 0},
              'initial_planning': {d: {s: runtime_plan(base, d, ts[1]) for s, ts in scenarios.items()} for d in ('uniform', 'skew')},
              'schedule_examples': {str(k): [{'state': x['state'], 'mask': x['mask'], 'cost': x['cost']} for x in v[0]['steps']] for k, v in schedules.items()},
              'records': records}
    OUT.write_text(json.dumps(output, indent=2)+'\n')
    print(json.dumps({'output': str(OUT), 'records': len(records), 'world_counts': counts,
                      'candidate_count': len(candidates), 'checks': 'PASS'}), flush=True)


if __name__ == '__main__':
    main()
