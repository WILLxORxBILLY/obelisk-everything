"""tracker #95 (R2, the second-reader replicate, W-045): a copy of tracker #92's request_check.py with the
smallest changes (the Haiku template is read from #92's folder; the Sonnet template is this folder's; make() writes
only where it is told and tags '#95'; second pass, review94 F6 and A3.1 (d) of v3.2: the request-parameter values
are recorded in the template ('params') and compared on every R2 call; tracker #96: on a mismatch the returned
detail keeps, for each differing key, a unified diff of the template's value against the request's normalised value,
masked again (e-mail, cwd, home directory, billing ids) and withheld if any of those survives the masking).
DIFF.md shows every changed line; the text below is #92's except where DIFF.md shows a change.

tracker #92: the per-call check of the request Claude Code actually sends (the head's deviation ruling on the D1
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
import difflib
import hashlib
import json
import os
import re
import sys

import inputs as INP                 # tracker #95

HERE = os.path.dirname(os.path.abspath(__file__))
PREAMBLE = os.path.join(INP.INPUT, 'preamble.json')   # tracker #95: #92's Haiku template, read only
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
# tracker #95 (review94 F6; A3.1 (d) v3.2): the request keys #92's check compared by presence only. VALUE_KEYS: the
# value is recorded in the Sonnet template (masked as the preamble is: e-mail, cwd) and must be equal on every R2 call
# ('<absent>' if the key is not in the body; temperature, top_p and top_k are checked so, as absent). PRESENCE_ONLY:
# keys whose values are ids by their names (per account, session or call), declared here a priori, NOT observed (one
# capture call cannot show variation): their presence is compared through top_level_keys, their values are neither
# stored nor compared; template_diff.txt prints their shape only. Moving a key between the two lists is the head's
# decision after reading template_diff.txt, before the gate.
VALUE_KEYS = ('thinking', 'max_tokens', 'betas', 'context_management', 'stream', 'temperature', 'top_p', 'top_k')
PRESENCE_ONLY = ('metadata', 'diagnostics', 'thread')
ABSENT = '<absent>'
REQUIRE_PARAMS = ('claude-sonnet-5-5',)              # a template for these models must record the values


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
    pre['params'] = {k: (json.loads(EMAIL.sub(EMAIL_PH, canon(body[k]).replace(cwd, '<CWD>'))) if k in body else ABSENT)
                     for k in VALUE_KEYS}                  # tracker #95: the parameter values, masked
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


# tracker #96 (the masked diff on a mismatch, DIAGNOSIS.md section 5): context lines and the size kept per key
DIFF_CONTEXT, DIFF_MAX_LINES, DIFF_MAX_CHARS = 1, 120, 4000          # A4.3
HOME_PH, WITHHELD = '<HOME>', '<withheld: the diff of {} still held {} after masking>'   # A4.3, the kind only
UUID = re.compile(r'[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}')
BILLING_PARTS = ((re.compile(r'(cc_version=\d+\.\d+\.\d+)\.[0-9A-Za-z]+'), r'\1.<BUILD>'),
                 (re.compile(r'cch=[^;\s]+'), 'cch=<CCH>'), (re.compile(r'cc_prompt_id=[^;\s]+'), 'cc_prompt_id=<UUID>'))


def _lines(v):
    return v.split('\n') if isinstance(v, str) else json.dumps(v, indent=1, sort_keys=True, ensure_ascii=False).split('\n')


def secrets(body, cwd, tpl):
    """tracker #96: what a kept diff must not hold, from this body: the account e-mail (every EMAIL match in the body,
    and the literal between the template's user_0 text around its placeholder, in case the pattern misses it), its
    domain, the cwd (as given and without /private), the home directory path, and the billing ids' values."""
    raw = canon(body)
    mails = set(EMAIL.findall(raw))
    msgs = body.get('messages') or []
    u0 = (_texts(msgs[0].get('content') or []) or [''])[0] if msgs else ''
    parts = (tpl.get('user_0') or '').split(EMAIL_PH)
    if isinstance(u0, str) and len(parts) == 2 and u0.startswith(parts[0]) and u0.endswith(parts[1]) \
            and len(u0) > len(parts[0]) + len(parts[1]):
        mails.add(u0[len(parts[0]):len(u0) - len(parts[1])])
    domains = {m.split('@', 1)[1] for m in mails if '@' in m and '.' in m.split('@', 1)[1]}
    cwds = {c for c in (cwd, cwd[len('/private'):] if cwd.startswith('/private/') else None) if c}
    home = os.path.realpath(os.path.expanduser('~'))
    sysb = [b.get('text') or '' for b in body.get('system', []) if isinstance(b, dict)]
    bill = set(re.findall(r'(?:cch|cc_prompt_id)=([^;\s]+)', sysb[0] if sysb else ''))
    bill |= set(re.findall(r'cc_version=\d+\.\d+\.\d+\.([0-9A-Za-z]+)', sysb[0] if sysb else ''))
    return {'mails': {m for m in mails if len(m) >= 3}, 'domains': {d for d in domains if len(d) >= 4},
            'cwds': cwds, 'home': {home, os.path.expanduser('~')} - {'/', ''}, 'bill': {b for b in bill if len(b) >= 4}}


