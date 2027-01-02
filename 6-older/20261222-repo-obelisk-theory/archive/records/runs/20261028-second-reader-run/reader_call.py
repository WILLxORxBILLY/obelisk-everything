"""tracker #95 (R2, the second-reader replicate, W-045): a copy of tracker #92's reader_call.py with the
smallest changes (MODEL = 'claude-sonnet-5-5'; TRACKER '#95'; the temp folders' prefix obelisk95-; second pass, Amendment
v3.0 as reviewed at v3.2 (c38147a): the overage condition of A3.1 (f) and the usage-limit class of S13, below;
tracker #96, W-046: the settings string on the command gains "totalTokensReminder": "padded-countdown", which restores
the environment block's token-budget line that the server's per-model client data for Sonnet switched off, and
"totalTokensReminderBudget": 15000000, which fixes its figure at R1's (review96 note 7, the head's decision); every
call record names both values its command carried, 'total_tokens_reminder' and 'total_tokens_reminder_budget').
DIFF.md shows every changed line; the text below is #92's except where DIFF.md shows a change.

tracker #92: the R1 reader call through the Claude Code CLI in print mode (reader protocol v3.7 §6.1-§6.2,
D1 option 1: the Claude Code subscription route; W-043: no money, ceiling 1,300 Claude calls).

One call = one fresh `claude -p` process, one paragraph, the system prompt REPLACED by the frozen scoring
prompt, no tools, no MCP servers, no setting sources, no session persistence, safe mode (no CLAUDE.md, skills,
plugins, hooks, output styles), run from an empty directory outside any repository with a minimal environment
(every CLAUDE* / ANTHROPIC* variable of the host session removed; no API key, so no pay-per-use billing).

Every call is checked against the conditions it must meet, from the CLI's own `system/init` event and its
`result` event (stream-json; the `result` event is the object `--output-format json` prints, see RESULTS.md
"deviations"): tools == [], mcp_servers == [], model == the pinned id, cwd == the empty directory,
apiKeySource == 'none' (subscription login, not a key), plugins == [], skills and slash commands [],
claude_code_version == 2.1.311 (#91 v1.7 (g′): a version change stops), the result's modelUsage naming only the
pinned model, and the request body the CLI wrote equal to preamble.json plus the frozen prompt and the user text
(request_check). A call that breaks any condition is logged with `conditions_ok: false` and the batch STOPS.

Outcomes (declared builder rule): 'read' (valid reply); 'invalid' (reply not valid JSON on the scales: one
retry, then 'missing'); 'broken' (a D1 condition broken: stop, never retried); 'provider_error' (the CLI started
cleanly, init conditions all held, but the call returned an error result or none, e.g. a refusal for the
subscription's usage limit or an API error): not a read and not missing; the batch stops dispatching and the
caller (reads.py, gate.py) treats it as a provider error state, an outage after 10 minutes (#91 v1.7 §2.5 (h);
reader protocol §10), and resumes the same step on the items without a read. A provider-error call whose CLI
wrote a request body must still match the preamble; one that wrote none is not checked (it produced no reply).

Reply parsing (declared builder rule, see RESULTS.md): the reply text, stripped of surrounding whitespace and of
one enclosing markdown code fence if present, must be one JSON object with exactly the fields the prompt asks
for, each on its scale (kind describe|recommend; height 0-9; lg, io -3..3; departure 0-4; stance -2..2;
confidence 1-3; note a string). Anything else is invalid: one retry (a fresh call), then missing (§6.1).

Logged per call (append-only JSONL): item id, sha256 of the item id, sha256 of the user text, sha256 of the
system prompt, attempt, retry flag, start/end UTC, latency, the CLI's duration_ms / duration_api_ms, the model
id(s) from modelUsage and init, claude_code_version, session id, usage, total_cost_usd (the CLI's notional
figure; no money is charged on the subscription route), the raw reply, the parsed fields or the parse error,
the condition checks, the exit code and stderr tail.

Standard library only. Run with python3 -I.
tracker #92
"""
from __future__ import annotations

