"""Reading lists for the research repository of 20 December (4-outside-problems/20261222-repo-obelisk-research-20261220).
Same card form as the studies. Text that already exists in an earlier folder of the collection is not read again."""
import csv, re, json, os, collections
csv.field_size_limit(10**9)
S = '/tmp/claude-0/s/359679107335/scratchpad'
PRE = '4-outside-problems/20261222-repo-obelisk-research-20261220/'
CAP, MAXS = 330_000, 12
TEXT_EXT = ('.md', '.txt', '.tex')
INCLUDE = [  # (label prefix under PRE, unit rule)
    ('programs/', 'file'), ('README.md', 'top'), ('Synthesis.md', 'top'), ('Top-25.md', 'top'), ('Archive.md', 'top'),
    ('obelisk-results-20261220/', 'folder'), ('obelisk-reductions-20261220/', 'folder'), ('obelisk-revised-20261220/', 'folder'),
    ('obelisk-integrated-20261220/', 'folder'), ('obelisk-final-20261220/', 'folder'),
    ('frontier-audit-20261220/', 'folder'), ('frontier-second-pass-20261220/', 'folder'), ('frontier-closure-20261220/', 'folder'), ('b03a-frontier-20261220/', 'folder'),
    ('Pass62/', 'folder'), ('BlindSpots62/', 'folder'), ('obelisk-audit522/', 'folder'),
    ('obelisk-coverage-20261220/', 'folder'), ('obelisk-foundations-recheck-20261220/', 'folder'), ('conversation/', 'folder'), 
    ('inputs/', 'folder'), ('minimum-recovery/', 'folder'), ('parity-transition/', 'folder'), ('location-completion/', 'folder'), ('local-paper-packages-2026-12-19/', 'folder'),
    ('sources/local/Developer/obelisk-v7/THEORY.md', 'one'), ('sources/local/Developer/obelisk-v7/OPEN.md', 'one'),
    ('sources/local/Developer/obelisk-v7/research/codex-studies/', 'folder'),
    ('sources/local/Developer/obelisk-target/', 'folder'), ('sources/local/Developer/obelisk-week-rundown-2026-12-16/', 'folder'),
    ('sources/local/Downloads/', 'folder'), ('sources/later-versions/', 'folder'),
]
SKIP_NOTE = collections.Counter()
seen = set(); units = collections.OrderedDict()
rows = list(csv.DictReader(open(S + '/all_labels.tsv'), delimiter='\t'))
for r in rows:   # everything before this repo in label order counts as seen (1-, 2-, 3- folders and the earlier part of 4-)
    lab = r['label']
    if lab.startswith(PRE): continue
    if lab < PRE: seen.add(r['sha256'])
for r in rows:
    lab = r['label']
    if not lab.startswith(PRE): continue
    rest = lab[len(PRE):]; low = rest.lower()
    if not low.endswith(TEXT_EXT): continue
    size = int(r['size'] or 0)
    rule = None
    for pre, ru in INCLUDE:
        if rest.startswith(pre): rule = (pre, ru); break
    if not rule:
        if r['sha256'] not in seen: SKIP_NOTE['/'.join(rest.split('/')[:4 if rest.startswith('sources/local') else 3 if rest.startswith('sources') else 1])] += size
        seen.add(r['sha256']); continue
    pre, ru = rule
    name = {'file': 'research-repo/' + rest, 'top': 'research-repo/top-level files', 'one': 'research-repo/' + rest, 'folder': 'research-repo/' + pre.rstrip('/')}[ru]
    u = units.setdefault(name, dict(name=name, files=[], dups=0))
    if r['sha256'] in seen: u['dups'] += 1; continue
    seen.add(r['sha256']); u['files'].append(dict(label=lab, inner=rest, size=size, disk=r['disk'], date=r['date']))
parts = []
ORDER = ['top-level', 'programs/', 'obelisk-reductions', 'obelisk-final', 'Pass62', 'BlindSpots62', 'obelisk-audit522', 'obelisk-coverage', 'obelisk-foundations-recheck', 'obelisk-results', 'obelisk-revised', 'obelisk-integrated', 'frontier-audit', 'frontier-closure', 'frontier-second-pass', 'b03a', 'inputs', 'local-paper', 'minimum-recovery', 'parity-transition', 'location-completion', 'conversation', 'sources/']
def okey(n):
    n2 = n.replace('research-repo/', '')
    for i, o in enumerate(ORDER):
        if n2.startswith(o): return (i, n2)
    return (99, n2)
