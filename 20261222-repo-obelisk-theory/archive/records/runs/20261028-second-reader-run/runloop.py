"""tracker #95 (R2, the second-reader replicate, W-045): a copy of tracker #92's runloop.py with the
smallest changes: Amendment v3.0 as reviewed at v3.2 (c38147a): CEILING = 1078; CALLS_SPENT = calls_spent(), the
records of capture_sonnet_calls.jsonl (A3.8; a recapture on the head's word is counted); the guard also checks every
pin in hashes.json (the key through git only), #92's folder clean, the in-force line and the reviewed section at the
--word commit, every R2 script committed there and unchanged, and what each stage needs (stage_reasons); the held
and projection stops are final; a provider-error pause records the reset time and a rerun records the resume
(A3.8); r1_reasons checks each job's prompt and text against R1's call on the same item (A3.2 (b)); tracker #96
(W-046, Amendment v4.0 A4.4): the stopped first run's gate log is kept as gate_log-run1-stopped.jsonl and its calls
count in CALLS_SPENT (stopped_logs); the gate and the reads refuse unless that log and stops-run1-stopped.jsonl are
committed with their recorded sha256 (stopped_reasons), and the gate unless it starts from scratch (fresh_reasons);
clock.jsonl is kept whole, and its new records name their run ('run').
DIFF.md shows every changed line; the text below is #92's except where DIFF.md shows a change.

tracker #92: what gate.py and reads.py share: the guard before any scored call, the call and clock ledgers,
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
import glob
import json
import os
import subprocess
import time

import hashlib

import inforce as INF                # tracker #95 (second pass)
import inputs as INP                 # tracker #95
import reader_call as rc

TIME_CAP_S = 3 * 3600
ERROR_GRACE_S = 600                  # a provider error state over 10 minutes is an outage (reader protocol §10)
OUTAGE_LIMIT_S = 7 * 24 * 3600
# tracker #95, Amendment v3.0 A3.8: CEILING = 1078 (1 template-capture call + the steps-1b-3 cap of 1,077), and
# CALLS_SPENT = the number of records in capture_sonnet_calls.jsonl (calls_spent below; 1 after one capture, 2 after
# a recapture on the head's word). (#92: CALLS_SPENT = 9, CEILING = 1300.) tracker #96: plus every stopped run's gate
# calls (W-046: the stopped first run's one call), so 2 now and the steps-1b-3 cap min(1077, 1078 - 2) = 1076.
CEILING = 1078
FINAL = ('read', 'missing')
REPO = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..'))
HERE = os.path.dirname(os.path.abspath(__file__))                   # tracker #95
CAPTURE_LOG = os.path.join(HERE, 'capture_sonnet_calls.jsonl')     # tracker #95
TEMPLATE = os.path.join(HERE, 'preamble-claude-sonnet-5-5.json')   # tracker #95
TEMPLATE_DIFF = os.path.join(HERE, 'template_diff.txt')             # tracker #95
FINAL_KINDS = ('broken', 'cap', 'time', 'outage_unresolved', 'held', 'projection')   # tracker #95: + the two holds


def calls_spent(out=HERE):
    """tracker #95, A3.8: CALLS_SPENT, the calls made before step 1b = the records of capture_sonnet_calls.jsonl;
    tracker #96 (W-046): plus the records of every stopped run's gate log (gate_log-run<n>-stopped.jsonl)."""
    return len(jl(os.path.join(out, 'capture_sonnet_calls.jsonl'))) + \
        sum(len(r) for r in stopped_logs(out).values())


STOPPED_LOG = 'gate_log-run*-stopped.jsonl'                         # tracker #96
# tracker #96, A4.4: the stopped first run's two logs, by their recorded sha256; the gate and the reads refuse unless
# both are committed at the word commit with these values, so the count of 2 cannot fall to 1 by a lost file
STOPPED_PINS = {'gate_log-run1-stopped.jsonl': '3201f1c56e16a0cb121c247852849350c56c908f00647724df18c0fd971f2ded',
                'stops-run1-stopped.jsonl': '6594194bac7e1c7d053ea912c479deff41a25a3ad0f9aeadb6763998019212ee'}


