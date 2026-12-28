"""Inventory of the study folders under 3-studies: for each study, its statement files (text), sizes, and which are duplicates
of a file already seen. Then pack the studies into reading batches. Reads all_labels.tsv only; opens no collected file."""
import csv, re, json, collections, sys
csv.field_size_limit(10**9)
S = '/tmp/claude-0/s/359679107335/scratchpad'
CAP = int(sys.argv[1]) if len(sys.argv) > 1 else 330000
TEXT_EXT = ('.md', '.txt', '.tex')
SKIP = re.compile(r'(^|/)(node_modules|\.lake|\.git|dot-git|target|build|dist|\.venv|venv|__pycache__)/|(^|/)(LICENSE|CHANGELOG|NOTICE)(\.md|\.txt)?$', re.I)
LOG = re.compile(r'(\.log|\.out|\.json|\.jsonl|\.csv|\.tsv|\.obl|\.html|\.svg|\.py|\.js|\.ts|\.rs|\.toml|\.lock|\.sh)$', re.I)
rows = [r for r in csv.DictReader(open(S + '/all_labels.tsv'), delimiter='\t') if r['label'].startswith('3-studies/')]
studies = collections.OrderedDict()
for r in rows:
    lab = r['label']; parts = lab.split('/')
    if len(parts) < 3: continue
    fam = parts[1]; rest = '/'.join(parts[2:])
    # a study = the first path element under the family; for 'earlier' folders go one level deeper; a zip is its own study
    top = parts[2]
    if '!' in top: top = top.split('!')[0]
    key = top
    if top in ('earlier',) and len(parts) > 3:
        sub = parts[3]
        if '!' in sub: sub = sub.split('!')[0]
        key = top + '/' + sub
    st = studies.setdefault((fam, key), dict(family=fam, study=key, files=[], lean=[], other=0))
    inner = lab[len('3-studies/' + fam + '/' + key):].lstrip('/!')
    size = int(r['size'] or 0)
    low = lab.lower()
    if SKIP.search(inner): st['other'] += 1; continue
    if low.endswith(TEXT_EXT): st['files'].append(dict(label=lab, inner=inner, size=size, sha=r['sha256'], disk=r['disk'], date=r['date']))
    elif low.endswith('.lean'): st['lean'].append(dict(label=lab, inner=inner, size=size, sha=r['sha256'], disk=r['disk']))
    else: st['other'] += 1
seen = {}; out = []
MAIN = re.compile(r'(^|/)(result|results|readme|theorem|theorems|synthesis|join|read|report|summary|findings|proof|paper|main|index|overview|notes|evidence|open|verification|conclusion|answer|study|claims|status)[^/]*\.(md|txt|tex)$', re.I)
for (fam, key), st in studies.items():
    uniq = 0; dup_of = collections.Counter()
    for f in st['files']:
        if f['sha'] in seen: f['dup_of'] = seen[f['sha']]; dup_of[seen[f['sha']].split('::')[0]] += 1
        else: seen[f['sha']] = fam + '/' + key + '::' + f['inner']; uniq += f['size']
        f['main'] = bool(MAIN.search(f['inner'])) or f['inner'].count('/') == 0
    for f in st['lean']:
        if f['sha'] in seen: f['dup_of'] = seen[f['sha']]
        else: seen[f['sha']] = fam + '/' + key + '::' + f['inner']
    st['uniq_bytes'] = uniq; st['n_text'] = len(st['files']); st['n_uniq'] = sum(1 for f in st['files'] if 'dup_of' not in f)
    st['n_lean'] = len(st['lean']); st['dup_mostly_of'] = dup_of.most_common(1)[0][0] if dup_of and st['n_uniq'] == 0 else ''
    m = re.search(r'-((?:01a)?[0-9a-f]{4,8})(?: \d)?$', key.replace('.zip', ''))
    st['session'] = m[1] if m and re.search(r'\d', m[1]) else ''
    out.append(st)
json.dump(out, open(S + '/bw/st/inventory.json', 'w'), ensure_ascii=False)
fam_tot = collections.defaultdict(lambda: [0, 0, 0, 0])
for st in out:
    a = fam_tot[st['family']]; a[0] += 1; a[1] += st['uniq_bytes']; a[2] += (1 if st['n_uniq'] == 0 else 0); a[3] += st['n_text']
print('family                           studies  uniq-text-MB  studies-with-no-new-text  text-files')
for k, v in sorted(fam_tot.items()): print(f'{k:32} {v[0]:7d} {v[1]/1e6:12.2f} {v[2]:10d} {v[3]:18d}')
print('TOTAL', len(out), round(sum(v[1] for v in fam_tot.values()) / 1e6, 2), 'MB unique text')
big = sorted(out, key=lambda s: -s['uniq_bytes'])[:25]
print('largest:'); [print(f"  {s['uniq_bytes']/1e3:8.0f} KB  {s['n_uniq']:4d} files  {s['family']}/{s['study']}") for s in big]
sizes = sorted(s['uniq_bytes'] for s in out if s['n_uniq'])
print('studies with new text:', len(sizes), '| median KB', sizes[len(sizes)//2] / 1e3, '| p90 KB', sizes[int(len(sizes)*.9)] / 1e3)
