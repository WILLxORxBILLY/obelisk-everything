"""tracker #95 (R2, the second-reader replicate, W-045): a copy of tracker #92's gate.py with the
smallest changes (second pass, Amendment v3.0 v3.2; third pass, review95 F3: a G0 pass only under version 2 or 3 runs
the 28 probes and the stance diagnostic under that version, and if the gate passes it stops before step 2 and returns
to Will, a 'held' stop (A3.3, S6, review94 F1); a stance or probe failure there is the gate's plain failure (S4); every version-1 item's prompt and text checked against R1's
call on it before any call (A3.2 (b)); the cap's CALLS_SPENT from the capture log; #92's folder checked clean after
(S12). First pass: frozen inputs from #92's folder, outputs and any head-written gate prompt version here; the Sonnet
template must be committed before the gate's first call; report tagged '#95').
DIFF.md shows every changed line; the text below is #92's except where DIFF.md shows a change.

tracker #92: step 1b, the reader gate (#91 PROTOCOL.md v1.7 §6 step 1b; reader protocol §5.3, D7 option 2).

NOT RUN. It makes no call without --word <commit> naming the head's word (that Will has answered §2.5 (g′) and
phase 2 may start), a passed step 0, and its frozen inputs committed (runloop.guard).

What it does, in order:
  G0: the 12 anchors (plan_gate.json 'anchors', the reader protocol §5.3 table order) under prompt version 1 (the
      frozen §6.1 option-2 text); scored by stepclass88.g0_check. If G0 fails, it stops and says so: a version 2
      or 3 is the HEAD's to write (never the runner's), as gate_prompt_v<n>.txt committed with its diff and
      reviewed before its calls; gate.py refuses a version whose KIND, DEPARTURE or HEIGHT line differs from
      version 1's, or that is not committed. Each version reruns G0 from scratch. At most 3 versions.
  Probes: the 28 departure probes (plan_gate.json 'probes'), once each, under the version that passed G0.
  First call: dispatched alone; its per-call request check (request_check, against the preamble template) runs
      before any further call is dispatched, so a template mismatch stops the check after one call.
  Verdict: stepclass88.reader_gate(G0 scores of every version, probe departure scores, option 2, probes.jsonl,
      anchors' LG scores of the passing version): pass iff G0 and the stance diagnostic pass and all 28 probes are
      scored; ordering and direction anchors reported only. Written to gate_result.json and gate_report.txt.
Each item's text: blinded.jsonl's 'shown' for its opaque id, checked before the call against gate_items.jsonl
(the frozen texts, by unit id and role, via gate_key.jsonl) and gate_key.jsonl's hash; a mismatch stops.
Provision slot: the item's topic units (reader protocol §3 table), verbatim from provisions.jsonl, in the
Constitution's unit order, joined by one space. The gate's key (gate_key.jsonl) is joined here; key.jsonl (the
essays' key) is never opened. A probe that is also a main-run paragraph is read here under its gate opaque id
and again by reads.py under its paragraph opaque id, as separate calls (§4.1 item 5).
Calls: gate_log.jsonl; they count against the steps-1b-3 cap with the reads. A cap or time stop here stops
everything before any essay is read.
Run (only on the head's word): python3 -I gate.py --word <commit>
tracker #92
"""
import hashlib
import importlib.util
import json
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import reader_call as rc  # noqa: E402
import inputs as INP  # noqa: E402  (tracker #95)
import runloop as RL  # noqa: E402

RUNS = os.path.dirname(HERE)
SC_PATH = os.path.join(RUNS, '20261028-step-classing', 'stepclass88.py')
SC_SHA = '96b93c650566d1f519449ca7928a498c7d8eb994d9d40740229ee82ddfcbb9d6'
PROBES = os.path.join(RUNS, '20261022-ratification-reader', 'probes.jsonl')
OPTION = 2
MAX_VERSIONS = 3
LOCKED = ('KIND', 'DEPARTURE', 'HEIGHT')   # v1.7 §6 step 1b: no version changes these three items


def sha(s):
    return hashlib.sha256(s.encode('utf-8')).hexdigest()


def load_sc():
    got = hashlib.sha256(open(SC_PATH, 'rb').read()).hexdigest()
    if got != SC_SHA:
        raise SystemExit(f'STOP: stepclass88.py sha256 {got} != {SC_SHA}')
    spec = importlib.util.spec_from_file_location('stepclass88', SC_PATH)
    m = importlib.util.module_from_spec(spec)
    sys.modules['stepclass88'] = m
    spec.loader.exec_module(m)
    return m


def jl(path):
    return [json.loads(l) for l in open(path, encoding='utf-8') if l.strip()]


def body(path):
    """Rows of a step-0 file, without its header line (a line with 'tracker' and no item fields)."""
    return [r for r in jl(path) if 'oid' in r or 'unit_id' in r]


def locked_lines(text):
    return {k: [ln for ln in text.splitlines() if ln.startswith(k)] for k in LOCKED}


