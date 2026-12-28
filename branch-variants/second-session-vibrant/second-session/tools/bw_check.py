"""Check every record of a billy-words JSONL file against its source file, word for word.
usage: python3 -I bw_check.py RECORDS.jsonl [--show N] [--field quote]   (--field quote checks the "quote" of each claim against its "file")
A record passes when its text (white space collapsed) is found in the source: raw, or JSON-decoded strings,
or HTML-unescaped text, or pdftotext output. kind=handwritten records are reported as 'vision' (not checkable by script).
Exit code 0 only if there are no 'missing', 'no-such-file' or 'bad-record' results."""
import csv, json, re, sys, html, subprocess, collections, os, warnings
warnings.simplefilter('ignore')
csv.field_size_limit(10**9)
S = '/tmp/claude-0/s/359679107335/scratchpad'
idx = {r['label']: r['disk'] for r in csv.DictReader(open(S + '/all_labels.tsv'), delimiter='\t')}
ws = lambda t: re.sub(r'\s+', ' ', t).strip()
al = lambda t: re.sub(r'[\W_]+', '', t).lower()
cache = {}
def strings(o, out):
    if isinstance(o, str):
        out.append(o)
        s = o.strip()
        if len(s) > 1 and s[0] in '[{"':
            try: strings(json.loads(s), out)
            except Exception: pass
    elif isinstance(o, dict):
        for v in o.values(): strings(v, out)
    elif isinstance(o, list):
        for v in o: strings(v, out)
def views(label):
    if label in cache: return cache[label]
    p = idx.get(label)
    if not p or not os.path.exists(p): cache[label] = None; return None
    v = []
    if label.lower().endswith('.pdf'):
        try: v.append(subprocess.run(['pdftotext', '-layout', p, '-'], capture_output=True, timeout=180).stdout.decode('utf8', 'replace'))
        except Exception: pass
        try: v.append(subprocess.run(['pdftotext', p, '-'], capture_output=True, timeout=180).stdout.decode('utf8', 'replace'))
        except Exception: pass
    else:
        raw = open(p, encoding='utf8', errors='replace').read(); v.append(raw)
        out = []
        m = re.match(r'^\s*(?:(?:const|var|let)\s+)?[\w.$]+\s*(?:=|\()\s*', raw[:200])      # a .js data file: name( ... ) or name = ...
        if m and not raw.lstrip()[:1] in '[{':
            inner = raw[m.end():].rstrip().rstrip(';').rstrip()
            if inner.endswith(')'): inner = inner[:-1]
            try: strings(json.loads(inner), out)
            except Exception: pass
        try: strings(json.loads(raw), out)
        except Exception:
            for ln in raw.split('\n'):
                ln = ln.strip()
                if ln[:1] in '[{':
                    try: strings(json.loads(ln), out)
                    except Exception: pass
        if out: v.append('\n'.join(out))
        if '<' in raw[:20000] or '&' in raw[:20000]:
            v.append(html.unescape(re.sub(r'<[^>]+>', ' ', raw)))
        if '\\' in raw:
            try: v.append(raw.encode('utf8', 'replace').decode('unicode_escape', 'replace'))
            except Exception: pass
            v.append(re.sub(r'\\([`*_#\[\]().!<>~|-])', r'\1', raw))
    cache.clear(); cache[label] = ([ws(x) for x in v], [al(x) for x in v]); return cache[label]
show = int(sys.argv[sys.argv.index('--show') + 1]) if '--show' in sys.argv else 8
FIELD = sys.argv[sys.argv.index('--field') + 1] if '--field' in sys.argv else 'text'
c = collections.Counter(); bad = []
REQ = ('id', FIELD, 'file') + (('kind',) if FIELD == 'text' else ())
recs = []
for n, l in enumerate(open(sys.argv[1], encoding='utf8'), 1):
    if not l.strip(): continue
    try: e = json.loads(l)
    except Exception: c['bad-record'] += 1; bad.append((n, 'bad-json', l[:80])); continue
    if any(k not in e for k in REQ) or not isinstance(e.get(FIELD), str): c['bad-record'] += 1; bad.append((n, 'missing-fields', str(e)[:80])); continue
    recs.append((n, e))
recs.sort(key=lambda x: x[1]['file'])
for n, e in recs:
    if e.get('kind') == 'handwritten': c['vision'] += 1; continue
    s = views(e['file'])
    if s is None: c['no-such-file'] += 1; bad.append((n, 'no-such-file', e['file'][-90:])); continue
    q, qa = ws(e[FIELD]), al(e[FIELD])
    if q and any(q in x for x in s[0]): c['exact'] += 1
    elif len(qa) > 12 and any(qa in x for x in s[1]): c['loose'] += 1
    else: c['missing'] += 1; bad.append((n, 'missing', e['id'] + ' ' + q[:70]))
print(os.path.basename(sys.argv[1]), dict(c))
for b in bad[:show]: print('  ', b)
sys.exit(1 if (c['missing'] or c['no-such-file'] or c['bad-record']) else 0)
