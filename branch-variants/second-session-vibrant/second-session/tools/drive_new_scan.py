# unpack the new Drive files into their own folder and compare every member with the repo scan, by hash
import os, sys, zipfile, hashlib, csv, collections, io
csv.field_size_limit(10**9)
S = '/tmp/claude-0/s/359679107335/scratchpad'; N = S + '/drive-new-20261222'
known = set(r['sha256'] for r in csv.DictReader(open(S + '/all_labels.tsv'), delimiter='\t'))
rows = []
def sha(b): return hashlib.sha256(b).hexdigest()
def walk(zf, cont, outdir, depth=0):
    for i in zf.infolist():
        if i.is_dir(): continue
        if i.flag_bits & 1: rows.append((cont, i.filename, i.file_size, 'ENCRYPTED', '')); continue
        b = zf.read(i); h = sha(b); date = '%04d-%02d-%02d %02d:%02d' % i.date_time[:5]
        safe = os.path.normpath(i.filename).lstrip('/').replace('..', '__'); p = os.path.join(outdir, safe)
        os.makedirs(os.path.dirname(p), exist_ok=True); open(p, 'wb').write(b)
        rows.append((cont, i.filename, len(b), h, date, p))
        if i.filename.lower().endswith('.zip') and depth < 4:
            try: walk(zipfile.ZipFile(io.BytesIO(b)), cont + '!' + i.filename, p + '.unzipped', depth + 1)
            except Exception as e: rows.append((cont, i.filename + ' (bad nested zip)', 0, 'ERR', str(e)))
for f in sorted(os.listdir(N + '/files')):
    p = N + '/files/' + f; b = open(p, 'rb').read()
    rows.append(('', f, len(b), sha(b), '', p))
    if f.endswith('.zip'): walk(zipfile.ZipFile(p), f, N + '/x/' + f[:-4])
w = csv.writer(open(N + '/members.tsv', 'w'), delimiter='\t'); w.writerow(['container', 'path', 'size', 'sha256', 'zip_date', 'disk', 'in_repo'])
agg = collections.defaultdict(lambda: [0, 0, 0, 0])
for r in rows:
    if len(r) < 6: continue
    new = r[3] not in known; w.writerow(list(r) + ['no' if new else 'yes'])
    a = agg[r[0].split('!')[0] or '(top level)']; a[0] += 1; a[1] += r[2]
    if new: a[2] += 1; a[3] += r[2]
for k, v in agg.items(): print(f'{k[:70]:70} files {v[0]:5d} bytes {v[1]:>11,} | NOT in repo: {v[2]:5d} files {v[3]:>11,} bytes')
ext = collections.Counter(); extb = collections.Counter()
for r in rows:
    if len(r) >= 6 and r[3] not in known:
        e = os.path.splitext(r[1])[1].lower() or '(none)'; ext[e] += 1; extb[e] += r[2]
print('new by type:', [(e, n, extb[e]) for e, n in ext.most_common(14)])
