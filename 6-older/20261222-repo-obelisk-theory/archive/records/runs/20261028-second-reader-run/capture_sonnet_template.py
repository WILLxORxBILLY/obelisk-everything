"""tracker #95 (R2, the second-reader replicate, W-045): a copy of tracker #92's capture_sonnet_template.py with the
smallest changes (it refuses unless runloop.guard passes (the head's --word in HEAD's history, step 0's pass line,
the frozen inputs committed and equal to their pins) and no capture call has been made yet; the synthetic paragraph
is copied verbatim from #92's verify.py instead of importing that script, so no call-making #92 script is importable
from here; provisions.jsonl and the Haiku template are read from #92's folder; the log is tagged '#95'. It is the
ceiling's capture call: CALLS_SPENT = the records of capture_sonnet_calls.jsonl, so a recapture on the head's word
is counted; second pass, Amendment v3.0 as reviewed at v3.2 (c38147a), A3.1 (d), (f), A3.7: the overage condition;
the call's seconds in clock.jsonl; template_diff.txt, the line-level diff of the two templates with the recorded
request-parameter values; the program's own cost figure (total_cost_usd) of this call against the mean of R1's
verification calls V1-V3 on the same item, printed and logged; the latency projection, reported only; #92's folder
checked clean after the call (S12); tracker #96: the call's usage (input, cache-creation, cache-read and output
tokens) is logged too, for a future capture; the capture record already made stays as it is).
DIFF.md shows every changed line; the text below is #92's except where DIFF.md shows a change.

tracker #92: the one-call plan for a Claude Sonnet 5.5 preamble template. NOT RUN, and it refuses to run
without --word <commit>: the head orders the switch only after a Haiku gate failure (#91 PROTOCOL.md v1.9
§2.5 (g)), and this call counts against the ceiling (1 call).

Why a new template: the request names the model, and Claude Code's environment block names the model and its
knowledge cutoff, so the Haiku template (preamble.json) cannot match a Sonnet call; every Sonnet call would stop.

The one call (exactly the runner's command line, reader_call.command, with only the model changed):
  claude -p --system-prompt <frozen §6.1 option-2 text, provision slot = const-p025, as V1-V3>
         --model claude-sonnet-5-5 --effort low --output-format stream-json --verbose --tools ""
         --setting-sources "" --strict-mcp-config --no-session-persistence --safe-mode
         --disable-slash-commands --permission-prompts none --settings '<built-in plugins off>'
  stdin: verify.SYNTHETIC (ratchet's synthetic paragraph; no source text, no essay, probe or anchor)
  cwd: a fresh empty folder outside any repository; env: reader_call.child_env with
       OTEL_LOG_RAW_API_BODIES=file:<a fresh folder outside any repository>
Then, without any further call:
  1. the init and result conditions are checked as on every call (tools, MCP servers, plugins, skills, cwd,
     apiKeySource none, Claude Code 2.1.311, and model = claude-sonnet-5-5 in init and in modelUsage); one broken
     condition: STOP, no template;
  2. exactly one request body must have been written; request_check.make masks it the same way as Haiku's
     (e-mail -> <account e-mail redacted>, date value -> <date>, cwd -> <CWD>, billing ids -> placeholders),
     checks the shape (billing block, the SDK sentence, tools []), the model, that the frozen prompt and the
     paragraph are carried byte-identical, and that no e-mail is left; writes preamble-claude-sonnet-5-5.json with
     its normalised sha256 and the body's sha256;
  3. the body folder is deleted (it holds the e-mail) and its file hashes are appended to removed_files.txt;
  4. the call is logged to capture_sonnet_calls.jsonl (it counts: 10 spent after it, 1,290 left);
  5. a diff of the Sonnet template against preamble.json is printed (expected to differ only in the model id and
     the environment block's model line), for the head and starscream to read before the gate is rerun.
The switch itself is then one committed line, reader_call.MODEL = 'claude-sonnet-5-5' (the request check picks
the template by model), and the gate reruns from scratch under the same prompt; its first call is a single call.
Run (only on the head's order): python3 -I capture_sonnet_template.py --word <commit>
tracker #92
"""
import hashlib
import json
import os
import shutil
import sys
import tempfile
import difflib
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import reader_call as rc  # noqa: E402
import request_check as RQ  # noqa: E402
import inputs as INP  # noqa: E402  (tracker #95)
import runloop as RL  # noqa: E402

# tracker #95: verbatim from #92's verify.py (test_r2.py checks it against that file's text, without importing it)
SYNTHETIC = ('Some say that the power of laying taxes given to the new Congress will soon draw every shilling of '
             'the people into the federal treasury. But the clause itself joins to that power the condition that '
             'all duties, imposts and excises be uniform throughout the states; a duty laid upon the port of one '
             'state must be laid alike upon the ports of all. Whatever else may be feared, the burden cannot be '
             'thrown upon a single state by a partial law.')

