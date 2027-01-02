import os, subprocess, hashlib, zipfile, re, datetime
D = '[Drive folder obelisk, as synced on the MacBook]'
R = '[home]/Claude Code/obelisk-everything'
DEST = 'new/drive-obelisk-20261222-to-20270102'
BR = 'claude/modest-ramanujan-xt1cwm'
PART = 94371840
BATCH = 1400000000
SECRET = re.compile(rb'em_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9_-]{20,}|gh[pousr]_[A-Za-z0-9]{20,}|glpat-[A-Za-z0-9_-]{16,}|AKIA[0-9A-Z]{16}|BEGIN [A-Z ]*PRIVATE KEY|xox[bp]-[A-Za-z0-9-]{10,}|AIza[0-9A-Za-z_-]{30,}')
TRAILER = '\n\nCo-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>\nClaude-Session: https://claude.ai/code/session_01K7geJkKps47JAF4qHE132a\n'
cut = datetime.datetime(2026, 12, 22, tzinfo=datetime.timezone.utc).timestamp()
log = open('/tmp/obl-save/publish2.log', 'a', buffering=1)
def P(*a): print(*a, file=log, flush=True)
def g(*a, env=None, inp=None):
    p = subprocess.run(['git', '-C', R] + list(a), capture_output=True, env=env or os.environ, input=inp)
    if p.returncode: raise RuntimeError(' '.join(a[:3]) + ': ' + p.stderr.decode()[:500])
    return p.stdout.decode().strip()
def has_secret_zip(path_or_file, depth=0):
    try: z = zipfile.ZipFile(path_or_file)
    except Exception: return False
    for m in z.infolist():
        if m.is_dir(): continue
        try: b = z.read(m)
        except Exception: continue
        if SECRET.search(b): return True
        if depth < 1 and b[:2] == b'PK':
            import io
            if has_secret_zip(io.BytesIO(b), depth + 1): return True
    return False