import concurrent.futures as cf
import datetime as dt
import hashlib
import json
import os
import re
import shutil
import subprocess
import tempfile
import threading
import time

import request_check

TRACKER = '#95'
CC_VERSION = '2.1.311'               # #91 v1.7 §2.5 (g′): a change of Claude Code version stops the check
MODEL = 'claude-sonnet-5-5'          # tracker #95: R2 (W-045); #92 pinned 'claude-haiku-5-5'
EFFORT = 'low'                       # RP §6.2: "Reasoning effort is set to the lowest level the route allows"
MAX_IN_FLIGHT = 4
CLAUDE = shutil.which('claude') or '/opt/homebrew/bin/claude'
HERE = os.path.dirname(os.path.abspath(__file__))
RP = os.path.join(os.path.dirname(HERE), '20261022-ratification-reader', 'PROTOCOL.md')
RP_SHA = 'd5fcfad3b08df7d5d023c40395f8878a29e9918b10921b273fa2a5f89283e563'   # PROTOCOL-DRAFT §2.2 pins d5fcfad3…e563
PLACEHOLDER = '{provision text(s), verbatim}'
FIELDS = {'kind': ('describe', 'recommend'), 'height': (0, 9), 'lg': (-3, 3), 'io': (-3, 3),
          'departure': (0, 4), 'stance': (-2, 2), 'confidence': (1, 3), 'note': str}
ANCHOR_FRAME = 'A proposal that the reference text contain the following: {anchor text}'   # RP §5.3, §6.1
# The three built-in plugins Claude Code 2.1.311 loads even in safe mode (cc-plugin-agents-md, -telemetry,
# -plugin-authoring) are switched off with an explicit settings string; with them on, the init event lists them and
# the request carries about 900 more input tokens (verify-output, explore_calls.jsonl E1).
# tracker #96 (W-046): the same settings string carries totalTokensReminder, read by Claude Code 2.1.311 ahead of the
# server's per-model client data (tengu_lapis_anchor, "off" for Sonnet), so the block keeps R1's token-budget line, and
# totalTokensReminderBudget, read ahead of the server's budget, so its figure is R1's 15000000 (review96 note 7).
TOTAL_TOKENS_REMINDER = 'padded-countdown'
TOTAL_TOKENS_REMINDER_BUDGET = 15000000
BUILTIN_OFF = json.dumps({'enabledPlugins': {'cc-plugin-agents-md@builtin': False, 'cc-plugin-telemetry@builtin': False,
                                             'cc-plugin-plugin-authoring@builtin': False},
                          'totalTokensReminder': TOTAL_TOKENS_REMINDER,
                          'totalTokensReminderBudget': TOTAL_TOKENS_REMINDER_BUDGET}, separators=(',', ':'))
KEEP_ENV = ('PATH', 'HOME', 'USER', 'LOGNAME', 'LANG', 'TMPDIR', 'SHELL')


def utc():
    return dt.datetime.now(dt.timezone.utc).isoformat(timespec='milliseconds').replace('+00:00', 'Z')


def sha(s):
    return hashlib.sha256(s.encode('utf-8')).hexdigest()


# ------------------------------------------------------------------------------------------- the frozen prompt
def frozen_template(option=2):
    """The §6.1 default text (D7 option 2) verbatim from the reader protocol, '> ' stripped, lines joined by
    newlines. Option 1 replaces the DEPARTURE line by the option-1 text. The file hash must match the pin."""
    raw = open(RP, 'rb').read()
    got = hashlib.sha256(raw).hexdigest()
    if got != RP_SHA:
        raise SystemExit(f'STOP: reader protocol sha256 {got} != pinned {RP_SHA}')
    text = raw.decode('utf-8')
    sec = text.split('### 6.1 ', 1)[1].split('### 6.2 ', 1)[0]
    default = sec.split('**Default text (D7 option 2).**', 1)[1].split('**Option-1 text.**', 1)[0]
    lines = [ln[2:] for ln in default.splitlines() if ln.startswith('> ')]
    if len(lines) != 8 or PLACEHOLDER not in lines[0] or not lines[5].startswith('DEPARTURE'):
        raise SystemExit('STOP: could not extract the 8-line default prompt from §6.1')
    if option == 1:
        opt1 = [ln[2:] for ln in sec.split('**Option-1 text.**', 1)[1].splitlines() if ln.startswith('> ')]
        if len(opt1) != 1 or not opt1[0].startswith('DEPARTURE'):
            raise SystemExit('STOP: could not extract the option-1 DEPARTURE line')
        lines[5] = opt1[0]
    elif option != 2:
        raise SystemExit('STOP: D7 option must be 1 or 2')
    return '\n'.join(lines)