def stopped_logs(out=HERE):
    """tracker #96: {file name: records} of every stopped run's gate log. With stopped_reasons, the only reader of a
    -run<n>-stopped file, and only for its record count (calls_spent); no score of it is read anywhere."""
    return {os.path.basename(p): jl(p) for p in sorted(glob.glob(os.path.join(out, STOPPED_LOG)))}


def stopped_reasons(word, out=HERE):
    """tracker #96, A4.4: each stopped-run log present with its pinned sha256 and, given a word, committed there and
    unchanged to HEAD (inputs.committed_at); read for its hash only."""
    why = []
    for name, want in STOPPED_PINS.items():
        p = os.path.join(out, name)
        if not os.path.isfile(p):
            why.append(f'{name} is missing: the stopped first run\'s record (A4.4)')
        elif hashlib.sha256(open(p, 'rb').read()).hexdigest() != want:
            why.append(f'{name} has another sha256 than its recorded {want[:12]}… (A4.4)')
        elif word:
            why += INP.committed_at(word, [os.path.relpath(p, REPO)])
    return why


def fresh_reasons(word, out=HERE):
    """tracker #96, A4.4: the gate restarts from scratch: gate_log.jsonl and stops.jsonl absent or empty at the word
    commit, and in the worktree unless this run is resuming after its own logged pause."""
    why = []
    for name in ('gate_log.jsonl', 'stops.jsonl'):
        rel = os.path.relpath(os.path.join(out, name), REPO)
        if word and git('cat-file', '-s', f'{word}:{rel}').stdout.strip() not in ('', '0'):
            why.append(f'{rel} is not empty at --word {word}: the gate restarts from scratch (A4.4)')
    if (jl(os.path.join(out, 'gate_log.jsonl')) or jl(os.path.join(out, 'stops.jsonl'))) and \
            not any(s.get('kind') == 'paused' for s in jl(os.path.join(out, 'stops.jsonl'))):
        why.append('gate_log.jsonl or stops.jsonl is not empty and this run logged no pause: the gate restarts from '
                   'scratch (A4.4); a final stop is not restarted without Will\'s word')
    return why


def run_number(out=HERE):
    """tracker #96: this run's number, 1 + the stopped runs (the folder's names only; no stopped file is opened)."""
    return 1 + len(glob.glob(os.path.join(out, STOPPED_LOG)))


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
            if s['kind'] in FINAL_KINDS and (steps is None or s['step'] in steps)]   # tracker #95: FINAL_KINDS


# ------------------------------------------------------------------------------------------- the guard
def git(*a):
    return subprocess.run(['git', '-C', REPO, *a], capture_output=True, text=True)


def guard(word_commit, frozen_paths, step0_report, stage='gate'):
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
    why += INP.verify(open_key=False)                     # tracker #95: every pin in hashes.json, at HEAD (key by git)
    why += INP.input_clean()                              # tracker #95: #92's folder clean (A3.2 (f) 4, S12)
    if word_commit and not any(w.startswith('--word') for w in why):   # tracker #95: A3.9 (a), [v3.1] 1-4
        why += [w for w in INF.word_reasons(word_commit) if not w.startswith('--word')]
        why += INF.scripts_reasons(word_commit, INP.r2_scripts() + [os.path.relpath(INP.PINS, REPO)],
                                   inforce=INF.inforce_commit(REPO))         # review95 F1: frozen at the in-force commit
    why += stage_reasons(word_commit, stage)
    return why


