# Agent-written 2026-11-08. Reads Billy's messages straight from the session transcripts (JSONL).
# Standard library only; Python 3.9. Run through tools/build.py (python3 -E -s -B tools/build.py).
# Nothing here is retyped: every text returned is a slice of a transcript string.
import json, re
from datetime import datetime, timedelta, timezone

PROJ = '/Users/wrm/.claude/projects/-Users-wrm-Developer-billy/'

# (file id, session name, parent file id). Order matters only as a tie-break: parents come first.
SESSIONS = [
    ('cf9ac02c-5098-46b5-b046-b572fbab4f93', 'Raphael Rooms', None),
    ('f489dab1-33f4-4db4-b41c-c77a80e26479', 'Three-axis', None),
    ('bcdfd124-f30a-4322-b7f1-2fb5dd41f4c9', 'playground', None),
    ('5a73fd01-190c-46e7-872f-2675bc933282', 'playground fork', 'bcdfd124-f30a-4322-b7f1-2fb5dd41f4c9'),
    ('bf9d51e7-0e61-4722-b261-3a945917b8a5', 'first fork', 'cf9ac02c-5098-46b5-b046-b572fbab4f93'),
    ('620507ce-0509-46e9-89d3-f84c5e4cf91e', 'second fork', 'cf9ac02c-5098-46b5-b046-b572fbab4f93'),
    ('ced04a9b-872c-4604-9713-f4f4e180a230', 'side chat', 'cf9ac02c-5098-46b5-b046-b572fbab4f93'),
]
NAME = {s[0]: s[1] for s in SESSIONS}
ORDER = {s[0]: i for i, s in enumerate(SESSIONS)}

SR = re.compile(r'<system-reminder>.*?</system-reminder>', re.S)
EXCLUDE_PREFIX = [
    ('Another Claude session sent a message', 'cross-session message'),
    ('This session is being continued', 'continuation summary'),
    ('[SYSTEM', 'system text'),
    ('<task-notification>', 'task notification'),
    ('<bash-input>', 'harness command (shell command and its output)'),
    ('<command-name>', 'harness command (slash command)'),
    ('<local-command-stdout>', 'harness command output'),
    ('[Request interrupted', 'harness interruption marker'),
]


def path(fid):
    return PROJ + fid + '.jsonl'


def utc(ts):
    return datetime.strptime(ts[:19], '%Y-%m-%dT%H:%M:%S').replace(tzinfo=timezone.utc)


def cst(ts):
    """UTC timestamp string -> (date, HH:MM) in CST, UTC-6."""
    t = utc(ts) - timedelta(hours=6)
    return t.strftime('%Y-%m-%d'), t.strftime('%H:%M')


def content_text(c):
    """Billy's text from a message.content: a string, or the text parts of a list, reminders stripped."""
    if isinstance(c, str):
        parts = [c]
    elif isinstance(c, list):
        if any(isinstance(p, dict) and p.get('type') == 'tool_result' for p in c):
            return None
        parts = [p.get('text') or '' for p in c if isinstance(p, dict) and p.get('type') == 'text']
    else:
        return None
    out = [SR.sub('', p).strip() for p in parts]
    return '\n'.join(p for p in out if p).strip()


def origin_kind(o):
    if isinstance(o, dict):
        return o.get('kind')
    if isinstance(o, str):
        m = re.search(r"'kind': '([^']+)'", o)
        return m.group(1) if m else o
    return None


def read_file(fid):
    """Yield, in file order, ('billy', rec) for Billy's messages, ('agent', rec) for assistant
    output, ('excluded', rec) for human-origin entries left out by rule."""
    with open(path(fid), encoding='utf-8') as f:
        for n, line in enumerate(f, 1):
            try:
                d = json.loads(line)
            except ValueError:
                continue
            t = d.get('type')
            sid = d.get('sessionId')
            ts = d.get('timestamp')
            if t == 'user':
                if origin_kind(d.get('origin')) != 'human' or d.get('isMeta'):
                    continue
                txt = content_text((d.get('message') or {}).get('content'))
                if txt is None:
                    continue
                rec = {'file': fid, 'line': n, 'sid': sid, 'ts': ts, 'text': txt, 'via': 'message'}
                why = next((w for p, w in EXCLUDE_PREFIX if txt.startswith(p)), None)
                if not txt:
                    why = 'no text (attachment only)'
                if why:
                    rec['why'] = why
                    yield 'excluded', rec
                else:
                    yield 'billy', rec
            elif t == 'attachment':
                a = d.get('attachment') or {}
                if a.get('type') != 'queued_command' or a.get('commandMode') != 'prompt':
                    continue
                if origin_kind(a.get('origin')) != 'human':
                    continue
                txt = a.get('prompt')
                if not isinstance(txt, str):
                    txt = content_text(txt)
                if not txt:
                    continue
                txt = SR.sub('', txt).strip()
                rec = {'file': fid, 'line': n, 'sid': sid, 'ts': a.get('timestamp') or ts, 'text': txt, 'via': 'queued'}
                why = next((w for p, w in EXCLUDE_PREFIX if txt.startswith(p)), None)
                if why:
                    rec['why'] = why
                    yield 'excluded', rec
                else:
                    yield 'billy', rec
            elif t == 'assistant':
                c = (d.get('message') or {}).get('content') or []
                if isinstance(c, str):
                    c = [{'type': 'text', 'text': c}]
                texts = [p.get('text') or '' for p in c if p.get('type') == 'text']
                boxes = []
                buttons = []
                for p in c:
                    if p.get('type') != 'tool_use':
                        continue
                    inp = p.get('input') or {}
                    if 'wrap_up' in (p.get('name') or '') and inp.get('ask'):
                        boxes.append(inp['ask'])
                        for a in inp.get('actions') or []:
                            if isinstance(a, dict) and a.get('label'):
                                buttons.append(a['label'])
                    if (p.get('name') or '') == 'AskUserQuestion':
                        for q in inp.get('questions') or []:
                            if q.get('question'):
                                boxes.append(q['question'])
                            for o in q.get('options') or []:
                                if isinstance(o, dict) and o.get('label'):
                                    buttons.append(o['label'])
                if texts or boxes:
                    yield 'agent', {'file': fid, 'line': n, 'sid': sid, 'ts': ts,
                                    'text': '\n'.join(texts).strip(), 'boxes': boxes, 'buttons': buttons}