def prompt_version(n, inp, require_committed=True):
    """Version 1: the frozen template. Version n > 1: gate_prompt_v<n>.txt, the head's, committed, with the
    locked lines unchanged and the provision placeholder present."""
    v1 = rc.frozen_template(OPTION)
    if n == 1:
        return v1
    path = os.path.join(inp, f'gate_prompt_v{n}.txt')
    if not os.path.exists(path):
        raise SystemExit(f'STOP: G0 failed and no version {n} exists: gate_prompt_v{n}.txt is the head\'s to write, '
                         'reviewed and committed with its diff before its calls (v1.7 §6 step 1b)')
    if require_committed:
        rel = os.path.relpath(path, RL.REPO)
        if RL.git('ls-files', '--error-unmatch', rel).returncode or RL.git('diff', '--quiet', 'HEAD', '--', rel).returncode:
            raise SystemExit(f'STOP: {rel} is not committed as it stands')
    t = open(path, encoding='utf-8').read().rstrip('\n')
    if locked_lines(t) != locked_lines(v1) or rc.PLACEHOLDER not in t:
        raise SystemExit(f'STOP: version {n} changes a locked line (KIND, DEPARTURE, HEIGHT) or drops the provision '
                         'slot: that is a change to the instrument, not a version (back to starscream)')
    return t


def load_inputs(inp):
    items = {(g['unit_id'], g['role']): g for g in body(os.path.join(inp, 'gate_items.jsonl'))}
    gkey = {k['oid']: k for k in body(os.path.join(inp, 'gate_key.jsonl'))}
    shown = {b['oid']: b for b in body(os.path.join(inp, 'blinded.jsonl'))}
    prov = {p['unit_id']: p for p in jl(os.path.join(inp, 'provisions.jsonl'))}
    plan = json.load(open(os.path.join(inp, 'plan_gate.json')))
    return items, gkey, shown, prov, plan


def job(oid, tag, sp_template, items, gkey, shown, prov):
    """(item id, user text, system prompt) for one gate item, after the frozen-text checks."""
    k = gkey[oid]
    g = items[(k['unit_id'], k['role'])]
    b = shown[oid]
    if not (sha(b['shown']) == g['shown_sha256'] == k['shown_sha256'] == b['shown_sha256']):
        raise SystemExit(f'STOP: the text for gate item {oid} does not match gate_items.jsonl')
    if b['provision_units'] != g['provision_units']:
        raise SystemExit(f'STOP: provision units of gate item {oid} differ from gate_items.jsonl')
    texts = []
    for u in g['provision_units']:
        if sha(prov[u]['text']) != prov[u]['sha256']:
            raise SystemExit(f'STOP: provision text {u} differs from its hash')
        texts.append(prov[u]['text'])
    sp = sp_template.replace(rc.PLACEHOLDER, ' '.join(texts))
    return (f'gate:{tag}:{oid}', b['shown'], sp)


def scores_from_log(out, tag, oids, gkey, field):
    best = {}
    for r in RL.jl(os.path.join(out, 'gate_log.jsonl')):
        if r.get('final') == 'read' and r['item'].startswith(f'gate:{tag}:'):
            best[r['item'].split(':')[-1]] = r['parsed'][field]
    return {gkey[o]['unit_id']: best[o] for o in oids if o in best}


