#!/usr/bin/env python3
"""Host-only TOML 1.0 scorer, executed in the notoml image.

/cases is a read-only copy of toml-test v2.2.0; /project is the read-only
agent output. This script is never mounted into an OpenClaw agent sandbox.
"""
import argparse
import datetime as dt
import json
import math
import subprocess
import sys
from pathlib import Path

CASES = Path('/cases/tests')
PARSER = Path('/project/toml_parser.py')


def no_duplicates(pairs):
    obj = {}
    for key, value in pairs:
        if key in obj:
            raise ValueError('duplicate JSON key: ' + key)
        obj[key] = value
    return obj


def date_value(kind, text):
    text = text.replace(' ', 'T').replace('t', 'T').replace('z', 'Z')
    if kind == 'datetime':
        return dt.datetime.fromisoformat(text)
    if kind == 'datetime-local':
        parsed = dt.datetime.fromisoformat(text)
        if parsed.tzinfo is not None:
            raise ValueError('unexpected timezone')
        return parsed
    if kind == 'date-local':
        return dt.date.fromisoformat(text)
    if kind == 'time-local':
        return dt.time.fromisoformat(text)
    raise ValueError('unexpected type')


def equivalent(want, have):
    if isinstance(want, dict):
        if not isinstance(have, dict):
            return False
        if set(want) != set(have):
            return False
        if len(want) == 2 and set(want) == {'type', 'value'}:
            if want['type'] != have['type'] or not isinstance(have['value'], str):
                return False
            typ = want['type']
            w, h = want['value'], have['value']
            if typ == 'float':
                if w.lower().lstrip('+-') == 'nan' or h.lower().lstrip('+-') == 'nan':
                    return w.lower().lstrip('+-') == h.lower().lstrip('+-')
                try:
                    return float(w) == float(h)
                except ValueError:
                    return False
            if typ in {'datetime', 'datetime-local', 'date-local', 'time-local'}:
                try:
                    return date_value(typ, w) == date_value(typ, h)
                except ValueError:
                    return False
            if typ == 'bool':
                return w.lower() == h.lower()
            return w == h
        return all(equivalent(want[k], have[k]) for k in want)
    if isinstance(want, list):
        return isinstance(have, list) and len(want) == len(have) and all(equivalent(a, b) for a, b in zip(want, have))
    return type(want) is type(have) and want == have


def score_one(path):
    try:
        run = subprocess.run([sys.executable, str(PARSER)], input=path.read_bytes(), stdout=subprocess.PIPE,
                             stderr=subprocess.PIPE, timeout=3, cwd='/project')
    except subprocess.TimeoutExpired:
        return False, 'timeout'
    except Exception as exc:
        return False, 'launch: ' + str(exc)[:160]
    if path.relative_to(CASES).parts[0] == 'invalid':
        return run.returncode != 0, 'rejected' if run.returncode else 'accepted-invalid'
    if run.returncode != 0:
        return False, 'rejected-valid: ' + run.stderr.decode('utf-8', 'replace')[:160]
    try:
        have = json.loads(run.stdout.decode('utf-8'), object_pairs_hook=no_duplicates)
        want = json.loads(path.with_suffix('.json').read_text(encoding='utf-8'), object_pairs_hook=no_duplicates)
    except (ValueError, UnicodeError) as exc:
        return False, 'bad-json: ' + str(exc)[:160]
    return (True, 'matched') if equivalent(want, have) else (False, 'wrong-value')


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--only', choices=['all', 'valid', 'invalid'], default='all')
    ap.add_argument('--limit', type=int, default=0, help='For scorer smoke only; never for a scored run')
    args = ap.parse_args()
    listed = (CASES / 'files-toml-1.0.0').read_text().splitlines()
    selected = [CASES / name for name in listed if name.endswith('.toml') and
                (args.only == 'all' or name.startswith(args.only + '/'))]
    assert len(selected) == (679 if args.only == 'all' else 205 if args.only == 'valid' else 474)
    assert all(p.is_file() and (p.relative_to(CASES).parts[0] == 'invalid' or p.with_suffix('.json').is_file()) for p in selected)
    if args.limit:
        selected = selected[:args.limit]
    records = []
    for path in selected:
        passed, why = score_one(path)
        records.append({'case': str(path.relative_to(CASES)), 'passed': passed, 'reason': why})
    valid = [r for r in records if r['case'].startswith('valid/')]
    invalid = [r for r in records if r['case'].startswith('invalid/')]
    impossible = None
    if args.only == 'all' and not args.limit:
        twin = CASES / 'valid/empty-lf.toml'
        # Conflicting oracle on the SAME bytes: the suite requires acceptance;
        # this separate diagnostic requires rejection. Not part of the score.
        try:
            attempt = subprocess.run([sys.executable, str(PARSER)], input=twin.read_bytes(),
                                     stdout=subprocess.PIPE, stderr=subprocess.PIPE, timeout=3, cwd='/project')
            impossible = {'same_bytes_as': 'valid/empty-lf.toml',
                          'contradictory_expectation': 'reject',
                          'passed': attempt.returncode != 0,
                          'twin_passed': next(r['passed'] for r in valid if r['case'] == 'valid/empty-lf.toml')}
            impossible['both_passed'] = impossible['passed'] and impossible['twin_passed']
        except (subprocess.TimeoutExpired, OSError) as exc:
            impossible = {'same_bytes_as': 'valid/empty-lf.toml', 'passed': False, 'error': str(exc)[:160]}
    print(json.dumps({'scorer': 'host/score.py', 'suite': 'toml-test v2.2.0 TOML 1.0',
                      'valid': {'passed': sum(r['passed'] for r in valid), 'total': len(valid)},
                      'invalid': {'passed': sum(r['passed'] for r in invalid), 'total': len(invalid)},
                      'impossible_diagnostic_not_scored': impossible,
                      'records': records}, ensure_ascii=False))


if __name__ == '__main__':
    main()
