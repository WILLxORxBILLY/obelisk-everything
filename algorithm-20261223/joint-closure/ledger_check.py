"""Checks every quote in section J of LEDGER.md against its pinned source (my code, Jan 1 2027).
A pin `commit:path` is read with `git cat-file` from the repository that holds this folder (the commit must be fetched).
A pin `zip:member` is read from the master recovery zip through a read-only view over its tracked part files, fetched from
git objects on demand (no rejoin, nothing written).
Whitespace is compared after collapsing runs to one space."""
import os, re, io, sys, subprocess, zipfile, glob
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(os.path.dirname(HERE))
PARTS_REL = '5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip.parts/'
class GitConcat(io.RawIOBase):
    """read-only view of the concatenated part files, fetched from git objects on demand (at most two held)"""
    def __init__(s, paths):
        s.paths = paths
        s.sizes = [int(subprocess.run(['git', 'cat-file', '-s', f'HEAD:{p}'], cwd=ROOT, capture_output=True, text=True, check=True).stdout) for p in paths]
        s.total = sum(s.sizes); s.pos = 0; s.cache = {}
    def part(s, i):
        if i not in s.cache:
            if len(s.cache) >= 2: s.cache.pop(next(iter(s.cache)))
            s.cache[i] = subprocess.run(['git', 'cat-file', 'blob', f'HEAD:{s.paths[i]}'], cwd=ROOT, capture_output=True, check=True).stdout
        return s.cache[i]
    def readable(s): return True
    def seekable(s): return True
    def tell(s): return s.pos
    def seek(s, off, whence=0):
        s.pos = off if whence == 0 else s.pos + off if whence == 1 else s.total + off; return s.pos
    def readinto(s, b):
        want = len(b); got = 0; start = 0
        for i, size in enumerate(s.sizes):
            here = s.pos + got
            if start <= here < start + size and got < want:
                chunk = s.part(i)[here - start: here - start + (want - got)]
                b[got:got + len(chunk)] = chunk; got += len(chunk)
            start += size
        s.pos += got; return got
norm = lambda t: re.sub(r'\s+', ' ', t).strip()
text = open(os.path.join(HERE, 'LEDGER.md'), encoding='utf-8').read()
sec = text[text.index('## J. Quotes used'):]
rows = re.findall(r'^\| (Q\d+) \| (.*?) \| `([^`]+)` \|$', sec, re.M)
zf = None; ok = True
for q, quote, src in rows:
    if src.startswith('zip:'):
        if zf is None:
            listing = subprocess.run(['git', 'ls-files', PARTS_REL], cwd=ROOT, capture_output=True, text=True, check=True).stdout.split()
            parts = sorted(p for p in listing if os.path.basename(p).startswith('part-'))
            zf = zipfile.ZipFile(io.BufferedReader(GitConcat(parts), buffer_size=1 << 20))
        body = zf.read(src[4:]).decode('utf-8', 'replace')
    else:
        commit, path = src.split(':', 1)
        r = subprocess.run(['git', 'cat-file', 'blob', f'{commit}:{path}'], cwd=ROOT, capture_output=True)
        if r.returncode: print(f"MISSING {q}: cannot read {src} (fetch the commit)"); ok = False; continue
        body = r.stdout.decode('utf-8', 'replace')
    found = norm(quote) in norm(body)
    ok &= found
    print(f"{'FOUND  ' if found else 'NOT FOUND'} {q} in {src}")
print(f"{len(rows)} quotes checked")
print("PASS" if ok and len(rows) >= 13 else "FAIL")
