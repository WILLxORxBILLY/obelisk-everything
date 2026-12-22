"""tracker #95 (R2, the second-reader replicate, W-045): a copy of tracker #92's mock_reader.py with the
smallest changes (it plays claude-sonnet-5-5 (init, modelUsage and the request body's model); the 'model' fault now
names Haiku; a new fault 'haiku_template' writes a body built from the Haiku template; before a Sonnet template
exists (the capture), the body is the Haiku template with only the model swapped, a mock body for the tests only;
second pass: every call carries a rate-limit event (status allowed, overage off) unless a fault says otherwise, the
body carries the template's recorded request-parameter values, and the faults of T3, T4 and T10 are added; the
result's total_cost_usd is COST, settable; tracker #96: the faults 'no_token_line' (the environment block without its
token-budget line, as R2's first gate call) and 'email_in_env' (the e-mail inside that block, for the masked diff)).
DIFF.md shows every changed line; the text below is #92's except where DIFF.md shows a change.

tracker #92: a MOCK reader for the tests. It replaces reader_call.SPAWN; it never starts a process and makes no
model call. It plays the Claude Code CLI's side of one call: it writes a request body to the per-call folder named
by OTEL_LOG_RAW_API_BODIES (built from preamble.json's template, with a made-up e-mail, the call's cwd and a date),
and prints stream-json events (system/init, result) as the CLI does. A behaviour function decides each reply and
each fault, so the tests can break one condition at a time.
tracker #92
"""
import json
import os
import re
import threading
import time
import uuid

import request_check

EMAIL = 'mock.reader@example.org'
MODEL = 'claude-sonnet-5-5'          # tracker #95
COST = 0.0                           # tracker #95: the mock's total_cost_usd (T11 sets it)
NO_INIT = ('usage_refusal', 'warning_no_init')                                         # tracker #95 (T4)
NO_REPLY = ('provider_error', 'no_body', 'usage_refusal', 'warning_no_init', 'rejected_with_init', 'no_rate_no_reply')


def rate_event(fault):
    """tracker #95: the rate-limit events the mock prints (none for the 'no rate event' faults)."""
    if fault in ('no_rate_event', 'no_rate_no_reply'):
        return []
    status = {'usage_refusal': 'rejected', 'rejected_with_init': 'rejected', 'warning_no_init': 'allowed_warning'}.get(
        fault, 'allowed')
    return [{'type': 'rate_limit_event', 'uuid': 'u', 'session_id': 's', 'rate_limit_info': {
        'status': status, 'resetsAt': 1793300000, 'rateLimitType': 'five_hour', 'overageStatus': 'rejected',
        'isUsingOverage': fault == 'overage'}}]
DATE = '2026-10-28'


class Mock:
    def __init__(self, behaviour, delay=0.0):
        self.behaviour = behaviour          # f(user_text, system_prompt, n) -> dict reply | str fault | (fault, extra)
        self.delay = delay
        self.lock = threading.Lock()
        self.n = 0
        self.live = 0
        self.max_live = 0
        self.started = []                   # user texts in start order

    def __call__(self, cmd, user_text, cwd, env, timeout):
        sp = cmd[cmd.index('--system-prompt') + 1]
        with self.lock:
            self.n += 1
            n = self.n
            self.live += 1
            self.max_live = max(self.max_live, self.live)
            self.started.append(user_text)
        try:
            if self.delay:
                time.sleep(self.delay)
            b = self.behaviour(user_text, sp, n)
            fault = b if isinstance(b, str) else None
            reply = b if isinstance(b, dict) else None
            bdir = env['OTEL_LOG_RAW_API_BODIES'][len('file:'):]
            if fault not in ('no_body',) + NO_INIT:              # tracker #95: a refusal before init writes none
                body = make_body(sp, user_text, cwd, fault)
                json.dump(body, open(os.path.join(bdir, f'{uuid.uuid4()}.request.json'), 'w'))
            init = {'type': 'system', 'subtype': 'init', 'cwd': cwd, 'session_id': 's', 'tools': [], 'mcp_servers': [],
                    'model': MODEL, 'permissionMode': 'default', 'slash_commands': [],
                    'apiKeySource': 'none', 'claude_code_version': '2.1.311', 'output_style': 'default',
                    'agents': [], 'skills': [], 'plugins': [], 'memory_paths': {}, 'fast_mode_state': 'off'}
            if fault == 'tools':
                init['tools'] = ['Bash']
            if fault == 'version':
                init['claude_code_version'] = '2.1.312'
            if fault == 'api_key':
                init['apiKeySource'] = 'ANTHROPIC_API_KEY'
            if fault == 'model':
                init['model'] = 'claude-haiku-5-5'      # tracker #95: the wrong model is now Haiku
            if fault in NO_REPLY:                                  # tracker #95
                res = {'type': 'result', 'subtype': 'error_during_execution', 'is_error': True,
                       'result': 'usage limit reached (mock)', 'modelUsage': {}}
            else:
                text = 'this is not json' if fault == 'invalid' else json.dumps(reply)
                res = {'type': 'result', 'subtype': 'success', 'is_error': False, 'result': text,
                       'duration_ms': 1, 'duration_api_ms': 1, 'num_turns': 1, 'session_id': 's',
                       'total_cost_usd': COST, 'usage': {'output_tokens': 700}, 'modelUsage': {MODEL: {}}}
            evs = ([] if fault in NO_INIT else [init]) + rate_event(fault) + [res]   # tracker #95
            out = ''.join(json.dumps(e) + '\n' for e in evs)
            return out, '', 0
        finally:
            with self.lock:
                self.live -= 1