SONNET = 'claude-sonnet-5-5'
OUT = RQ.TEMPLATES[SONNET]
DIFF_OUT = os.path.join(HERE, 'template_diff.txt')        # tracker #95, A3.1 (d)
COST_LABEL = "the program's own cost figure (total_cost_usd; notional, not money)"   # A3.1 (d) v3.2
USAGE_KEYS = ('input_tokens', 'cache_creation_input_tokens', 'cache_read_input_tokens', 'output_tokens')  # tracker #96


def r1_verification_cost():
    """tracker #95: the mean total_cost_usd and output tokens of R1's V1-V3 (#92 verify_calls.jsonl, pinned)."""
    v = [json.loads(l) for l in open(os.path.join(INP.INPUT, 'verify_calls.jsonl'), encoding='utf-8')]
    v = [r for r in v if r.get('verify_call') in ('V1', 'V2', 'V3')]
    costs = [r['result_meta']['total_cost_usd'] for r in v]
    toks = [r['result_meta']['usage']['output_tokens'] for r in v]
    return sum(costs) / len(costs), sum(toks) / len(toks), len(v)


def render(t):
    """tracker #95: a normalised template as lines for a line-level diff (strings split on their newlines)."""
    L = []
    for k in sorted(t):
        L.append(f'== {k} ==')
        v = t[k]
        L += v.split('\n') if isinstance(v, str) else json.dumps(v, indent=1, sort_keys=True, ensure_ascii=False).split('\n')
    return L


def template_diff(rec):
    """tracker #95: write template_diff.txt (no call): the line-level diff, the recorded values, the cost ratio."""
    a, sa = RQ.load_template('claude-haiku-5-5')
    b, sb = RQ.load_template(SONNET)
    doc = json.load(open(OUT, encoding='utf-8'))
    shared = {k: v for k, v in b.items() if k != 'params'}
    L = ['tracker #95 | template_diff.txt: the Haiku template (#92 preamble.json) against the Sonnet template, line by line',
         f'Haiku normalised sha256 {sa}; Sonnet normalised sha256 {sb}',
         'Allowed by A3.1 (e): the model value; in the environment block the line naming the model (name, id, cutoff);',
         'a changed value inside a line of a kind Will was told of (model name and cutoff, the token-budget line, the',
         'date). Anything else stops and returns to the head. The key "params" exists only in the Sonnet template (the',
         'values #92 never recorded) and is listed below, not diffed.', '']
    d = list(difflib.unified_diff(render(a), render(shared), 'preamble.json (Haiku)', OUT.split(os.sep)[-1], n=2, lineterm=''))
    L += d or ['(no line differs)']
    L += ['', 'request parameters recorded (their values are compared on every R2 call; review94 F6):']
    L += [f'  {k}: {RQ.canon(v)}' for k, v in b['params'].items()]
    L += ['presence only (ids by their names; values neither stored nor compared; their shape):']
    L += [f'  {k}: {RQ.canon(v)}' for k, v in doc.get('presence_only_shapes', {}).items()] or ['  (none present)']
    L += ['', f"{COST_LABEL}: this call {rec['total_cost_usd']}, output tokens {rec['output_tokens']}; R1's V1-V3 mean "
              f"{rec['r1_v1v3_cost_mean']:.8f}, output tokens {rec['r1_v1v3_output_tokens_mean']:.0f}; ratio "
              f"{rec['cost_ratio_vs_r1']}", f"latency {rec['latency_s']} s; projected for the gate's 40 and the 872 reads at "
              f"4 in flight: {rec['projection_s']} s (reported only; one call is too few to stop on)", 'tracker #95']
    open(DIFF_OUT, 'w', encoding='utf-8').write('\n'.join(L) + '\n')
    return d