def mask(text, sec):
    """tracker #96: the e-mail, cwd, home directory and billing ids replaced by their placeholders."""
    for m in sorted(sec['mails'], key=len, reverse=True):
        text = text.replace(m, EMAIL_PH)
    text = EMAIL.sub(EMAIL_PH, text)
    for c in sorted(sec['cwds'], key=len, reverse=True):
        text = text.replace(c, '<CWD>')
    for h in sorted(sec['home'], key=len, reverse=True):
        text = text.replace(h, HOME_PH)
    for rx, ph in BILLING_PARTS:
        text = rx.sub(ph, text)
    for b in sorted(sec['bill'], key=len, reverse=True):
        text = text.replace(b, '<BILLING ID>')
    return text


def survivors(text, sec):
    """tracker #96, A4.3: what kinds of string are still in a masked text: an e-mail (EMAIL; and, broader than the
    mask, the literal, its domain, any '@' between two non-space characters, and (review96 of the scripts, finding 2)
    the local part of any address found in the body, 4 or more characters), the cwd (or its folder name), the home
    path, a UUID-shaped string, a cch= value other than its placeholder, a billing id's value."""
    left = []
    locals_ = {m.split('@', 1)[0] for m in sec['mails'] if '@' in m and len(m.split('@', 1)[0]) >= 4}
    if EMAIL.search(text) or re.search(r'[^\s<>]@[^\s<>]', text) or any(m in text for m in sec['mails']) \
            or any(d in text for d in sec['domains']) or any(lp in text for lp in locals_):
        left.append('an e-mail address')
    if any(c in text or (len(os.path.basename(c.rstrip('/'))) >= 8 and os.path.basename(c.rstrip('/')) in text)
           for c in sec['cwds']):
        left.append('the working directory')
    if any(h in text for h in sec['home']):
        left.append('the home directory path')
    if UUID.search(text):
        left.append('a UUID-shaped string')
    if re.search(r'cch=(?!<CCH>)', text) or any(b in text for b in sec['bill']):
        left.append('a billing id')
    return left


def masked_diff(key, a, b, sec):
    """tracker #96: the unified diff (template -> request) of one key's values, masked; or one sentence saying it is
    withheld and why."""
    d = list(difflib.unified_diff(_lines(a), _lines(b), 'template', 'request', n=DIFF_CONTEXT, lineterm=''))
    d = [mask(x, sec) for x in d]
    if len(d) > DIFF_MAX_LINES:
        d = d[:DIFF_MAX_LINES] + [f'... (cut at {DIFF_MAX_LINES} lines)']
    text = '\n'.join(d)
    if len(text) > DIFF_MAX_CHARS:
        text = text[:DIFF_MAX_CHARS] + f'\n... (cut at {DIFF_MAX_CHARS} characters)'
    left = survivors(text, sec)
    if left:
        return WITHHELD.format(key, ' and '.join(left))
    return text