def last_question(text, limit=300):
    """The agent's closing question(s): the trailing lines of its last text that carry a '?', taken only
    if they sit among its last six non-empty lines. Long lines are cut to the sentence that asks."""
    if not text:
        return ''
    lines = [l for l in text.strip().split('\n') if l.strip()]
    tail = lines[-6:]
    idx = [i for i, l in enumerate(tail) if '?' in l]
    if not idx:
        return ''
    last = idx[-1]
    first = last
    while first - 1 >= 0 and '?' in tail[first - 1]:
        first -= 1
    block = []
    for l in tail[first:last + 1]:
        l = l.strip()
        if len(l) > 200:
            end = l.rfind('?') + 1
            cut = max(l.rfind(c, 0, end - 1) for c in ('. ', '! ', ': '))
            l = l[cut + 2 if cut >= 0 else 0:end]
        block.append(l.strip(' *#>'))
    s = ' '.join(block)
    if len(s) > limit:
        s = s[:limit].rsplit(' ', 1)[0] + ' ...'
    return s


def last_words(text, limit=300):
    """The agent's last sentence or two, for replies that answer no question."""
    if not text:
        return ''
    t = ' '.join(text.strip().split())
    if len(t) <= limit:
        return t
    t = t[-limit:]
    cut = max(t.find('. ') + 2, 0)
    return '... ' + t[cut:]


def collect():
    """All Billy messages, deduplicated across forks. Returns (messages, excluded)."""
    seen = {}
    excluded = {}
    for fid, _, _ in SESSIONS:
        prev_agent = None
        boxes = []
        buttons = []
        for kind, rec in read_file(fid):
            if kind == 'agent':
                if rec['text']:
                    prev_agent = rec
                if rec['boxes']:
                    boxes = boxes + rec['boxes']
                    buttons = buttons + rec['buttons']
                continue
            key = (rec['ts'][:19], rec['text'])
            if kind == 'excluded':
                excluded.setdefault(key, rec)
                continue
            rec['agent_text'] = prev_agent['text'] if prev_agent else ''
            rec['agent_ts'] = prev_agent['ts'] if prev_agent else None
            rec['boxes'] = boxes
            rec['buttons'] = buttons
            boxes = []
            buttons = []
            prev_agent = None
            rec['held_in'] = [fid]
            if key in seen:
                seen[key]['held_in'].append(fid)
                continue
            seen[key] = rec
    msgs = list(seen.values())
    # A queued (mid-turn) prompt can reappear later as an ordinary message: keep the first.
    msgs.sort(key=lambda r: (r['ts'], ORDER.get(r['file'], 9)))
    out = []
    for r in msgs:
        dup = next((o for o in out if o['text'] == r['text'] and o['sid'] == r['sid']
                    and o['via'] == 'queued' and r['via'] == 'message'
                    and 0 <= (utc(r['ts']) - utc(o['ts'])).total_seconds() < 3600), None)
        if dup:
            dup.setdefault('also_at', []).append(r['ts'])
            continue
        out.append(r)
    for r in out:
        # attribute to the session that wrote the entry (sessionId), i.e. where it was first typed
        r['session_file'] = r['sid'] if r['sid'] in NAME else r['file']
        r['session'] = NAME[r['session_file']]
    return out, list(excluded.values())


def message_at(fid, ts, text_prefix=None):
    """Independent re-read used by the self-check: every Billy text in file fid at this UTC second."""
    found = []
    with open(path(fid), encoding='utf-8') as f:
        for line in f:
            if ts[:19] not in line:
                continue
            d = json.loads(line)
            if d.get('type') == 'user' and (d.get('timestamp') or '')[:19] == ts[:19]:
                t = content_text((d.get('message') or {}).get('content'))
                if t:
                    found.append(t)
            if d.get('type') == 'attachment':
                a = d.get('attachment') or {}
                if a.get('type') == 'queued_command' and (a.get('timestamp') or d.get('timestamp') or '')[:19] == ts[:19]:
                    p = a.get('prompt')
                    if isinstance(p, str):
                        found.append(SR.sub('', p).strip())
    return found