def system_prompt(provision_texts, option=2):
    """Fill the provision slot with the shown provision units' texts, verbatim, in the order given (the
    Constitution's own unit order), joined by one space (#91 PROTOCOL.md v1.7 §4.1 item 3)."""
    if not provision_texts:
        raise ValueError('no provision text: the slot cannot be left empty')
    return frozen_template(option).replace(PLACEHOLDER, ' '.join(provision_texts))


# ------------------------------------------------------------------------------------------- environment
def make_empty_dir():
    d = subprocess.run(['mktemp', '-d', '/private/tmp/obelisk95-reader.XXXXXX'], capture_output=True, text=True,
                       check=True).stdout.strip()
    return d


def check_empty_dir(d):
    """The call directory must exist, be empty and be inside no git repository."""
    if not os.path.isdir(d):
        raise SystemExit(f'STOP: {d} is not a directory')
    if os.listdir(d):
        raise SystemExit(f'STOP: {d} is not empty: {os.listdir(d)}')
    r = subprocess.run(['git', '-C', d, 'rev-parse', '--show-toplevel'], capture_output=True, text=True)
    if r.returncode == 0:
        raise SystemExit(f'STOP: {d} is inside the repository {r.stdout.strip()}')
    real = os.path.realpath(d)
    if real.startswith('/Users/agent/Documents/obelisk'):
        raise SystemExit(f'STOP: {d} resolves under the Obelisk tree')
    return real


def child_env(body_dir=None):
    env = {k: os.environ[k] for k in KEEP_ENV if k in os.environ}
    env['PATH'] = '/opt/homebrew/bin:/usr/bin:/bin'
    for k in env:
        if k.startswith(('CLAUDE', 'ANTHROPIC')):
            raise SystemExit(f'STOP: {k} would reach the reader')
    if body_dir is not None:
        env['OTEL_LOG_RAW_API_BODIES'] = 'file:' + body_dir   # the CLI writes each request body to this folder
    return env


def command(sp, model=MODEL, effort=EFFORT, extra=()):
    return [CLAUDE, '-p', *extra,
            '--system-prompt', sp,
            '--model', model,
            '--effort', effort,
            '--output-format', 'stream-json', '--verbose',
            '--tools', '',
            '--setting-sources', '',
            '--strict-mcp-config',
            '--no-session-persistence',
            '--safe-mode',
            '--disable-slash-commands',
            '--permission-prompts', 'none',
            '--settings', BUILTIN_OFF]


def reminder_setting(cmd, key='totalTokensReminder'):
    """tracker #96: the value of `key` the logged command line's --settings string carried, or 'not set'."""
    try:
        return json.loads(cmd[list(cmd).index('--settings') + 1]).get(key, 'not set')
    except (ValueError, IndexError, AttributeError):
        return 'not set'


def shown_command(cmd, sp):
    """The command line as logged: the system prompt replaced by its sha256 (the text is logged separately)."""
    return [('<system prompt sha256 %s>' % sha(sp)) if a == sp else a for a in cmd]


