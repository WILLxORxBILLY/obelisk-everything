import subprocess, hashlib, re, io, zipfile, os, collections, sys
R = '/home/user/obelisk-everything'; C = 'FETCH_HEAD'; DEST = 'new/drive-obelisk-20261222-to-20270102/'
STRICT = re.compile(rb'(?<![A-Za-z0-9_])em_[A-Za-z0-9]{24,}|(?<![A-Za-z0-9_-])sk-(?=[A-Za-z0-9_-]*[0-9])(?=[A-Za-z0-9_-]*[A-Za-z])[A-Za-z0-9_-]{32,}|(?<![A-Za-z0-9_])gh[pousr]_[A-Za-z0-9]{36,}|(?<![A-Za-z0-9_-])glpat-[A-Za-z0-9_-]{20,}|(?<![A-Z0-9])AKIA[0-9A-Z]{16}(?![A-Z0-9])|-----BEGIN [A-Z ]*PRIVATE KEY-----|(?<![A-Za-z0-9_-])xox[baprs]-[A-Za-z0-9-]{20,}|(?<![A-Za-z0-9_-])AIza[0-9A-Za-z_-]{35}')
ls = subprocess.run(['git', '-C', R, 'ls-tree', '-r', C, '--', DEST], capture_output=True, text=True).stdout.splitlines()
ent = collections.defaultdict(list)
for l in ls:
    meta, path = l.split('\t', 1); sha = meta.split()[2]; rel = path[len(DEST):]
    ent[rel.split('/')[0]].append((rel, sha))
def blob(sha): return subprocess.run(['git', '-C', R, 'cat-file', 'blob', sha], capture_output=True).stdout
def check_zip(fobj):
    z = zipfile.ZipFile(fobj); bad = z.testzip(); keys = 0; marks = 0
    for m in z.infolist():
        if m.is_dir(): continue
        b = z.read(m); keys += len(STRICT.findall(b)); marks += b.count(b'[key removed]')
        if b[:2] == b'PK':
            try:
                z2 = zipfile.ZipFile(io.BytesIO(b))
                for m2 in z2.infolist():
                    if not m2.is_dir():
                        b2 = z2.read(m2); keys += len(STRICT.findall(b2)); marks += b2.count(b'[key removed]')
            except zipfile.BadZipFile: pass
    return bad, keys, marks
ok = bad = 0; tot_keys = 0; redacted = []
ONLY = set(open('scratch/verify-drive/changed-data.txt').read().split()) if os.path.exists('scratch/verify-drive/changed-data.txt') else None
for top, items in sorted(ent.items()):
    if ONLY is not None and top not in ONLY: continue
    if top.endswith('.parts'):
        parts = sorted((r, s) for r, s in items if r.split('/')[-1].startswith('part-'))
        want = blob([s for r, s in items if r.endswith('/SHA256')][0])[:64].decode()
        tmp = 'scratch/verify-drive/joined.tmp'
        h = hashlib.sha256()
        with open(tmp, 'wb') as out:
            for r, s in parts:
                b = blob(s); h.update(b); out.write(b)
        shaok = h.hexdigest() == want
        res = check_zip(tmp) if top[:-6].lower().endswith('.zip') else (None, len(STRICT.findall(open(tmp, 'rb').read())), 0)
        os.remove(tmp)
    else:
        (rel, s), = items; b = blob(s); shaok = True
        res = check_zip(io.BytesIO(b)) if rel.lower().endswith('.zip') else (None, len(STRICT.findall(b)), b.count(b'[key removed]'))
    crc, keys, marks = res
    good = shaok and crc is None and keys == 0
    ok += good; bad += (not good); tot_keys += keys
    if marks: redacted.append((top, marks))
    if not good: print('PROBLEM', top, 'sha_ok', shaok, 'bad_member', crc, 'keys_left', keys)
print('entries', len(ent), '| intact and key-free', ok, '| problems', bad, '| strict key strings left', tot_keys)
print('files with [key removed] markers:', redacted)
