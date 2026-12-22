#!/usr/bin/env python3
"""Solve small unit-counter records exactly. Exponential time in general."""
import argparse
from collections import Counter
from fractions import Fraction as F
from itertools import combinations
import json
from pathlib import Path


def check(ok, msg):
    if not ok:
        raise ValueError(msg)


def validate(data):
    """Every row must receive one hit. Validate a supplied possible history."""
    rows, packets, base = data['counters'], data['packets'], data['baseline']
    def names(xs):
        return (isinstance(xs, list) and all(isinstance(x, str) and x for x in xs)
                and len(set(xs)) == len(xs))
    check(names(rows) and rows and isinstance(packets, dict) and names(list(packets)),
          'Need nonempty counters and uniquely named packets')
    check(names(base) and set(base) <= set(packets), 'Invalid baseline names')
    for p in packets.values():
        check(names(p['hits']) and p['hits'] and set(p['hits']) <= set(rows), 'Invalid incidence')
        check(type(p['early']) is bool and type(p['sign']) is int and p['sign'] in (-1, 1),
              'Invalid time or sign')
    check(Counter(c for j in base for c in packets[j]['hits']) == Counter(rows),
          'Baseline fails the unit counters')


def histories(data):
    """Choose a counter with fewest disjoint completions. Branch on its unique hit."""
    validate(data)
    cols = {j:frozenset(p['hits']) for j, p in data['packets'].items()}
    incident = {r:tuple(j for j in cols if r in cols[j]) for r in data['counters']}
    def visit(remaining, chosen):
        if not remaining:
            yield chosen
            return
        choices = min(([j for j in incident[r] if cols[j] <= remaining]
                       for r in sorted(remaining)), key=len)
        for j in choices:
            yield from visit(remaining - cols[j], chosen | {j})
    yield from visit(frozenset(incident), frozenset())


def measure(data, h, mode, n):
    packets = data['packets']
    check(type(n) is int and n >= 2, 'Require n >= 2')
    if mode == 'neutral':
        return F(len(h), n)
    if mode == 'early':
        return F(sum(packets[j]['early'] for j in h), n)
    check(mode == 'signed' and len(h) <= n, 'Unknown mode or signed history exceeds capacity')
    return F(len(h), n) - F(sum(packets[j]['sign'] for j in h), n)**2


def minimum(packets, values):
    """Smallest fixed set of packet bits separating every unequal-output pair."""
    differences = {a ^ b for a, b in combinations(values, 2) if values[a] != values[b]}
    active = sorted(set().union(*differences))
    check(set(active) <= set(packets), 'Unknown packet')
    for size in range(len(active)+1):
        for subset in combinations(active, size):
            if all(not difference.isdisjoint(subset) for difference in differences):
                return subset
    raise AssertionError('The whole set always suffices')


def report(data, mode, n):
    values = {h:measure(data, h, mode, n) for h in histories(data)}
    lo, hi = min(values.values()), max(values.values())
    def witness(v):
        return sorted(next(h for h in values if values[h] == v))
    result = dict(n=n, mode=mode, histories=len(values), forced=(lo == hi),
                  possible_u=list(map(str, sorted(set(values.values())))),
                  lower_witness=witness(lo), upper_witness=witness(hi),
                  minimum_fixed_inspections=list(minimum(data['packets'], values)),
                  unavoidable_positive=(lo > 0), scalar_minimax=str((lo+hi)/2),
                  scalar_radius=str((hi-lo)/2))
    if mode != 'signed':
        result.update(raw_operator_minimax=str(hi))
    return result


def reduction(q, triples, uniform=True):
    """Map 3q indexed elements and a family of triples to unit counters."""
    m = 3*q
    check(q > 0 and all(len(t) == len(set(t)) == 3 and set(t) <= set(range(m))
                        for t in triples), 'Not a family of triples')
    rows = [f'{letter}{i}' for letter in ('RSET' if uniform else 'RSE') for i in range(m)]
    packets = {}
    def add(name, hits, early, sign=1):
        packets[name] = dict(hits=hits, early=early, sign=sign)
    for i in range(m):
        add(f'z{i}', [f'R{i}', f'S{(i-1)%m}', f'E{i}'], True)
        add(f'b{i}', [f'R{i}', f'S{i}'] + ([f'T{i}'] if uniform else []), False)
    for j, t in enumerate(triples):
        add(f'x{j}', [f'E{i}' for i in t], False)
    if uniform:
        for j in range(q):
            add(f'c{j}', [f'T{3*j+l}' for l in range(3)], True, -1)
    return dict(counters=rows, packets=packets, baseline=[j for j in packets if packets[j]['early']])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('record', type=Path)
    parser.add_argument('--mode', choices=['neutral', 'early', 'signed'], default='early')
    parser.add_argument('--n', type=int, required=True, help='number of labels in each row')
    args = parser.parse_args()
    try:
        print(json.dumps(report(json.loads(args.record.read_text()), args.mode, args.n), indent=2))
    except (ValueError, TypeError, KeyError, OSError) as exc:
        parser.error(str(exc))


if __name__ == '__main__':
    main()