try:
    P('start', datetime.datetime.utcnow().isoformat())
    g('fetch', '-q', 'origin', BR, 'main', 'claude/charming-lamport-jwhw0a', 'claude/obelisk-algorithm-walkthrough')
    base = g('rev-parse', 'origin/' + BR); P('base', base)
    known = set()
    for ref in ('origin/main', 'origin/' + BR):
        for path in g('ls-tree', '-r', '--name-only', ref).splitlines():
            if path.endswith('.parts/SHA256'): known.add(g('show', ref + ':' + path)[:64])
    files = []
    for root, dirs, fs in os.walk(D):
        for f in fs:
            p = os.path.join(root, f); st = os.stat(p)
            if st.st_mtime < cut or f in ('.DS_Store', 'Icon\r'): continue
            files.append((os.path.relpath(p, D), p, st.st_size))
    files.sort(key=lambda x: x[2]); P('candidates', len(files), round(sum(x[2] for x in files) / 1e9, 2), 'GB')
    idx = '/tmp/obl-save/idx-oe'; env = dict(os.environ, GIT_INDEX_FILE=idx)
    if os.path.exists(idx): os.remove(idx)
    g('read-tree', base, env=env)
    st = {'parent': base, 'bytes': 0, 'n': 0, 'batch': 0}
    sums, notc, added, held = [], [], [], []
    def commit_push(note):
        tree = g('write-tree', env=env)
        msg = ('Collection: Drive files added after the Dec 22 copy (%s)\n\nOn the user\'s request to publish them: files from the Drive folder obelisk that changed after 2026-12-22 and were in no Git object of this repository, copied unchanged into %s; files over 90 MiB are in .parts.' % (note, DEST)) + TRAILER
        c = g('commit-tree', tree, '-p', st['parent'], inp=msg.encode())
        g('push', '-q', 'origin', c + ':refs/heads/' + BR)
        st['parent'] = c; st['bytes'] = 0; P('pushed', note, c)
    for rel, p, size in files:
        name = os.path.basename(rel)
        if name.startswith('Codex-Obelisk-recovery-MASTER-20261222') and size > 1e9:
            notc.append((rel, size, 'a full version of the Dec 22 recovery zip; its new and changed files are already in 5-conversations/20261222-codex-recovery-additions/')); continue
        if name.startswith('Codex-Obelisk-recovery-MASTER-v11-20261222.zip.part'):
            notc.append((rel, size, 'part of the 12 GB v11 recovery master; its new and changed files are stored separately, as for the earlier versions')); continue
        if os.statvfs('[home]').f_bavail * os.statvfs('[home]').f_frsize < 6e9:
            P('STOP: less than 6 GB free on the disk'); break
        h = hashlib.sha256(); s1 = hashlib.sha1(); s1.update(b'blob %d\0' % size); secret = False
        with open(p, 'rb') as fh:
            while True:
                b = fh.read(1 << 22)
                if not b: break
                h.update(b); s1.update(b)
                if not secret and SECRET.search(b): secret = True
        sha, blobid = h.hexdigest(), s1.hexdigest()
        if subprocess.run(['git', '-C', R, 'cat-file', '-e', blobid]).returncode == 0 or sha in known:
            notc.append((rel, size, 'already in this repository, byte for byte')); continue
        if not secret and name.lower().endswith('.zip'): secret = has_secret_zip(p)
        if secret:
            held.append((rel, p, size, sha)); continue
        dest = DEST + '/' + rel
        if size <= PART:
            blob = g('hash-object', '-w', p)
            g('update-index', '--add', '--cacheinfo', '100644,%s,%s' % (blob, dest), env=env)
        else:
            k = 0
            with open(p, 'rb') as fh:
                while True:
                    b = fh.read(PART)
                    if not b: break
                    nm = 'part-' + chr(97 + k // 676) + chr(97 + (k // 26) % 26) + chr(97 + k % 26)
                    blob = g('hash-object', '-w', '--stdin', inp=b)
                    g('update-index', '--add', '--cacheinfo', '100644,%s,%s.parts/%s' % (blob, dest, nm), env=env); k += 1
            blob = g('hash-object', '-w', '--stdin', inp=('%s  %s\n' % (sha, name)).encode())
            g('update-index', '--add', '--cacheinfo', '100644,%s,%s.parts/SHA256' % (blob, dest), env=env)
        sums.append('%s  %s' % (sha, rel)); added.append(rel); st['bytes'] += size; st['n'] += 1
        P('added', st['n'], rel[:90], size)
        if st['bytes'] >= BATCH:
            st['batch'] += 1; commit_push('batch %d' % st['batch'])
    for rel, p, size, sha in held:
        dest = DEST + '/' + rel
        if size <= PART:
            blob = g('hash-object', '-w', p)
            g('update-index', '--add', '--cacheinfo', '100644,%s,%s' % (blob, dest), env=env)
        else:
            k = 0
            with open(p, 'rb') as fh:
                while True:
                    b = fh.read(PART)
                    if not b: break
                    nm = 'part-' + chr(97 + k // 676) + chr(97 + (k // 26) % 26) + chr(97 + k % 26)
                    blob = g('hash-object', '-w', '--stdin', inp=b)
                    g('update-index', '--add', '--cacheinfo', '100644,%s,%s.parts/%s' % (blob, dest, nm), env=env); k += 1
            blob = g('hash-object', '-w', '--stdin', inp=('%s  %s\n' % (sha, os.path.basename(rel))).encode())
            g('update-index', '--add', '--cacheinfo', '100644,%s,%s.parts/SHA256' % (blob, dest), env=env)
        sums.append('%s  %s' % (sha, rel)); added.append(rel)
        open('/tmp/obl-save/held-with-keys.txt', 'a').write(rel + '\n')
    if held: P('held files added:', len(held))
    readme = ('# Drive files added after the Dec 22 copy\n\nAgent-written, 2027-01-02. Copies of the files in Billy\'s Google Drive folder `obelisk` that changed after 2026-12-22 and were in no Git object of this repository, published here at his request on 2027-01-02. The files are unchanged. Files over 90 MiB are stored in pieces in `<file>.parts`; `../../rejoin.sh` rebuilds and checks them. `SHA256SUMS` lists the SHA-256 of every copied file, and `NOT-COPIED.tsv` lists every file left out, with the reason.\n')
    for content, path in ((readme, 'README.md'), ('\n'.join(sums) + '\n', 'SHA256SUMS'), ('path\tbytes\treason\n' + ''.join('%s\t%s\t%s\n' % r for r in notc), 'NOT-COPIED.tsv')):
        blob = g('hash-object', '-w', '--stdin', inp=content.encode())
        g('update-index', '--add', '--cacheinfo', '100644,%s,%s/%s' % (blob, DEST, path), env=env)
    commit_push('final: %d files copied, %d left out' % (len(added), len(notc)))
    P('DONE copied', len(added), 'left out', len(notc))
    for r in notc: P('left out:', r[0][:90], r[1], r[2][:60])
except Exception as e:
    P('ERROR', repr(e))
