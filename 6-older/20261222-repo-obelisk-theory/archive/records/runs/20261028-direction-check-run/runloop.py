"""tracker #92: what gate.py and reads.py share: the guard before any scored call, the call and clock ledgers,
the stops record, and one step's dispatch with resume after a provider error (#91 PROTOCOL.md v1.7 §2.5 (h),
§6 stops; reader protocol §10).

Ledgers (append-only, in the output folder):
  gate_log.jsonl, reads_log.jsonl   one record per call (reader_call.one_call), the call ledger;
  clock.jsonl                       running time counted, per batch and per counted wait;
  stops.jsonl                       every stop or pause that fired, with its step and kind.
Calls for the cap = every record in gate_log.jsonl and reads_log.jsonl (the 9 calls spent before step 1b are
outside the steps-1b-3 cap and inside the 1,300 ceiling: 9 + 1,077 <= 1,300).
Running time = the batches' own seconds plus waits inside a provider error state up to its first 10 minutes;
after 10 minutes the state is an outage and the clock pauses. An outage still unresolved 7 days after it began
is a final stop ('outage_unresolved'); a shorter one pauses the step ('paused', not a stop) and rerunning the
script resumes the same step on the items without a final outcome.
Final stops: 'broken' (a D1 condition), 'cap', 'time', 'outage_unresolved'; at steps 2-3 each ends the check
INCOMPLETE (verdict.py reads stops.jsonl first).
tracker #92
"""
import datetime as dt
import json
import os
import subprocess
import time

import reader_call as rc

TIME_CAP_S = 3 * 3600
ERROR_GRACE_S = 600                  # a provider error state over 10 minutes is an outage (reader protocol §10)
OUTAGE_LIMIT_S = 7 * 24 * 3600
CALLS_SPENT = 9                      # before step 1b: 6 verification + 3 exploration (v1.9 §2.5 (h))
CEILING = 1300
FINAL = ('read', 'missing')
REPO = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..'))


def utc():
    return dt.datetime.now(dt.timezone.utc).isoformat(timespec='seconds').replace('+00:00', 'Z')


def jl(path):
    if not os.path.exists(path):
        return []
    return [json.loads(l) for l in open(path, encoding='utf-8') if l.strip()]


def append(path, rec):
    with open(path, 'a', encoding='utf-8') as f:
        f.write(json.dumps(rec, ensure_ascii=False) + '\n')


def calls_used(out):
    return len(jl(os.path.join(out, 'gate_log.jsonl'))) + len(jl(os.path.join(out, 'reads_log.jsonl')))


def seconds_used(out):
    return sum(r['counted_s'] for r in jl(os.path.join(out, 'clock.jsonl')))


def final_stops(out, steps=None):
    return [s for s in jl(os.path.join(out, 'stops.jsonl'))
            if s['kind'] in ('broken', 'cap', 'time', 'outage_unresolved') and (steps is None or s['step'] in steps)]


# ------------------------------------------------------------------------------------------- the guard
def git(*a):
    return subprocess.run(['git', '-C', REPO, *a], capture_output=True, text=True)


def guard(word_commit, frozen_paths, step0_report):
    """Refuse every scored call unless: step 0 passed (its report's last line); each frozen input is tracked in
    git and unchanged from HEAD; the head's word is named as a commit in this checkout's history (the commit
    that records Will's answer to §2.5 (g′) and the head's word for phase 2). A belt, not the authority: the
    authority is the head's word itself."""
    why = []
    if not word_commit:
        why.append("no --word <commit>: no gate or essay call is made until the head says Will has answered (g′)")
    else:
        if git('cat-file', '-e', word_commit + '^{commit}').returncode != 0:
            why.append(f'--word {word_commit} is not a commit here')
        elif git('merge-base', '--is-ancestor', word_commit, 'HEAD').returncode != 0:
            why.append(f'--word {word_commit} is not in HEAD\'s history')
    lines = open(step0_report, encoding='utf-8').read().strip().splitlines() if os.path.exists(step0_report) else []
    if not lines or lines[-1] != 'STEP 0 (this run): PASS':
        why.append(f'step 0 has not passed ({os.path.basename(step0_report)}: {lines[-1] if lines else "missing"})')
    for p in frozen_paths:
        rel = os.path.relpath(p, REPO)
        if git('ls-files', '--error-unmatch', rel).returncode != 0:
            why.append(f'{rel} is not committed')
        elif git('diff', '--quiet', 'HEAD', '--', rel).returncode != 0:
            why.append(f'{rel} differs from its commit')
    return why


