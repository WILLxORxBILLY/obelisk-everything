#!/usr/bin/env python3
"""Offline scorer only. No network, training, key adjudication or replay. See scoring/README.md."""
from __future__ import annotations

import argparse
from collections import Counter
from hashlib import sha256
from itertools import combinations
import json
from math import comb, isfinite
from pathlib import Path
import sys

ROLES = ('affirm', 'deny', 'past', 'quote', 'question', 'qualified', 'other', 'unclear')
ARMS = ('keyword', 'text', 'state')
ARM_FILES = {'keyword': 'keyword.jsonl', 'text': 'context.jsonl', 'state': 'lag.jsonl'}
KEYS = ('key1', 'key2')
STREAMS = KEYS + ARMS
RATINGS = ('plausible', 'implausible', 'indeterminate')


def require(ok, message):
    if not ok:
        raise ValueError(message)


def object_from_pairs(pairs):
    result = dict(pairs)
    require(len(result) == len(pairs), 'duplicate JSON field')
    return result


def finite_float(value):
    result = float(value)
    require(isfinite(result), f'nonfinite number: {value}')
    return result


def string(row, field, *, empty=False):
    value = row.get(field)
    require(isinstance(value, str) and (empty or value.strip()), f'invalid {field}: expected string')


def read_file(path, stream):
    data = path.read_bytes()
    rows, positions = {}, set()
    lines = data.decode('utf-8').split('\n')
    if lines[-1] == '':
        lines.pop()  # optional single trailing newline; interior blank lines are errors
    for lineno, line in enumerate(lines, 1):
        try:
            row = json.loads(line, object_pairs_hook=object_from_pairs, parse_float=finite_float,
                             parse_constant=finite_float)
            require(isinstance(row, dict), 'expected object')
            string(row, 'id')
            i = row['id']
            if stream == 'packet':
                string(row, 'group'); string(row, 'text'); string(row, 'context', empty=True)
                require(type(row.get('order')) is int and row['order'] >= 0, 'invalid order')
                pos = row['group'], row['order']
                require(pos not in positions, f'duplicate group/order {pos!r}')
                positions.add(pos)
            elif stream == 'audit':
                require(row.get('stream') in STREAMS, 'invalid audit stream')
                for k in ('support', 'attribution'):
                    require(row.get(k) in RATINGS, f'invalid {k} review')
                string(row, 'note')
                i = (i, row['stream'])
            else:
                require(row.get('role') in ROLES, 'invalid role')
                string(row, 'speaker'); string(row, 'span', empty=True)
                c = row.get('confidence')
                require(type(c) in (int, float) and 0 <= c <= 1, 'invalid confidence')
                if 'retries' in row:
                    require(type(row['retries']) is int and row['retries'] >= 0, 'invalid retries')
            require(i not in rows, f'duplicate id {i!r}')
            rows[i] = row
        except ValueError as exc:
            raise ValueError(f'{path}:{lineno}: {exc}') from exc
    require(rows or stream == 'audit', f'{path}: empty {stream}')
    return rows, sha256(data).hexdigest()


def rate(num, den):
    return num / den if den else None


def matrix():
    return {r: dict.fromkeys(ROLES, 0) for r in ROLES}


def metrics(ids, ref, pred):
    table = matrix()
    for i in ids:
        table[ref[i]][pred[i]['role']] += 1
    n = len(ids)
    support = {r: sum(row.values()) for r, row in table.items()}
    recall = {r: rate(table[r][r], support[r]) for r in ROLES}
    recalls = [v for v in recall.values() if v is not None]
    correct = sum(table[r][r] for r in ROLES)
    abstain = sum(row['unclear'] for row in table.values())
    return dict(n=n, correct=correct, accuracy=rate(correct, n), unclear=abstain,
                non_unclear=n-abstain, non_unclear_coverage=rate(n-abstain, n),
                answered_accuracy=rate(correct-table['unclear']['unclear'], n-abstain),
                false_affirm=sum(table[r]['affirm'] for r in ROLES if r != 'affirm'),
                missed_affirm=support['affirm']-table['affirm']['affirm'],
                true_affirm_recall=recall['affirm'], support=support, role_recall=recall,
                macro_recall=rate(sum(recalls), len(recalls)), confusion_truth_by_prediction=table)


def sign_test(deltas):
    """Two-sided exact binomial test of equiprobable independent nonzero group signs."""
    plus = sum(d > 0 for d in deltas)
    minus = sum(d < 0 for d in deltas)
    n = plus + minus
    p = min(1, 2 * sum(comb(n, k) for k in range(min(plus, minus)+1)) / 2**n) if n else None
    return dict(improved=plus, worsened=minus, tied=len(deltas)-n, informative=n,
                improved_minus_worsened=plus-minus, two_sided_p=p)


