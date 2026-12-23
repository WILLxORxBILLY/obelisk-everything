"""Check the Codex recovery's cumulative source-map crosswalk against this repo.

Usage: python3 -I recovery_crosswalk_check.py CROSSWALK.csv SCAN_DIR PASS62_SESSIONS_DIR OUT_DIR
SCAN_DIR holds <top-folder>/all.tsv files (columns container, path, size, sha256, member_date, disk):
a sha256 index of every file in this repo, members of zips and tarballs included.
Writes unmatched-found-here.tsv, index-only.tsv and summary.json to OUT_DIR. Reads only; changes nothing.
"""
import csv, sys, os, re, json, collections
cwp, scan, p62, out = sys.argv[1:5]
csv.field_size_limit(10**9)
idx = collections.defaultdict(list)
for d in sorted(os.listdir(scan)):
    p = os.path.join(scan, d, 'all.tsv')
    if not os.path.exists(p):
        continue
    for r in csv.DictReader(open(p, encoding='utf8'), delimiter='\t'):
        where = (r['container'] + '!' if r['container'] else '') + r['path']
        idx[r['sha256']].append(os.path.relpath(r['disk'], '/home/user/obelisk-everything') if not r['container'] else d + ':' + where)
rows = list(csv.DictReader(open(cwp, encoding='utf8')))
h = lambda r: r['sha256'] or r['audit_sha256']
uu = re.compile(r'[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}')
p62ids = {f.split('.')[0] for f in os.listdir(p62)}
summ = {'crosswalk_rows': len(rows), 'by_disposition': collections.Counter(r['current_custody_disposition'] for r in rows)}
un = [r for r in rows if r['current_custody_disposition'] == 'declared_archive_copy_unmatched_in_examined_custody']
with open(os.path.join(out, 'unmatched-found-here.tsv'), 'w', encoding='utf8') as f:
    f.write('recovery_source_path\tsha256\tcopies_in_this_repo\tfirst_copy_in_this_repo\n')
    for r in un:
        w = idx.get(h(r), [])
        f.write(f"{r['source']}\t{h(r)}\t{len(w)}\t{w[0] if w else ''}\n")
summ['unmatched_rows'] = len(un)
summ['unmatched_distinct_hashes'] = len({h(r) for r in un})
summ['unmatched_distinct_hashes_in_this_repo'] = len({h(r) for r in un if h(r) in idx})
io = [r for r in rows if r['current_custody_disposition'] == 'index_only_or_remote']
n_have = n_p62 = 0
with open(os.path.join(out, 'index-only.tsv'), 'w', encoding='utf8') as f:
    f.write('recovery_source_path\tstatus\tsha256\tsame_bytes_in_this_repo\tsession_messages_in_Pass62\n')
    for r in io:
        w = idx.get(h(r), [])
        ids = uu.findall(r['source'])
        s62 = bool(r['source'].endswith('.jsonl') and ids and ids[-1] in p62ids)
        n_have += bool(w); n_p62 += s62 and not w
        f.write(f"{r['source']}\t{r['status']}\t{h(r)}\t{w[0] if w else 'no'}\t{'yes' if s62 else ''}\n")
summ['index_only_or_remote_rows'] = len(io)
summ['index_only_same_bytes_here'] = n_have
summ['index_only_session_messages_in_Pass62_only'] = n_p62
json.dump(summ, open(os.path.join(out, 'summary.json'), 'w'), indent=1)
print(json.dumps(summ, indent=1))
