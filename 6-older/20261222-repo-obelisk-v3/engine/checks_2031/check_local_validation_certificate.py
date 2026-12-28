"""Exhaustive finite witnesses for LOCAL_CERTIFICATE.md; no fitted benchmark.

The general result is proved in the note. This enumerates all two-block,
two-parent Boolean tables and checks exact identification, repair and the
unrestricted exception. Prior artifacts are not modified.
"""
from itertools import product
from pathlib import Path
import hashlib
import json

ROOT = Path(__file__).resolve().parents[1]
DEST = ROOT/'2031/shared-validation-economics/local-certificate-checks.json'


def read(table, local):
    return (table >> local) & 1


def evaluate(tables, x):
    return read(tables[0], x & 3) | (read(tables[1], (x >> 2) & 3) << 1)


def parity(y, mask):
    return bin(y & mask).count('1') % 2


def main():
    models = tuple(product(range(16), repeat=2))
    states = tuple(range(16))
    functions = {m: tuple(evaluate(m, x) for x in states) for m in models}
    comparisons = 0
    local_repair_cases = 0
    task_implications = 0
    for learned in models:
        for actual in models:
            # Eight scalar audits identify every local table entry. Their
            # global executions can share input preparations where possible.
            transcript = tuple(read(actual[j], u) for j in range(2) for u in range(4))
            expected = tuple(read(learned[j], u) for j in range(2) for u in range(4))
            assert (transcript == expected) == (functions[actual] == functions[learned])
            reconstructed = tuple(sum(transcript[4*j+u] << u for u in range(4)) for j in range(2))
            assert reconstructed == actual
            assert functions[reconstructed] == functions[actual]
            comparisons += 1
            # Simulate a valid local counterexample and repair that block.
            # Other blocks are NOT declared correct without checking them.
            for j in range(2):
                if learned[j] == actual[j]:
                    continue
                mismatch = next(u for u in range(4) if read(learned[j], u) != read(actual[j], u))
                observed = {mismatch: read(actual[j], mismatch)}
                for u in range(4):
                    if u not in observed:
                        observed[u] = read(actual[j], u)
                repaired = list(learned)
                repaired[j] = sum(observed[u] << u for u in range(4))
                assert repaired[j] == actual[j]
                unresolved = {i for i in range(2) if repaired[i] != actual[i]}
                for mask in (1, 2, 3):
                    if not any(mask & (1 << i) for i in unresolved):
                        assert all(parity(evaluate(repaired, x), mask) == parity(evaluate(actual, x), mask) for x in states)
                        task_implications += 1
                local_repair_cases += 1

    # Tight scalar-read lower bound: omit any one parameter, then change only
    # that parameter. All other scalar audit responses remain identical.
    invisible_parameter_cases = 0
    for learned in models:
        for j in range(2):
            for u in range(4):
                other = list(learned)
                other[j] ^= 1 << u
                assert all(read(learned[i], v) == read(other[i], v)
                           for i in range(2) for v in range(4) if (i, v) != (j, u))
                assert functions[learned] != functions[tuple(other)]
                invisible_parameter_cases += 1

    # Removing enforced locality defeats the representative-input check.
    base = (6, 6)  # Both local XOR tables.
    local_audits = [(j, u if j == 0 else u << 2) for j in range(2) for u in range(4)]
    def unrestricted(x):
        return evaluate(base, x) ^ (1 if x == 15 else 0)
    assert all(((evaluate(base, x) >> j) & 1) == ((unrestricted(x) >> j) & 1) for j, x in local_audits)
    assert unrestricted(15) != evaluate(base, 15)
    assert all(evaluate(base, x) == unrestricted(x) for x in states if x != 15)
    # The bad output actually depends on the allegedly excluded variables:
    assert (unrestricted(3) & 1) != (unrestricted(15) & 1)

    result = {'status': 'PASS; finite witnesses, not a substitute for the general proof',
              'learned_actual_model_pairs': comparisons,
              'localized_repair_cases': local_repair_cases,
              'task_transfer_implications': task_implications,
              'unobserved_parameter_lower_bound_witnesses': invisible_parameter_cases,
              'unrestricted_exception': {'state': 15, 'passes_all_eight_local_audits': True,
                                         'violates_locality': True},
              'large_example_derived_not_enumerated': {'global_input_bits': 24, 'independent_output_blocks': 12,
                                                       'parents_per_block': 2, 'global_states': 2**24,
                                                       'required_scalar_audits': 48,
                                                       'remaining_audits_to_repair_one_witnessed_block': 3},
              'script_sha256': hashlib.sha256(Path(__file__).read_bytes()).hexdigest()}
    if '--write-json' in __import__('sys').argv:
        DEST.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result))


if __name__ == '__main__':
    main()