def template(model=MODEL):
    """tracker #95: the template the mock's body follows; before the Sonnet capture none exists, and the mock then
    uses the Haiku template with only its model swapped (a MOCK body; never a template on disk)."""
    try:
        t = dict(request_check.load_template(model)[0])
    except FileNotFoundError:
        t = dict(request_check.load_template('claude-haiku-5-5')[0])
        t['model'] = model
    t.setdefault('params', mock_params(t))
    return t


def mock_params(t):
    """tracker #95: the parameter values a mock body carries: None for a key the template's body had, else absent."""
    return {k: (None if k in t['top_level_keys'] else request_check.ABSENT) for k in request_check.VALUE_KEYS}


def make_body(sp, user_text, cwd, fault=None):
    tpl = template('claude-haiku-5-5' if fault == 'haiku_template' else MODEL)   # tracker #95
    sys1 = tpl['system_1'] + (' Extra.' if fault == 'mismatch' else '')
    billing = (f'x-anthropic-billing-header: cc_version=2.1.311.abc123; cc_entrypoint=sdk-cli; cch=0f1e; '
               f'cc_prompt_id={uuid.uuid4()}; cc_turn_origin=sdk; cc_prompt_index=0; cc_turn_index=1;')
    system = [{'type': 'text', 'text': billing}, {'type': 'text', 'text': sys1},
              {'type': 'text', 'text': sp if fault != 'prompt' else sp + ' '}]
    if fault == 'extra_block':
        system.append({'type': 'text', 'text': 'more'})
    u0 = tpl['user_0'].replace(request_check.EMAIL_PH, EMAIL)
    env = tpl['system_message_0'].replace('<CWD>', cwd).replace("Today's date is <date>.", f"Today's date is {DATE}.")
    if fault == 'no_token_line':                                                      # tracker #96
        env = re.sub(r'\n\n<total_tokens>\d+ tokens left</total_tokens>', '', env)
    if fault == 'email_in_env':                                                       # tracker #96
        env += f'\nThe account is {EMAIL}.'
    body = {k: None for k in tpl['top_level_keys']}
    body.update({k: v for k, v in tpl['params'].items() if v != request_check.ABSENT})   # tracker #95
    if fault == 'params':
        body['max_tokens'] = 12345                                                    # T10
    if fault == 'thinking':
        body['thinking'] = {'type': 'disabled'}                                       # T10
    body.update(model=tpl['model'], output_config=tpl['output_config'], tools=[], system=system,
                messages=[{'role': 'user', 'content': [{'type': 'text', 'text': u0}, {'type': 'text', 'text': user_text}]},
                          {'role': 'system', 'content': [{'type': 'text', 'text': env}]}])
    return body


def valid(height=5, departure=1, lg=0):
    return {'kind': 'describe', 'height': height, 'lg': lg, 'io': 0, 'departure': departure, 'stance': 0,
            'confidence': 2, 'note': 'mock'}