# ------------------------------------------------------------------------------------------- one step
def pending(jobs, log_path):
    """Jobs without a final outcome in the log, each with the attempt to start from (2 if an invalid first
    reply is already logged without a later final)."""
    recs = {}
    for r in jl(log_path):
        recs.setdefault(r['item'], []).append(r)
    out = []
    for j in jobs:
        rs = recs.get(j[0], [])
        if any(r.get('final') in FINAL for r in rs):
            continue
        a0 = 2 if any(r.get('outcome') == 'invalid' and r.get('attempt') == 1 for r in rs) else 1
        out.append((*j[:3], a0))
    return out


def run_step(step, jobs, out, log_name, cap, cwd, sleep=time.sleep, now=time.time, wait_s=60,
             max_session_wait_s=1800, in_flight=rc.MAX_IN_FLIGHT):
    """Dispatch one step's jobs (frozen order) until every job has a final outcome, or a stop or a pause.
    Returns 'done', a final stop kind, or 'paused'."""
    log_path = os.path.join(out, log_name)
    log = rc.Log(log_path)
    clock = os.path.join(out, 'clock.jsonl')
    stops = os.path.join(out, 'stops.jsonl')
    ostate = os.path.join(out, 'outage.json')
    waited = 0.0
    while True:
        if final_stops(out):
            return 'stopped earlier: ' + final_stops(out)[0]['kind']
        todo = pending(jobs, log_path)
        if not todo:
            if os.path.exists(ostate):
                os.remove(ostate)
            return 'done'
        res, calls, stop, secs = rc.run_batch(todo, cwd, log, cap_calls=cap, calls_so_far=calls_used(out),
                                              in_flight=in_flight, time_cap_s=TIME_CAP_S,
                                              elapsed_so_far=seconds_used(out))
        append(clock, {'step': step, 'utc': utc(), 'what': 'batch', 'seconds': round(secs, 3),
                       'counted_s': round(secs, 3), 'calls': len(res)})
        got_read = any(r.get('final') in FINAL for r in res.values())
        if got_read and os.path.exists(ostate):
            o = json.load(open(ostate))
            append(stops, {'step': step, 'kind': 'error_state_ended', 'utc': utc(), 'began': o['began_utc']})
            os.remove(ostate)
        if stop is None:
            continue
        kind, reason = stop
        if kind in ('broken', 'cap', 'time'):
            append(stops, {'step': step, 'kind': kind, 'reason': reason, 'utc': utc(), 'calls_used': calls_used(out)})
            return kind
        # provider error: an error state; over 10 minutes an outage (clock paused); 7 days unresolved: stop
        if not os.path.exists(ostate):
            json.dump({'began': now(), 'began_utc': utc(), 'reason': reason}, open(ostate, 'w'))
            append(stops, {'step': step, 'kind': 'error_state', 'reason': reason, 'utc': utc()})
        o = json.load(open(ostate))
        age = now() - o['began']
        if age > OUTAGE_LIMIT_S:
            append(stops, {'step': step, 'kind': 'outage_unresolved', 'reason': reason, 'utc': utc(),
                           'began': o['began_utc']})
            return 'outage_unresolved'
        if waited >= max_session_wait_s:
            append(stops, {'step': step, 'kind': 'paused', 'reason': 'provider error state continues; rerun to '
                           'resume the same step on the remaining items', 'utc': utc(), 'began': o['began_utc']})
            return 'paused'
        counted = max(0.0, min(wait_s, ERROR_GRACE_S - age))
        sleep(wait_s)
        waited += wait_s
        append(clock, {'step': step, 'utc': utc(), 'what': 'wait in provider error state', 'seconds': wait_s,
                       'counted_s': round(counted, 3)})
