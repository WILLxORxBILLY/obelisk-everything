import re, os, glob, collections, json
B = '/home/user/obelisk-everything/7-background/20261222-observatory-context-NOT-AUTHORITATIVE'
rx = re.compile(r'(?m)^(\d+) (\S+) ([A-Z]+) ')
key = lambda p: re.sub(r'\W+', '', p).lower()
seen = set()
for p in sorted(glob.glob('packs/*.txt')):
    t = open(p, encoding='utf8', errors='replace').read()
    for ln in t.split('\n'):
        ln = re.sub(r'^\[L\d+\] ', '', ln); ln = re.sub(r'^\d+ \S+ [A-Z]+ ', '', ln)
        k = key(ln)
        if len(k) > 25: seen.add(hash(k))
print('pack lines', len(seen))
miss = collections.Counter(); tot = collections.Counter(); out = []
for f in sorted(glob.glob(B + '/GrandRead/history/*'), key=lambda p: (len(os.path.basename(p)), p)):
    n = os.path.basename(f)
    if not re.fullmatch(r'\d+', n): continue
    t = open(f, encoding='utf8', errors='replace').read(); m = list(rx.finditer(t))
    for i, x in enumerate(m):
        if x[3] not in ('U', 'A'): continue
        body = t[x.end(): m[i+1].start() if i+1 < len(m) else len(t)].strip()
        tot[x[3]] += len(body)
        lostl = [ln for ln in body.split('\n') if len(key(ln)) > 25 and hash(key(ln)) not in seen]
        lost = sum(len(l) for l in lostl)
        if lost:
            miss[x[3]] += lost
            out.append(dict(file=f'GrandRead/history/{n}', loc=x[2], role=x[3], line=t.count('\n', 0, x.start()) + 1, lost=lost, total=len(body), text='\n'.join(lostl)))
print('dropped history U/A chars total', dict(tot)); print('lines in NO pack (chars)', dict(miss), 'messages', len(out))
json.dump(out, open('history_hole.json', 'w'))
U = sorted([o for o in out if o['role'] == 'U'], key=lambda o: -o['lost'])
print('Billy-typed messages with lines in no pack:', len(U), 'chars', sum(o['lost'] for o in U))
for o in U[:45]: print(f"  {o['file']} {o['loc']} L{o['line']} lost {o['lost']}/{o['total']}: {re.sub(chr(10), ' ', o['text'])[:210]!r}")
byf = collections.Counter()
for o in out:
    if o['role'] == 'A': byf[o['file']] += o['lost']
print('AI answers with lines in no pack: files', len(byf), 'chars', sum(byf.values()), 'top', byf.most_common(14))