def check_body(body, cwd, sp, user_text, template=None, model='claude-haiku-5-5', diffs=None):
    """(ok, reasons). ok only if the normalised preamble equals the template exactly, the third system block is
    the frozen prompt as passed, the user text is exactly ours, and nothing else is in the request. tracker #96: a
    dict passed as `diffs` receives, for each differing key, its masked diff (masked_diff)."""
    tpl, _ = template or load_template(model)
    pre, sent = normalise(body, cwd)
    reasons = []
    keys = set(tpl) | set(pre)
    if 'params' not in tpl:                               # tracker #95: #92's Haiku template holds no values
        keys.discard('params')
        if model in REQUIRE_PARAMS:
            reasons.append('params: the template records no request-parameter values (A3.1 (d))')
    for k in sorted(keys):
        a, b = tpl.get(k), pre.get(k)
        if canon(a) != canon(b):
            reasons.append(f'{k}: differs from preamble.json')
            if diffs is not None:                         # tracker #96
                try:
                    diffs[k] = masked_diff(k, a, b, secrets(body, cwd, tpl))
                except Exception as e:                    # noqa: BLE001  (a diff never changes the verdict on a call)
                    diffs[k] = f'<withheld: the diff of {k} could not be made ({e.__class__.__name__})>'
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
        diffs = {}                                        # tracker #96
        good, why = check_body(body, cwd, sp, user_text, template, model, diffs)
        ok &= good
        out['reasons'] += [f'{f}: {w}' for w in why]
        if diffs:
            out.setdefault('diffs', {}).update({f'{f}: {k}': v for k, v in diffs.items()})   # tracker #96
    return ok, out


def shape(v):
    """tracker #95: a JSON value with every leaf replaced by its type name (no value is kept)."""
    if isinstance(v, dict):
        return {k: shape(x) for k, x in v.items()}
    if isinstance(v, list):
        return [shape(x) for x in v]
    return type(v).__name__


def make(body_path, cwd, out_path=None, model=None, sp=None, user_text=None, source='exploratory call E3'):
    """Write a template from one captured body. With sp / user_text given (the capture script), the body must
    also carry exactly the prompt and text sent, and its model must be the one asked for."""
    if out_path is None:                                  # tracker #95: never a default path (no write into #92's folder)
        raise SystemExit('STOP: make() needs out_path; the R2 template is written only by capture_sonnet_template.py')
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
    doc = {'tracker': '#95',
           'what': ('Claude Code 2.1.311 harness preamble around the frozen prompt and the paragraph, normalised '
                    '(e-mail, cwd, date, billing ids replaced by placeholders); captured from ' + source),
           'source_body_sha256': hashlib.sha256(open(body_path, 'rb').read()).hexdigest(),
           'normalised': pre, 'normalised_sha256': sha(canon(pre)),
           'the_parts_that_are_ours': {'system_block_3': 'the frozen prompt as passed (checked per call)',
                                       'user_message_text_2': 'the user text as passed (checked per call)'}}
    doc['placeholders'] = {'e-mail': EMAIL_PH, 'date value': DATE_PH, 'working directory': '<CWD>',
                           'billing ids': '<BUILD>, <CCH>, <UUID>'}
    doc['presence_only_shapes'] = {k: shape(body[k]) for k in PRESENCE_ONLY if k in body}   # tracker #95: no values
    doc['not_compared'] = ('the VALUES of ' + ', '.join(PRESENCE_ONLY) + ' (ids by their names; presence only, via '
                           'top_level_keys); everything else of the request is compared, the values of '
                           + ', '.join(VALUE_KEYS) + ' included (tracker #95, review94 F6)')
    json.dump(doc, open(out_path, 'w', encoding='utf-8'), indent=1, ensure_ascii=False)
    print(os.path.basename(out_path), 'written; normalised sha256', doc['normalised_sha256'])
    return doc


if __name__ == '__main__':
    if sys.argv[1] == 'make':
        make(sys.argv[2], sys.argv[3])