# ------------------------------------------------------------------------------------------- one call
def parse_reply(text):
    s = (text or '').strip()
    m = re.fullmatch(r'```(?:json)?\s*\n?(.*?)\n?```', s, flags=re.S)
    if m:
        s = m.group(1).strip()
    try:
        obj = json.loads(s)
    except Exception as e:                                    # noqa: BLE001
        return None, f'not JSON: {e.__class__.__name__}: {e}'
    if not isinstance(obj, dict):
        return None, 'not a JSON object'
    if set(obj) != set(FIELDS):
        return None, f'fields {sorted(obj)} != {sorted(FIELDS)}'
    for k, rule in FIELDS.items():
        v = obj[k]
        if rule is str:
            if not isinstance(v, str):
                return None, f'{k} not a string'
        elif isinstance(rule[0], str):
            if v not in rule:
                return None, f'{k}={v!r} not in {rule}'
        elif isinstance(v, bool) or not isinstance(v, int) or not rule[0] <= v <= rule[1]:
            return None, f'{k}={v!r} not a whole number in {rule[0]}..{rule[1]}'
    return obj, None


def overage(rate):
    """tracker #95, A3.1 (f): 'in use' if any rate-limit event shows isUsingOverage true, 'not in use' if events are
    shown and none does, 'not shown' if the call carried no rate-limit event."""
    infos = [(e.get('rate_limit_info') or {}) for e in (rate or [])]
    if any(i.get('isUsingOverage') for i in infos):
        return 'in use'
    return 'not in use' if infos else 'not shown'


def usage_refusal(init, result, rate):
    """tracker #95, S13 as narrowed (review94 F5; v3.2): a call with NO init event, no successful result, and a
    rate-limit event whose status is 'rejected'. Any other reply-less call without init stays broken."""
    statuses = [((e.get('rate_limit_info') or {}).get('status')) for e in (rate or [])]
    return init is None and not result_ok(result) and 'rejected' in statuses


def conditions(init, result, cwd, model=MODEL, rate=None):
    c = {}
    c['init_seen'] = init is not None
    i = init or {}
    c['tools_empty'] = i.get('tools') == []
    c['mcp_servers_empty'] = i.get('mcp_servers') == []
    c['plugins_empty'] = i.get('plugins') == []
    c['skills_and_commands_empty'] = i.get('skills') == [] and i.get('slash_commands') == []
    c['model_pinned_init'] = i.get('model') == model
    c['cwd_empty_dir'] = os.path.realpath(i.get('cwd') or '') == cwd
    c['subscription_not_key'] = i.get('apiKeySource') == 'none'
    c['claude_code_version'] = i.get('claude_code_version') == CC_VERSION
    mu = (result or {}).get('modelUsage') or {}
    # the result's model is checked only when a result names one (an error result may carry no usage)
    c['model_pinned_result'] = all(k.startswith(model) for k in mu) and (bool(mu) or not result_ok(result))
    # tracker #95, A3.1 (f) v3.2: overage in use is broken; a successful result with no rate-limit event is broken
    # (not shown); a reply-less call is left to the rules above (a clean init and no reply: a provider error state)
    ov = overage(rate)
    c['overage_not_in_use'] = ov == 'not in use' or (ov == 'not shown' and not result_ok(result))
    return c


def result_ok(result):
    return bool(result) and result.get('subtype') == 'success' and not result.get('is_error')


def spawn_cli(cmd, user_text, cwd, env, timeout):
    """The real reader: one claude -p process. (The mock reader in test_runner.py replaces this function.)"""
    try:
        p = subprocess.run(cmd, input=user_text, capture_output=True, text=True, cwd=cwd, env=env, timeout=timeout)
        return p.stdout, p.stderr, p.returncode
    except subprocess.TimeoutExpired as e:
        out = e.stdout.decode() if isinstance(e.stdout, bytes) else (e.stdout or '')
        return out, 'TIMEOUT', -9


SPAWN = spawn_cli
BODY_ROOT = None          # a folder outside any repository for the per-call request bodies; set by make_body_root()


def make_body_root():
    global BODY_ROOT
    BODY_ROOT = subprocess.run(['mktemp', '-d', '/private/tmp/obelisk95-bodies.XXXXXX'], capture_output=True,
                               text=True, check=True).stdout.strip()
    return BODY_ROOT


