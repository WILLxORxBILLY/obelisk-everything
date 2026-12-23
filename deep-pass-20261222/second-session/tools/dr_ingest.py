#!/usr/bin/env python3
"""Take files downloaded from the live Drive into a reading folder outside the repo.
usage: dr_ingest.py <folder name under scratch> <drive date label, e.g. 20261223> <blob path>=<title>=<drive time> ...
Copies each blob to <folder>/files/<title>, unpacks zips to <folder>/x/<title without .zip>/,
hashes every file, compares with the label map, appends labels, writes <folder>/members.json.
Nothing is run. Paths inside a zip are checked before unpacking."""
import sys, os, json, hashlib, shutil, zipfile, csv
csv.field_size_limit(10**9)
S='/tmp/claude-0/s/359679107335/scratchpad'
folder, dlabel = sys.argv[1], sys.argv[2]
N=os.path.join(S, folder); os.makedirs(N+'/files', exist_ok=True); os.makedirs(N+'/x', exist_ok=True)
def sha(p):
    h=hashlib.sha256()
    with open(p,'rb') as f:
        for b in iter(lambda: f.read(1<<20), b''): h.update(b)
    return h.hexdigest()
known={}; have=set()
with open(S+'/all_labels.tsv', encoding='utf8') as f:
    for r in csv.DictReader(f, delimiter='\t'):
        have.add(r['label'])
        if not r['label'].startswith('drive-live'): known.setdefault(r['sha256'], r['label'])
M=[]; new_rows=[]
mp=N+'/members.json'
if os.path.exists(mp): M=json.load(open(mp))
done={(m['container'], m['path']) for m in M}
for spec in sys.argv[3:]:
    blob, title, dtime = spec.split('=', 2)
    dst=N+'/files/'+title
    if not os.path.exists(dst): shutil.copyfile(blob, dst)
    h=sha(dst); lab='drive-live-'+dlabel+'/'+title
    if ('', title) not in done:
        M.append(dict(container='', path=title, size=os.path.getsize(dst), sha256=h, disk=dst, label=lab, in_collection=known.get(h,''), date=dtime))
    if lab not in have: new_rows.append((lab, h, os.path.getsize(dst), dtime[:10], dst)); have.add(lab)
    if title.lower().endswith('.zip'):
        out=N+'/x/'+title[:-4]; os.makedirs(out, exist_ok=True)
        with zipfile.ZipFile(dst) as z:
            for zi in z.infolist():
                if zi.is_dir(): continue
                name=zi.filename
                tgt=os.path.realpath(os.path.join(out, name))
                if not tgt.startswith(os.path.realpath(out)+os.sep): print('SKIPPED unsafe path', name); continue
                os.makedirs(os.path.dirname(tgt), exist_ok=True)
                if not os.path.exists(tgt):
                    with z.open(zi) as src, open(tgt,'wb') as o: shutil.copyfileobj(src, o)
                hh=sha(tgt); l2='drive-live-'+dlabel+'/'+title+'!'+name
                d='%04d-%02d-%02d %02d:%02d' % zi.date_time[:5]
                if (title, name) not in done:
                    M.append(dict(container=title, path=name, size=zi.file_size, sha256=hh, disk=tgt, label=l2, in_collection=known.get(hh,''), date=d))
                if l2 not in have: new_rows.append((l2, hh, zi.file_size, dtime[:10], tgt)); have.add(l2)
json.dump(M, open(mp,'w'), indent=0)
with open(S+'/all_labels.tsv','a',encoding='utf8') as f:
    for r in new_rows: f.write('\t'.join(str(x) for x in r)+'\n')
import collections
c=collections.Counter(); cn=collections.Counter()
for m in M:
    c[m['container'] or '(top level)']+=1
    if not m['in_collection']: cn[m['container'] or '(top level)']+=1
for k in c: print(f'{k[:70]:70s} files {c[k]:4d} | not in the collection by checksum {cn[k]:4d}')
print('labels appended:', len(new_rows))
