# family 01: user (U) turns from the Codex session files, fuller copy wins; every location kept
import re, glob, os, json, collections
B = '/home/user/obelisk-everything/7-background/20261222-observatory-context-NOT-AUTHORITATIVE'
L = '7-background/20261222-observatory-context-NOT-AUTHORITATIVE'
rx = re.compile(r'(?m)^(\d+) (\S+) ([A-Z]+) ')
seen = {}; order = []
ST = {}
for r in json.load(open(B + '/Grand150/start.json'))['rows']:
    m = re.search(r'rollout-(\d{4}-\d{2}-\d{2})T(\d{2})-(\d{2})-(\d{2})', json.dumps(r.get('segments')))
    ST[str(r['i'])] = dict(start=(f'{m[1]}T{m[2]}:{m[3]}:{m[4]} (local time in file name)' if m else ''), last=(r.get('last') or [''])[0], id=r.get('id', ''), title=r.get('title', ''))
for d in ('GrandRead/history', 'Grand150/src'):
    for f in sorted(glob.glob(f'{B}/{d}/*'), key=lambda p: (len(os.path.basename(p)), p)):
        t = open(f, encoding='utf8', errors='replace').read(); m = list(rx.finditer(t))
        for i, x in enumerate(m):
            if x[3] != 'U': continue
            body = t[x.end(): m[i+1].start() if i+1 < len(m) else len(t)].strip()
            if not body: continue
            k = x[2]                                  # session.segment.line id of the message
            loc = dict(file=f'{L}/{d}/{os.path.basename(f)}', line=t.count('\n', 0, x.start()) + 1)
            e = seen.get(k)
            if e is None: seen[k] = dict(loc=k, text=body, **loc, also=[]); order.append(k)
            else:
                if len(body) > len(e['text']): e['also'].append(dict(file=e['file'], line=e['line'], chars=len(e['text']))); e.update(text=body, **loc)
                else: e['also'].append(dict(**loc, chars=len(body)))
out = open('/tmp/claude-0/s/359679107335/scratchpad/bw/raw/01-codex-sessions.jsonl', 'w')
n = tot = 0
for k in order:
    e = seen[k]; n += 1; tot += len(e['text'])
    out.write(json.dumps(dict(id=f'01-codex-{n:05d}', text=e['text'], file=e['file'], line=e['line'], locator=e['loc'], date=ST.get(e['loc'].split('.')[0], {}).get('start', '')[:10], date_basis='session start from Grand150/start.json; session last event ' + ST.get(e['loc'].split('.')[0], {}).get('last', '?'), session=e['loc'].split('.')[0] + ' ' + ST.get(e['loc'].split('.')[0], {}).get('id', '') + ' ' + ST.get(e['loc'].split('.')[0], {}).get('title', ''), platform='codex', kind='typed', evidence='line marked U (user) in the session file', note='', also=e['also'][:12]), ensure_ascii=False) + '\n')
print(n, 'messages', tot, 'chars')
