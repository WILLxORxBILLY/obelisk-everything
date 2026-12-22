"""tracker #92: the per-call check of the request Claude Code actually sends (the head's deviation ruling on the D1
condition: the route is accepted with Claude Code's generic harness preamble in view, recorded verbatim once,
and every call checked to carry the frozen prompt plus that same preamble and nothing else; stop if it differs).

How the request is seen: each call runs with OTEL_LOG_RAW_API_BODIES=file:<a fresh per-call folder>, which makes
Claude Code 2.1.311 write the raw body of every API request it sends to that folder (no session persistence
needed). The body is normalised and compared with preamble.json; its sha256 is logged; the folder is then
deleted (the body holds the account e-mail address).

Normalisation (the only parts allowed to differ between calls): the account e-mail address -> the fixed
placeholder `<account e-mail redacted>` and the date value -> `<date>` (the placeholders #91 PROTOCOL.md v1.7
§2.5 (g′) names); the working directory (the per-call empty folder) -> <CWD>; in the billing-attribution block, the build suffix of
cc_version, the cch value and the per-call cc_prompt_id -> placeholders (checked against a strict pattern).
Everything else must be equal: three system blocks (billing attribution, the SDK sentence, the frozen prompt
exactly as passed), two messages (user: the account-context reminder, then the user text exactly; system: the
environment block), tools [], the pinned model, effort low, and the same top-level keys.

Run as a script on a captured body to (re)write preamble.json:  python3 -I request_check.py make <body.json> <cwd>
tracker #92
"""
import hashlib
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
PREAMBLE = os.path.join(HERE, 'preamble.json')
# one template per model: the environment block names the model and its knowledge cutoff, and the request names
# the model, so a switch of model needs its own template (captured by capture_sonnet_template.py, one call)
TEMPLATES = {'claude-haiku-5-5': PREAMBLE,
             'claude-sonnet-5-5': os.path.join(HERE, 'preamble-claude-sonnet-5-5.json')}
EMAIL = re.compile(r'[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}')
DATE = re.compile(r"Today's date is \d{4}-\d{2}-\d{2}\.")
EMAIL_PH, DATE_PH = '<account e-mail redacted>', '<date>'
BILLING = re.compile(r'x-anthropic-billing-header: cc_version=2\.1\.311\.[0-9a-f]+; cc_entrypoint=sdk-cli; '
                     r'cch=[0-9a-f]+; cc_prompt_id=[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}; '
                     r'cc_turn_origin=sdk; cc_prompt_index=0; cc_turn_index=1;')
BILLING_NORM = ('x-anthropic-billing-header: cc_version=2.1.311.<BUILD>; cc_entrypoint=sdk-cli; cch=<CCH>; '
                'cc_prompt_id=<UUID>; cc_turn_origin=sdk; cc_prompt_index=0; cc_turn_index=1;')
SDK_SENTENCE = "You are a Claude agent, built on Anthropic's Claude Agent SDK."


def canon(x):
    return json.dumps(x, sort_keys=True, ensure_ascii=False, separators=(',', ':'))


def sha(s):
    return hashlib.sha256(s.encode('utf-8')).hexdigest()


def _texts(content):
    if isinstance(content, str):
        return [content]
    return [c.get('text') if c.get('type') == 'text' else canon(c) for c in content]


def normalise(body, cwd):
    """The preamble of one request body, normalised; plus the parts that must equal what we sent."""
    sysb = [b.get('text') for b in body.get('system', [])]
    msgs = body.get('messages', [])
    pre = {
        'top_level_keys': sorted(body),
        'model': body.get('model'),
        'output_config': body.get('output_config'),
        'tools': body.get('tools'),
        'n_system_blocks': len(sysb),
        'system_0': BILLING_NORM if sysb and BILLING.fullmatch(sysb[0] or '') else sysb[0] if sysb else None,
        'system_1': sysb[1] if len(sysb) > 1 else None,
        'messages_shape': [(m.get('role'), len(_texts(m.get('content')))) for m in msgs],
    }
    user = _texts(msgs[0]['content']) if msgs else []
    pre['user_0'] = EMAIL.sub(EMAIL_PH, user[0]) if user else None
    env = _texts(msgs[1]['content']) if len(msgs) > 1 else []
    pre['system_message_0'] = DATE.sub("Today's date is " + DATE_PH + '.', env[0].replace(cwd, '<CWD>')) if env else None
    sent = {'system_prompt': sysb[2] if len(sysb) > 2 else None, 'user_text': user[1] if len(user) > 1 else None}
    return pre, sent


