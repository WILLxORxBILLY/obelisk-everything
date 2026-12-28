# Find the index ids of user-typed messages by a distinctive snippet. usage: t_typed.py "snippet" ["snippet" ...]
import json, re, sys
E = json.load(open('/tmp/claude-0/s/359679107335/scratchpad/bw/d/evidence.json'))
ws = lambda t: re.sub(r'\s+', ' ', str(t)).strip()
for sn in sys.argv[1:]:
    hits = [(i, e) for i, e in E.items() if re.match(r'^\d\d-[a-z0-9-]+-\d{5}$', i) and ws(sn).lower() in ws(e.get('quote')).lower()]
    hits.sort(key=lambda h: (len(ws(h[1].get('quote'))), str(h[1].get('time') or h[1].get('date'))))
    print(f'\n## {sn[:60]} -> {len(hits)} hits')
    for i, e in hits[:3]: print('  ', i, '|', str(e.get('time') or e.get('date'))[:20], '|', e.get('speaker'), '|', len(ws(e.get('quote'))), 'chars |', ws(e.get('quote'))[:110])
