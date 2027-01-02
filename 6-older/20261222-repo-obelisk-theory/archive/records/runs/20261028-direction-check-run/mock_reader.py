"""tracker #92: a MOCK reader for the tests. It replaces reader_call.SPAWN; it never starts a process and makes no
model call. It plays the Claude Code CLI's side of one call: it writes a request body to the per-call folder named
by OTEL_LOG_RAW_API_BODIES (built from preamble.json's template, with a made-up e-mail, the call's cwd and a date),
and prints stream-json events (system/init, result) as the CLI does. A behaviour function decides each reply and
each fault, so the tests can break one condition at a time.
tracker #92
"""
import json
import os
import threading
import time
import uuid

import request_check

EMAIL = 'mock.reader@example.org'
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
            if fault != 'no_body':
                body = make_body(sp, user_text, cwd, fault)
                json.dump(body, open(os.path.join(bdir, f'{uuid.uuid4()}.request.json'), 'w'))
            init = {'type': 'system', 'subtype': 'init', 'cwd': cwd, 'session_id': 's', 'tools': [], 'mcp_servers': [],
                    'model': 'claude-haiku-5-5', 'permissionMode': 'default', 'slash_commands': [],
                    'apiKeySource': 'none', 'claude_code_version': '2.1.311', 'output_style': 'default',
                    'agents': [], 'skills': [], 'plugins': [], 'memory_paths': {}, 'fast_mode_state': 'off'}
            if fault == 'tools':
                init['tools'] = ['Bash']
            if fault == 'version':
                init['claude_code_version'] = '2.1.312'
            if fault == 'api_key':
                init['apiKeySource'] = 'ANTHROPIC_API_KEY'
            if fault == 'model':
                init['model'] = 'claude-sonnet-5-5'
            if fault in ('provider_error', 'no_body'):
                res = {'type': 'result', 'subtype': 'error_during_execution', 'is_error': True,
                       'result': 'usage limit reached (mock)', 'modelUsage': {}}
            else:
                text = 'this is not json' if fault == 'invalid' else json.dumps(reply)
                res = {'type': 'result', 'subtype': 'success', 'is_error': False, 'result': text,
                       'duration_ms': 1, 'duration_api_ms': 1, 'num_turns': 1, 'session_id': 's',
                       'total_cost_usd': 0.0, 'usage': {}, 'modelUsage': {'claude-haiku-5-5': {}}}
            out = json.dumps(init) + '\n' + json.dumps(res) + '\n'
            return out, '', 0
        finally:
            with self.lock:
                self.live -= 1


def make_body(sp, user_text, cwd, fault=None):
    tpl, _ = request_check.load_template()
    sys1 = tpl['system_1'] + (' Extra.' if fault == 'mismatch' else '')
    billing = (f'x-anthropic-billing-header: cc_version=2.1.311.abc123; cc_entrypoint=sdk-cli; cch=0f1e; '
               f'cc_prompt_id={uuid.uuid4()}; cc_turn_origin=sdk; cc_prompt_index=0; cc_turn_index=1;')
    system = [{'type': 'text', 'text': billing}, {'type': 'text', 'text': sys1},
              {'type': 'text', 'text': sp if fault != 'prompt' else sp + ' '}]
    if fault == 'extra_block':
        system.append({'type': 'text', 'text': 'more'})
    u0 = tpl['user_0'].replace(request_check.EMAIL_PH, EMAIL)
    env = tpl['system_message_0'].replace('<CWD>', cwd).replace("Today's date is <date>.", f"Today's date is {DATE}.")
    body = {k: None for k in tpl['top_level_keys']}
    body.update(model=tpl['model'], output_config=tpl['output_config'], tools=[], system=system,
                messages=[{'role': 'user', 'content': [{'type': 'text', 'text': u0}, {'type': 'text', 'text': user_text}]},
                          {'role': 'system', 'content': [{'type': 'text', 'text': env}]}])
    return body


def valid(height=5, departure=1, lg=0):
    return {'kind': 'describe', 'height': height, 'lg': lg, 'io': 0, 'departure': departure, 'stance': 0,
            'confidence': 2, 'note': 'mock'}
