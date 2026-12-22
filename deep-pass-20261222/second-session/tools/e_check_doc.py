"""Check a write-up: every [id] it cites must exist in the evidence index, and every "quoted text" that is
followed by [id] must be found, word for word, in the quote of one of those ids.
usage: python3 -I e_check_doc.py DOC.md [--sources OUT.md]   (--sources writes the table of all cited ids)"""
import json, re, sys, collections
S = '/tmp/claude-0/s/359679107335/scratchpad'
E = json.load(open(S + '/bw/d/evidence.json'))
ws = lambda t: re.sub(r'\s+', ' ', t or '').strip()
doc = open(sys.argv[1], encoding='utf8').read()
body = doc.split('\n## Sources')[0]
IDRX = r'[A-Za-z0-9][A-Za-z0-9._-]*-[A-Za-z0-9._-]*\d[A-Za-z0-9._-]*|Q\d+'
cites = re.findall(r'\[((?:' + IDRX + r')(?:\s*,\s*(?:' + IDRX + r'))*)\]', body)
ids = []
for c in cites:
    for i in re.split(r'\s*,\s*', c):
        if i not in ids: ids.append(i)
missing = [i for i in ids if i not in E]
c = collections.Counter(); bad = []
for m in re.finditer(r'[“"]([^“”"\n]{8,600})[”"]\s*(?:\([^)\n]{0,80}\)\s*)?\[((?:' + IDRX + r')(?:\s*,\s*(?:' + IDRX + r'))*)\]', body):
    q = ws(m[1]).rstrip('.,;:'); cand = [i for i in re.split(r'\s*,\s*', m[2]) if i in E]
    ok = any(q in ws(E[i].get('quote')) or q.replace('…', '') in ws(E[i].get('quote')) for i in cand)
    c['quote ok' if ok else 'quote NOT in cited source'] += 1
    if not ok: bad.append((m[2], q[:90]))
print('cited ids:', len(ids), '| not in evidence index:', len(missing), missing[:20])
print('quotes with a citation:', dict(c))
for b in bad[:40]: print('   NOT FOUND:', b)
words = len(re.findall(r'\w+', body)); sents = [s for s in re.split(r'(?<=[.!?])\s+', re.sub(r'\|.*?\||\[[^\]]*\]|`[^`]*`|"[^"]*"|“[^”]*”', ' ', body)) if len(s.split()) > 3]
long = [s for s in sents if len(s.split()) > 25]
print('words:', words, '| sentences over 25 words:', len(long))
if '--sources' in sys.argv:
    out = sys.argv[sys.argv.index('--sources') + 1]
    with open(out, 'w', encoding='utf8') as o:
        o.write('## Sources\n\nEvery id cited above. "When" is the time of the message where the saved session files give one, else the date the reader gave. "Speaker" is a plain label. It carries no weight.\n\n| Id | When | Speaker | File and line | Exact words (start) |\n|---|---|---|---|---|\n')
        for i in ids:
            e = E.get(i)
            if not e: o.write(f'| `{i}` | not found | | | |\n'); continue
            q = ws(e.get('quote'))[:200].replace('|', '\\|')
            o.write(f"| `{i}` | {(lambda w: w[:16] if re.match(r'\d{4}-\d\d-\d\d(T|$)', w) else w[:64])(str(e.get('time') or e.get('date') or 'date unknown'))} | {e.get('speaker') or ''} | `{e.get('file')}` : {e.get('line')} | {q} |\n")
    print('sources table written:', out)
sys.exit(1 if (missing or bad) else 0)
