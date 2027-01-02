import os, hashlib, datetime, sys
D = '[Drive folder obelisk, as synced on the MacBook]'
cut = datetime.datetime(2026, 12, 22, tzinfo=datetime.timezone.utc).timestamp()
out = open('/tmp/obl-save/drive-after-20261222.tsv', 'w')
n = 0; tot = 0
for root, dirs, files in os.walk(D):
    for f in sorted(files):
        p = os.path.join(root, f)
        st = os.stat(p)
        if st.st_mtime < cut or f in ('.DS_Store', 'Icon\r'): continue
        h = hashlib.sha256(); g = hashlib.sha1(); g.update(b'blob %d\0' % st.st_size)
        with open(p, 'rb') as fh:
            while True:
                b = fh.read(1 << 22)
                if not b: break
                h.update(b); g.update(b)
        rel = os.path.relpath(p, D)
        out.write(f'{rel}\t{st.st_size}\t{int(st.st_mtime)}\t{h.hexdigest()}\t{g.hexdigest()}\n')
        n += 1; tot += st.st_size
        if n % 25 == 0: print(n, round(tot / 1e9, 2), 'GB', flush=True)
out.close(); print('DONE', n, 'files', round(tot / 1e9, 2), 'GB', flush=True)
