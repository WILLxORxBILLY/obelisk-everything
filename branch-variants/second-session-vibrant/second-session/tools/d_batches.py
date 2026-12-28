# Build sweep batches from the first session's claims: every claim that may bear on what the algorithm is
import json, glob, os, re, collections
S = '/tmp/claude-0/s/359679107335/scratchpad'; T = S + '/their/deep-pass-20261222'
KW = re.compile(r"algorithm|\bsteps?\b|\bloop\b|procedure|canon|strip|collision|collide|\bforced?\b|forcing|supplied|smuggl|minimum repair|minimal repair|irreducible|axiom|binary\s*[x×]\s*sign|otherness|\bcharge\b|recover|32[- ]word|31[- ]word|notebook|model calls|top[- ]down|obelisk[- ]core|\bcore\b|\.obl\b|force logic|primitive|invariant|what obelisk is|obelisk is\b|the test\b|decoder|fibre|fiber|cone\b|orbit|is\s*/?\s*isn|both\s*/?\s*neither|dualit|reduce|falsify|generalize|unify|quantum encod|walk\b", re.I)
C = []
for p in sorted(glob.glob(T + '/claims/*.jsonl')):
    if 'WRITE-UP' in p: continue
    for l in open(p, encoding='utf8'):
        if not l.strip(): continue
        try: e = json.loads(l)
        except Exception: continue
        e['_pack'] = os.path.basename(p)[:-6]; C.append(e)
sel = [e for e in C if e.get('topic') == 'algorithm' or (e.get('topic') in ('correction', 'language', 'core', 'history', 'otherness', 'force', 'cone', 'missing', 'other', 'memory') and KW.search((e.get('claim') or '') + ' ' + (e.get('quote') or '')))]
strict = [e for e in sel if e.get('topic') == 'algorithm' or re.search(r"algorithm|\bsteps?\b|\bloop\b|procedure|canon|strip|collision|minimum repair|axiom|binary\s*[x×]\s*sign|32[- ]word|31[- ]word|notebook|model calls|top[- ]down|obelisk[- ]core|force logic|what obelisk is|obelisk is\b|recover\(|reduce|falsify|quantum encod", (e.get('claim') or '') + ' ' + (e.get('quote') or ''), re.I)]
print('all claims', len(C), 'broad', len(sel), 'strict', len(strict))
def dk(e):
    d = e.get('date') or ''
    return (0, d) if re.match(r'20\d\d-\d\d', d) else (1, e['_pack'])
strict.sort(key=lambda e: (dk(e), e.get('id', '')))
def line(e): return json.dumps({k: e.get(k) for k in ('id', 'date', 'speaker', 'topic', 'claim', 'quote', 'file', 'line')}, ensure_ascii=False)
LIM = 215_000; batches = []; buf = []; size = 0
for e in strict:
    l = line(e)
    if size + len(l) > LIM and buf: batches.append(buf); buf = []; size = 0
    buf.append(l); size += len(l) + 1
if buf: batches.append(buf)
idx = []
for i, b in enumerate(batches):
    name = f'B{i+1:02d}'; open(f'{S}/bw/d/batches/{name}.jsonl', 'w').write('\n'.join(b) + '\n')
    ds = [json.loads(x).get('date') or '' for x in b]
    idx.append(dict(batch=name, claims=len(b), chars=sum(len(x) for x in b), first=ds[0][:10], last=ds[-1][:10]))
json.dump(idx, open(S + '/bw/d/batches/index.json', 'w'))
for x in idx: print(x)
json.dump({e['id']: {k: e.get(k) for k in ('date', 'speaker', 'topic', 'claim', 'quote', 'file', 'line')} for e in C if e.get('id')}, open(S + '/bw/d/all_claims.json', 'w'), ensure_ascii=False)
