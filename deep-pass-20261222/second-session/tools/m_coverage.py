# Where is the evidence thin? For each folder: how much text it holds, how many checked claims (both sessions) point into it,
# and how many of those the account cites. Thin folders with much text are candidates for what the account is missing.
import csv, json, re, collections, os
csv.field_size_limit(10**9)
S = '/tmp/claude-0/s/359679107335/scratchpad'
E = json.load(open(S + '/bw/d/evidence.json'))
acc = open('/home/user/obelisk-everything/deep-pass-20261222/second-session/ALGORITHM-LATEST-FIRST.md', encoding='utf8').read().split('\n## Sources')[0]
IDRX = r'[A-Za-z0-9][A-Za-z0-9._-]*-[A-Za-z0-9._-]*\d[A-Za-z0-9._-]*'
cited = set(i for c in re.findall(r'\[((?:' + IDRX + r')(?:\s*,\s*(?:' + IDRX + r'))*)\]', acc) for i in re.split(r'\s*,\s*', c))
def dkey(label, depth=3):
    p = (label or '').split('!')[0].split('/')
    return '/'.join(p[:depth])
text = collections.Counter(); files = collections.Counter()
for r in csv.DictReader(open(S + '/uniq.tsv'), delimiter='\t'):
    if r['text'] != '1': continue
    l = r['label']
    if l.lower().endswith(('.csv', '.tsv', '.json', '.jsonl', '.sha256', '.lock', '.svg', '.log', '.obl')): continue
    k = dkey(l); text[k] += int(r['size']); files[k] += 1
claims = collections.Counter(); used = collections.Counter()
for i, e in E.items():
    f = e.get('file') or ''
    if f.startswith('drive-live'): continue
    k = dkey(f); claims[k] += 1
    if i in cited: used[k] += 1
rows = [(k, files[k], text[k], claims[k], used[k]) for k in set(text) | set(claims)]
rows.sort(key=lambda r: -r[2])
out = open(S + '/bw/m/coverage.tsv', 'w')
out.write('folder\ttext_files\ttext_bytes\tclaims_both_sessions\tcited_in_account\tclaims_per_100KB\n')
for k, n, b, c, u in rows: out.write(f'{k}\t{n}\t{b}\t{c}\t{u}\t{(100000 * c / b if b else 0):.1f}\n')
print('folders', len(rows), '| cited ids in account', len(cited), '| evidence', len(E))
print(f"{'folder':92} {'files':>6} {'text MB':>8} {'claims':>7} {'cited':>6} {'per100KB':>8}")
for k, n, b, c, u in rows[:70]: print(f'{k[:92]:92} {n:6d} {b/1e6:8.1f} {c:7d} {u:6d} {(100000 * c / b if b else 0):8.1f}')
