"""tracker #95: the desk checks before the replicate, with NO reader call and no network request.

  1. `claude --version` against the pin reader_call.CC_VERSION (2.1.311); a change is a stop under #91 v1.7
     §2.5 (g′): reported, never worked around;
  2. `claude` on PATH, and the path reader_call will start (reader_call.CLAUDE);
  3. the empty-folder helper (make_empty_dir, check_empty_dir) and the body-folder helper (make_body_root, a per-call
     folder, child_env with OTEL_LOG_RAW_API_BODIES), each made, checked and removed again (dry: no process but
     mktemp and git is started);
  4. the R2 command line, shown as logged, beside #92's first logged read: only the model may differ, and (tracker #96,
     W-046) the settings string, by its two totalTokensReminder entries alone;
  5. the two runloop constants and the steps-1b-3 cap from projection.json;
  6. the projected running time for 1 + 64 + 872 calls at 4 in flight, if Sonnet's latency is 1.5x and 2x Haiku's
     median 5.18 s (gate_log.jsonl), two ways: (a) the dispatch arithmetic (the capture call and the gate's first
     call alone, every other call 4 in flight); (b) R1's own counted seconds per call (clock.jsonl) scaled.
Writes nothing in the repository; prints only (its output is kept as dry_checks-output.txt, by tee).
Run: python3 -I dry_checks.py
tracker #95
"""
import json
import os
import shutil
import statistics
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
sys.dont_write_bytecode = True
import inputs as INP  # noqa: E402
import reader_call as rc  # noqa: E402
import runloop as RL  # noqa: E402


def command_check(first, mine):
    """tracker #96, A4.6 (a) 7: R2's logged command against #92's: only the model, and the settings string by the two
    keys of A4.1 (a) alone."""
    diff = [(a, b) for a, b in zip(first, mine) if a != b and not a.startswith('<system prompt')]
    s92 = first[first.index('--settings') + 1]
    want = json.loads(s92)
    want.update(totalTokensReminder=rc.TOTAL_TOKENS_REMINDER, totalTokensReminderBudget=rc.TOTAL_TOKENS_REMINDER_BUDGET)
    return len(first) == len(mine) and diff == [('claude-haiku-5-5', 'claude-sonnet-5-5'), (s92, rc.BUILTIN_OFF)] \
        and json.loads(rc.BUILTIN_OFF) == want


def main():
    ok = True
    print('tracker #95 | dry checks, no reader call |', RL.utc())
    # 1-2
    on_path = shutil.which('claude')
    print(f'claude on PATH: {on_path}; reader_call.CLAUDE = {rc.CLAUDE}; child PATH = {rc.child_env()["PATH"]}')
    v = subprocess.run([rc.CLAUDE, '--version'], capture_output=True, text=True, timeout=60)
    got = (v.stdout or '').strip().split(' ')[0]
    same = got == rc.CC_VERSION
    ok &= same and on_path is not None
    print(f'claude --version: {v.stdout.strip()!r} (exit {v.returncode}); pin {rc.CC_VERSION}: '
          + ('SAME' if same else 'DIFFERENT: a stop under §2.5 (g′); report to the head, do not work around'))
    # 3
    d = rc.make_empty_dir()
    real = rc.check_empty_dir(d)
    print(f'empty-folder helper: made {d}, checked (empty, in no repository, not under the Obelisk tree): {real}')
    os.rmdir(d)
    root = rc.make_body_root()
    b = tempfile.mkdtemp(prefix='call-', dir=root)
    env = rc.child_env(b)
    leaked = sorted(k for k in env if k.startswith(('CLAUDE', 'ANTHROPIC')))
    ok &= not leaked and env['OTEL_LOG_RAW_API_BODIES'] == 'file:' + b
    print(f'body-folder helper: root {root}, per-call folder {os.path.basename(b)}; child env keys {sorted(env)}; '
          f'CLAUDE*/ANTHROPIC* passed: {leaked or "none"}')
    shutil.rmtree(root)
    rc.BODY_ROOT = None
    print('  both removed again:', not os.path.exists(d) and not os.path.exists(root))
    # 4
    sp = rc.system_prompt(['Provision one.'])
    mine = rc.shown_command(rc.command(sp), sp)
    first = json.loads(open(os.path.join(INP.INPUT, 'reads_log.jsonl'), encoding='utf-8').readline())['command']
    diff = [(i, a, b) for i, (a, b) in enumerate(zip(first, mine)) if a != b and not a.startswith('<system prompt')]
    ok &= command_check(first, mine)                                   # tracker #96
    print(f'R2 command line against #92\'s first logged read: {len(mine)} vs {len(first)} arguments; differences '
          f'(the system prompt aside): {[x[1:] for x in diff]}')
    # 5
    proj = json.load(open(os.path.join(INP.INPUT, 'projection.json')))
    spent = RL.calls_spent()          # tracker #96: the capture call and the stopped first run's gate call (2)
    cap = min(-(-115 * proj['projected'] // 100), RL.CEILING - spent)
    print(f'runloop: CEILING = {RL.CEILING}, CALLS_SPENT = records of capture_sonnet_calls.jsonl and of the stopped '
          f'runs\' gate logs (now {spent}); steps-1b-3 cap = min(ceil(1.15 x '
          f'{proj["projected"]}), {RL.CEILING} - {spent}) = {cap}; at most {spent + cap} calls; '
          f'running-time cap {RL.TIME_CAP_S} s')
    # 6
    gl = [json.loads(x)['latency_s'] for x in open(os.path.join(INP.INPUT, 'gate_log.jsonl'))]
    med = statistics.median(gl)
    clock = sum(json.loads(x)['counted_s'] for x in open(os.path.join(INP.INPUT, 'clock.jsonl')))
    per_call = clock / (len(gl) + 872)
    waves = 1 + 1 + 63 / rc.MAX_IN_FLIGHT + 872 / rc.MAX_IN_FLIGHT      # capture alone, gate's first alone, the rest 4 by 4
    print(f'Haiku (R1): median gate latency {med:.2f} s over {len(gl)} calls; R1 counted {clock:.0f} s for '
          f'{len(gl) + 872} calls at 4 in flight ({per_call:.3f} s a call)')
    for f in (1.5, 2.0):
        a = waves * med * f
        bb = (1 + 64 + 872) * per_call * f
        print(f'  Sonnet at {f}x: (a) {waves:.2f} latencies x {med * f:.2f} s = {a:.0f} s ({a / 60:.0f} min); (b) 937 x '
              f'{per_call * f:.3f} s = {bb:.0f} s ({bb / 60:.0f} min); {100 * max(a, bb) / RL.TIME_CAP_S:.0f}% of the '
              f'3-hour cap (the step-1 stop line is 80%)')
    print('  not measured: Sonnet\'s own latency and its share of the subscription\'s rate limits (no call made)')
    print('dry checks:', 'PASS' if ok else 'STOP (see above)')
    return 0 if ok else 1


if __name__ == '__main__':
    sys.exit(main())
