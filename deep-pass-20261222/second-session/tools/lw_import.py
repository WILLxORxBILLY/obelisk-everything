#!/usr/bin/env python3
"""Put the exact later-work records into the evidence index (ids LW-<id>) and their files into the label table.
usage: python3 -I lw_import.py SCRATCH REPO"""
import json, re, subprocess, sys, csv, os, hashlib
S, REPO = sys.argv[1], sys.argv[2]
R = json.load(open(S + '/lw/records.json'))
rx = re.compile(open(S + '/tools/.slur_rx', encoding='utf8').read().strip(), re.I)
E = json.load(open(S + '/bw/d/evidence.json'))
dates = {}
def fdate(c, p):
    if (c, p) not in dates:
        o = subprocess.run(['git', '-C', REPO, 'log', '-1', '--format=%cI', c, '--', p], capture_output=True, text=True).stdout.strip()
        dates[(c, p)] = o
    return dates[(c, p)]
csv.field_size_limit(10**9)
have = {r['label'] for r in csv.DictReader(open(S + '/all_labels.tsv'), delimiter='\t')}
rows = []; n = sl = 0
for i, r in R.items():
    if r['_check'] != 'exact': continue
    if rx.search(json.dumps(r, ensure_ascii=False)): sl += 1; continue
    c, p = r['_commit'], r['_path']; label = f'later/{c[:10]}/{p}'
    d = fdate(c, p)
    E['LW-' + i] = {'src': 'reader record of the first deep-pass session (backfill of 2026-12-31 to 2027-01-02), checked again here on 2027-01-02',
        'quote': r['claim'].replace(' / ', '\n') if re.sub(r'\s+', ' ', r['claim']) not in re.sub(r'\s+', ' ', open(f'{S}/lw/files/{c}/{p}', encoding='utf8', errors='replace').read()) else r['claim'],
        'file': label, 'line': r['_line'], 'date': (d[:16].replace('T', ' ') + ' ' + d[19:]) if d else 'not found',
        'speaker': 'file on branch ' + (r.get('_branch') or 'named by commit only') + ', commit ' + c[:10],
        'claim': ('Status by the reader: ' + (r.get('status') or 'none given'))[:600], 'topic': None,
        'study': r.get('study'), 'kind': r.get('kind')}
    n += 1
    if label not in have:
        disk = f'{S}/lw/files/{c}/{p}'; b = open(disk, 'rb').read()
        rows.append([label, hashlib.sha256(b).hexdigest(), len(b), d[:10], disk]); have.add(label)
json.dump(E, open(S + '/bw/d/evidence.json', 'w'), ensure_ascii=False)
with open(S + '/all_labels.tsv', 'a', newline='') as fh:
    w = csv.writer(fh, delimiter='\t', lineterminator='\n'); w.writerows(rows)
print('records added', n, '| left out for a slur', sl, '| labels added', len(rows), '| index size', len(E))
