# Build one evidence index from both sessions' outputs, with message times for saved Codex sessions.
import json, glob, os, re, csv, collections, sys
S = '/tmp/claude-0/s/359679107335/scratchpad'; T = S + '/their/deep-pass-20261222'; R = '/home/user/obelisk-everything/'
csv.field_size_limit(10**9)
# message times: (session number, segment, line) -> time
MT = {}
p = T + '/MESSAGE-TIMES.tsv'
if os.path.exists(p):
    for r in csv.DictReader(open(p, encoding='utf8'), delimiter='\t'):
        MT[f"{r['number in Grand150']}.{r['segment']}.{r['line']}"] = r['time']
_hdr = re.compile(r'^(\d+) (\S+) ([A-Z]+) ')
_cache = {}
def loc_at(label, line):
    """for a saved session file: the loc id and role of the message that contains this line"""
    if not re.search(r'(Grand150/src|GrandRead/history)/\d+$', label or ''): return None
    if label not in _cache:
        fp = R + label
        _cache[label] = open(fp, encoding='utf8', errors='replace').read().split('\n') if os.path.exists(fp) else None
    L = _cache[label]
    if not L or not isinstance(line, int) or line < 1: return None
    i = min(line, len(L)) - 1
    while i >= 0:
        m = _hdr.match(L[i])
        if m: return m[2], m[3]
        i -= 1
    return None
E = {}
def add(i, **k):
    if not i: return
    lr = loc_at(k.get('file'), k.get('line'))
    if lr:
        k['loc'], k['role'] = lr
        if lr[0] in MT: k['time'] = MT[lr[0]]
    E[i] = k
for p in sorted(glob.glob(T + '/claims/*.jsonl')):
    for l in open(p, encoding='utf8'):
        if l.strip():
            try: e = json.loads(l)
            except Exception: continue
            add(e.get('id'), src='first-session reader' if 'WRITE-UP' not in p else 'first-session write-up', quote=e.get('quote'), file=e.get('file'), line=e.get('line'), date=e.get('date'), speaker=e.get('speaker'), claim=e.get('claim'), topic=e.get('topic'))
for p in sorted(glob.glob(S + '/bw/x/claims/*.jsonl')):
    for l in open(p, encoding='utf8'):
        if l.strip():
            try: e = json.loads(l)
            except Exception: continue
            add(e.get('id'), src='second-session reader (code, .obl, dropped text)', quote=e.get('quote'), file=e.get('file'), line=e.get('line'), date=e.get('date'), speaker=e.get('speaker'), claim=e.get('claim'), topic=e.get('topic'))
REC = {}
for p in sorted(glob.glob(S + '/bw/raw/*.jsonl')):
    for l in open(p, encoding='utf8'):
        if l.strip():
            try: e = json.loads(l)
            except Exception: continue
            REC[e['id']] = e
            add(e['id'], src='typed-message index', quote=e.get('text'), file=e.get('file'), line=e.get('line'), date=e.get('date'), speaker={'typed': 'billy-typed', 'pasted': 'billy-pasted', 'handwritten': 'billy-handwritten', 'quoted-by-ai': 'ai (quoting)'}.get(e.get('kind'), e.get('kind')), claim='', topic='record', locator=e.get('locator'))
            if e.get('locator') in MT and e['id'] in E: E[e['id']]['time'] = MT[e['locator']]
for p in sorted(glob.glob(S + '/bw/read/*.claims.jsonl')):
    for l in open(p, encoding='utf8'):
        if l.strip():
            try: e = json.loads(l)
            except Exception: continue
            r = REC.get(e.get('record'), {})
            add(e.get('id'), src='second-session steering record', quote=e.get('quote'), file=r.get('file'), line=r.get('line'), date=r.get('date'), speaker={'typed': 'billy-typed', 'mixed': 'billy-typed (part)', 'pasted': 'billy-pasted', 'unsure': 'unclear'}.get(e.get('label'), e.get('label')), claim=e.get('claim'), topic=e.get('topic'), record=e.get('record'), weight=e.get('weight'), locator=r.get('locator'))
            if r.get('locator') in MT and e.get('id') in E: E[e['id']]['time'] = MT[r['locator']]
json.dump(E, open(S + '/bw/d/evidence.json', 'w'), ensure_ascii=False)
c = collections.Counter(v['src'] for v in E.values())
print('evidence ids', len(E), dict(c), '| with exact time', sum(1 for v in E.values() if v.get('time')), '| message times', len(MT))
