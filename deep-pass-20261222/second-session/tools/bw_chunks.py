# Build reading chunks from family 01 (Codex user messages): by session, in order of session start; exact repeats collapsed
import json, re, collections, os
S = '/tmp/claude-0/s/359679107335/scratchpad'
R = [json.loads(l) for l in open(S + '/bw/raw/01-codex-sessions.jsonl')]
ws = lambda t: re.sub(r'\s+', ' ', t).strip()
def lockey(r):
    a = r['locator'].split('.'); return tuple(int(x) if x.isdigit() else 0 for x in a)
ses = collections.defaultdict(list)
for r in R: ses[r['session'].split(' ')[0]].append(r)
order = sorted(ses, key=lambda s: (ses[s][0]['date'] or '9999', int(s) if s.isdigit() else 0))
first = {}; LIM = 135_000
chunks = []; buf = []; size = 0; stats = collections.Counter()
def flush():
    global buf, size
    if buf: chunks.append(buf); buf = []; size = 0
for s in order:
    msgs = sorted(ses[s], key=lockey)
    head = f"\n\n################ SESSION {s} | {msgs[0]['session']} | started {msgs[0]['date'] or 'date unknown'} | {msgs[0]['date_basis']}\n"
    blocks = []
    for r in msgs:
        k = ws(r['text'])
        if k == '[excluded]': stats['excluded'] += 1; continue
        if k in first:
            stats['repeat'] += 1
            blocks.append(f"\n##### MSG {r['id']} | loc {r['locator']} | REPEAT: same text as {first[k]} (not shown again)\n"); continue
        first[k] = r['id']; stats['shown'] += 1; stats['chars'] += len(r['text'])
        blocks.append(f"\n##### MSG {r['id']} | loc {r['locator']} | file {r['file']} | line {r['line']}\n{r['text']}\n")
    if not blocks: continue
    cur = head
    for b in blocks:
        if size + len(cur) + len(b) > LIM and (size or len(cur) > len(head)):
            buf.append(cur); size += len(cur); flush(); cur = head.rstrip('\n') + ' (continued)\n'
        cur += b
    buf.append(cur); size += len(cur)
flush()
os.makedirs(S + '/bw/read/chunks', exist_ok=True)
idx = []
for i, c in enumerate(chunks):
    name = f'c{i+1:02d}'; t = ''.join(c)
    open(f'{S}/bw/read/chunks/{name}.txt', 'w').write(t)
    ids = re.findall(r'##### MSG (\S+) \| loc \S+ \| file', t)
    sess = re.findall(r'################ SESSION (\S+) \|[^\n]*started (\S+)', t)
    idx.append(dict(chunk=name, chars=len(t), messages=len(ids), sessions=sorted(set(s for s, _ in sess), key=lambda x: int(x) if x.isdigit() else 0), dates=sorted(set(d for _, d in sess))))
json.dump(idx, open(S + '/bw/read/chunks/index.json', 'w'), indent=1)
print(dict(stats)); 
for x in idx: print(x['chunk'], x['chars'], x['messages'], 'sessions', len(x['sessions']), x['dates'][0], '..', x['dates'][-1])