def one_call(item_id, user_text, sp, cwd, attempt=1, timeout=300, model=MODEL, effort=EFFORT, extra=()):
    """One reader call. Its request body is written by the CLI to a fresh per-call folder, checked against
    preamble.json (request_check), its sha256 logged, and the folder deleted (it holds the account e-mail)."""
    cmd = command(sp, model, effort, extra)
    root = BODY_ROOT or make_body_root()
    bdir = tempfile.mkdtemp(prefix='call-', dir=root)
    t0, start = time.monotonic(), utc()
    out, err, code = SPAWN(cmd, user_text, cwd, child_env(bdir), timeout)
    lat = time.monotonic() - t0
    try:
        req_ok, req_detail = request_check.check_dir(bdir, cwd, sp, user_text, model=model)
    except Exception as e:                                    # noqa: BLE001
        req_ok, req_detail = False, {'reasons': [f'check failed: {e.__class__.__name__}: {e}']}
    shutil.rmtree(bdir, ignore_errors=True)
    init = result = None
    events, rate = [], []
    for ln in out.splitlines():
        try:
            ev = json.loads(ln)
        except Exception:                                     # noqa: BLE001
            continue
        events.append(ev.get('type') + ('/' + ev['subtype'] if ev.get('subtype') else ''))
        if ev.get('type') == 'system' and ev.get('subtype') == 'init':
            init = ev
        if ev.get('type') == 'result':
            result = ev
        if ev.get('type') == 'rate_limit_event':
            rate.append({k: v for k, v in ev.items() if k not in ('uuid', 'session_id')})
    ok_res = result_ok(result)
    reply = (result or {}).get('result') if ok_res else None
    parsed, perr = parse_reply(reply) if reply is not None else (None, 'no successful result event')
    cond = conditions(init, result, cwd, model, rate)     # tracker #95: + the overage condition
    no_body = req_detail.get('n_requests') == 0
    # a scored reply needs its request seen; a call with no reply and no body sent nothing to check
    cond['request_matches_preamble'] = req_ok or (no_body and not ok_res)
    cond_ok = all(cond.values())
    refusal = usage_refusal(init, result, rate) and cond['request_matches_preamble'] and cond['overage_not_in_use']
    if refusal:                                           # tracker #95, S13: a pause, not a stop
        outcome = 'provider_error'
    elif not cond_ok:
        outcome = 'broken'
    elif not ok_res:
        outcome = 'provider_error'
    else:
        outcome = 'read' if parsed is not None else 'invalid'
    rec = {
        'tracker': TRACKER, 'item': item_id, 'item_sha256': sha(item_id), 'attempt': attempt,
        'retry': attempt > 1, 'start_utc': start, 'end_utc': utc(), 'latency_s': round(lat, 3),
        'user_text_sha256': sha(user_text), 'system_prompt_sha256': sha(sp),
        'command': shown_command(cmd, sp), 'cwd': cwd, 'exit_code': code,
        'events': events, 'rate_limit_events': rate,
        'init': None if init is None else {k: init.get(k) for k in (
            'cwd', 'session_id', 'tools', 'mcp_servers', 'model', 'permissionMode', 'slash_commands',
            'apiKeySource', 'claude_code_version', 'output_style', 'agents', 'skills', 'plugins', 'memory_paths',
            'fast_mode_state')},
        'result_meta': None if result is None else {k: result.get(k) for k in (
            'subtype', 'is_error', 'duration_ms', 'duration_api_ms', 'num_turns', 'session_id',
            'total_cost_usd', 'usage', 'modelUsage', 'stop_reason', 'permission_denials')},
        'models_returned': sorted(((result or {}).get('modelUsage') or {}).keys()),
        'raw_reply': reply, 'parsed': parsed, 'parse_error': perr, 'valid': parsed is not None,
        'conditions': cond, 'conditions_ok': cond_ok, 'outcome': outcome,
        'result_error': None if ok_res else {k: (result or {}).get(k) for k in ('subtype', 'is_error', 'result')},
        'request_check': req_detail, 'date_line': req_detail.get('date_line'),
        'overage': overage(rate), 'usage_refusal': refusal,                     # tracker #95
        'total_tokens_reminder': reminder_setting(cmd),                         # tracker #96
        'total_tokens_reminder_budget': reminder_setting(cmd, 'totalTokensReminderBudget'),
        'stderr_tail': (err or '')[-2000:],
    }
    return rec


