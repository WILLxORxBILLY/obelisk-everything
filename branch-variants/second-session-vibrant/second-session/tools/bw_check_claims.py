"""Check claims against the record of Billy's own words.
usage: python3 -I bw_check_claims.py CLAIMS.jsonl [--show N]
Each claim needs: id, record (a record id), quote. The quote (white space collapsed) must be found, character for character,
inside the text of that record. Exit code 0 only when every claim passes."""
import json, re, sys, glob, collections, os
S = '/tmp/claude-0/s/359679107335/scratchpad'
ws = lambda t: re.sub(r'\s+', ' ', t).strip()
REC = {}
for p in glob.glob(S + '/bw/raw/*.jsonl'):
    for l in open(p, encoding='utf8'):
        if l.strip():
            try: e = json.loads(l); REC[e['id']] = ws(e['text'])
            except Exception: pass
show = int(sys.argv[sys.argv.index('--show') + 1]) if '--show' in sys.argv else 10
c = collections.Counter(); bad = []
for n, l in enumerate(open(sys.argv[1], encoding='utf8'), 1):
    if not l.strip(): continue
    try: e = json.loads(l)
    except Exception: c['bad-json'] += 1; bad.append((n, 'bad-json', l[:70])); continue
    if not all(k in e for k in ('id', 'record', 'quote', 'claim')): c['bad-fields'] += 1; bad.append((n, 'bad-fields', str(e)[:70])); continue
    t = REC.get(e['record'])
    if t is None: c['no-such-record'] += 1; bad.append((n, 'no-such-record', e['record'])); continue
    q = ws(e['quote'])
    if len(q) < 12: c['quote-too-short'] += 1; bad.append((n, 'quote-too-short', e['id'])); continue
    if q in t: c['exact'] += 1
    else: c['missing'] += 1; bad.append((n, 'missing', e['id'] + ' ' + q[:60]))
print(os.path.basename(sys.argv[1]), dict(c))
for b in bad[:show]: print('  ', b)
sys.exit(0 if set(c) <= {'exact'} else 1)
