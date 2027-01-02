import os, re, io, zipfile, collections
D = '[Drive folder obelisk, as synced on the MacBook]'
PATS = {
 'emergent_em': rb'(?<![A-Za-z0-9_])em_[A-Za-z0-9]{24,}',
 'openai_anthropic_sk': rb'(?<![A-Za-z0-9_-])sk-(?=[A-Za-z0-9_-]*[0-9])(?=[A-Za-z0-9_-]*[A-Za-z])[A-Za-z0-9_-]{32,}',
 'github_token': rb'(?<![A-Za-z0-9_])gh[pousr]_[A-Za-z0-9]{36,}',
 'gitlab_token': rb'(?<![A-Za-z0-9_-])glpat-[A-Za-z0-9_-]{20,}',
 'aws_key': rb'(?<![A-Z0-9])AKIA[0-9A-Z]{16}(?![A-Z0-9])',
 'private_key': rb'-----BEGIN [A-Z ]*PRIVATE KEY-----',
 'slack_token': rb'(?<![A-Za-z0-9_-])xox[baprs]-[A-Za-z0-9-]{20,}',
 'google_api': rb'(?<![A-Za-z0-9_-])AIza[0-9A-Za-z_-]{35}',
}
RX = {k: re.compile(v) for k, v in PATS.items()}
names = [l.split(' ', 2)[2].rsplit(' ', 2)[0] if False else None for l in []]
files = []
for l in open('/tmp/obl-save/publish3.log'):
    if l.startswith('added '):
        parts = l.rstrip('\n').split(' ')
        files.append(parts[2])
tot = collections.Counter(); per = {}
def scan(b, c, depth=0):
    for k, rx in RX.items():
        n = len(rx.findall(b))
        if n: c[k] += n
    if depth < 1 and b[:2] == b'PK':
        try:
            z = zipfile.ZipFile(io.BytesIO(b))
            for m in z.infolist():
                if not m.is_dir(): scan(z.read(m), c, depth + 1)
        except Exception: pass
for f in files:
    p = os.path.join(D, f); c = collections.Counter()
    if f.lower().endswith('.zip'):
        z = zipfile.ZipFile(p)
        for m in z.infolist():
            if not m.is_dir(): scan(z.read(m), c, 1 if False else 0)
    else:
        scan(open(p, 'rb').read(), c)
    per[f] = dict(c); tot.update(c)
print('files checked:', len(files), '| files with strict matches:', sum(1 for v in per.values() if v))
print('matches by type:', dict(tot))
for f, v in per.items():
    if v: print('  ', f[:80], v)