class Log:
    def __init__(self, path):
        self.path, self.lock = path, threading.Lock()

    def write(self, rec):
        with self.lock, open(self.path, 'a', encoding='utf-8') as f:
            f.write(json.dumps(rec, ensure_ascii=False) + '\n')


def read_with_retry(item_id, user_text, sp, cwd, log, attempt0=1, **kw):
    """§6.1: invalid JSON gets one retry, then missing. A broken condition is never retried: it stops. A provider
    error ends the item's turn without a read (the caller resumes it). attempt0 = 2 when an earlier invalid reply
    of this item is already logged (resume after a provider error on the retry). Returns (rec, calls used);
    rec['final'] is 'read', 'missing', 'broken' or 'provider_error'."""
    used = 0
    for attempt in range(attempt0, 3):
        rec = one_call(item_id, user_text, sp, cwd, attempt, **kw)
        used += 1
        o = rec['outcome']
        rec['final'] = o if o in ('read', 'broken', 'provider_error') else ('missing' if attempt == 2 else None)
        rec['missing'] = rec['final'] == 'missing'
        log.write(rec)
        if rec['final']:
            return rec, used
    raise AssertionError('unreachable')


ON_DISPATCH = None


def run_batch(jobs, cwd, log, cap_calls, calls_so_far=0, in_flight=MAX_IN_FLIGHT, time_cap_s=None,
              elapsed_so_far=0.0):
    """jobs: list of (item_id, user_text, system_prompt) or (item_id, user_text, system_prompt, attempt0),
    dispatched in the given (frozen) order, up to 4 in flight. Stops dispatching (in-flight calls finish) on: a
    broken condition ('broken'); the call cap ('cap'; a job is dispatched only if its worst case fits); the
    running-time cap ('time'); a provider error ('provider_error', not final: the caller resumes). Returns
    (records by job index, calls used, (kind, reason) or None, batch seconds)."""
    calls = calls_so_far
    t0 = time.monotonic()
    stop = None
    lock = threading.Lock()
    results = {}
    it = iter(enumerate(jobs))
    pending = set()
    with cf.ThreadPoolExecutor(max_workers=in_flight) as ex:
        def submit_next():
            nonlocal calls, stop
            if stop:
                return False
            try:
                idx, job = next(it)
            except StopIteration:
                return False
            iid, text, sp = job[:3]
            a0 = job[3] if len(job) > 3 else 1
            need = 3 - a0
            with lock:
                if calls + need > cap_calls:
                    stop = ('cap', f'call cap: {calls} used, next item needs up to {need}, cap {cap_calls}')
                    return False
                if time_cap_s is not None and elapsed_so_far + (time.monotonic() - t0) > time_cap_s:
                    stop = ('time', f'running-time cap {time_cap_s} s reached')
                    return False
                calls += need                                # reserve the worst case; corrected on return
            if ON_DISPATCH is not None:
                ON_DISPATCH(iid)                             # tests: the dispatch order, in the dispatching thread
            fut = ex.submit(read_with_retry, iid, text, sp, cwd, log, a0)
            fut.need = need
            fut.idx = idx
            pending.add(fut)
            return True

        for _ in range(in_flight):
            if not submit_next():
                break
        while pending:
            done, _ = cf.wait(pending, return_when=cf.FIRST_COMPLETED)
            for fut in done:                                 # every finished call is judged before any new dispatch
                pending.discard(fut)
                rec, used = fut.result()
                with lock:
                    calls -= (fut.need - used)
                results[fut.idx] = rec
                if rec['final'] == 'broken' and (not stop or stop[0] != 'broken'):
                    stop = ('broken', f"condition broken on {rec['item']}: " + ', '.join(
                        k for k, v in rec['conditions'].items() if not v))
                elif rec['final'] == 'provider_error' and not stop:
                    stop = ('provider_error', f"provider error on {rec['item']}: {rec.get('result_error')}")
            for _ in done:
                submit_next()
    return results, calls, stop, time.monotonic() - t0


if __name__ == '__main__':
    print(frozen_template())
