"""tracker #92: steps 2 and 3, the reads (#91 PROTOCOL.md v1.7 §5.2, §6 steps 2-3).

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


def run_reads(inp, out, cwd, tpl, **kw):
    cap = min(-(-115 * json.load(open(os.path.join(inp, 'projection.json')))['projected'] // 100),
              RL.CEILING - RL.CALLS_SPENT)
    step2, step3 = jobs_for(inp, tpl)
    s2 = RL.run_step('2', step2, out, 'reads_log.jsonl', cap, cwd, **kw)
    if s2 != 'done':
        return {'step2': s2, 'step3': 'not started'}
    s3 = RL.run_step('3', step3, out, 'reads_log.jsonl', cap, cwd, **kw)
    return {'step2': s2, 'step3': s3}


def main(argv):
    word = argv[argv.index('--word') + 1] if '--word' in argv else None
    frozen = [os.path.join(HERE, f) for f in ('blinded.jsonl', 'plan_reads.json', 'provisions.jsonl', 'projection.json',
                                              'gate_items.jsonl')]
    why = RL.guard(word, frozen, os.path.join(HERE, 'step0_report.txt'))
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
    cwd = rc.check_empty_dir(rc.make_empty_dir())
    st = run_reads(HERE, HERE, cwd, tpl)
    print('reads:', st)
    return 0 if st['step3'] == 'done' else 1


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