def false_affirm(i, ref, reader):
    return ref[i] != 'affirm' and reader[i]['role'] == 'affirm'


def joint(ids, ref, readers, a, b):
    pairs = matrix()
    correct = dict(both=0, left_only=0, right_only=0, neither=0)
    for i in ids:
        x, y = readers[a][i]['role'], readers[b][i]['role']
        pairs[x][y] += 1
        name = ('both' if y == ref[i] else 'left_only') if x == ref[i] else (
            'right_only' if y == ref[i] else 'neither')
        correct[name] += 1
    return dict(ids=sorted(ids), n=len(ids), correctness=correct, left_role_by_right_role=pairs,
                by_arm={arm: metrics(ids, ref, readers[arm]) for arm in (a, b)})


def evaluate(ref, packet, readers):
    ids = sorted(ref)
    n = len(ids)
    cap = 4*n//5
    ranks = {a: sorted(ids, key=lambda i: (-readers[a][i]['confidence'], i)) for a in ARMS}
    answered = {a: [i for i in ranks[a] if readers[a][i]['role'] != 'unclear'] for a in ARMS}
    k = min(cap, *(len(ans) for ans in answered.values()))
    picked = {a: set(answered[a][:k]) for a in ARMS}
    arms = {}
    for a in ARMS:
        arms[a] = dict(full=metrics(ids, ref, readers[a]), ranked_ids=ranks[a],
                       top80_ids=ranks[a][:cap], top80=metrics(ranks[a][:cap], ref, readers[a]),
                       matched_ids=answered[a][:k], matched=metrics(picked[a], ref, readers[a]))
        arms[a]['top80_non_unclear_over_reference_n'] = rate(arms[a]['top80']['non_unclear'], n)
    paired = {}
    for a, b in combinations(ARMS, 2):
        paired[a+'__'+b] = {name: joint(shared, ref, readers, a, b) for name, shared in (
            ('full', ids), ('common_answered', set(answered[a]) & set(answered[b])),
            ('common_matched', picked[a] & picked[b]))}
    shared = sorted(set.intersection(*(set(v) for v in answered.values())))
    groups = {}
    for group in sorted({row['group'] for row in packet.values()}):
        members = [i for i in ids if packet[i]['group'] == group]
        effects = {}
        for a in ARMS:
            selected = picked[a].intersection(members)
            effects[a] = dict(matched_n=len(selected), matched_false_affirm=sum(
                false_affirm(i, ref, readers[a]) for i in selected),
                full_correct=sum(ref[i] == readers[a][i]['role'] for i in members),
                full_false_affirm=sum(false_affirm(i, ref, readers[a]) for i in members))
        d = effects['text']['matched_false_affirm'] - effects['state']['matched_false_affirm']
        groups[group] = dict(ids=members, n=len(members), by_arm=effects, text_minus_state_false_affirm=d)
    signs = sign_test([g['text_minus_state_false_affirm'] for g in groups.values() if g['n']])
    signs['improvement_fraction_ci95_given_non_tie'] = sign_uncertainty(signs)
    t, s = arms['text'], arms['state']
    st, tx = s['full'], t['full']
    checks = dict(nonzero_matched_coverage=k > 0,
                  fewer_matched_false_affirm=s['matched']['false_affirm'] < t['matched']['false_affirm'],
                  true_affirm_present=st['support']['affirm'] > 0,
                  full_true_affirm_recall_not_lower=(st['missed_affirm'] <= tx['missed_affirm']
                                                      if st['support']['affirm'] else None),
                  full_accuracy_not_lower=st['correct'] >= tx['correct'] if n else None,
                  group_sign_favors_state_at_005=(signs['improved'] > signs['worsened'] and
                                                  signs['two_sided_p'] <= .05)
                  if signs['informative'] else None)
    return dict(n=n, target_k=cap, matched_k=k, matched_coverage=rate(k, n), by_arm=arms,
                common_answered_all=dict(ids=shared, by_arm={a: metrics(shared, ref, readers[a]) for a in ARMS}),
                pairs=paired, groups=groups, group_sign_test=signs, numerical_gate=checks,
                numerical_criteria_met=all(v is True for v in checks.values()))


def evidence(case, row, review):
    span = row['span']
    locations = [field for field in ('text', 'context') if span.strip() and span in case[field]]
    # Localization is a necessary but not sufficient check; never grade speaker aliases.
    return dict(role=row['role'], speaker=row['speaker'], span=span, confidence=row['confidence'],
                retries=row.get('retries'), span_verbatim=bool(locations), locations=locations,
                support_review=review['support'] if review else 'not_reviewed',
                attribution_review=review['attribution'] if review else 'not_reviewed',
                review_note=review['note'] if review else None)


