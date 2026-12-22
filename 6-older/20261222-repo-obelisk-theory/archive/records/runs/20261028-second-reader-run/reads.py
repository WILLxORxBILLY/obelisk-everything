"""tracker #95 (R2, the second-reader replicate, W-045): a copy of tracker #92's reads.py with the
smallest changes (frozen inputs from #92's folder, outputs here; the Sonnet template must be committed; second pass,
Amendment v3.0 as reviewed at v3.2: every item's prompt and text checked against R1's call on it before any call
(A3.2 (b)); the time projection from the gate's median latency before step 2 (A3.9, S7); the cap's CALLS_SPENT from
the capture log (A3.8); #92's folder checked clean after the step (S12)).
DIFF.md shows every changed line; the text below is #92's except where DIFF.md shows a change.

tracker #92: steps 2 and 3, the reads (#91 PROTOCOL.md v1.7 §5.2, §6 steps 2-3).

NOT RUN. It makes no call without --word <commit> (the head's word that Will has answered §2.5 (g′) and phase 2
may start), a passed step 0, its frozen inputs committed, and a passed gate (gate_result.json): every essay is
read under the prompt version that passed G0.

Order (frozen at step 0, plan_reads.json): step 2, the jitter sample, round by round (the first read of each of
the 50 paragraphs in the interleaved order, then the second reads, ... the fifth), dispatched first so a later
stop leaves it whole; step 3, every other chosen paragraph once (essays shuffled by random.Random(1787),
paragraphs in text order). One fresh call each, up to 4 in flight (reader_call.run_batch). Invalid JSON: one
retry, then missing. Item ids: '<oid>#r<round>' for the jitter reads, '<oid>' for the single reads.
Each text: blinded.jsonl's 'shown' for the opaque id, checked against its hash. Provision slot: the essay's
linked Constitution units (blinded.jsonl 'provision_units', the Constitution's order), verbatim from
provisions.jsonl, joined by one space. No key is opened: the reads see opaque ids only.
Stops (runloop.run_step): a broken D1 condition, the call cap (min(ceil(1.15 x projected), 1,291), shared with the
gate), the 3-hour running-time cap, an outage unresolved in 7 days: each ends the check INCOMPLETE (stops.jsonl;
verdict.py reads it first). A provider error state pauses; rerunning resumes the same step on the remaining items.
Run (only on the head's word, after the gate passed): python3 -I reads.py --word <commit>
tracker #92
"""
import hashlib
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import gate as G  # noqa: E402
import reader_call as rc  # noqa: E402
import inputs as INP  # noqa: E402  (tracker #95)
import runloop as RL  # noqa: E402


def sha(s):
    return hashlib.sha256(s.encode('utf-8')).hexdigest()


def jobs_for(inp, tpl):
    shown = {b['oid']: b for b in G.body(os.path.join(inp, 'blinded.jsonl'))}
    prov = {p['unit_id']: p for p in G.jl(os.path.join(inp, 'provisions.jsonl'))}
    plan = json.load(open(os.path.join(inp, 'plan_reads.json')))

    def one(oid, iid):
        b = shown[oid]
        if sha(b['shown']) != b['shown_sha256']:
            raise SystemExit(f'STOP: the text for {oid} does not match its hash')
        texts = []
        for u in b['provision_units']:
            if sha(prov[u]['text']) != prov[u]['sha256']:
                raise SystemExit(f'STOP: provision text {u} differs from its hash')
            texts.append(prov[u]['text'])
        return (iid, b['shown'], tpl.replace(rc.PLACEHOLDER, ' '.join(texts)))

    step2 = [one(o, f'{o}#r{r}') for r in range(1, plan['jitter_rounds'] + 1) for o in plan['jitter_order']]
    step3 = [one(o, o) for o in plan['single_order']]
    return step2, step3


