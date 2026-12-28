# The recurring user-typed orders, 9 to 23 December: group near-identical messages, show the most frequent with first and last date.
import json, re, collections, sys
rows = []
for l in open('/home/user/obelisk-everything/deep-pass-20261222/second-session/typed-messages/ALL-BY-DATE.jsonl', encoding='utf8'):
    m = json.loads(l)
    if m.get('kind') != 'typed': continue
    d = str(m.get('date'))[:19]
    if not ('2026-12-09' <= d[:10] <= '2026-12-23'): continue
    t = m.get('text') or ''
    # drop the machine-added wrappers (plugin lists, annotation instructions, file lists)
    t = re.sub(r'\[@[^\]]*\]\([^)]*\)', ' ', t)
    t = re.sub(r'# Files mentioned by the user:.*?## My request[^:]*:', ' ', t, flags=re.S)
    t = re.sub(r'# Response annotations.*?(?=## My request|$)', ' ', t, flags=re.S)
    t = re.sub(r'\s+', ' ', t).strip()
    if len(t) < 12: continue
    rows.append((d, t, m.get('id')))
pat = sys.argv[1] if len(sys.argv) > 1 else None
if pat:
    r = re.compile(pat, re.I); seen = set(); n = 0
    for d, t, i in sorted(rows):
        k = re.sub(r'[^a-z]', '', t.lower())[:160]
        if not r.search(t) or k in seen: continue
        seen.add(k); n += 1
        m = r.search(t); a = max(0, m.start() - 260); b = min(len(t), m.end() + 420)
        print(f'\n[{d}] {i} ({len(t)} chars)\n   ...{t[a:b]}...')
        if n >= int(sys.argv[2]) if len(sys.argv) > 2 else n >= 25: break
    print('\n', n, 'different messages shown')
else:
    g = collections.defaultdict(list)
    for d, t, i in rows: g[re.sub(r'[^a-z]', '', t.lower())[:120]].append((d, t, i))
    top = sorted(g.values(), key=lambda v: -len(v))[:40]
    for v in top:
        v.sort(); print(f'\n{len(v)}x  {v[0][0]} -> {v[-1][0]}  ({v[0][2]})\n   {v[0][1][:900]}')