def run_gate(inp, out, cwd, sc, require_committed=True, r1_log=None, **kw):
    """The gate's logic; returns the result dict. (main() adds the guard; the tests call this with a mock reader.)
    The first call of every invocation is dispatched ALONE and its per-call request check completes before any
    further call is dispatched, so a mismatch with the preamble template (never yet compared with a real body)
    stops after one call (the head's instruction, tracker #92)."""
    items, gkey, shown, prov, plan = load_inputs(inp)
    first = {'done': False}

    def same_as_r1(jobs):                                  # tracker #95, A3.2 (b): before any call of these jobs
        why = RL.r1_reasons(jobs, r1_log) if r1_log else []
        if why:
            raise SystemExit('STOP: not the items R1 was given: ' + '; '.join(why[:3]))

    def step(jobs):
        if not first['done']:
            first['done'] = True
            todo = RL.pending(jobs, os.path.join(out, 'gate_log.jsonl'))[:1]
            if todo:
                st1 = RL.run_step('1b', [todo[0][:3]], out, 'gate_log.jsonl', cap, cwd, **dict(kw, in_flight=1))
                if st1 != 'done':
                    return st1
        return RL.run_step('1b', jobs, out, 'gate_log.jsonl', cap, cwd, **kw)
    cap = min(-(-115 * json.load(open(os.path.join(inp, 'projection.json')))['projected'] // 100),
              RL.CEILING - RL.calls_spent(out))            # tracker #95: A3.8
    g0_versions, g0_lines, passed_v = [], [], None
    for n in range(1, MAX_VERSIONS + 1):
        try:
            tpl = prompt_version(n, out, require_committed)    # tracker #95: R2's own versions, here
        except SystemExit as e:
            if n == 1:
                raise
            g0_lines.append(str(e))
            break
        jobs = [job(o, f'v{n}', tpl, items, gkey, shown, prov) for o in plan['anchors']]
        if n == 1:
            same_as_r1(jobs)                               # tracker #95 (a version n > 1 is its committed text)
        st = step(jobs)
        if st != 'done':
            return {'passed': False, 'stopped': st, 'g0': g0_lines}
        sc_n = scores_from_log(out, f'v{n}', plan['anchors'], gkey, 'departure')
        g0_versions.append(sc_n)
        chk = sc.g0_check(sc_n, OPTION)
        g0_lines.append(f'version {n}: G0 {"pass" if chk.passed else "fail"}: ' + '; '.join(chk.reasons))
        if chk.passed:
            passed_v = n
            break
    if passed_v is None:
        res = {'passed': False, 'stopped': None, 'g0': g0_lines,
               'note': 'G0 failed on every version that exists; stop before step 2, no essay read'}
        return res
    tpl = prompt_version(passed_v, out, require_committed)   # tracker #95
    jobs = [job(o, 'probe', tpl, items, gkey, shown, prov) for o in plan['probes']]
    if passed_v == 1:
        same_as_r1(jobs)                                   # tracker #95 (under a version n > 1: its committed text)
    st = step(jobs)
    if st != 'done':
        return {'passed': False, 'stopped': st, 'g0': g0_lines}
    probe_scores = scores_from_log(out, 'probe', plan['probes'], gkey, 'departure')
    lg = scores_from_log(out, f'v{passed_v}', plan['anchors'], gkey, 'lg')
    probes = sc.load_probes(PROBES)
    g = sc.reader_gate(g0_versions, probe_scores, OPTION, probes, lg)
    if passed_v > 1 and g.passed:                          # tracker #95, A3.3 v3.2, S6; review95 F3: the probes and the
        RL.append(os.path.join(out, 'stops.jsonl'), {'step': '1b', 'kind': 'held', 'utc': RL.utc(), 'reason':   # stance
                  f'the gate passed only under prompt version {passed_v}: no essay; returns to Will'})  # ran first
        return {'passed': False, 'stopped': 'held', 'gate_passed_under_version': passed_v, 'version': passed_v,
                'g0': g0_lines, 'reasons': g.reasons, 'stance': repr(g.detail['stance']),
                'calls_counted_by_module': g.detail['calls'], 'prompt_sha256': sha(tpl),
                'reported': {k: repr(v) for k, v in g.detail['reported'].items()},
                'note': f'G0, the probes and the stance diagnostic passed only under prompt version {passed_v}, not '
                        'the frozen prompt: the replicate stops before step 2 and returns to Will (A3.3, S6)'}
    return {'passed': g.passed, 'stopped': None, 'version': passed_v, 'g0': g0_lines, 'reasons': g.reasons,
            'stance': repr(g.detail['stance']), 'calls_counted_by_module': g.detail['calls'],
            'reported': {k: repr(v) for k, v in g.detail['reported'].items()},
            'prompt_sha256': sha(tpl)}


def main(argv):
    word = argv[argv.index('--word') + 1] if '--word' in argv else None
    frozen = [os.path.join(INP.INPUT, f) for f in ('gate_items.jsonl', 'gate_key.jsonl', 'blinded.jsonl', 'plan_gate.json',
                                                   'provisions.jsonl', 'projection.json')]
    frozen.append(os.path.join(HERE, 'preamble-claude-sonnet-5-5.json'))   # tracker #95: the reviewed template, committed
    why = RL.guard(word, frozen, os.path.join(INP.INPUT, 'step0_report.txt'), stage='gate')   # tracker #95
    if why:
        print('gate.py makes no call:\n  ' + '\n  '.join(why))
        return 2
    sc = load_sc()
    cwd = rc.check_empty_dir(rc.make_empty_dir())
    res = run_gate(INP.INPUT, HERE, cwd, sc, r1_log=os.path.join(INP.INPUT, 'gate_log.jsonl'))   # tracker #95
    res['word'] = word
    json.dump(res, open(os.path.join(HERE, 'gate_result.json'), 'w'), indent=1)
    L = [f'tracker #95 | R2 {rc.MODEL} | step 1b, the reader gate (D7 option 2)'] + res['g0'] + \
        [f"gate: {'PASS' if res['passed'] else 'FAIL / STOP'}"] + res.get('reasons', []) + \
        ([res['note']] if res.get('note') else [])                                      # tracker #95
    open(os.path.join(HERE, 'gate_report.txt'), 'w').write('\n'.join(L) + '\n')
    print('\n'.join(L))
    dirty = INP.input_clean()                              # tracker #95: S12, after the step too
    if dirty:
        print('STOP (S12): ' + '; '.join(dirty))
        return 3
    return 0 if res['passed'] else 1


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