def main(argv):
    word = argv[argv.index('--word') + 1] if '--word' in argv else None
    frozen = [os.path.join(INP.INPUT, f) for f in ('provisions.jsonl', 'preamble.json')]          # tracker #95
    frozen.append(os.path.join(INP.INPUT, 'verify_calls.jsonl'))                                 # tracker #95
    why = RL.guard(word, frozen, os.path.join(INP.INPUT, 'step0_report.txt'), stage='capture')  # tracker #95
    if why:
        print('capture_sonnet_template.py makes no call:\n  ' + '\n  '.join(why))
        return 2
    if os.path.exists(OUT):
        print(f'STOP: {os.path.basename(OUT)} exists already; nothing is captured twice')
        return 2
    prov = next(json.loads(l)['text'] for l in open(os.path.join(INP.INPUT, 'provisions.jsonl'))
                if json.loads(l)['unit_id'] == 'const-p025')
    sp = rc.system_prompt([prov])
    cwd = rc.check_empty_dir(rc.make_empty_dir())
    root = rc.BODY_ROOT or rc.make_body_root()
    bdir = tempfile.mkdtemp(prefix='capture-', dir=root)
    cmd = rc.command(sp, SONNET, rc.EFFORT)
    t0 = time.monotonic()
    out, err, code = rc.SPAWN(cmd, SYNTHETIC, cwd, rc.child_env(bdir), 300)
    lat = time.monotonic() - t0
    RL.append(os.path.join(HERE, 'clock.jsonl'), {'step': 'capture', 'utc': RL.utc(), 'what': 'the capture call',
                                                 'seconds': round(lat, 3), 'counted_s': round(lat, 3), 'calls': 1})
    init = result = None
    rate = []                                             # tracker #95
    for ln in out.splitlines():
        try:
            ev = json.loads(ln)
        except Exception:                                     # noqa: BLE001
            continue
        if ev.get('type') == 'system' and ev.get('subtype') == 'init':
            init = ev
        if ev.get('type') == 'result':
            result = ev
        if ev.get('type') == 'rate_limit_event':
            rate.append({k: v for k, v in ev.items() if k not in ('uuid', 'session_id')})
    cond = rc.conditions(init, result, cwd, SONNET, rate)  # tracker #95: + the overage condition
    bodies = sorted(f for f in os.listdir(bdir) if f.endswith('.request.json'))
    removed = [(hashlib.sha256(open(os.path.join(bdir, f), 'rb').read()).hexdigest(), f) for f in os.listdir(bdir)]
    rec = {'tracker': '#95', 'item': 'capture:sonnet-template', 'utc': RL.utc(), 'command': rc.shown_command(cmd, sp),
           'exit_code': code, 'conditions': cond, 'n_bodies': len(bodies), 'models_returned':
           sorted(((result or {}).get('modelUsage') or {}).keys()), 'stderr_tail': (err or '')[-2000:]}
    mc, mt, nv = r1_verification_cost()                      # tracker #95, A3.1 (d), T11
    cost = (result or {}).get('total_cost_usd')
    rec.update({'latency_s': round(lat, 3), 'rate_limit_events': rate, 'overage': rc.overage(rate),
                'claude_code_version': (init or {}).get('claude_code_version'), 'total_cost_usd': cost,
                'output_tokens': ((result or {}).get('usage') or {}).get('output_tokens'),
                'usage': {k: ((result or {}).get('usage') or {}).get(k) for k in USAGE_KEYS},     # tracker #96
                'r1_v1v3_cost_mean': mc, 'r1_v1v3_output_tokens_mean': mt, 'r1_v1v3_n': nv,
                'cost_ratio_vs_r1': (round(cost / mc, 3) if isinstance(cost, (int, float)) and mc else None),
                'projection_s': round(lat * (1 + 39 / rc.MAX_IN_FLIGHT + 872 / rc.MAX_IN_FLIGHT))})
    try:
        if not all(cond.values()):
            rec['stop'] = 'a condition broken: ' + ', '.join(k for k, v in cond.items() if not v)
        elif len(bodies) != 1:
            rec['stop'] = f'{len(bodies)} request bodies written, not 1'
        else:
            doc = RQ.make(os.path.join(bdir, bodies[0]), cwd, OUT, SONNET, sp, SYNTHETIC,
                          source='the Sonnet capture call (capture_sonnet_template.py)')
            rec['template_sha256'] = doc['normalised_sha256']
    except SystemExit as e:
        rec['stop'] = str(e)
    finally:
        shutil.rmtree(bdir, ignore_errors=True)
        with open(os.path.join(HERE, 'removed_files.txt'), 'a') as f:
            for h, name in removed:
                f.write(f'{h}  {bdir}/{name}  (Sonnet capture body folder, deleted)\n')
        RL.append(os.path.join(HERE, 'capture_sonnet_calls.jsonl'), rec)
    dirty = INP.input_clean()                                # tracker #95: S12
    if 'stop' in rec:
        print('STOP:', rec['stop'])
        return 3 if dirty else 1
    a, _ = RQ.load_template('claude-haiku-5-5')
    b, _ = RQ.load_template(SONNET)
    for k in sorted(set(a) | set(b)):
        if RQ.canon(a.get(k)) != RQ.canon(b.get(k)):
            print(f'differs from preamble.json: {k}')
    template_diff(rec)                                       # tracker #95
    print(f"template_diff.txt written; {COST_LABEL}: this call {rec['total_cost_usd']} against R1's V1-V3 mean "
          f"{mc:.8f}: ratio {rec['cost_ratio_vs_r1']}; latency {rec['latency_s']} s, projected {rec['projection_s']} s "
          '(reported only)')
    if dirty:
        print('STOP (S12): ' + '; '.join(dirty))
        return 3
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
