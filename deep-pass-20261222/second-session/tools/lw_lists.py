#!/usr/bin/env python3
"""Make the reading lists for the later work that no reader has read (branch heads of 2027-01-02 11:56 UTC against the last pins).
Extracts each changed file at the head into SCRATCH/lw/files/<head>/<path>, adds its label, and writes lists SCRATCH/lw/lists/LN-nn.md.
usage: python3 -I lw_lists.py SCRATCH REPO"""
import json, subprocess, sys, os, re, csv, hashlib, collections
S, REPO = sys.argv[1], sys.argv[2]
g = lambda *a: subprocess.run(['git', '-C', REPO, *a], capture_output=True)
U = json.load(open(S + '/lw/unread.json'))
csv.field_size_limit(10**9)
have = {r['label'] for r in csv.DictReader(open(S + '/all_labels.tsv'), delimiter='\t')}
rows = []; items = []
for u in U:
    h, base, b = u['head'], u['base'], u['branch']
    if not u['files']: continue
    num = {}
    for ln in g('diff', '--numstat', '--no-renames', base, h).stdout.decode('utf8', 'replace').splitlines():
        a, d, p = ln.split('\t', 2); num[p] = (a, d)
    old = set(g('ls-tree', '-r', '--name-only', base).stdout.decode('utf8', 'replace').splitlines())
    fl = []
    for p in u['files']:
        ext = p.rsplit('.', 1)[-1].lower() if '.' in p.split('/')[-1] else ''
        if ext not in ('md', 'lean', 'obl', 'txt', 'tsv', 'csv', 'json', 'py', 'log', 'tex', 'svg', 'html', 'sh', 'toml', 'yaml', 'yml', 'rs', 'jsonl'): continue
        data = g('show', f'{h}:{p}').stdout
        if len(data) > 6_000_000: continue
        disk = f'{S}/lw/files/{h}/{p}'
        os.makedirs(os.path.dirname(disk), exist_ok=True); open(disk, 'wb').write(data)
        label = f'later/{h[:10]}/{p}'
        if label not in have: rows.append([label, hashlib.sha256(data).hexdigest(), len(data), u['date'][:10], disk]); have.add(label)
        a, d = num.get(p, ('0', '0'))
        fl.append(dict(path=p, ext=ext, size=len(data), added=int(a) if a.isdigit() else 0, new=p not in old, label=label))
    items.append(dict(branch=b, head=h, base=base, date=u['date'], files=fl))
with open(S + '/all_labels.tsv', 'a', newline='') as fh:
    csv.writer(fh, delimiter='\t', lineterminator='\n').writerows(rows)
# chunks: by folder order, a budget of reading per reader
BUD = 260_000
def cost(f):
    if f['ext'] == 'md': return f['size'] if f['new'] else min(f['size'], f['added'] * 90)
    if f['ext'] in ('lean', 'obl'): return min(f['size'], 6000) // 3
    return 0
chunks = []
for it in items:
    fl = sorted(it['files'], key=lambda f: f['path']); cur = []; c = 0
    core = [f for f in fl if f['ext'] in ('md', 'lean', 'obl')]
    for f in core:
        k = cost(f)
        if cur and c + k > BUD: chunks.append((it, cur)); cur = []; c = 0
        cur.append(f); c += k
    if cur: chunks.append((it, cur))
# join small chunks of different branches
chunks.sort(key=lambda x: sum(cost(f) for f in x[1]))
merged = []; pool = []; pc = 0
for it, fl in chunks:
    k = sum(cost(f) for f in fl)
    if k >= 110_000: merged.append([(it, fl)]); continue
    if pool and pc + k > 200_000: merged.append(pool); pool = []; pc = 0
    pool.append((it, fl)); pc += k
if pool: merged.append(pool)
os.makedirs(S + '/lw/lists', exist_ok=True)
plan = []
for n, grp in enumerate(merged, 1):
    key = f'LN-{n:02d}'; L = [f'# Reading list {key}\n']
    tot = collections.Counter()
    for it, fl in grp:
        L.append(f"\n## Branch `{it['branch']}`\n\nHead read: `{it['head']}` ({it['date']}). Compared with: `{it['base']}`.\nFiles on disk under `{S}/lw/files/{it['head']}/`. Label of a file for your evidence records: `later/{it['head'][:10]}/<path>`.\n\n| path | kind | bytes | new file or changed (lines added) |\n|---|---|---|---|")
        for f in fl:
            L.append(f"| `{f['path']}` | {f['ext']} | {f['size']} | {'new' if f['new'] else 'changed, +' + str(f['added'])} |"); tot[f['ext']] += 1
    open(f'{S}/lw/lists/{key}.md', 'w', encoding='utf8').write('\n'.join(L) + '\n')
    plan.append(dict(key=key, branches=[it['branch'] for it, _ in grp], md=tot['md'], lean=tot['lean'], obl=tot['obl'], cost=sum(cost(f) for _, fl in grp for f in fl)))
json.dump(plan, open(S + '/lw/lists/plan.json', 'w'), indent=1)
print('labels added', len(rows), '| lists', len(plan))
for p in plan: print(p['key'], p['cost'] // 1000, 'K', 'md', p['md'], 'lean', p['lean'], 'obl', p['obl'], ' + '.join(x.split('/')[-1][:34] for x in dict.fromkeys(p['branches'])))
