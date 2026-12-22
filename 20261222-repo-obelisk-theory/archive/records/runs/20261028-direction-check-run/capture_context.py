"""tracker #92: write effective_context.json from the session record Claude Code kept for the capture call E2
(explore2.py; the one call made WITHOUT --no-session-persistence). It reconstructs the request as sent: the system
blocks (api-request-shape), the message blobs in request order (api-request 'tail'), the request params, and the
context attachments. The account e-mail address is replaced by <account email redacted>; the sha256 of the
original session file is recorded. The session file itself is left where Claude Code wrote it.
Run: python3 -I capture_context.py <session.jsonl>
tracker #92"""
import hashlib, json, os, re, sys
HERE = os.path.dirname(os.path.abspath(__file__))
path = sys.argv[1]
raw = open(path, 'rb').read()
EMAIL = re.compile(r'[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[a-z]{2,}')
red = lambda x: json.loads(EMAIL.sub('<account email redacted>', json.dumps(x, ensure_ascii=False)))
blobs, shape, req, atts = {}, None, None, []
for ln in raw.decode('utf-8').splitlines():
    r = json.loads(ln)
    t = r.get('type')
    if t == 'api-request-blob':
        blobs[r['hash']] = r['message']
    elif t == 'api-request-shape':
        shape = r['shape']
    elif t == 'api-request':
        req = r
    elif t == 'attachment':
        atts.append({'attachment_type': r['attachment'].get('type'), 'rendered_role': r.get('renderedRole'),
                     'rendered': r.get('rendered')})
out = {'tracker': '#92', 'source_file': path, 'source_sha256': hashlib.sha256(raw).hexdigest(),
       'note': 'request as Claude Code 2.1.311 recorded it for capture call E2; e-mail redacted',
       'system_blocks': red(shape.get('system')) if shape else None,
       'shape_other_keys': sorted(k for k in (shape or {}) if k != 'system'),
       'messages_in_request_order': [red(blobs.get(h)) for h in (req or {}).get('tail', [])],
       'request_params': red((req or {}).get('params')), 'cache_control': (req or {}).get('cacheControl'),
       'attachments': red(atts)}
json.dump(out, open(os.path.join(HERE, 'effective_context.json'), 'w'), indent=1, ensure_ascii=False)
print('system blocks:', len(out['system_blocks'] or []), '| messages:', len(out['messages_in_request_order']),
      '| attachments:', [a['attachment_type'] for a in atts])