def date_of(body):
    """The date value the call's environment block carried (logged per call: v1.7 (g′) asks which items were read
    on which date line)."""
    msgs = body.get('messages', [])
    env = _texts(msgs[1]['content']) if len(msgs) > 1 else []
    m = re.search(r"Today's date is (\d{4}-\d{2}-\d{2})\.", env[0]) if env else None
    return m.group(1) if m else None


def load_template(model='claude-haiku-5-5'):
    path = TEMPLATES.get(model)
    if path is None or not os.path.exists(path):
        raise FileNotFoundError(f'no preamble template for {model}: capture it first (capture_sonnet_template.py)')
    t = json.load(open(path, encoding='utf-8'))
    if t['normalised'].get('model') != model:
        raise ValueError(f'{os.path.basename(path)} is not a template for {model}')
    return t['normalised'], t['normalised_sha256']


def check_body(body, cwd, sp, user_text, template=None, model='claude-haiku-5-5'):
    """(ok, reasons). ok only if the normalised preamble equals the template exactly, the third system block is
    the frozen prompt as passed, the user text is exactly ours, and nothing else is in the request."""
    tpl, _ = template or load_template(model)
    pre, sent = normalise(body, cwd)
    reasons = []
    for k in sorted(set(tpl) | set(pre)):
        a, b = tpl.get(k), pre.get(k)
        if canon(a) != canon(b):
            reasons.append(f'{k}: differs from preamble.json')
    if sent['system_prompt'] != sp:
        reasons.append('system block 3 is not the frozen prompt passed')
    if sent['user_text'] != user_text:
        reasons.append('user text is not the text passed')
    return not reasons, reasons


def check_dir(body_dir, cwd, sp, user_text, template=None, model='claude-haiku-5-5'):
    """Every request body the call wrote must pass. Returns (ok, detail)."""
    reqs = sorted(f for f in os.listdir(body_dir) if f.endswith('.request.json')) if os.path.isdir(body_dir) else []
    if not reqs:
        return False, {'n_requests': 0, 'reasons': ['no request body written']}
    out = {'n_requests': len(reqs), 'request_sha256': [], 'reasons': []}
    ok = True
    for f in reqs:
        raw = open(os.path.join(body_dir, f), 'rb').read()
        out['request_sha256'].append(hashlib.sha256(raw).hexdigest())
        try:
            body = json.loads(raw)
            out.setdefault('date_line', date_of(body))
        except Exception as e:                                # noqa: BLE001
            ok = False
            out['reasons'].append(f'{f}: not JSON ({e.__class__.__name__})')
            continue
        good, why = check_body(body, cwd, sp, user_text, template, model)
        ok &= good
        out['reasons'] += [f'{f}: {w}' for w in why]
    return ok, out


def make(body_path, cwd, out_path=PREAMBLE, model=None, sp=None, user_text=None, source='exploratory call E3'):
    """Write a template from one captured body. With sp / user_text given (the capture script), the body must
    also carry exactly the prompt and text sent, and its model must be the one asked for."""
    body = json.load(open(body_path, encoding='utf-8'))
    pre, sent = normalise(body, cwd)
    if pre['system_0'] != BILLING_NORM or pre['system_1'] != SDK_SENTENCE or pre['tools'] != []:
        raise SystemExit('STOP: the captured body does not have the expected shape')
    if model is not None and pre['model'] != model:
        raise SystemExit(f"STOP: the captured body names model {pre['model']!r}, not {model!r}")
    if sp is not None and (sent['system_prompt'] != sp or sent['user_text'] != user_text):
        raise SystemExit('STOP: the captured body does not carry exactly the prompt and text sent')
    if EMAIL.search(canon(pre)):
        raise SystemExit('STOP: an e-mail address is left after masking')
    doc = {'tracker': '#92',
           'what': ('Claude Code 2.1.311 harness preamble around the frozen prompt and the paragraph, normalised '
                    '(e-mail, cwd, date, billing ids replaced by placeholders); captured from ' + source),
           'source_body_sha256': hashlib.sha256(open(body_path, 'rb').read()).hexdigest(),
           'normalised': pre, 'normalised_sha256': sha(canon(pre)),
           'the_parts_that_are_ours': {'system_block_3': 'the frozen prompt as passed (checked per call)',
                                       'user_message_text_2': 'the user text as passed (checked per call)'}}
    doc['placeholders'] = {'e-mail': EMAIL_PH, 'date value': DATE_PH, 'working directory': '<CWD>',
                           'billing ids': '<BUILD>, <CCH>, <UUID>'}
    json.dump(doc, open(out_path, 'w', encoding='utf-8'), indent=1, ensure_ascii=False)
    print(os.path.basename(out_path), 'written; normalised sha256', doc['normalised_sha256'])
    return doc


if __name__ == '__main__':
    if sys.argv[1] == 'make':
        make(sys.argv[2], sys.argv[3])
