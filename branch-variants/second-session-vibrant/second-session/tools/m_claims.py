"""Search the 53,000 checked claims of both deep-pass sessions.
usage: python3 -I m_claims.py [--folder PATH_PREFIX_OR_REGEX] [--grep REGEX] [--from YYYY-MM-DD] [--to YYYY-MM-DD] [--max N] [--count]
  --folder  keep claims whose source file label matches this regular expression (search anywhere in the label)
  --grep    keep claims whose quote or claim text matches this regular expression (case ignored)
Each hit: id | date | speaker | file : line, then the claim in plain words and the exact quote."""
import json, sys, re
E = json.load(open('/tmp/claude-0/s/359679107335/scratchpad/bw/d/evidence.json'))
a = sys.argv[1:]
def opt(k, d=None): return a[a.index(k) + 1] if k in a else d
fol = opt('--folder'); grep = opt('--grep'); d0 = opt('--from', ''); d1 = opt('--to', '9999'); mx = int(opt('--max', '60'))
fr = re.compile(fol) if fol else None; gr = re.compile(grep, re.I) if grep else None
hits = []
for i, e in E.items():
    f = str(e.get('file') or '')
    if fr and not fr.search(f): continue
    if gr and not gr.search(str(e.get('quote')) + ' ' + str(e.get('claim'))): continue
    d = str(e.get('time') or e.get('date') or '')
    dd = d[:10] if re.match(r'\d{4}-\d\d-\d\d', d) else ''
    if (d0 or d1 != '9999') and (not dd or dd < d0 or dd > d1): continue
    hits.append((dd or 'zzzz', i, d, e))
hits.sort(key=lambda h: (h[0], h[1]))
print(len(hits), 'claims match')
if '--count' in a: sys.exit()
for dd, i, d, e in hits[:mx]:
    print(f"\n{i} | {d[:32] or 'date unknown'} | {e.get('speaker') or ''} | {e.get('file')} : {e.get('line')}")
    if e.get('claim'): print('   CLAIM:', str(e.get('claim'))[:330])
    print('   QUOTE:', re.sub(r'\s+', ' ', str(e.get('quote')))[:520])
if len(hits) > mx: print(f'\n... {len(hits) - mx} more; narrow the search or raise --max')
