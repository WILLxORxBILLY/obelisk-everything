"""tracker #92: the one-call plan for a Claude Sonnet 5.5 preamble template. NOT RUN, and it refuses to run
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

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import reader_call as rc  # noqa: E402
import request_check as RQ  # noqa: E402
import runloop as RL  # noqa: E402
import verify as V  # noqa: E402

SONNET = 'claude-sonnet-5-5'
OUT = RQ.TEMPLATES[SONNET]


def main(argv):
    word = argv[argv.index('--word') + 1] if '--word' in argv else None
    if not word or RL.git('cat-file', '-e', word + '^{commit}').returncode != 0:
        print('capture_sonnet_template.py makes no call: the head orders the switch (--word <commit>)')
        return 2
    if os.path.exists(OUT):
        print(f'STOP: {os.path.basename(OUT)} exists already; nothing is captured twice')
        return 2
    prov = next(json.loads(l)['text'] for l in open(os.path.join(HERE, 'provisions.jsonl'))
                if json.loads(l)['unit_id'] == 'const-p025')
    sp = rc.system_prompt([prov])
    cwd = rc.check_empty_dir(rc.make_empty_dir())
    root = rc.BODY_ROOT or rc.make_body_root()
    bdir = tempfile.mkdtemp(prefix='capture-', dir=root)
    cmd = rc.command(sp, SONNET, rc.EFFORT)
    out, err, code = rc.SPAWN(cmd, V.SYNTHETIC, cwd, rc.child_env(bdir), 300)
    init = result = None
    for ln in out.splitlines():
        try:
            ev = json.loads(ln)
        except Exception:                                     # noqa: BLE001
            continue
        if ev.get('type') == 'system' and ev.get('subtype') == 'init':
            init = ev
        if ev.get('type') == 'result':
            result = ev
    cond = rc.conditions(init, result, cwd, SONNET)
    bodies = sorted(f for f in os.listdir(bdir) if f.endswith('.request.json'))
    removed = [(hashlib.sha256(open(os.path.join(bdir, f), 'rb').read()).hexdigest(), f) for f in os.listdir(bdir)]
    rec = {'tracker': '#92', 'item': 'capture:sonnet-template', 'utc': RL.utc(), 'command': rc.shown_command(cmd, sp),
           'exit_code': code, 'conditions': cond, 'n_bodies': len(bodies), 'models_returned':
           sorted(((result or {}).get('modelUsage') or {}).keys()), 'stderr_tail': (err or '')[-2000:]}
    try:
        if not all(cond.values()):
            rec['stop'] = 'a condition broken: ' + ', '.join(k for k, v in cond.items() if not v)
        elif len(bodies) != 1:
            rec['stop'] = f'{len(bodies)} request bodies written, not 1'
        else:
            doc = RQ.make(os.path.join(bdir, bodies[0]), cwd, OUT, SONNET, sp, V.SYNTHETIC,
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
    if 'stop' in rec:
        print('STOP:', rec['stop'])
        return 1
    a, _ = RQ.load_template('claude-haiku-5-5')
    b, _ = RQ.load_template(SONNET)
    for k in sorted(set(a) | set(b)):
        if RQ.canon(a.get(k)) != RQ.canon(b.get(k)):
            print(f'differs from preamble.json: {k}')
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