def stage_reasons(word, stage):
    """tracker #95: what each step needs from the step before it (A3.8, A3.9 (b)-(e))."""
    caps = jl(CAPTURE_LOG)
    if stage == 'capture':
        if os.path.exists(TEMPLATE):
            return [f'{os.path.basename(TEMPLATE)} exists already; nothing is captured twice']
        if len(caps) + 1 > CEILING:
            return [f'a capture call would pass the ceiling of {CEILING}']
        return []
    out = os.path.dirname(CAPTURE_LOG)
    why = stopped_reasons(word, out)                     # tracker #96, A4.4: the gate and the reads
    if stage == 'gate':
        why += fresh_reasons(word, out)
    last = caps[-1] if caps else {}
    if not last.get('template_sha256'):
        why.append('no capture call wrote a template (capture_sonnet_calls.jsonl): the gate waits for (b)')
    elif not os.path.exists(TEMPLATE) or json.load(open(TEMPLATE))['normalised_sha256'] != last['template_sha256']:
        why.append('the Sonnet template is not the one the last capture call wrote')
    if word:
        rels = [os.path.relpath(p, REPO) for p in (TEMPLATE, TEMPLATE_DIFF, CAPTURE_LOG)]
        if stage == 'reads':
            rels.append(os.path.relpath(os.path.join(HERE, 'gate_result.json'), REPO))
        why += [w + ' (the head commits it before this step: A3.9 (c)-(e))' for w in INP.committed_at(word, rels)]
    return why


def sha(s):
    return hashlib.sha256(s.encode('utf-8')).hexdigest()


def r1_reasons(jobs, r1_log):
    """tracker #95, A3.2 (b): every job's system prompt and text equal to R1's call on the same item (sha256)."""
    r1 = {}
    for r in jl(r1_log):
        r1.setdefault(r['item'], (r['system_prompt_sha256'], r['user_text_sha256']))
    why = []
    for j in jobs:
        got = r1.get(j[0])
        if got is None:
            why.append(f'{j[0]}: R1 made no call on this item')
        elif got != (sha(j[2]), sha(j[1])):
            why.append(f'{j[0]}: the system prompt or the text differs from R1\'s call on the same item')
    return why


def resets_at(recs):
    """tracker #95, A3.8 [v3.1]: the reset time a provider-error record's rejected rate-limit event names, or None."""
    for r in recs:
        for e in r.get('rate_limit_events') or []:
            i = e.get('rate_limit_info') or {}
            if i.get('status') == 'rejected' and i.get('resetsAt'):
                return i['resetsAt']
    return None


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
    prior = [s for s in jl(stops) if s.get('step') == step]                 # tracker #95: log the resume (A3.8)
    if prior and prior[-1]['kind'] == 'paused' and not final_stops(out):
        append(stops, {'step': step, 'kind': 'resumed', 'utc': utc(), 'paused_utc': prior[-1]['utc'],
                       'resets_at': prior[-1].get('resets_at')})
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
                       'counted_s': round(secs, 3), 'calls': len(res), 'run': run_number(out)})   # tracker #96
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
        reset = resets_at([r for r in res.values() if r.get('final') == 'provider_error'])   # tracker #95
        if not os.path.exists(ostate):
            json.dump({'began': now(), 'began_utc': utc(), 'reason': reason}, open(ostate, 'w'))
            append(stops, {'step': step, 'kind': 'error_state', 'reason': reason, 'utc': utc(), 'resets_at': reset})
        o = json.load(open(ostate))
        age = now() - o['began']
        if age > OUTAGE_LIMIT_S:
            append(stops, {'step': step, 'kind': 'outage_unresolved', 'reason': reason, 'utc': utc(),
                           'began': o['began_utc']})
            return 'outage_unresolved'
        if waited >= max_session_wait_s:
            append(stops, {'step': step, 'kind': 'paused', 'reason': 'provider error state continues; rerun to '
                           'resume the same step on the remaining items', 'utc': utc(), 'began': o['began_utc'],
                           'resets_at': reset})                                         # tracker #95
            return 'paused'
        counted = max(0.0, min(wait_s, ERROR_GRACE_S - age))
        sleep(wait_s)
        waited += wait_s
        append(clock, {'step': step, 'utc': utc(), 'what': 'wait in provider error state', 'seconds': wait_s,
                       'counted_s': round(counted, 3), 'run': run_number(out)})                   # tracker #96
