"""Build evidence records from files by exact copy, so that no quote is typed by hand.
A spec file (JSON list) holds items: {"id","file","start","end" (optional),"max" (optional chars),"speaker","date","claim"}.
The quote is the text of the file from the first match of `start` to the end of the first later match of `end`
(white space collapsed). Without `end`, the quote is `start` itself. Writes JSONL; prints what failed."""
import csv, json, re, sys
csv.field_size_limit(10**9)
S = '/tmp/claude-0/s/359679107335/scratchpad'
idx = {r['label']: r['disk'] for r in csv.DictReader(open(S + '/all_labels.tsv'), delimiter='\t')}
ws = lambda t: re.sub(r'\s+', ' ', t).strip()
def strings(o, out):
    if isinstance(o, str): out.append(o)
    elif isinstance(o, dict):
        for v in o.values(): strings(v, out)
    elif isinstance(o, list):
        for v in o: strings(v, out)
cache = {}
def text(label):
    if label in cache: return cache[label]
    p = idx.get(label)
    if not p: return None, None
    raw = open(p, encoding='utf8', errors='replace').read()
    body = raw
    m = re.match(r'^\s*(?:(?:const|var|let)\s+)?[\w.$]+\s*(?:=|\()\s*', raw[:200])
    if m and raw.lstrip()[:1] not in '[{' and label.endswith('.js'):
        inner = raw[m.end():].rstrip().rstrip(';').rstrip()
        if inner.endswith(')'): inner = inner[:-1]
        out = []; strings(json.loads(inner), out); body = '\n'.join(out)
    cache[label] = (raw, ws(body)); return cache[label]
specs = json.load(open(sys.argv[1])); out = open(sys.argv[2], 'w'); bad = 0
for s in specs:
    raw, t = text(s['file'])
    if t is None: print('NO FILE', s['id'], s['file']); bad += 1; continue
    a = t.find(ws(s['start']))
    if a < 0: print('NO START', s['id'], s['start'][:70]); bad += 1; continue
    if s.get('end'):
        b = t.find(ws(s['end']), a + len(ws(s['start'])) - len(ws(s['end'])) if ws(s['end']) in ws(s['start']) else a)
        if b < 0: print('NO END', s['id'], s['end'][:70]); bad += 1; continue
        q = t[a:b + len(ws(s['end']))]
    else: q = ws(s['start'])
    if len(q) > s.get('max', 900): print('TOO LONG', s['id'], len(q)); bad += 1; continue
    line = None
    full = ws(s['start'])
    for klen in (70, 50, 35, 22):
        key = full[:klen]
        for n, l in enumerate(raw.split('\n'), 1):
            if key in ws(l): line = n; break
        if line: break
    out.write(json.dumps(dict(id=s['id'], quote=q, file=s['file'], line=line, date=s.get('date'), speaker=s.get('speaker'), claim=s.get('claim')), ensure_ascii=False) + '\n')
print('specs', len(specs), 'failed', bad)