def sign_uncertainty(signs):
    """Exact 95% Clopper-Pearson limits for P(improvement | non-tie), binomial inversion."""
    n, wins = signs['informative'], signs['improved']
    if not n:
        return [None, None]

    def lower(successes):
        if not successes:
            return 0.0
        lo, hi = 0.0, 1.0
        for _ in range(55):
            p = (lo + hi) / 2
            tail = sum(comb(n, k)*p**k*(1-p)**(n-k) for k in range(successes, n+1))
            if tail < .025:
                lo = p
            else:
                hi = p
        return (lo+hi)/2

    return [lower(wins), 1-lower(n-wins)]


def score(paths, audit_path=None):
    files, hashes = {}, {}
    for arm, name in ARM_FILES.items():
        require(paths[arm].name == name, f'{arm} must bind to {name}; got {paths[arm].name}')
    for s in ('packet',) + STREAMS:
        files[s], hashes[s] = read_file(paths[s], s)
    packet = files.pop('packet')
    for s, rows in files.items():
        missing, extra = packet.keys()-rows.keys(), rows.keys()-packet.keys()
        require(not (missing or extra), f'{s}: missing={sorted(missing)!r}, extra={sorted(extra)!r}')
    reviews = {}
    if audit_path is not None:
        reviews, hashes['audit'] = read_file(audit_path, 'audit')
        require(all(i in packet for i, _ in reviews), 'audit: unknown packet ID')
    k1, k2 = ({i: files[s][i]['role'] for i in packet} for s in KEYS)
    consensus = {i: r for i, r in k1.items() if r == k2[i]}
    references = {'consensus': consensus, 'key1': k1, 'key2': k2}
    evaluations = {name: evaluate(ref, packet, files) for name, ref in references.items()}
    agreement = matrix()
    cases = []
    qa = {s: Counter() for s in STREAMS}
    primary = evaluations['consensus']['by_arm']
    ranks = {s: {i: j for j, i in enumerate(primary[s]['ranked_ids'], 1)} for s in ARMS}
    for i in sorted(packet, key=lambda i: (packet[i]['group'], packet[i]['order'])):
        agreement[k1[i]][k2[i]] += 1
        details = {}
        for s in STREAMS:
            e = evidence(packet[i], files[s][i], reviews.get((i, s)))
            details[s] = e
            qa[s]['span_verbatim'] += e['span_verbatim']
            qa[s]['span_context_only'] += e['locations'] == ['context']
            qa[s]['support_'+e['support_review']] += 1
            qa[s]['attribution_'+e['attribution_review']] += 1
            qa[s]['rows_with_retry_metadata'] += e['retries'] is not None
            qa[s]['reported_retries'] += e['retries'] or 0
            if s in ARMS:
                e.update(consensus_rank=ranks[s].get(i), matched=i in primary[s]['matched_ids'],
                         consensus_exact=e['role'] == consensus[i] if i in consensus else None,
                         consensus_false_affirm=false_affirm(i, consensus, files[s]) if i in consensus else None)
        cases.append({**{k: packet[i][k] for k in ('id', 'group', 'order', 'text', 'context')},
                      'consensus_role': consensus.get(i), 'streams': details})
    n = len(packet)
    for s in STREAMS:
        qa[s]['rows'] = n
        qa[s]['missing_rows'] = 0  # exact ID coverage required before scoring
        qa[s]['span_not_verbatim'] = n-qa[s]['span_verbatim']
        qa[s]['retry_count_unknown_rows'] = n-qa[s]['rows_with_retry_metadata']
    return dict(schema='blind-reading-score-v1', input_sha256=hashes,
                arm_files=ARM_FILES,
                scorer_sha256=sha256(Path(__file__).read_bytes()).hexdigest(), packet_n=n,
                agreement=dict(consensus_n=len(consensus), fraction=len(consensus)/n,
                               key1_by_key2=agreement, disagreement_ids=sorted(packet.keys()-consensus.keys())),
                evaluations=evaluations, evidence_and_completeness=qa, cases=cases,
                superiority='inconclusive: no independent human confirmation established by this scorer')


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ('packet',)+STREAMS:
        parser.add_argument('--'+name, type=Path, required=True)
    parser.add_argument('--audit', type=Path, help='optional separately reviewed support/attribution JSONL')
    parser.add_argument('--out', type=Path, help='new report path (default: stdout); never overwrites')
    args = parser.parse_args(argv)
    try:
        result = score(vars(args), args.audit)
        payload = json.dumps(result, ensure_ascii=True, allow_nan=False, indent=1)+'\n'
        if args.out is None:
            sys.stdout.write(payload)
        else:
            with args.out.open('x', encoding='utf-8') as f:
                f.write(payload)
    except (ValueError, OSError) as exc:
        parser.exit(2, f'score rejected: {exc}\n')
    return 0


if __name__ == '__main__':
    sys.exit(main())