for name, u in sorted(units.items(), key=lambda kv: okey(kv[0])):
    fs = sorted(u['files'], key=lambda f: (0 if f['inner'].count('/') <= name.count('/') else 1, f['inner'].lower()))
    if not fs: continue
    total = sum(f['size'] for f in fs); pieces = []
    for f in fs:
        if f['size'] <= 300_000: pieces.append((f, None, f['size'])); continue
        lines = open(f['disk'], 'rb').read().split(b'\n'); a = 0; acc = 0
        for i, l in enumerate(lines):
            acc += len(l) + 1
            if acc >= 280_000 or i == len(lines) - 1: pieces.append((f, (a + 1, i + 1), acc)); a = i + 1; acc = 0
    groups = [[]]; pb = 0
    for p in pieces:
        if pb + p[2] > CAP and groups[-1]: groups.append([]); pb = 0
        groups[-1].append(p); pb += p[2]
    for k, g in enumerate(groups):
        parts.append(dict(name=name, part=(f'part {k + 1} of {len(groups)}' if len(groups) > 1 else ''), full=[(f, rng) for f, rng, _ in g], bytes=sum(x[2] for x in g), total=total, n=len(fs), dups=u['dups'] if k == 0 else 0))
batches = []; cur = []; cb = 0
for u in parts:
    if cur and (cb + u['bytes'] > CAP or len(cur) >= MAXS): batches.append(cur); cur = []; cb = 0
    cur.append(u); cb += u['bytes']
if cur: batches.append(cur)
os.makedirs(S + '/bw/st/batches', exist_ok=True)
for f in os.listdir(S + '/bw/st/batches'):
    if f.startswith('R'): os.remove(S + '/bw/st/batches/' + f)
meta = []
for i, b in enumerate(batches):
    bid = f'R{i + 1:03d}'; L = [f'# Reading list {bid}: the research repository of 20 December, {len(b)} units', '',
        'These units are not study folders. A unit is one program sheet, one report, or one folder of reports. Write one card for each unit, in the same form. In the card heading use the unit name given here.', '']
    for u in b:
        L.append(f'## STUDY {u["name"]}' + (f'   ({u["part"]})' if u['part'] else ''))
        L.append(f'- Unique text in the whole unit: {u["total"] / 1000:.0f} KB in {u["n"]} files.' + (f' {u["dups"]} more files are exact copies of files elsewhere in the collection and are left out.' if u['dups'] else ''))
        L.append('- Read in full:')
        for f, rng in u['full']:
            L.append(f'  - `{f["disk"]}`' + (f' lines {rng[0]} to {rng[1]}' if rng else '') + f'  (label `{f["label"]}`; {f["size"] / 1000:.1f} KB)')
        L.append('')
    open(f'{S}/bw/st/batches/{bid}.md', 'w', encoding='utf8').write('\n'.join(L))
    meta.append(dict(id=bid, units=[u['name'] + ((' ' + u['part']) if u['part'] else '') for u in b], bytes=sum(u['bytes'] for u in b)))
json.dump(meta, open(S + '/bw/st/rbatches.json', 'w'), ensure_ascii=False)
open(S + '/bw/st/R-NOT-READ.tsv', 'w').write('part of the research repository not in any reading list\tunique text bytes\n' + '\n'.join(f'{k}\t{v}' for k, v in SKIP_NOTE.most_common()) + '\n')
print('batches', len(meta), '| units', len(parts), '| MB', round(sum(m['bytes'] for m in meta) / 1e6, 2))
for m in meta: print(' ', m['id'], f"{m['bytes'] / 1e3:6.0f} KB", len(m['units']), '|', '; '.join(x.replace('research-repo/', '') for x in m['units'])[:150])
print('NOT in any list (unique text):'); [print(f'   {v / 1e6:6.2f} MB  {k}') for k, v in SKIP_NOTE.most_common(14)]