def projection(out, n_reads=872):
    """tracker #95, A3.9 'The time projection': (projected seconds, median gate latency) from R2's gate log: the time
    already counted plus the median latency x the reads at 4 in flight. 'Plus retries' cannot be known in advance; the
    872 planned reads are projected (declared builder reading)."""
    lat = sorted(r['latency_s'] for r in RL.jl(os.path.join(out, 'gate_log.jsonl')))
    if not lat:
        return None, None
    med = lat[len(lat) // 2] if len(lat) % 2 else (lat[len(lat) // 2 - 1] + lat[len(lat) // 2]) / 2
    return RL.seconds_used(out) + med * n_reads / rc.MAX_IN_FLIGHT, med


def run_reads(inp, out, cwd, tpl, r1_log=None, **kw):
    cap = min(-(-115 * json.load(open(os.path.join(inp, 'projection.json')))['projected'] // 100),
              RL.CEILING - RL.calls_spent(out))            # tracker #95: A3.8
    step2, step3 = jobs_for(inp, tpl)
    why = RL.r1_reasons(step2 + step3, r1_log) if r1_log else []   # tracker #95, A3.2 (b): before any call
    if why:
        raise SystemExit('STOP: not the items R1 was given: ' + '; '.join(why[:3]))
    s2 = RL.run_step('2', step2, out, 'reads_log.jsonl', cap, cwd, **kw)
    if s2 != 'done':
        return {'step2': s2, 'step3': 'not started'}
    s3 = RL.run_step('3', step3, out, 'reads_log.jsonl', cap, cwd, **kw)
    return {'step2': s2, 'step3': s3}


def main(argv):
    word = argv[argv.index('--word') + 1] if '--word' in argv else None
    frozen = [os.path.join(INP.INPUT, f) for f in ('blinded.jsonl', 'plan_reads.json', 'provisions.jsonl', 'projection.json',
                                                   'gate_items.jsonl')]
    frozen.append(os.path.join(HERE, 'preamble-claude-sonnet-5-5.json'))   # tracker #95: the reviewed template, committed
    why = RL.guard(word, frozen, os.path.join(INP.INPUT, 'step0_report.txt'), stage='reads')   # tracker #95
    gr = os.path.join(HERE, 'gate_result.json')
    res = json.load(open(gr)) if os.path.exists(gr) else {}
    if not res.get('passed'):
        why.append('the gate has not passed (gate_result.json): no essay is read')
    if why:
        print('reads.py makes no call:\n  ' + '\n  '.join(why))
        return 2
    tpl = G.prompt_version(res['version'], HERE)
    if sha(tpl) != res['prompt_sha256']:
        print('STOP: the prompt version differs from the one that passed the gate')
        return 2
    if not RL.jl(os.path.join(HERE, 'reads_log.jsonl')):  # tracker #95: before step 2 only (A3.9 (e), S7)
        proj, med = projection(HERE)
        if proj is None or proj > 0.8 * RL.TIME_CAP_S:
            r = (f'projected {proj:.0f} s from the gate\'s median latency {med:.2f} s, over 80% of the cap '
                 f'({0.8 * RL.TIME_CAP_S:.0f} s)' if proj is not None else 'no gate latency to project from')
            RL.append(os.path.join(HERE, 'stops.jsonl'), {'step': '1b', 'kind': 'projection', 'reason': r,
                                                          'utc': RL.utc()})
            print('STOP before step 2, no essay read:', r)
            return 1
        print(f'time projection: {proj:.0f} s (median gate latency {med:.2f} s; the stop line is '
              f'{0.8 * RL.TIME_CAP_S:.0f} s)')
    cwd = rc.check_empty_dir(rc.make_empty_dir())
    st = run_reads(INP.INPUT, HERE, cwd, tpl, r1_log=os.path.join(INP.INPUT, 'reads_log.jsonl'))   # tracker #95
    print('reads:', st)
    dirty = INP.input_clean()                              # tracker #95: S12
    if dirty:
        print('STOP (S12): ' + '; '.join(dirty))
        return 3
    return 0 if st['step3'] == 'done' else 1


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
